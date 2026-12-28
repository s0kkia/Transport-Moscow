.class public final Lru/freedgi/moscow/transit/UpdateManager;
.super Ljava/lang/Object;
.source "UpdateManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;
    }
.end annotation


# static fields
.field private static final APK_MIME:Ljava/lang/String; = "application/vnd.android.package-archive"

.field private static final APK_URL_PREFIX:Ljava/lang/String; = "https://github.com/s0kkia/Transport-Moscow/releases/download/"

.field public static final AUTHOR:Ljava/lang/String; = "\u041f\u0430\u0432\u043b\u043e\u0432 \u0420\u043e\u043c\u0430\u043d"

.field private static final CHECK_INTERVAL_MS:J = 0x1499700L

.field private static final CHECK_LOCK:Ljava/lang/Object;

.field private static final KEY_DOWNLOAD_ID:Ljava/lang/String; = "download_id"

.field private static final KEY_DOWNLOAD_SHA:Ljava/lang/String; = "download_sha"

.field private static final KEY_LAST_CHECK:Ljava/lang/String; = "last_check"

.field private static final KEY_PENDING_SHA:Ljava/lang/String; = "pending_sha"

.field private static final KEY_PENDING_URL:Ljava/lang/String; = "pending_url"

.field private static final KEY_PENDING_VERSION:Ljava/lang/String; = "pending_version"

.field private static final MAIN:Landroid/os/Handler;

.field private static final MANIFEST_URL:Ljava/lang/String; = "https://raw.githubusercontent.com/s0kkia/Transport-Moscow/main/version.json"

.field private static final PREFS:Ljava/lang/String; = "transit_update"

.field public static final VERSION_CODE:I = 0x2a

.field public static final VERSION_NAME:Ljava/lang/String; = "4.2"

.field private static activeReceiver:Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver; = null

.field private static checking:Z = false

.field private static permissionDialogShowing:Z = false


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 58
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lru/freedgi/moscow/transit/UpdateManager;->CHECK_LOCK:Ljava/lang/Object;

    .line 62
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lru/freedgi/moscow/transit/UpdateManager;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 38
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->fetchJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100()Ljava/lang/Object;
    .registers 1

    .line 38
    sget-object v0, Lru/freedgi/moscow/transit/UpdateManager;->CHECK_LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$1000(Landroid/app/Activity;)V
    .registers 1

    .line 38
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearPending(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$1100()Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;
    .registers 1

    .line 38
    sget-object v0, Lru/freedgi/moscow/transit/UpdateManager;->activeReceiver:Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;

    return-object v0
.end method

.method static synthetic access$1102(Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;)Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;
    .registers 1

    .line 38
    sput-object p0, Lru/freedgi/moscow/transit/UpdateManager;->activeReceiver:Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;

    return-object p0
.end method

.method static synthetic access$1200(Landroid/app/Activity;J)V
    .registers 3

    .line 38
    invoke-static {p0, p1, p2}, Lru/freedgi/moscow/transit/UpdateManager;->onDownloadComplete(Landroid/app/Activity;J)V

    return-void
.end method

.method static synthetic access$202(Z)Z
    .registers 1

    .line 38
    sput-boolean p0, Lru/freedgi/moscow/transit/UpdateManager;->checking:Z

    return p0
.end method

.method static synthetic access$300(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    .line 38
    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Landroid/content/Context;)I
    .registers 1

    .line 38
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->currentVersionCode(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method static synthetic access$500(Ljava/lang/String;)Z
    .registers 1

    .line 38
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->isAllowedUrl(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$600(Ljava/lang/String;)Z
    .registers 1

    .line 38
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->isValidSha(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$700(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 38
    invoke-static {p0, p1, p2, p3, p4}, Lru/freedgi/moscow/transit/UpdateManager;->showUpdateDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 38
    invoke-static {p0, p1, p2, p3}, Lru/freedgi/moscow/transit/UpdateManager;->startDownload(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$902(Z)Z
    .registers 1

    .line 38
    sput-boolean p0, Lru/freedgi/moscow/transit/UpdateManager;->permissionDialogShowing:Z

    return p0
.end method

.method public static attachMenu(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .registers 7

    .line 639
    const-string v0, "\u041e \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u0435 \u00b7 v4.2"

    invoke-static {p0, v0}, Lru/freedgi/moscow/transit/UpdateManager;->menuRow(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 640
    new-instance v1, Lru/freedgi/moscow/transit/UpdateManager$11;

    invoke-direct {v1, p0}, Lru/freedgi/moscow/transit/UpdateManager$11;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 645
    const-string v1, "\u041f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f"

    invoke-static {p0, v1}, Lru/freedgi/moscow/transit/UpdateManager;->menuRow(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 646
    new-instance v2, Lru/freedgi/moscow/transit/UpdateManager$12;

    invoke-direct {v2, p0}, Lru/freedgi/moscow/transit/UpdateManager$12;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 651
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->menuParams(Landroid/app/Activity;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 652
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->menuParams(Landroid/app/Activity;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 654
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 655
    const-string v1, "\u0420\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a: \u041f\u0430\u0432\u043b\u043e\u0432 \u0420\u043e\u043c\u0430\u043d \u00b7 v4.2"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 656
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const v1, -0x6617110b

    .line 657
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x40800000    # 4.0f

    .line 658
    invoke-static {p0, v1}, Lru/freedgi/moscow/transit/UpdateManager;->dp(Landroid/app/Activity;F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lru/freedgi/moscow/transit/UpdateManager;->dp(Landroid/app/Activity;F)I

    move-result v3

    invoke-static {p0, v1}, Lru/freedgi/moscow/transit/UpdateManager;->dp(Landroid/app/Activity;F)I

    move-result v4

    invoke-static {p0, v1}, Lru/freedgi/moscow/transit/UpdateManager;->dp(Landroid/app/Activity;F)I

    move-result p0

    invoke-virtual {v0, v2, v3, v4, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 659
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private static canRequestPackageInstalls(Landroid/app/Activity;)Z
    .registers 1

    .line 523
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result p0

    return p0
.end method

.method public static checkForUpdates(Landroid/app/Activity;Z)V
    .registers 7

    .line 110
    sget-object v0, Lru/freedgi/moscow/transit/UpdateManager;->CHECK_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 111
    :try_start_3
    sget-boolean v1, Lru/freedgi/moscow/transit/UpdateManager;->checking:Z

    if-eqz v1, :cond_10

    if-nez p1, :cond_e

    .line 113
    const-string p1, "\u041f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0439 \u0443\u0436\u0435 \u0438\u0434\u0451\u0442\u2026"

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toastUi(Landroid/app/Activity;Ljava/lang/String;)V

    .line 115
    :cond_e
    monitor-exit v0

    return-void

    :cond_10
    const/4 v1, 0x1

    .line 117
    sput-boolean v1, Lru/freedgi/moscow/transit/UpdateManager;->checking:Z

    .line 118
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_4f

    .line 119
    const-string v0, "transit_update"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 120
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "last_check"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    xor-int/lit8 v0, p1, 0x1

    .line 122
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lru/freedgi/moscow/transit/UpdateManager$4;

    invoke-direct {v3, p0, v0, p1}, Lru/freedgi/moscow/transit/UpdateManager$4;-><init>(Landroid/app/Activity;ZZ)V

    const-string p1, "metro-update-check"

    invoke-direct {v2, v3, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 186
    :try_start_3a
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_3a .. :try_end_3d} :catch_3e

    goto :goto_4b

    .line 188
    :catch_3e
    sget-object p1, Lru/freedgi/moscow/transit/UpdateManager;->CHECK_LOCK:Ljava/lang/Object;

    monitor-enter p1

    .line 189
    :try_start_41
    sput-boolean v1, Lru/freedgi/moscow/transit/UpdateManager;->checking:Z

    .line 190
    monitor-exit p1
    :try_end_44
    .catchall {:try_start_41 .. :try_end_44} :catchall_4c

    if-eqz v0, :cond_4b

    .line 192
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0443 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0439"

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toastUi(Landroid/app/Activity;Ljava/lang/String;)V

    :cond_4b
    :goto_4b
    return-void

    :catchall_4c
    move-exception p0

    .line 190
    :try_start_4d
    monitor-exit p1
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_4c

    throw p0

    :catchall_4f
    move-exception p0

    .line 118
    :try_start_50
    monitor-exit v0
    :try_end_51
    .catchall {:try_start_50 .. :try_end_51} :catchall_4f

    throw p0
.end method

.method public static checkOnStart(Landroid/app/Activity;)V
    .registers 9

    .line 86
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_15

    .line 87
    sget-object v0, Lru/freedgi/moscow/transit/UpdateManager;->MAIN:Landroid/os/Handler;

    new-instance v1, Lru/freedgi/moscow/transit/UpdateManager$2;

    invoke-direct {v1, p0}, Lru/freedgi/moscow/transit/UpdateManager$2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 94
    :cond_15
    const-string v0, "transit_update"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 95
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    .line 96
    const-string v5, "last_check"

    invoke-interface {v0, v5, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    sub-long v3, v1, v3

    const-wide/32 v6, 0x1499700

    cmp-long v3, v3, v6

    if-gez v3, :cond_32

    return-void

    .line 99
    :cond_32
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v5, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 100
    sget-object v0, Lru/freedgi/moscow/transit/UpdateManager;->MAIN:Landroid/os/Handler;

    new-instance v1, Lru/freedgi/moscow/transit/UpdateManager$3;

    invoke-direct {v1, p0}, Lru/freedgi/moscow/transit/UpdateManager$3;-><init>(Landroid/app/Activity;)V

    const-wide/16 v2, 0x4b0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static clearDownload(Landroid/app/Activity;)V
    .registers 3

    .line 544
    const-string v0, "transit_update"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "download_id"

    .line 545
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "download_sha"

    .line 546
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 547
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static clearPending(Landroid/app/Activity;)V
    .registers 3

    .line 536
    const-string v0, "transit_update"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "pending_url"

    .line 537
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "pending_version"

    .line 538
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "pending_sha"

    .line 539
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 540
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static currentVersionCode(Landroid/content/Context;)I
    .registers 3

    .line 231
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 232
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    return p0

    :catch_10
    const/16 p0, 0x2a

    return p0
.end method

.method private static downloadStatus(Landroid/app/DownloadManager;J)I
    .registers 8

    const/4 v0, -0x1

    const/4 v1, 0x0

    .line 409
    :try_start_2
    new-instance v2, Landroid/app/DownloadManager$Query;

    invoke-direct {v2}, Landroid/app/DownloadManager$Query;-><init>()V

    const/4 v3, 0x1

    new-array v3, v3, [J

    const/4 v4, 0x0

    aput-wide p1, v3, v4

    invoke-virtual {v2, v3}, Landroid/app/DownloadManager$Query;->setFilterById([J)Landroid/app/DownloadManager$Query;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/DownloadManager;->query(Landroid/app/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object v1

    if-eqz v1, :cond_30

    .line 410
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p0

    if-nez p0, :cond_1e

    goto :goto_30

    .line 413
    :cond_1e
    const-string p0, "status"

    invoke-interface {v1, p0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_2a

    .line 414
    invoke-interface {v1, p0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2a} :catch_3d
    .catchall {:try_start_2 .. :try_end_2a} :catchall_36

    :cond_2a
    if-eqz v1, :cond_2f

    .line 419
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_2f
    return v0

    :cond_30
    :goto_30
    if-eqz v1, :cond_35

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_35
    return v0

    :catchall_36
    move-exception p0

    if-eqz v1, :cond_3c

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 421
    :cond_3c
    throw p0

    :catch_3d
    if-eqz v1, :cond_42

    .line 419
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_42
    return v0
.end method

.method private static dp(Landroid/app/Activity;F)I
    .registers 2

    .line 685
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private static fetchJson(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 198
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    const/16 v0, 0x3a98

    .line 199
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 200
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 201
    const-string v0, "User-Agent"

    const-string v1, "Transport-Moscow-Android"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    const-string v0, "Cache-Control"

    const-string v1, "no-cache"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_74

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_74

    .line 208
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 209
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 211
    :try_start_36
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    const-string v4, "UTF-8"

    invoke-direct {v3, v0, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 213
    :goto_42
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_5c

    .line 214
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 215
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    const/high16 v4, 0x10000

    if-gt v3, v4, :cond_54

    goto :goto_42

    .line 216
    :cond_54
    new-instance v1, Ljava/io/IOException;

    const-string v2, "\u041e\u0442\u0432\u0435\u0442 \u0441\u0435\u0440\u0432\u0435\u0440\u0430 \u0441\u043b\u0438\u0448\u043a\u043e\u043c \u0431\u043e\u043b\u044c\u0448\u043e\u0439"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_5c
    .catchall {:try_start_36 .. :try_end_5c} :catchall_6c

    .line 221
    :cond_5c
    :try_start_5c
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_5f} :catch_5f

    .line 224
    :catch_5f
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 226
    new-instance p0, Lorg/json/JSONObject;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object p0

    :catchall_6c
    move-exception v1

    .line 221
    :try_start_6d
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_70
    .catch Ljava/lang/Exception; {:try_start_6d .. :try_end_70} :catch_70

    .line 224
    :catch_70
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 225
    throw v1

    .line 205
    :cond_74
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 206
    new-instance p0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "HTTP "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static finishDownload(Landroid/app/Activity;J)V
    .registers 8

    .line 449
    const-string v0, "transit_update"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 450
    const-string v2, "download_sha"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 451
    const-string v2, "download"

    .line 452
    invoke-virtual {p0, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/DownloadManager;

    if-nez v2, :cond_1d

    .line 454
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearDownload(Landroid/app/Activity;)V

    return-void

    .line 457
    :cond_1d
    invoke-virtual {v2, p1, p2}, Landroid/app/DownloadManager;->getUriForDownloadedFile(J)Landroid/net/Uri;

    move-result-object v3

    if-eqz v3, :cond_6c

    .line 458
    invoke-static {v0}, Lru/freedgi/moscow/transit/UpdateManager;->isValidSha(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2a

    goto :goto_6c

    .line 463
    :cond_2a
    invoke-static {p0, v3}, Lru/freedgi/moscow/transit/UpdateManager;->sha256(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_5b

    .line 464
    invoke-virtual {v4, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_37

    goto :goto_5b

    .line 473
    :cond_37
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearDownload(Landroid/app/Activity;)V

    .line 474
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.VIEW"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 475
    const-string p2, "application/vnd.android.package-archive"

    invoke-virtual {p1, v3, p2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const p2, 0x10000001

    .line 476
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 479
    :try_start_4c
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 480
    const-string p1, "\u041e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435 \u043f\u0440\u043e\u0432\u0435\u0440\u0435\u043d\u043e. \u041f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438\u0442\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0443."

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_54
    .catch Ljava/lang/Exception; {:try_start_4c .. :try_end_54} :catch_55

    goto :goto_5a

    .line 482
    :catch_55
    const-string p1, "\u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0441\u043a\u0430\u0447\u0430\u043d\u043d\u044b\u0439 \u0444\u0430\u0439\u043b \u0432\u0440\u0443\u0447\u043d\u0443\u044e \u0432 \u043f\u0430\u043f\u043a\u0435 \u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0438."

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :goto_5a
    return-void

    :cond_5b
    :goto_5b
    const/4 v0, 0x1

    .line 466
    :try_start_5c
    new-array v0, v0, [J

    aput-wide p1, v0, v1

    invoke-virtual {v2, v0}, Landroid/app/DownloadManager;->remove([J)I
    :try_end_63
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_63} :catch_63

    .line 469
    :catch_63
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearDownload(Landroid/app/Activity;)V

    .line 470
    const-string p1, "\u0424\u0430\u0439\u043b \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437."

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 459
    :cond_6c
    :goto_6c
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearDownload(Landroid/app/Activity;)V

    .line 460
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u043e\u043b\u0443\u0447\u0438\u0442\u044c \u0444\u0430\u0439\u043b \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437."

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private static isAllowedUrl(Ljava/lang/String;)Z
    .registers 2

    if-eqz p0, :cond_14

    .line 239
    const-string v0, "https://github.com/s0kkia/Transport-Moscow/releases/download/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string v0, ".apk"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_14

    const/4 p0, 0x1

    goto :goto_15

    :cond_14
    const/4 p0, 0x0

    :goto_15
    return p0
.end method

.method private static isValidSha(Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :cond_35

    .line 243
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x40

    if-eq v1, v2, :cond_c

    goto :goto_35

    :cond_c
    move v1, v0

    .line 246
    :goto_d
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_33

    .line 247
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x30

    if-lt v2, v3, :cond_1f

    const/16 v3, 0x39

    if-le v2, v3, :cond_2f

    :cond_1f
    const/16 v3, 0x61

    if-lt v2, v3, :cond_27

    const/16 v3, 0x66

    if-le v2, v3, :cond_2f

    :cond_27
    const/16 v3, 0x41

    if-lt v2, v3, :cond_32

    const/16 v3, 0x46

    if-gt v2, v3, :cond_32

    :cond_2f
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_32
    return v0

    :cond_33
    const/4 p0, 0x1

    return p0

    :cond_35
    :goto_35
    return v0
.end method

.method private static menuParams(Landroid/app/Activity;)Landroid/widget/LinearLayout$LayoutParams;
    .registers 4

    .line 677
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x40c00000    # 6.0f

    .line 680
    invoke-static {p0, v1}, Lru/freedgi/moscow/transit/UpdateManager;->dp(Landroid/app/Activity;F)I

    move-result p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, p0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    return-object v0
.end method

.method private static menuRow(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 6

    .line 663
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 664
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41700000    # 15.0f

    .line 665
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const p1, -0x17110b

    .line 666
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 667
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p1, 0x41600000    # 14.0f

    .line 668
    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->dp(Landroid/app/Activity;F)I

    move-result v1

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->dp(Landroid/app/Activity;F)I

    move-result v2

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->dp(Landroid/app/Activity;F)I

    move-result v3

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->dp(Landroid/app/Activity;F)I

    move-result p1

    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 669
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v1, 0x33ffffff

    .line 670
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x41800000    # 16.0f

    .line 671
    invoke-static {p0, v1}, Lru/freedgi/moscow/transit/UpdateManager;->dp(Landroid/app/Activity;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 672
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private static onDownloadComplete(Landroid/app/Activity;J)V
    .registers 7

    .line 425
    const-string v0, "transit_update"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 426
    const-string v1, "download_id"

    const-wide/16 v2, -0x1

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-eqz v0, :cond_14

    return-void

    .line 429
    :cond_14
    const-string v0, "download"

    .line 430
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/DownloadManager;

    if-nez v0, :cond_22

    .line 432
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearDownload(Landroid/app/Activity;)V

    return-void

    .line 435
    :cond_22
    invoke-static {v0, p1, p2}, Lru/freedgi/moscow/transit/UpdateManager;->downloadStatus(Landroid/app/DownloadManager;J)I

    move-result v0

    const/16 v1, 0x8

    if-ne v0, v1, :cond_2e

    .line 437
    invoke-static {p0, p1, p2}, Lru/freedgi/moscow/transit/UpdateManager;->finishDownload(Landroid/app/Activity;J)V

    return-void

    .line 440
    :cond_2e
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearDownload(Landroid/app/Activity;)V

    const/16 p1, 0x10

    if-ne v0, p1, :cond_3b

    .line 442
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437."

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_40

    .line 444
    :cond_3b
    const-string p1, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u043f\u0440\u0435\u0440\u0432\u0430\u043d\u0430. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437."

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :goto_40
    return-void
.end method

.method public static onResume(Landroid/app/Activity;)V
    .registers 3

    .line 68
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_15

    .line 69
    sget-object v0, Lru/freedgi/moscow/transit/UpdateManager;->MAIN:Landroid/os/Handler;

    new-instance v1, Lru/freedgi/moscow/transit/UpdateManager$1;

    invoke-direct {v1, p0}, Lru/freedgi/moscow/transit/UpdateManager$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 76
    :cond_15
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_1c

    return-void

    .line 79
    :cond_1c
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->resumePending(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_2d

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lru/freedgi/moscow/transit/UpdateManager;->resumeStoredDownload(Landroid/app/Activity;Z)Z

    move-result v0

    if-eqz v0, :cond_2a

    goto :goto_2d

    .line 82
    :cond_2a
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->checkOnStart(Landroid/app/Activity;)V

    :cond_2d
    :goto_2d
    return-void
.end method

.method private static registerDownloadReceiver(Landroid/app/Activity;J)V
    .registers 5

    .line 593
    invoke-static {}, Lru/freedgi/moscow/transit/UpdateManager;->unregisterActiveReceiver()V

    .line 594
    new-instance v0, Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;

    invoke-direct {v0, p0, p1, p2}, Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;-><init>(Landroid/app/Activity;J)V

    .line 595
    new-instance p1, Landroid/content/IntentFilter;

    const-string p2, "android.intent.action.DOWNLOAD_COMPLETE"

    invoke-direct {p1, p2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 597
    :try_start_f
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt p2, v1, :cond_1a

    const/4 p2, 0x2

    .line 598
    invoke-virtual {p0, v0, p1, p2}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_1d

    .line 600
    :cond_1a
    invoke-virtual {p0, v0, p1}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 602
    :goto_1d
    sput-object v0, Lru/freedgi/moscow/transit/UpdateManager;->activeReceiver:Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_1f} :catch_20

    goto :goto_28

    :catch_20
    const/4 p1, 0x0

    .line 604
    sput-object p1, Lru/freedgi/moscow/transit/UpdateManager;->activeReceiver:Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;

    .line 605
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u0441\u043b\u0435\u0434\u0438\u0442\u044c \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0443. \u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u044f."

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :goto_28
    return-void
.end method

.method private static resumePending(Landroid/app/Activity;)Z
    .registers 7

    .line 358
    const-string v0, "transit_update"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 359
    const-string v2, "pending_url"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 360
    const-string v4, "pending_version"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 361
    const-string v5, "pending_sha"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 362
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2e

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2e

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2e

    return v1

    .line 365
    :cond_2e
    invoke-static {v2}, Lru/freedgi/moscow/transit/UpdateManager;->isAllowedUrl(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_46

    invoke-static {v0}, Lru/freedgi/moscow/transit/UpdateManager;->isValidSha(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3b

    goto :goto_46

    .line 369
    :cond_3b
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->canRequestPackageInstalls(Landroid/app/Activity;)Z

    move-result v1

    if-eqz v1, :cond_44

    .line 370
    invoke-static {p0, v2, v4, v0}, Lru/freedgi/moscow/transit/UpdateManager;->startDownload(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_44
    const/4 p0, 0x1

    return p0

    .line 366
    :cond_46
    :goto_46
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearPending(Landroid/app/Activity;)V

    return v1
.end method

.method private static resumeStoredDownload(Landroid/app/Activity;Z)Z
    .registers 8

    .line 376
    const-string v0, "transit_update"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 377
    const-string v2, "download_id"

    const-wide/16 v3, -0x1

    invoke-interface {v0, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_16

    return v1

    .line 381
    :cond_16
    const-string v0, "download"

    .line 382
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/DownloadManager;

    if-nez v0, :cond_21

    return v1

    .line 386
    :cond_21
    invoke-static {v0, v2, v3}, Lru/freedgi/moscow/transit/UpdateManager;->downloadStatus(Landroid/app/DownloadManager;J)I

    move-result v0

    const/4 v4, -0x1

    if-ne v0, v4, :cond_2c

    .line 388
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearDownload(Landroid/app/Activity;)V

    return v1

    :cond_2c
    const/16 v1, 0x8

    const/4 v4, 0x1

    if-ne v0, v1, :cond_35

    .line 392
    invoke-static {p0, v2, v3}, Lru/freedgi/moscow/transit/UpdateManager;->finishDownload(Landroid/app/Activity;J)V

    return v4

    :cond_35
    const/16 v1, 0x10

    if-ne v0, v1, :cond_44

    .line 396
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearDownload(Landroid/app/Activity;)V

    if-eqz p1, :cond_43

    .line 398
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437."

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :cond_43
    return v4

    .line 402
    :cond_44
    invoke-static {p0, v2, v3}, Lru/freedgi/moscow/transit/UpdateManager;->registerDownloadReceiver(Landroid/app/Activity;J)V

    return v4
.end method

.method private static savePending(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 528
    const-string v0, "transit_update"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "pending_url"

    .line 529
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "pending_version"

    .line 530
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 531
    invoke-virtual {p3, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "pending_sha"

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 532
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static sha256(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .registers 7

    const/4 v0, 0x0

    .line 489
    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_9} :catch_61
    .catchall {:try_start_1 .. :try_end_9} :catchall_5a

    if-nez p0, :cond_11

    if-eqz p0, :cond_10

    .line 514
    :try_start_d
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_10} :catch_10

    :catch_10
    :cond_10
    return-object v0

    .line 493
    :cond_11
    :try_start_11
    const-string p1, "SHA-256"

    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object p1

    const/16 v1, 0x2000

    .line 494
    new-array v1, v1, [B

    .line 496
    :goto_1b
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-eq v2, v3, :cond_27

    .line 497
    invoke-virtual {p1, v1, v4, v2}, Ljava/security/MessageDigest;->update([BII)V

    goto :goto_1b

    .line 499
    :cond_27
    invoke-virtual {p1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    .line 500
    new-instance v1, Ljava/lang/StringBuilder;

    array-length v2, p1

    mul-int/lit8 v2, v2, 0x2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 501
    :goto_33
    array-length v2, p1

    if-ge v4, v2, :cond_4d

    .line 502
    aget-byte v2, p1, v4

    and-int/lit16 v2, v2, 0xff

    const/16 v3, 0x10

    if-ge v2, v3, :cond_43

    const/16 v3, 0x30

    .line 504
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 506
    :cond_43
    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_33

    .line 508
    :cond_4d
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_51} :catch_62
    .catchall {:try_start_11 .. :try_end_51} :catchall_57

    if-eqz p0, :cond_56

    .line 514
    :try_start_53
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_53 .. :try_end_56} :catch_56

    :catch_56
    :cond_56
    return-object p1

    :catchall_57
    move-exception p1

    move-object v0, p0

    goto :goto_5b

    :catchall_5a
    move-exception p1

    :goto_5b
    if-eqz v0, :cond_60

    :try_start_5d
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_60
    .catch Ljava/lang/Exception; {:try_start_5d .. :try_end_60} :catch_60

    .line 518
    :catch_60
    :cond_60
    throw p1

    :catch_61
    move-object p0, v0

    :catch_62
    if-eqz p0, :cond_67

    .line 514
    :try_start_64
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_67
    .catch Ljava/lang/Exception; {:try_start_64 .. :try_end_67} :catch_67

    :catch_67
    :cond_67
    return-object v0
.end method

.method public static showAbout(Landroid/app/Activity;)V
    .registers 3

    .line 625
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u041e \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u0435"

    .line 626
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 627
    const-string v1, "\u041c\u043e\u0441\u043a\u0432\u0430 \u0422\u0440\u0430\u043d\u0441\u043f\u043e\u0440\u0442\n\u0412\u0435\u0440\u0441\u0438\u044f 4.2\n\n\u0410\u0432\u0442\u043e\u0440 \u0438 \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a: \u041f\u0430\u0432\u043b\u043e\u0432 \u0420\u043e\u043c\u0430\u043d\n\n\u0418\u043d\u0442\u0435\u0440\u0430\u043a\u0442\u0438\u0432\u043d\u0430\u044f \u0441\u0445\u0435\u043c\u0430 \u043c\u043e\u0441\u043a\u043e\u0432\u0441\u043a\u043e\u0433\u043e \u043c\u0435\u0442\u0440\u043e: \u043b\u0438\u043d\u0438\u0438 \u0438 \u0441\u0442\u0430\u043d\u0446\u0438\u0438, \u0431\u043b\u0438\u0436\u0430\u0439\u0448\u0438\u0435 \u043f\u043e\u0435\u0437\u0434\u0430, \u043f\u043e\u0438\u0441\u043a \u0441\u0442\u0430\u043d\u0446\u0438\u0439, \u043f\u043e\u0441\u0442\u0440\u043e\u0435\u043d\u0438\u0435 \u043c\u0430\u0440\u0448\u0440\u0443\u0442\u043e\u0432 \u0441 \u043f\u0435\u0440\u0435\u0441\u0430\u0434\u043a\u0430\u043c\u0438 \u0438 \u043f\u0440\u0438\u0432\u044f\u0437\u043a\u0430 \u043a \u0433\u0435\u043e\u043f\u043e\u0434\u043b\u043e\u0436\u043a\u0435.\n\n\u041e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u043f\u0440\u0438\u0445\u043e\u0434\u044f\u0442 \u043f\u043e \u0432\u043e\u0437\u0434\u0443\u0445\u0443 \u0441 GitHub:\ngithub.com/s0kkia/Transport-Moscow"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/freedgi/moscow/transit/UpdateManager$10;

    invoke-direct {v1, p0}, Lru/freedgi/moscow/transit/UpdateManager$10;-><init>(Landroid/app/Activity;)V

    .line 628
    const-string p0, "\u041f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string v0, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    const/4 v1, 0x0

    .line 634
    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 635
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static showPermissionDialog(Landroid/app/Activity;)V
    .registers 4

    .line 551
    sget-boolean v0, Lru/freedgi/moscow/transit/UpdateManager;->permissionDialogShowing:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 554
    sput-boolean v0, Lru/freedgi/moscow/transit/UpdateManager;->permissionDialogShowing:Z

    .line 555
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u0420\u0430\u0437\u0440\u0435\u0448\u0438\u0442\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0443 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f"

    .line 556
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Android \u0434\u043e\u043b\u0436\u0435\u043d \u0440\u0430\u0437\u0440\u0435\u0448\u0438\u0442\u044c \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0443 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0439 \u0438\u0437 \u044d\u0442\u043e\u0433\u043e \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f. \u0412\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u0435 \u0438 \u0432\u0435\u0440\u043d\u0438\u0442\u0435\u0441\u044c \u2014 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043d\u0430\u0447\u043d\u0451\u0442\u0441\u044f \u0430\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u0438."

    .line 557
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/freedgi/moscow/transit/UpdateManager$9;

    invoke-direct {v1, p0}, Lru/freedgi/moscow/transit/UpdateManager$9;-><init>(Landroid/app/Activity;)V

    .line 560
    const-string v2, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/freedgi/moscow/transit/UpdateManager$8;

    invoke-direct {v1, p0}, Lru/freedgi/moscow/transit/UpdateManager$8;-><init>(Landroid/app/Activity;)V

    .line 577
    const-string v2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/freedgi/moscow/transit/UpdateManager$7;

    invoke-direct {v1, p0}, Lru/freedgi/moscow/transit/UpdateManager$7;-><init>(Landroid/app/Activity;)V

    .line 583
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 589
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static showUpdateDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 260
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0414\u043e\u0441\u0442\u0443\u043f\u043d\u0430 \u043d\u043e\u0432\u0430\u044f \u0432\u0435\u0440\u0441\u0438\u044f "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 261
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_21

    .line 262
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_21

    .line 263
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "\n\n"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 265
    :cond_21
    const-string p2, "\u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u0441\u0435\u0439\u0447\u0430\u0441\u00bb \u2014 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u0441\u043a\u0430\u0447\u0430\u0435\u0442 \u043d\u043e\u0432\u0443\u044e \u0432\u0435\u0440\u0441\u0438\u044e, \u043f\u0440\u043e\u0432\u0435\u0440\u0438\u0442 SHA-256 \u0438 \u043e\u0442\u043a\u0440\u043e\u0435\u0442 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0449\u0438\u043a. \u041e\u0441\u0442\u0430\u043d\u0435\u0442\u0441\u044f \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438\u0442\u044c \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0443."

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 267
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u041e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f"

    .line 268
    invoke-virtual {p2, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 269
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lru/freedgi/moscow/transit/UpdateManager$5;

    invoke-direct {v0, p0, p3, p1, p4}, Lru/freedgi/moscow/transit/UpdateManager$5;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 270
    const-string p0, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u0441\u0435\u0439\u0447\u0430\u0441"

    invoke-virtual {p2, p0, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const-string p1, "\u041f\u043e\u0437\u0436\u0435"

    const/4 p2, 0x0

    .line 275
    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 276
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static startDownload(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 15

    .line 281
    const-string v0, "download_id"

    .line 0
    const-string v1, "\u041c\u043e\u0441\u043a\u0432\u0430 \u0422\u0440\u0430\u043d\u0441\u043f\u043e\u0440\u0442 "

    const-string v2, "Transport-Moscow-"

    .line 281
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    if-eq v3, v4, :cond_1b

    .line 282
    sget-object v0, Lru/freedgi/moscow/transit/UpdateManager;->MAIN:Landroid/os/Handler;

    new-instance v1, Lru/freedgi/moscow/transit/UpdateManager$6;

    invoke-direct {v1, p0, p1, p2, p3}, Lru/freedgi/moscow/transit/UpdateManager$6;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 289
    :cond_1b
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v3

    if-eqz v3, :cond_22

    return-void

    .line 292
    :cond_22
    invoke-static {p1}, Lru/freedgi/moscow/transit/UpdateManager;->isAllowedUrl(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_130

    invoke-static {p3}, Lru/freedgi/moscow/transit/UpdateManager;->isValidSha(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_30

    goto/16 :goto_130

    .line 297
    :cond_30
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->canRequestPackageInstalls(Landroid/app/Activity;)Z

    move-result v3

    if-nez v3, :cond_3d

    .line 298
    invoke-static {p0, p1, p2, p3}, Lru/freedgi/moscow/transit/UpdateManager;->savePending(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->showPermissionDialog(Landroid/app/Activity;)V

    return-void

    .line 303
    :cond_3d
    :try_start_3d
    const-string v3, "download"

    .line 304
    invoke-virtual {p0, v3}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/DownloadManager;

    if-nez v3, :cond_4d

    .line 306
    const-string p1, "\u0421\u043b\u0443\u0436\u0431\u0430 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0430"

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 309
    :cond_4d
    const-string v4, "transit_update"

    const/4 v5, 0x0

    invoke-virtual {p0, v4, v5}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-wide/16 v6, -0x1

    .line 310
    invoke-interface {v4, v0, v6, v7}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v8, v6, v8

    const/4 v9, 0x1

    if-lez v8, :cond_80

    .line 312
    invoke-static {v3, v6, v7}, Lru/freedgi/moscow/transit/UpdateManager;->downloadStatus(Landroid/app/DownloadManager;J)I

    move-result v8

    const/4 v10, 0x2

    if-eq v8, v10, :cond_77

    if-ne v8, v9, :cond_6b

    goto :goto_77

    :cond_6b
    const/16 v10, 0x8

    if-ne v8, v10, :cond_73

    .line 320
    invoke-static {p0, v6, v7}, Lru/freedgi/moscow/transit/UpdateManager;->finishDownload(Landroid/app/Activity;J)V

    return-void

    .line 323
    :cond_73
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearDownload(Landroid/app/Activity;)V

    goto :goto_80

    .line 315
    :cond_77
    :goto_77
    invoke-static {p0, v6, v7}, Lru/freedgi/moscow/transit/UpdateManager;->registerDownloadReceiver(Landroid/app/Activity;J)V

    .line 316
    const-string p1, "\u041e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435 \u0443\u0436\u0435 \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u0435\u0442\u0441\u044f\u2026"

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_80
    :goto_80
    if-eqz p2, :cond_92

    .line 325
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_89

    goto :goto_92

    .line 326
    :cond_89
    const-string v6, "[^A-Za-z0-9._-]"

    const-string v7, "_"

    invoke-virtual {p2, v6, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_94

    :cond_92
    :goto_92
    const-string v6, "update"

    .line 327
    :goto_94
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, ".apk"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 328
    new-instance v6, Landroid/app/DownloadManager$Request;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v6, p1}, Landroid/app/DownloadManager$Request;-><init>(Landroid/net/Uri;)V

    .line 329
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1}, Landroid/app/DownloadManager$Request;->setTitle(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;

    .line 330
    const-string p1, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f\u2026"

    invoke-virtual {v6, p1}, Landroid/app/DownloadManager$Request;->setDescription(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;

    .line 331
    const-string p1, "application/vnd.android.package-archive"

    invoke-virtual {v6, p1}, Landroid/app/DownloadManager$Request;->setMimeType(Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    .line 332
    invoke-virtual {v6, v9}, Landroid/app/DownloadManager$Request;->setNotificationVisibility(I)Landroid/app/DownloadManager$Request;

    .line 334
    invoke-virtual {v6, v9}, Landroid/app/DownloadManager$Request;->setAllowedOverMetered(Z)Landroid/app/DownloadManager$Request;

    .line 335
    invoke-virtual {v6, v5}, Landroid/app/DownloadManager$Request;->setAllowedOverRoaming(Z)Landroid/app/DownloadManager$Request;

    .line 336
    sget-object p1, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v6, p0, p1, v2}, Landroid/app/DownloadManager$Request;->setDestinationInExternalFilesDir(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    .line 338
    sget-object p1, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {p0, p1}, Landroid/app/Activity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_ee

    .line 340
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 341
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_ee

    .line 342
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    .line 345
    :cond_ee
    invoke-virtual {v3, v6}, Landroid/app/DownloadManager;->enqueue(Landroid/app/DownloadManager$Request;)J

    move-result-wide p1

    .line 346
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "download_sha"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 347
    invoke-virtual {p3, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    invoke-interface {v0, v1, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 348
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearPending(Landroid/app/Activity;)V

    .line 349
    invoke-static {p0, p1, p2}, Lru/freedgi/moscow/transit/UpdateManager;->registerDownloadReceiver(Landroid/app/Activity;J)V

    .line 350
    const-string p1, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u043d\u0430\u0447\u0430\u043b\u0430\u0441\u044c\u2026"

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_114
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_114} :catch_115

    goto :goto_12f

    :catch_115
    move-exception p1

    .line 352
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearPending(Landroid/app/Activity;)V

    .line 353
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043d\u0430\u0447\u0430\u0442\u044c \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0443: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    :goto_12f
    return-void

    .line 293
    :cond_130
    :goto_130
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearPending(Landroid/app/Activity;)V

    .line 294
    const-string p1, "\u041d\u0435\u043a\u043e\u0440\u0440\u0435\u043a\u0442\u043d\u044b\u0435 \u0434\u0430\u043d\u043d\u044b\u0435 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f"

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private static toast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    .line 689
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static toastUi(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 3

    .line 693
    new-instance v0, Lru/freedgi/moscow/transit/UpdateManager$13;

    invoke-direct {v0, p0, p1}, Lru/freedgi/moscow/transit/UpdateManager$13;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static unregisterActiveReceiver()V
    .registers 2

    .line 610
    sget-object v0, Lru/freedgi/moscow/transit/UpdateManager;->activeReceiver:Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;

    const/4 v1, 0x0

    .line 611
    sput-object v1, Lru/freedgi/moscow/transit/UpdateManager;->activeReceiver:Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;

    if-eqz v0, :cond_a

    .line 613
    invoke-virtual {v0}, Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;->unregisterQuietly()V

    :cond_a
    return-void
.end method
