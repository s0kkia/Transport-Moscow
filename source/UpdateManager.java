package ru.freedgi.moscow.transit;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.DownloadManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.res.AssetFileDescriptor;
import android.database.Cursor;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.content.pm.PackageInstaller;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.provider.Settings;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.security.MessageDigest;
import java.util.Locale;

public final class UpdateManager {

    public static final String VERSION_NAME = "4.5";
    public static final int VERSION_CODE = 46;
    public static final String AUTHOR = "Павлов Роман";

    private static final String MANIFEST_URL =
            "https://raw.githubusercontent.com/s0kkia/Transport-Moscow/main/version.json";
    private static final String APK_MIME = "application/vnd.android.package-archive";
    private static final String APK_URL_PREFIX =
            "https://github.com/s0kkia/Transport-Moscow/releases/download/";
    static final String INSTALL_STATUS_ACTION =
            "ru.freedgi.moscow.transit.action.INSTALL_STATUS";
    private static final String PREFS = "transit_update";
    private static final String KEY_LAST_CHECK = "last_check";
    private static final String KEY_PENDING_URL = "pending_url";
    private static final String KEY_PENDING_VERSION = "pending_version";
    private static final String KEY_PENDING_SHA = "pending_sha";
    private static final String KEY_DOWNLOAD_ID = "download_id";
    private static final String KEY_DOWNLOAD_SHA = "download_sha";
    private static final long CHECK_INTERVAL_MS = 6L * 60L * 60L * 1000L;

    private static final Object CHECK_LOCK = new Object();
    private static boolean checking = false;
    private static boolean permissionDialogShowing = false;
    private static UpdateReceiver activeReceiver = null;
    private static volatile boolean installInProgress = false;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private UpdateManager() {
    }

    public static void onResume(final Activity activity) {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            MAIN.post(new Runnable() {
                public void run() {
                    onResume(activity);
                }
            });
            return;
        }
        if (activity.isFinishing()) {
            return;
        }
        if (resumePending(activity) || resumeStoredDownload(activity, true)) {
            return;
        }
        checkOnStart(activity);
    }

    public static void checkOnStart(final Activity activity) {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            MAIN.post(new Runnable() {
                public void run() {
                    checkOnStart(activity);
                }
            });
            return;
        }
        SharedPreferences sp = activity.getSharedPreferences(PREFS, 0);
        long now = System.currentTimeMillis();
        if (now - sp.getLong(KEY_LAST_CHECK, 0L) < CHECK_INTERVAL_MS) {
            return;
        }
        sp.edit().putLong(KEY_LAST_CHECK, now).apply();
        MAIN.postDelayed(new Runnable() {
            public void run() {
                if (!activity.isFinishing()) {
                    checkForUpdates(activity, true);
                }
            }
        }, 1200L);
    }

    public static void checkForUpdates(final Activity activity, final boolean silent) {
        synchronized (CHECK_LOCK) {
            if (checking) {
                if (!silent) {
                    toastUi(activity, "Проверка обновлений уже идёт…");
                }
                return;
            }
            checking = true;
        }
        SharedPreferences sp = activity.getSharedPreferences(PREFS, 0);
        sp.edit().putLong(KEY_LAST_CHECK, System.currentTimeMillis()).apply();
        final boolean manual = !silent;
        Thread worker = new Thread(new Runnable() {
            public void run() {
                JSONObject result = null;
                String error = null;
                try {
                    result = fetchJson(MANIFEST_URL + "?t=" + System.currentTimeMillis());
                } catch (Exception e) {
                    error = e.getMessage();
                    if (error == null || error.length() == 0) {
                        error = e.getClass().getSimpleName();
                    }
                }
                final JSONObject obj = result;
                final String err = error;
                activity.runOnUiThread(new Runnable() {
                    public void run() {
                        synchronized (CHECK_LOCK) {
                            checking = false;
                        }
                        if (activity.isFinishing()) {
                            return;
                        }
                        if (obj == null) {
                            if (manual) {
                                toast(activity, "Не удалось проверить обновления: " + err);
                            }
                            return;
                        }
                        try {
                            int remoteCode = obj.optInt("versionCode", 0);
                            String remoteName = obj.optString("versionName",
                                    obj.optString("version", ""));
                            String url = obj.optString("url", "");
                            String sha = obj.optString("sha256", "");
                            String changelog = obj.optString("changelog", "");
                            int current = currentVersionCode(activity);
                            if (remoteCode > current) {
                                if (!isAllowedUrl(url) || !isValidSha(sha)) {
                                    if (manual) {
                                        toast(activity,
                                                "В данных обновления не хватает ссылки или SHA-256");
                                    }
                                    return;
                                }
                                if (silent) {
                                    showUpdateDialog(activity, remoteName, changelog, url, sha);
                                } else {
                                    toast(activity, "Найдено обновление " + remoteName
                                            + ". Скачиваем…");
                                    startDownload(activity, url, remoteName, sha);
                                }
                            } else if (manual) {
                                toast(activity, "У вас последняя версия " + VERSION_NAME);
                            }
                        } catch (Exception e) {
                            if (manual) {
                                toast(activity, "Ошибка проверки обновления: " + e.getMessage());
                            }
                        }
                    }
                });
            }
        }, "metro-update-check");
        try {
            worker.start();
        } catch (Exception e) {
            synchronized (CHECK_LOCK) {
                checking = false;
            }
            if (manual) {
                toastUi(activity, "Не удалось запустить проверку обновлений");
            }
        }
    }

    private static JSONObject fetchJson(String urlStr) throws Exception {
        HttpURLConnection c = (HttpURLConnection) new URL(urlStr).openConnection();
        c.setConnectTimeout(15000);
        c.setReadTimeout(15000);
        c.setRequestProperty("User-Agent", "Transport-Moscow-Android");
        c.setRequestProperty("Cache-Control", "no-cache");
        int code = c.getResponseCode();
        if (code < 200 || code >= 300) {
            c.disconnect();
            throw new IOException("HTTP " + code);
        }
        InputStream in = c.getInputStream();
        StringBuilder sb = new StringBuilder();
        try {
            BufferedReader r = new BufferedReader(new InputStreamReader(in, "UTF-8"));
            String line;
            while ((line = r.readLine()) != null) {
                sb.append(line);
                if (sb.length() > 65536) {
                    throw new IOException("Ответ сервера слишком большой");
                }
            }
        } finally {
            try {
                in.close();
            } catch (Exception ignored) {
            }
            c.disconnect();
        }
        return new JSONObject(sb.toString());
    }

    private static int currentVersionCode(Context context) {
        try {
            return context.getPackageManager()
                    .getPackageInfo(context.getPackageName(), 0).versionCode;
        } catch (Exception e) {
            return VERSION_CODE;
        }
    }

    private static boolean isAllowedUrl(String url) {
        return url != null && url.startsWith(APK_URL_PREFIX) && url.endsWith(".apk");
    }

    private static boolean isValidSha(String sha) {
        if (sha == null || sha.length() != 64) {
            return false;
        }
        for (int i = 0; i < sha.length(); i++) {
            char ch = sha.charAt(i);
            boolean hex = (ch >= '0' && ch <= '9')
                    || (ch >= 'a' && ch <= 'f') || (ch >= 'A' && ch <= 'F');
            if (!hex) {
                return false;
            }
        }
        return true;
    }

    private static void showUpdateDialog(final Activity activity, String version,
                                         String changelog, final String url,
                                         final String sha) {
        StringBuilder msg = new StringBuilder();
        msg.append("Доступна новая версия ").append(version).append(".\n\n");
        if (changelog != null && changelog.length() > 0) {
            msg.append(changelog).append("\n\n");
        }
        msg.append("Нажмите «Обновить сейчас» — приложение скачает новую версию, "
                + "проверит SHA-256 и откроет установщик. Останется подтвердить установку.");
        new AlertDialog.Builder(activity)
                .setTitle("Обновление приложения")
                .setMessage(msg.toString())
                .setPositiveButton("Обновить сейчас", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface dialog, int which) {
                        startDownload(activity, url, version, sha);
                    }
                })
                .setNegativeButton("Позже", null)
                .show();
    }

    private static void startDownload(final Activity activity, final String url,
                                      final String version, final String sha) {
        if (Looper.myLooper() != Looper.getMainLooper()) {
            MAIN.post(new Runnable() {
                public void run() {
                    startDownload(activity, url, version, sha);
                }
            });
            return;
        }
        if (activity.isFinishing()) {
            return;
        }
        if (!isAllowedUrl(url) || !isValidSha(sha)) {
            clearPending(activity);
            toast(activity, "Некорректные данные обновления");
            return;
        }
        if (!canRequestPackageInstalls(activity)) {
            savePending(activity, url, version, sha);
            showPermissionDialog(activity);
            return;
        }
        try {
            DownloadManager dm = (DownloadManager) activity
                    .getSystemService(Context.DOWNLOAD_SERVICE);
            if (dm == null) {
                toast(activity, "Служба загрузки недоступна");
                return;
            }
            SharedPreferences sp = activity.getSharedPreferences(PREFS, 0);
            long existing = sp.getLong(KEY_DOWNLOAD_ID, -1L);
            if (existing > 0L) {
                int status = downloadStatus(dm, existing);
                if (status == DownloadManager.STATUS_RUNNING
                        || status == DownloadManager.STATUS_PENDING) {
                    registerDownloadReceiver(activity, existing);
                    toast(activity, "Обновление уже скачивается…");
                    return;
                }
                if (status == DownloadManager.STATUS_SUCCESSFUL) {
                    finishDownload(activity, existing);
                    return;
                }
                clearDownload(activity);
            }
            String safeVersion = version == null || version.length() == 0
                    ? "update" : version.replaceAll("[^A-Za-z0-9._-]", "_");
            String fileName = "Transport-Moscow-" + safeVersion + ".apk";
            DownloadManager.Request request = new DownloadManager.Request(Uri.parse(url));
            request.setTitle("Москва Транспорт " + version);
            request.setDescription("Загрузка обновления…");
            request.setMimeType(APK_MIME);
            request.setNotificationVisibility(
                    DownloadManager.Request.VISIBILITY_VISIBLE_NOTIFY_COMPLETED);
            request.setAllowedOverMetered(true);
            request.setAllowedOverRoaming(false);
            request.setDestinationInExternalFilesDir(activity,
                    Environment.DIRECTORY_DOWNLOADS, fileName);
            File dir = activity.getExternalFilesDir(Environment.DIRECTORY_DOWNLOADS);
            if (dir != null) {
                File stale = new File(dir, fileName);
                if (stale.exists()) {
                    stale.delete();
                }
            }
            long id = dm.enqueue(request);
            sp.edit().putLong(KEY_DOWNLOAD_ID, id)
                    .putString(KEY_DOWNLOAD_SHA, sha.toLowerCase(Locale.US)).apply();
            clearPending(activity);
            registerDownloadReceiver(activity, id);
            toast(activity, "Загрузка обновления началась…");
        } catch (Exception e) {
            clearPending(activity);
            toast(activity, "Не удалось начать загрузку: " + e.getMessage());
        }
    }

    private static boolean resumePending(Activity activity) {
        SharedPreferences sp = activity.getSharedPreferences(PREFS, 0);
        String url = sp.getString(KEY_PENDING_URL, "");
        String version = sp.getString(KEY_PENDING_VERSION, "");
        String sha = sp.getString(KEY_PENDING_SHA, "");
        if (url.length() == 0 && version.length() == 0 && sha.length() == 0) {
            return false;
        }
        if (!isAllowedUrl(url) || !isValidSha(sha)) {
            clearPending(activity);
            return false;
        }
        if (canRequestPackageInstalls(activity)) {
            startDownload(activity, url, version, sha);
        }
        return true;
    }

    private static boolean resumeStoredDownload(Activity activity, boolean notify) {
        SharedPreferences sp = activity.getSharedPreferences(PREFS, 0);
        long id = sp.getLong(KEY_DOWNLOAD_ID, -1L);
        if (id <= 0L) {
            return false;
        }
        DownloadManager dm = (DownloadManager) activity
                .getSystemService(Context.DOWNLOAD_SERVICE);
        if (dm == null) {
            return false;
        }
        int status = downloadStatus(dm, id);
        if (status == -1) {
            clearDownload(activity);
            return false;
        }
        if (status == DownloadManager.STATUS_SUCCESSFUL) {
            finishDownload(activity, id);
            return true;
        }
        if (status == DownloadManager.STATUS_FAILED) {
            clearDownload(activity);
            if (notify) {
                toast(activity, "Не удалось скачать обновление. Попробуйте ещё раз.");
            }
            return true;
        }
        registerDownloadReceiver(activity, id);
        return true;
    }

    private static int downloadStatus(DownloadManager dm, long id) {
        Cursor c = null;
        try {
            c = dm.query(new DownloadManager.Query().setFilterById(id));
            if (c == null || !c.moveToFirst()) {
                return -1;
            }
            int idx = c.getColumnIndex(DownloadManager.COLUMN_STATUS);
            return idx >= 0 ? c.getInt(idx) : -1;
        } catch (Exception e) {
            return -1;
        } finally {
            if (c != null) {
                c.close();
            }
        }
    }

    private static void onDownloadComplete(Activity activity, long id) {
        SharedPreferences sp = activity.getSharedPreferences(PREFS, 0);
        if (sp.getLong(KEY_DOWNLOAD_ID, -1L) != id) {
            return;
        }
        DownloadManager dm = (DownloadManager) activity
                .getSystemService(Context.DOWNLOAD_SERVICE);
        if (dm == null) {
            clearDownload(activity);
            return;
        }
        int status = downloadStatus(dm, id);
        if (status == DownloadManager.STATUS_SUCCESSFUL) {
            finishDownload(activity, id);
            return;
        }
        clearDownload(activity);
        if (status == DownloadManager.STATUS_FAILED) {
            toast(activity, "Не удалось скачать обновление. Попробуйте ещё раз.");
        } else {
            toast(activity, "Загрузка обновления прервана. Попробуйте ещё раз.");
        }
    }

    private static void finishDownload(final Activity activity, final long id) {
        if (installInProgress) {
            toastUi(activity, "Установка обновления уже идёт…");
            return;
        }
        installInProgress = true;
        SharedPreferences sp = activity.getSharedPreferences(PREFS, 0);
        String expected = sp.getString(KEY_DOWNLOAD_SHA, "");
        final DownloadManager dm = (DownloadManager) activity
                .getSystemService(Context.DOWNLOAD_SERVICE);
        if (dm == null) {
            installInProgress = false;
            clearDownload(activity);
            return;
        }
        final Uri uri = dm.getUriForDownloadedFile(id);
        if (uri == null || !isValidSha(expected)) {
            installInProgress = false;
            clearDownload(activity);
            toast(activity, "Не удалось получить файл обновления. Попробуйте ещё раз.");
            return;
        }
        final Context context = activity.getApplicationContext();
        final String sha = expected;
        final long size = downloadSize(dm, id, context, uri);
        if (size <= 0L) {
            installInProgress = false;
            clearDownload(activity);
            toast(activity, "Не удалось определить размер обновления. Попробуйте ещё раз.");
            return;
        }
        Thread worker = new Thread(new Runnable() {
            public void run() {
                String error = startInstallSession(context, uri, sha, size);
                if (error != null) {
                    installInProgress = false;
                    clearDownload(activity);
                    toastUi(activity, error);
                    return;
                }
                try {
                    dm.remove(id);
                } catch (Exception ignored) {
                }
                clearDownload(activity);
            }
        }, "metro-update-install");
        try {
            worker.start();
        } catch (Exception e) {
            installInProgress = false;
            clearDownload(activity);
            toast(activity, "Не удалось запустить установку. Попробуйте ещё раз.");
        }
    }

    private static long downloadSize(DownloadManager dm, long id, Context context, Uri uri) {
        Cursor c = null;
        try {
            c = dm.query(new DownloadManager.Query().setFilterById(id));
            if (c != null && c.moveToFirst()) {
                int idx = c.getColumnIndex(DownloadManager.COLUMN_TOTAL_SIZE_BYTES);
                if (idx >= 0) {
                    long size = c.getLong(idx);
                    if (size > 0L) {
                        return size;
                    }
                }
            }
        } catch (Exception ignored) {
        } finally {
            if (c != null) {
                c.close();
            }
        }
        AssetFileDescriptor fd = null;
        try {
            fd = context.getContentResolver().openAssetFileDescriptor(uri, "r");
            return fd != null ? fd.getLength() : -1L;
        } catch (Exception e) {
            return -1L;
        } finally {
            if (fd != null) {
                try {
                    fd.close();
                } catch (Exception ignored) {
                }
            }
        }
    }

    private static String startInstallSession(Context context, Uri uri, String expected,
                                              long size) {
        PackageInstaller installer = context.getPackageManager().getPackageInstaller();
        if (installer == null) {
            return "Служба установки недоступна";
        }
        PackageInstaller.Session session = null;
        try {
            PackageInstaller.SessionParams params = new PackageInstaller.SessionParams(
                    PackageInstaller.SessionParams.MODE_FULL_INSTALL);
            params.setSize(size);
            int sessionId = installer.createSession(params);
            session = installer.openSession(sessionId);
            InputStream in = context.getContentResolver().openInputStream(uri);
            if (in == null) {
                abandonQuietly(session);
                session = null;
                return "Не удалось открыть файл обновления. Попробуйте ещё раз.";
            }
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] buf = new byte[65536];
            int n;
            long total = 0L;
            try {
                OutputStream out = session.openWrite("base.apk", 0, size);
                try {
                    while ((n = in.read(buf)) != -1) {
                        if (n > 0) {
                            out.write(buf, 0, n);
                            md.update(buf, 0, n);
                            total += n;
                        }
                    }
                    session.fsync(out);
                } finally {
                    out.close();
                }
            } finally {
                try {
                    in.close();
                } catch (Exception ignored) {
                }
            }
            String actual = hex(md.digest());
            if (total != size || !expected.equalsIgnoreCase(actual)) {
                abandonQuietly(session);
                session = null;
                return "Файл обновления повреждён. Попробуйте ещё раз.";
            }
            Intent result = new Intent(context, InstallResultReceiver.class)
                    .setAction(INSTALL_STATUS_ACTION);
            int flags = PendingIntent.FLAG_UPDATE_CURRENT;
            if (Build.VERSION.SDK_INT >= 31) {
                flags |= PendingIntent.FLAG_MUTABLE;
            }
            PendingIntent pending = PendingIntent.getBroadcast(context, 0, result, flags);
            session.commit(pending.getIntentSender());
            return null;
        } catch (Exception e) {
            if (session != null) {
                abandonQuietly(session);
            }
            String message = e.getMessage();
            return "Не удалось запустить установку"
                    + (message != null && message.length() > 0 ? ": " + message : "");
        } finally {
            if (session != null) {
                try {
                    session.close();
                } catch (Exception ignored) {
                }
            }
        }
    }

    private static void abandonQuietly(PackageInstaller.Session session) {
        try {
            session.abandon();
        } catch (Exception ignored) {
        }
    }

    private static String hex(byte[] digest) {
        StringBuilder sb = new StringBuilder(digest.length * 2);
        for (int i = 0; i < digest.length; i++) {
            int b = digest[i] & 0xff;
            if (b < 16) {
                sb.append('0');
            }
            sb.append(Integer.toHexString(b));
        }
        return sb.toString();
    }

    static void handleInstallResult(Context context, Intent intent) {
        if (intent == null) {
            return;
        }
        int status = intent.getIntExtra(PackageInstaller.EXTRA_STATUS,
                PackageInstaller.STATUS_FAILURE);
        if (status == PackageInstaller.STATUS_PENDING_USER_ACTION) {
            installInProgress = false;
            Intent confirm = intent.getParcelableExtra(Intent.EXTRA_INTENT);
            if (confirm == null) {
                toast(context, "Не удалось открыть установщик. Попробуйте ещё раз.");
                return;
            }
            confirm.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            try {
                context.startActivity(confirm);
            } catch (Exception e) {
                toast(context, "Не удалось открыть установщик. Попробуйте ещё раз.");
            }
            return;
        }
        installInProgress = false;
        if (status == PackageInstaller.STATUS_SUCCESS) {
            toast(context, "Обновление установлено");
        } else if (status == PackageInstaller.STATUS_FAILURE_ABORTED) {
            toast(context, "Установка отменена");
        } else {
            String message = intent.getStringExtra(PackageInstaller.EXTRA_STATUS_MESSAGE);
            toast(context, "Не удалось установить обновление"
                    + (message != null && message.length() > 0 ? ": " + message : ""));
        }
    }

    private static boolean canRequestPackageInstalls(Activity activity) {
        return Build.VERSION.SDK_INT < 26
                || activity.getPackageManager().canRequestPackageInstalls();
    }

    private static void savePending(Activity activity, String url,
                                    String version, String sha) {
        activity.getSharedPreferences(PREFS, 0).edit()
                .putString(KEY_PENDING_URL, url)
                .putString(KEY_PENDING_VERSION, version)
                .putString(KEY_PENDING_SHA, sha.toLowerCase(Locale.US))
                .apply();
    }

    private static void clearPending(Activity activity) {
        activity.getSharedPreferences(PREFS, 0).edit()
                .remove(KEY_PENDING_URL)
                .remove(KEY_PENDING_VERSION)
                .remove(KEY_PENDING_SHA)
                .apply();
    }

    private static void clearDownload(Activity activity) {
        activity.getSharedPreferences(PREFS, 0).edit()
                .remove(KEY_DOWNLOAD_ID)
                .remove(KEY_DOWNLOAD_SHA)
                .apply();
    }

    private static void showPermissionDialog(final Activity activity) {
        if (permissionDialogShowing) {
            return;
        }
        permissionDialogShowing = true;
        new AlertDialog.Builder(activity)
                .setTitle("Разрешите установку обновления")
                .setMessage("Android должен разрешить установку обновлений из этого "
                        + "приложения. Включите разрешение и вернитесь — загрузка "
                        + "начнётся автоматически.")
                .setPositiveButton("Открыть настройки",
                        new DialogInterface.OnClickListener() {
                            public void onClick(DialogInterface dialog, int which) {
                                permissionDialogShowing = false;
                                try {
                                    Intent i = new Intent(
                                            Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                                            Uri.parse("package:" + activity.getPackageName()));
                                    activity.startActivity(i);
                                } catch (Exception e) {
                                    clearPending(activity);
                                    toast(activity,
                                            "Не удалось открыть настройки. Разрешите "
                                                    + "установку вручную.");
                                }
                            }
                        })
                .setNegativeButton("Отмена", new DialogInterface.OnClickListener() {
                    public void onClick(DialogInterface dialog, int which) {
                        permissionDialogShowing = false;
                        clearPending(activity);
                    }
                })
                .setOnCancelListener(new DialogInterface.OnCancelListener() {
                    public void onCancel(DialogInterface dialog) {
                        permissionDialogShowing = false;
                        clearPending(activity);
                    }
                })
                .show();
    }

    private static void registerDownloadReceiver(Activity activity, long id) {
        unregisterActiveReceiver();
        UpdateReceiver receiver = new UpdateReceiver(activity, id);
        IntentFilter filter = new IntentFilter(DownloadManager.ACTION_DOWNLOAD_COMPLETE);
        try {
            if (Build.VERSION.SDK_INT >= 33) {
                activity.registerReceiver(receiver, filter, Context.RECEIVER_EXPORTED);
            } else {
                activity.registerReceiver(receiver, filter);
            }
            activeReceiver = receiver;
        } catch (Exception e) {
            activeReceiver = null;
            toast(activity, "Не удалось отследить загрузку. Проверьте уведомления.");
        }
    }

    private static void unregisterActiveReceiver() {
        UpdateReceiver receiver = activeReceiver;
        activeReceiver = null;
        if (receiver != null) {
            receiver.unregisterQuietly();
        }
    }

    public static void showAbout(final Activity activity) {
        String msg = "Москва Транспорт\nВерсия " + VERSION_NAME + "\n\n"
                + "Автор и разработчик: " + AUTHOR + "\n\n"
                + "Интерактивная схема московского метро: линии и станции, "
                + "ближайшие поезда, поиск станций, построение маршрутов "
                + "с пересадками и привязка к геоподложке.\n\n"
                + "Обновления приходят по воздуху с GitHub:\n"
                + "github.com/s0kkia/Transport-Moscow";
        new AlertDialog.Builder(activity)
                .setTitle("О программе")
                .setMessage(msg)
                .setPositiveButton("Проверить обновления",
                        new DialogInterface.OnClickListener() {
                            public void onClick(DialogInterface dialog, int which) {
                                checkForUpdates(activity, false);
                            }
                        })
                .setNegativeButton("Закрыть", null)
                .show();
    }

    public static void attachMenu(final Activity activity, LinearLayout parent) {
        TextView about = menuRow(activity, "О программе · v" + VERSION_NAME);
        about.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                showAbout(activity);
            }
        });
        TextView check = menuRow(activity, "Проверить обновления");
        check.setOnClickListener(new View.OnClickListener() {
            public void onClick(View v) {
                checkForUpdates(activity, false);
            }
        });
        parent.addView(about, menuParams(activity));
        parent.addView(check, menuParams(activity));

        TextView credit = new TextView(activity);
        credit.setText("Разработчик: " + AUTHOR + " · v" + VERSION_NAME);
        credit.setTextSize(12f);
        credit.setTextColor(0x99E8EEF5);
        credit.setPadding(dp(activity, 4), dp(activity, 10), dp(activity, 4), dp(activity, 4));
        parent.addView(credit);
    }

    private static TextView menuRow(Activity activity, String text) {
        TextView tv = new TextView(activity);
        tv.setText(text);
        tv.setTextSize(15f);
        tv.setTextColor(0xFFE8EEF5);
        tv.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        tv.setPadding(dp(activity, 14), dp(activity, 14), dp(activity, 14), dp(activity, 14));
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(0x33FFFFFF);
        bg.setCornerRadius(dp(activity, 16));
        tv.setBackground(bg);
        return tv;
    }

    private static LinearLayout.LayoutParams menuParams(Activity activity) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT);
        lp.setMargins(0, 0, 0, dp(activity, 6));
        return lp;
    }

    private static int dp(Activity activity, float value) {
        return (int) (value * activity.getResources().getDisplayMetrics().density + 0.5f);
    }

    private static void toast(Context context, String text) {
        Toast.makeText(context, text, Toast.LENGTH_SHORT).show();
    }

    private static void toastUi(final Activity activity, final String text) {
        activity.runOnUiThread(new Runnable() {
            public void run() {
                Toast.makeText(activity, text, Toast.LENGTH_SHORT).show();
            }
        });
    }

    static final class UpdateReceiver extends BroadcastReceiver {
        private final Activity activity;
        private final long downloadId;

        UpdateReceiver(Activity activity, long downloadId) {
            this.activity = activity;
            this.downloadId = downloadId;
        }

        public void onReceive(Context context, Intent intent) {
            long id = intent.getLongExtra(DownloadManager.EXTRA_DOWNLOAD_ID, -1L);
            if (id != downloadId) {
                return;
            }
            unregisterQuietly();
            if (activeReceiver == this) {
                activeReceiver = null;
            }
            if (!activity.isFinishing()) {
                onDownloadComplete(activity, downloadId);
            }
        }

        void unregisterQuietly() {
            try {
                activity.unregisterReceiver(this);
            } catch (Exception ignored) {
            }
        }
    }
}
