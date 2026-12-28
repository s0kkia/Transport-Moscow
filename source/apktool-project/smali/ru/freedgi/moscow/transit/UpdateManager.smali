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

.field static final INSTALL_STATUS_ACTION:Ljava/lang/String; = "ru.freedgi.moscow.transit.action.INSTALL_STATUS"

.field private static final KEY_DOWNLOAD_ID:Ljava/lang/String; = "download_id"

.field private static final KEY_DOWNLOAD_SHA:Ljava/lang/String; = "download_sha"

.field private static final KEY_LAST_CHECK:Ljava/lang/String; = "last_check"

.field private static final KEY_PENDING_SHA:Ljava/lang/String; = "pending_sha"

.field private static final KEY_PENDING_URL:Ljava/lang/String; = "pending_url"

.field private static final KEY_PENDING_VERSION:Ljava/lang/String; = "pending_version"

.field private static final MAIN:Landroid/os/Handler;

.field private static final MANIFEST_URL:Ljava/lang/String; = "https://raw.githubusercontent.com/s0kkia/Transport-Moscow/main/version.json"

.field private static final PREFS:Ljava/lang/String; = "transit_update"

.field public static final VERSION_CODE:I = 0x2e

.field public static final VERSION_NAME:Ljava/lang/String; = "4.5"

.field private static activeReceiver:Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;

.field private static checking:Z

.field private static volatile installInProgress:Z

.field private static permissionDialogShowing:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 64
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lru/freedgi/moscow/transit/UpdateManager;->CHECK_LOCK:Ljava/lang/Object;

    .line 65
    const/4 v0, 0x0

    sput-boolean v0, Lru/freedgi/moscow/transit/UpdateManager;->checking:Z

    .line 66
    sput-boolean v0, Lru/freedgi/moscow/transit/UpdateManager;->permissionDialogShowing:Z

    .line 67
    const/4 v1, 0x0

    sput-object v1, Lru/freedgi/moscow/transit/UpdateManager;->activeReceiver:Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;

    .line 68
    sput-boolean v0, Lru/freedgi/moscow/transit/UpdateManager;->installInProgress:Z

    .line 69
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lru/freedgi/moscow/transit/UpdateManager;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    return-void
.end method

.method private static abandonQuietly(Landroid/content/pm/PackageInstaller$Session;)V
    .registers 1

    .line 623
    :try_start_0
    invoke-virtual {p0}, Landroid/content/pm/PackageInstaller$Session;->abandon()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3} :catch_4

    .line 625
    goto :goto_5

    .line 624
    :catch_4
    move-exception p0

    .line 626
    :goto_5
    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 42
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->fetchJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100()Ljava/lang/Object;
    .registers 1

    .line 42
    sget-object v0, Lru/freedgi/moscow/transit/UpdateManager;->CHECK_LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$1002(Z)Z
    .registers 1

    .line 42
    sput-boolean p0, Lru/freedgi/moscow/transit/UpdateManager;->installInProgress:Z

    return p0
.end method

.method static synthetic access$1100(Landroid/app/Activity;)V
    .registers 1

    .line 42
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearDownload(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$1200(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 2

    .line 42
    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toastUi(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1302(Z)Z
    .registers 1

    .line 42
    sput-boolean p0, Lru/freedgi/moscow/transit/UpdateManager;->permissionDialogShowing:Z

    return p0
.end method

.method static synthetic access$1400(Landroid/app/Activity;)V
    .registers 1

    .line 42
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearPending(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$1500()Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;
    .registers 1

    .line 42
    sget-object v0, Lru/freedgi/moscow/transit/UpdateManager;->activeReceiver:Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;

    return-object v0
.end method

.method static synthetic access$1502(Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;)Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;
    .registers 1

    .line 42
    sput-object p0, Lru/freedgi/moscow/transit/UpdateManager;->activeReceiver:Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;

    return-object p0
.end method

.method static synthetic access$1600(Landroid/app/Activity;J)V
    .registers 3

    .line 42
    invoke-static {p0, p1, p2}, Lru/freedgi/moscow/transit/UpdateManager;->onDownloadComplete(Landroid/app/Activity;J)V

    return-void
.end method

.method static synthetic access$202(Z)Z
    .registers 1

    .line 42
    sput-boolean p0, Lru/freedgi/moscow/transit/UpdateManager;->checking:Z

    return p0
.end method

.method static synthetic access$300(Landroid/content/Context;Ljava/lang/String;)V
    .registers 2

    .line 42
    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Landroid/content/Context;)I
    .registers 1

    .line 42
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->currentVersionCode(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method static synthetic access$500(Ljava/lang/String;)Z
    .registers 1

    .line 42
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->isAllowedUrl(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$600(Ljava/lang/String;)Z
    .registers 1

    .line 42
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->isValidSha(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$700(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 42
    invoke-static {p0, p1, p2, p3, p4}, Lru/freedgi/moscow/transit/UpdateManager;->showUpdateDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 42
    invoke-static {p0, p1, p2, p3}, Lru/freedgi/moscow/transit/UpdateManager;->startDownload(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;J)Ljava/lang/String;
    .registers 5

    .line 42
    invoke-static {p0, p1, p2, p3, p4}, Lru/freedgi/moscow/transit/UpdateManager;->startInstallSession(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static attachMenu(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .registers 7

    .line 791
    const-string v0, "\u041e \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u0435 \u00b7 v4.5"

    invoke-static {p0, v0}, Lru/freedgi/moscow/transit/UpdateManager;->menuRow(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 792
    new-instance v1, Lru/freedgi/moscow/transit/UpdateManager$12;

    invoke-direct {v1, p0}, Lru/freedgi/moscow/transit/UpdateManager$12;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 797
    const-string v1, "\u041f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f"

    invoke-static {p0, v1}, Lru/freedgi/moscow/transit/UpdateManager;->menuRow(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 798
    new-instance v2, Lru/freedgi/moscow/transit/UpdateManager$13;

    invoke-direct {v2, p0}, Lru/freedgi/moscow/transit/UpdateManager$13;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 803
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->menuParams(Landroid/app/Activity;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 804
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->menuParams(Landroid/app/Activity;)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 806
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 807
    const-string v1, "\u0420\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a: \u041f\u0430\u0432\u043b\u043e\u0432 \u0420\u043e\u043c\u0430\u043d \u00b7 v4.5"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 808
    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 809
    const v1, -0x6617110b

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 810
    const/high16 v1, 0x40800000    # 4.0f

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

    .line 811
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 812
    return-void
.end method

.method private static canRequestPackageInstalls(Landroid/app/Activity;)Z
    .registers 1

    .line 674
    nop

    .line 675
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result p0

    if-eqz p0, :cond_d

    const/4 p0, 0x1

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    .line 674
    :goto_e
    return p0
.end method

.method public static checkForUpdates(Landroid/app/Activity;Z)V
    .registers 7

    .line 117
    sget-object v0, Lru/freedgi/moscow/transit/UpdateManager;->CHECK_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 118
    :try_start_3
    sget-boolean v1, Lru/freedgi/moscow/transit/UpdateManager;->checking:Z

    if-eqz v1, :cond_10

    .line 119
    if-nez p1, :cond_e

    .line 120
    const-string p1, "\u041f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0439 \u0443\u0436\u0435 \u0438\u0434\u0451\u0442\u2026"

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toastUi(Landroid/app/Activity;Ljava/lang/String;)V

    .line 122
    :cond_e
    monitor-exit v0

    return-void

    .line 124
    :cond_10
    const/4 v1, 0x1

    sput-boolean v1, Lru/freedgi/moscow/transit/UpdateManager;->checking:Z

    .line 125
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_51

    .line 126
    const-string v0, "transit_update"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 127
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "last_check"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-interface {v0, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 128
    nop

    .line 129
    xor-int/lit8 v0, p1, 0x1

    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lru/freedgi/moscow/transit/UpdateManager$4;

    invoke-direct {v3, p0, v0, p1}, Lru/freedgi/moscow/transit/UpdateManager$4;-><init>(Landroid/app/Activity;ZZ)V

    const-string p1, "metro-update-check"

    invoke-direct {v2, v3, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 193
    :try_start_3b
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_3e} :catch_3f

    .line 201
    goto :goto_4d

    .line 194
    :catch_3f
    move-exception p1

    .line 195
    sget-object p1, Lru/freedgi/moscow/transit/UpdateManager;->CHECK_LOCK:Ljava/lang/Object;

    monitor-enter p1

    .line 196
    :try_start_43
    sput-boolean v1, Lru/freedgi/moscow/transit/UpdateManager;->checking:Z

    .line 197
    monitor-exit p1
    :try_end_46
    .catchall {:try_start_43 .. :try_end_46} :catchall_4e

    .line 198
    if-eqz v0, :cond_4d

    .line 199
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0443 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0439"

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toastUi(Landroid/app/Activity;Ljava/lang/String;)V

    .line 202
    :cond_4d
    :goto_4d
    return-void

    .line 197
    :catchall_4e
    move-exception p0

    :try_start_4f
    monitor-exit p1
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_4e

    throw p0

    .line 125
    :catchall_51
    move-exception p0

    :try_start_52
    monitor-exit v0
    :try_end_53
    .catchall {:try_start_52 .. :try_end_53} :catchall_51

    throw p0
.end method

.method public static checkOnStart(Landroid/app/Activity;)V
    .registers 9

    .line 93
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_15

    .line 94
    sget-object v0, Lru/freedgi/moscow/transit/UpdateManager;->MAIN:Landroid/os/Handler;

    new-instance v1, Lru/freedgi/moscow/transit/UpdateManager$2;

    invoke-direct {v1, p0}, Lru/freedgi/moscow/transit/UpdateManager$2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 99
    return-void

    .line 101
    :cond_15
    const-string v0, "transit_update"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 102
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 103
    const-wide/16 v3, 0x0

    const-string v5, "last_check"

    invoke-interface {v0, v5, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    sub-long v3, v1, v3

    const-wide/32 v6, 0x1499700

    cmp-long v3, v3, v6

    if-gez v3, :cond_32

    .line 104
    return-void

    .line 106
    :cond_32
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v5, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 107
    sget-object v0, Lru/freedgi/moscow/transit/UpdateManager;->MAIN:Landroid/os/Handler;

    new-instance v1, Lru/freedgi/moscow/transit/UpdateManager$3;

    invoke-direct {v1, p0}, Lru/freedgi/moscow/transit/UpdateManager$3;-><init>(Landroid/app/Activity;)V

    const-wide/16 v2, 0x4b0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 114
    return-void
.end method

.method private static clearDownload(Landroid/app/Activity;)V
    .registers 3

    .line 696
    const-string v0, "transit_update"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 697
    const-string v0, "download_id"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 698
    const-string v0, "download_sha"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 699
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 700
    return-void
.end method

.method private static clearPending(Landroid/app/Activity;)V
    .registers 3

    .line 688
    const-string v0, "transit_update"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 689
    const-string v0, "pending_url"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 690
    const-string v0, "pending_version"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 691
    const-string v0, "pending_sha"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 692
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 693
    return-void
.end method

.method private static currentVersionCode(Landroid/content/Context;)I
    .registers 3

    .line 238
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 239
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    .line 238
    return p0

    .line 240
    :catch_10
    move-exception p0

    .line 241
    const/16 p0, 0x2e

    return p0
.end method

.method private static downloadSize(Landroid/app/DownloadManager;JLandroid/content/Context;Landroid/net/Uri;)J
    .registers 9

    .line 512
    nop

    .line 514
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Landroid/app/DownloadManager$Query;

    invoke-direct {v1}, Landroid/app/DownloadManager$Query;-><init>()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_7} :catch_49
    .catchall {:try_start_2 .. :try_end_7} :catchall_42

    const/4 v2, 0x1

    :try_start_8
    new-array v2, v2, [J

    const/4 v3, 0x0

    aput-wide p1, v2, v3
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_d} :catch_49
    .catchall {:try_start_8 .. :try_end_d} :catchall_40

    :try_start_d
    invoke-virtual {v1, v2}, Landroid/app/DownloadManager$Query;->setFilterById([J)Landroid/app/DownloadManager$Query;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/DownloadManager;->query(Landroid/app/DownloadManager$Query;)Landroid/database/Cursor;

    move-result-object p0
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_15} :catch_49
    .catchall {:try_start_d .. :try_end_15} :catchall_42

    .line 515
    if-eqz p0, :cond_3b

    :try_start_17
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    if-eqz p1, :cond_3b

    .line 516
    const-string p1, "total_size"

    invoke-interface {p0, p1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    .line 517
    if-ltz p1, :cond_3b

    .line 518
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide p1
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_29} :catch_39
    .catchall {:try_start_17 .. :try_end_29} :catchall_36

    .line 519
    const-wide/16 v1, 0x0

    cmp-long v1, p1, v1

    if-lez v1, :cond_3b

    .line 520
    nop

    .line 526
    if-eqz p0, :cond_35

    .line 527
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 520
    :cond_35
    return-wide p1

    .line 526
    :catchall_36
    move-exception p1

    move-object v0, p0

    goto :goto_43

    .line 524
    :catch_39
    move-exception p1

    goto :goto_4b

    .line 526
    :cond_3b
    if-eqz p0, :cond_50

    .line 527
    goto :goto_4d

    .line 526
    :goto_3e
    move-object p1, p0

    goto :goto_43

    :catchall_40
    move-exception p0

    goto :goto_3e

    :catchall_42
    move-exception p1

    :goto_43
    if-eqz v0, :cond_48

    .line 527
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 529
    :cond_48
    throw p1

    .line 524
    :catch_49
    move-exception p0

    move-object p0, v0

    .line 526
    :goto_4b
    if-eqz p0, :cond_50

    .line 527
    :goto_4d
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 530
    :cond_50
    nop

    .line 532
    const-wide/16 p0, -0x1

    :try_start_53
    invoke-virtual {p3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    const-string p3, "r"

    invoke-virtual {p2, p4, p3}, Landroid/content/ContentResolver;->openAssetFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v0

    .line 533
    if-eqz v0, :cond_63

    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide p0
    :try_end_63
    .catch Ljava/lang/Exception; {:try_start_53 .. :try_end_63} :catch_74
    .catchall {:try_start_53 .. :try_end_63} :catchall_6b

    .line 537
    :cond_63
    if-eqz v0, :cond_6a

    .line 539
    :try_start_65
    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_68
    .catch Ljava/lang/Exception; {:try_start_65 .. :try_end_68} :catch_69

    .line 541
    goto :goto_6a

    .line 540
    :catch_69
    move-exception p2

    .line 533
    :cond_6a
    :goto_6a
    return-wide p0

    .line 537
    :catchall_6b
    move-exception p0

    if-eqz v0, :cond_73

    .line 539
    :try_start_6e
    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_71
    .catch Ljava/lang/Exception; {:try_start_6e .. :try_end_71} :catch_72

    .line 541
    goto :goto_73

    .line 540
    :catch_72
    move-exception p1

    .line 543
    :cond_73
    :goto_73
    throw p0

    .line 534
    :catch_74
    move-exception p2

    .line 535
    nop

    .line 537
    if-eqz v0, :cond_7d

    .line 539
    :try_start_78
    invoke-virtual {v0}, Landroid/content/res/AssetFileDescriptor;->close()V
    :try_end_7b
    .catch Ljava/lang/Exception; {:try_start_78 .. :try_end_7b} :catch_7c

    .line 541
    goto :goto_7d

    .line 540
    :catch_7c
    move-exception p2

    .line 535
    :cond_7d
    :goto_7d
    return-wide p0
.end method

.method private static downloadStatus(Landroid/app/DownloadManager;J)I
    .registers 8

    .line 414
    nop

    .line 416
    const/4 v0, -0x1

    const/4 v1, 0x0

    :try_start_3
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

    .line 417
    if-eqz v1, :cond_31

    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p0

    if-nez p0, :cond_1f

    goto :goto_31

    .line 420
    :cond_1f
    const-string p0, "status"

    invoke-interface {v1, p0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p0

    .line 421
    if-ltz p0, :cond_2b

    invoke-interface {v1, p0}, Landroid/database/Cursor;->getInt(I)I

    move-result v0
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_2b} :catch_3f
    .catchall {:try_start_3 .. :try_end_2b} :catchall_38

    .line 425
    :cond_2b
    if-eqz v1, :cond_30

    .line 426
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 421
    :cond_30
    return v0

    .line 418
    :cond_31
    :goto_31
    nop

    .line 425
    if-eqz v1, :cond_37

    .line 426
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 418
    :cond_37
    return v0

    .line 425
    :catchall_38
    move-exception p0

    if-eqz v1, :cond_3e

    .line 426
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 428
    :cond_3e
    throw p0

    .line 422
    :catch_3f
    move-exception p0

    .line 423
    nop

    .line 425
    if-eqz v1, :cond_46

    .line 426
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 423
    :cond_46
    return v0
.end method

.method private static dp(Landroid/app/Activity;F)I
    .registers 2

    .line 837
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

    .line 205
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 206
    const/16 v0, 0x3a98

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 207
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 208
    const-string v0, "User-Agent"

    const-string v1, "Transport-Moscow-Android"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 209
    const-string v0, "Cache-Control"

    const-string v1, "no-cache"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 211
    const/16 v1, 0xc8

    if-lt v0, v1, :cond_79

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_79

    .line 215
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 216
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 218
    :try_start_36
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    const-string v4, "UTF-8"

    invoke-direct {v3, v0, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 220
    :goto_42
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_5c

    .line 221
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    const/high16 v4, 0x10000

    if-gt v3, v4, :cond_54

    goto :goto_42

    .line 223
    :cond_54
    new-instance v1, Ljava/io/IOException;

    const-string v2, "\u041e\u0442\u0432\u0435\u0442 \u0441\u0435\u0440\u0432\u0435\u0440\u0430 \u0441\u043b\u0438\u0448\u043a\u043e\u043c \u0431\u043e\u043b\u044c\u0448\u043e\u0439"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_5c
    .catchall {:try_start_36 .. :try_end_5c} :catchall_6f

    .line 228
    :cond_5c
    :try_start_5c
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_5f} :catch_60

    .line 230
    goto :goto_61

    .line 229
    :catch_60
    move-exception v0

    .line 231
    :goto_61
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 232
    nop

    .line 233
    new-instance p0, Lorg/json/JSONObject;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object p0

    .line 227
    :catchall_6f
    move-exception v1

    .line 228
    :try_start_70
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_73
    .catch Ljava/lang/Exception; {:try_start_70 .. :try_end_73} :catch_74

    .line 230
    goto :goto_75

    .line 229
    :catch_74
    move-exception v0

    .line 231
    :goto_75
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 232
    throw v1

    .line 212
    :cond_79
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 213
    new-instance p0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HTTP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static finishDownload(Landroid/app/Activity;J)V
    .registers 17

    .line 456
    move-object v11, p0

    move-wide v9, p1

    sget-boolean v0, Lru/freedgi/moscow/transit/UpdateManager;->installInProgress:Z

    if-eqz v0, :cond_c

    .line 457
    const-string v0, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u0443\u0436\u0435 \u0438\u0434\u0451\u0442\u2026"

    invoke-static {p0, v0}, Lru/freedgi/moscow/transit/UpdateManager;->toastUi(Landroid/app/Activity;Ljava/lang/String;)V

    .line 458
    return-void

    .line 460
    :cond_c
    const/4 v0, 0x1

    sput-boolean v0, Lru/freedgi/moscow/transit/UpdateManager;->installInProgress:Z

    .line 461
    const-string v0, "transit_update"

    const/4 v12, 0x0

    invoke-virtual {p0, v0, v12}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 462
    const-string v1, "download_sha"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 463
    nop

    .line 464
    const-string v0, "download"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/app/DownloadManager;

    .line 465
    if-nez v8, :cond_30

    .line 466
    sput-boolean v12, Lru/freedgi/moscow/transit/UpdateManager;->installInProgress:Z

    .line 467
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearDownload(Landroid/app/Activity;)V

    .line 468
    return-void

    .line 470
    :cond_30
    invoke-virtual {v8, v9, v10}, Landroid/app/DownloadManager;->getUriForDownloadedFile(J)Landroid/net/Uri;

    move-result-object v3

    .line 471
    if-eqz v3, :cond_76

    invoke-static {v4}, Lru/freedgi/moscow/transit/UpdateManager;->isValidSha(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3d

    goto :goto_76

    .line 477
    :cond_3d
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    .line 478
    nop

    .line 479
    invoke-static {v8, v9, v10, v2, v3}, Lru/freedgi/moscow/transit/UpdateManager;->downloadSize(Landroid/app/DownloadManager;JLandroid/content/Context;Landroid/net/Uri;)J

    move-result-wide v5

    .line 480
    const-wide/16 v0, 0x0

    cmp-long v0, v5, v0

    if-gtz v0, :cond_57

    .line 481
    sput-boolean v12, Lru/freedgi/moscow/transit/UpdateManager;->installInProgress:Z

    .line 482
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearDownload(Landroid/app/Activity;)V

    .line 483
    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u043f\u0440\u0435\u0434\u0435\u043b\u0438\u0442\u044c \u0440\u0430\u0437\u043c\u0435\u0440 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437."

    invoke-static {p0, v0}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 484
    return-void

    .line 486
    :cond_57
    new-instance v0, Ljava/lang/Thread;

    new-instance v13, Lru/freedgi/moscow/transit/UpdateManager$7;

    move-object v1, v13

    move-object v7, p0

    move-wide v9, p1

    invoke-direct/range {v1 .. v10}, Lru/freedgi/moscow/transit/UpdateManager$7;-><init>(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;JLandroid/app/Activity;Landroid/app/DownloadManager;J)V

    const-string v1, "metro-update-install"

    invoke-direct {v0, v13, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 503
    :try_start_66
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_69
    .catch Ljava/lang/Exception; {:try_start_66 .. :try_end_69} :catch_6a

    .line 508
    goto :goto_75

    .line 504
    :catch_6a
    move-exception v0

    .line 505
    sput-boolean v12, Lru/freedgi/moscow/transit/UpdateManager;->installInProgress:Z

    .line 506
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearDownload(Landroid/app/Activity;)V

    .line 507
    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0443. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437."

    invoke-static {p0, v0}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 509
    :goto_75
    return-void

    .line 472
    :cond_76
    :goto_76
    sput-boolean v12, Lru/freedgi/moscow/transit/UpdateManager;->installInProgress:Z

    .line 473
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearDownload(Landroid/app/Activity;)V

    .line 474
    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u043e\u043b\u0443\u0447\u0438\u0442\u044c \u0444\u0430\u0439\u043b \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437."

    invoke-static {p0, v0}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 475
    return-void
.end method

.method static handleInstallResult(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 641
    if-nez p1, :cond_3

    .line 642
    return-void

    .line 644
    :cond_3
    const-string v0, "android.content.pm.extra.STATUS"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 646
    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2e

    .line 647
    sput-boolean v2, Lru/freedgi/moscow/transit/UpdateManager;->installInProgress:Z

    .line 648
    const-string v0, "android.intent.extra.INTENT"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/content/Intent;

    .line 649
    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0449\u0438\u043a. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437."

    if-nez p1, :cond_20

    .line 650
    invoke-static {p0, v0}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 651
    return-void

    .line 653
    :cond_20
    const/high16 v1, 0x10000000

    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 655
    :try_start_25
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_28} :catch_29

    .line 658
    goto :goto_2d

    .line 656
    :catch_29
    move-exception p1

    .line 657
    invoke-static {p0, v0}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 659
    :goto_2d
    return-void

    .line 661
    :cond_2e
    sput-boolean v2, Lru/freedgi/moscow/transit/UpdateManager;->installInProgress:Z

    .line 662
    if-nez v0, :cond_38

    .line 663
    const-string p1, "\u041e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e"

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_7b

    .line 664
    :cond_38
    const/4 v1, 0x3

    if-ne v0, v1, :cond_41

    .line 665
    const-string p1, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 \u043e\u0442\u043c\u0435\u043d\u0435\u043d\u0430"

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_7b

    .line 667
    :cond_41
    const-string v0, "android.content.pm.extra.STATUS_MESSAGE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 668
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 669
    if-eqz p1, :cond_6e

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_6e

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_70

    :cond_6e
    const-string p1, ""

    :goto_70
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 668
    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 671
    :goto_7b
    return-void
.end method

.method private static hex([B)Ljava/lang/String;
    .registers 5

    .line 629
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 630
    const/4 v1, 0x0

    :goto_9
    array-length v2, p0

    if-ge v1, v2, :cond_23

    .line 631
    aget-byte v2, p0, v1

    and-int/lit16 v2, v2, 0xff

    .line 632
    const/16 v3, 0x10

    if-ge v2, v3, :cond_19

    .line 633
    const/16 v3, 0x30

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 635
    :cond_19
    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 630
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 637
    :cond_23
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static isAllowedUrl(Ljava/lang/String;)Z
    .registers 2

    .line 246
    if-eqz p0, :cond_14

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
    .registers 6

    .line 250
    const/4 v0, 0x0

    if-eqz p0, :cond_39

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x40

    if-eq v1, v2, :cond_c

    goto :goto_39

    .line 253
    :cond_c
    move v1, v0

    :goto_d
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_38

    .line 254
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 255
    const/16 v4, 0x30

    if-lt v2, v4, :cond_20

    const/16 v4, 0x39

    if-le v2, v4, :cond_32

    :cond_20
    const/16 v4, 0x61

    if-lt v2, v4, :cond_28

    const/16 v4, 0x66

    if-le v2, v4, :cond_32

    :cond_28
    const/16 v4, 0x41

    if-lt v2, v4, :cond_31

    const/16 v4, 0x46

    if-gt v2, v4, :cond_31

    goto :goto_32

    :cond_31
    move v3, v0

    .line 257
    :cond_32
    :goto_32
    if-nez v3, :cond_35

    .line 258
    return v0

    .line 253
    :cond_35
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 261
    :cond_38
    return v3

    .line 251
    :cond_39
    :goto_39
    return v0
.end method

.method private static menuParams(Landroid/app/Activity;)Landroid/widget/LinearLayout$LayoutParams;
    .registers 4

    .line 829
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 832
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p0, v1}, Lru/freedgi/moscow/transit/UpdateManager;->dp(Landroid/app/Activity;F)I

    move-result p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, p0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 833
    return-object v0
.end method

.method private static menuRow(Landroid/app/Activity;Ljava/lang/String;)Landroid/widget/TextView;
    .registers 6

    .line 815
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 816
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 817
    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 818
    const p1, -0x17110b

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 819
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 820
    const/high16 p1, 0x41600000    # 14.0f

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->dp(Landroid/app/Activity;F)I

    move-result v1

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->dp(Landroid/app/Activity;F)I

    move-result v2

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->dp(Landroid/app/Activity;F)I

    move-result v3

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->dp(Landroid/app/Activity;F)I

    move-result p1

    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 821
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 822
    const v1, 0x33ffffff

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 823
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p0, v1}, Lru/freedgi/moscow/transit/UpdateManager;->dp(Landroid/app/Activity;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 824
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 825
    return-object v0
.end method

.method private static onDownloadComplete(Landroid/app/Activity;J)V
    .registers 7

    .line 432
    const-string v0, "transit_update"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 433
    const-string v1, "download_id"

    const-wide/16 v2, -0x1

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    cmp-long v0, v0, p1

    if-eqz v0, :cond_14

    .line 434
    return-void

    .line 436
    :cond_14
    nop

    .line 437
    const-string v0, "download"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/DownloadManager;

    .line 438
    if-nez v0, :cond_23

    .line 439
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearDownload(Landroid/app/Activity;)V

    .line 440
    return-void

    .line 442
    :cond_23
    invoke-static {v0, p1, p2}, Lru/freedgi/moscow/transit/UpdateManager;->downloadStatus(Landroid/app/DownloadManager;J)I

    move-result v0

    .line 443
    const/16 v1, 0x8

    if-ne v0, v1, :cond_2f

    .line 444
    invoke-static {p0, p1, p2}, Lru/freedgi/moscow/transit/UpdateManager;->finishDownload(Landroid/app/Activity;J)V

    .line 445
    return-void

    .line 447
    :cond_2f
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearDownload(Landroid/app/Activity;)V

    .line 448
    const/16 p1, 0x10

    if-ne v0, p1, :cond_3c

    .line 449
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437."

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_41

    .line 451
    :cond_3c
    const-string p1, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u043f\u0440\u0435\u0440\u0432\u0430\u043d\u0430. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437."

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 453
    :goto_41
    return-void
.end method

.method public static onResume(Landroid/app/Activity;)V
    .registers 3

    .line 75
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_15

    .line 76
    sget-object v0, Lru/freedgi/moscow/transit/UpdateManager;->MAIN:Landroid/os/Handler;

    new-instance v1, Lru/freedgi/moscow/transit/UpdateManager$1;

    invoke-direct {v1, p0}, Lru/freedgi/moscow/transit/UpdateManager$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 81
    return-void

    .line 83
    :cond_15
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 84
    return-void

    .line 86
    :cond_1c
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->resumePending(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_2e

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lru/freedgi/moscow/transit/UpdateManager;->resumeStoredDownload(Landroid/app/Activity;Z)Z

    move-result v0

    if-eqz v0, :cond_2a

    goto :goto_2e

    .line 89
    :cond_2a
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->checkOnStart(Landroid/app/Activity;)V

    .line 90
    return-void

    .line 87
    :cond_2e
    :goto_2e
    return-void
.end method

.method private static registerDownloadReceiver(Landroid/app/Activity;J)V
    .registers 5

    .line 745
    invoke-static {}, Lru/freedgi/moscow/transit/UpdateManager;->unregisterActiveReceiver()V

    .line 746
    new-instance v0, Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;

    invoke-direct {v0, p0, p1, p2}, Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;-><init>(Landroid/app/Activity;J)V

    .line 747
    new-instance p1, Landroid/content/IntentFilter;

    const-string p2, "android.intent.action.DOWNLOAD_COMPLETE"

    invoke-direct {p1, p2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 749
    :try_start_f
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt p2, v1, :cond_1a

    .line 750
    const/4 p2, 0x2

    invoke-virtual {p0, v0, p1, p2}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_1d

    .line 752
    :cond_1a
    invoke-virtual {p0, v0, p1}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 754
    :goto_1d
    sput-object v0, Lru/freedgi/moscow/transit/UpdateManager;->activeReceiver:Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_1f} :catch_20

    .line 758
    goto :goto_29

    .line 755
    :catch_20
    move-exception p1

    .line 756
    const/4 p1, 0x0

    sput-object p1, Lru/freedgi/moscow/transit/UpdateManager;->activeReceiver:Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;

    .line 757
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u0441\u043b\u0435\u0434\u0438\u0442\u044c \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0443. \u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0443\u0432\u0435\u0434\u043e\u043c\u043b\u0435\u043d\u0438\u044f."

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 759
    :goto_29
    return-void
.end method

.method private static resumePending(Landroid/app/Activity;)Z
    .registers 7

    .line 365
    const-string v0, "transit_update"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 366
    const-string v2, "pending_url"

    const-string v3, ""

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 367
    const-string v4, "pending_version"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 368
    const-string v5, "pending_sha"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 369
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2e

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2e

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2e

    .line 370
    return v1

    .line 372
    :cond_2e
    invoke-static {v2}, Lru/freedgi/moscow/transit/UpdateManager;->isAllowedUrl(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_46

    invoke-static {v0}, Lru/freedgi/moscow/transit/UpdateManager;->isValidSha(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3b

    goto :goto_46

    .line 376
    :cond_3b
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->canRequestPackageInstalls(Landroid/app/Activity;)Z

    move-result v1

    if-eqz v1, :cond_44

    .line 377
    invoke-static {p0, v2, v4, v0}, Lru/freedgi/moscow/transit/UpdateManager;->startDownload(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 379
    :cond_44
    const/4 p0, 0x1

    return p0

    .line 373
    :cond_46
    :goto_46
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearPending(Landroid/app/Activity;)V

    .line 374
    return v1
.end method

.method private static resumeStoredDownload(Landroid/app/Activity;Z)Z
    .registers 8

    .line 383
    const-string v0, "transit_update"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 384
    const-string v2, "download_id"

    const-wide/16 v3, -0x1

    invoke-interface {v0, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    .line 385
    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_16

    .line 386
    return v1

    .line 388
    :cond_16
    nop

    .line 389
    const-string v0, "download"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/DownloadManager;

    .line 390
    if-nez v0, :cond_22

    .line 391
    return v1

    .line 393
    :cond_22
    invoke-static {v0, v2, v3}, Lru/freedgi/moscow/transit/UpdateManager;->downloadStatus(Landroid/app/DownloadManager;J)I

    move-result v0

    .line 394
    const/4 v4, -0x1

    if-ne v0, v4, :cond_2d

    .line 395
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearDownload(Landroid/app/Activity;)V

    .line 396
    return v1

    .line 398
    :cond_2d
    const/16 v1, 0x8

    const/4 v4, 0x1

    if-ne v0, v1, :cond_36

    .line 399
    invoke-static {p0, v2, v3}, Lru/freedgi/moscow/transit/UpdateManager;->finishDownload(Landroid/app/Activity;J)V

    .line 400
    return v4

    .line 402
    :cond_36
    const/16 v1, 0x10

    if-ne v0, v1, :cond_45

    .line 403
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearDownload(Landroid/app/Activity;)V

    .line 404
    if-eqz p1, :cond_44

    .line 405
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437."

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 407
    :cond_44
    return v4

    .line 409
    :cond_45
    invoke-static {p0, v2, v3}, Lru/freedgi/moscow/transit/UpdateManager;->registerDownloadReceiver(Landroid/app/Activity;J)V

    .line 410
    return v4
.end method

.method private static savePending(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 680
    const-string v0, "transit_update"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 681
    const-string v0, "pending_url"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 682
    const-string p1, "pending_version"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 683
    invoke-virtual {p3, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "pending_sha"

    invoke-interface {p0, p2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 684
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 685
    return-void
.end method

.method public static showAbout(Landroid/app/Activity;)V
    .registers 3

    .line 770
    nop

    .line 777
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 778
    const-string v1, "\u041e \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u0435"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 779
    const-string v1, "\u041c\u043e\u0441\u043a\u0432\u0430 \u0422\u0440\u0430\u043d\u0441\u043f\u043e\u0440\u0442\n\u0412\u0435\u0440\u0441\u0438\u044f 4.5\n\n\u0410\u0432\u0442\u043e\u0440 \u0438 \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a: \u041f\u0430\u0432\u043b\u043e\u0432 \u0420\u043e\u043c\u0430\u043d\n\n\u0418\u043d\u0442\u0435\u0440\u0430\u043a\u0442\u0438\u0432\u043d\u0430\u044f \u0441\u0445\u0435\u043c\u0430 \u043c\u043e\u0441\u043a\u043e\u0432\u0441\u043a\u043e\u0433\u043e \u043c\u0435\u0442\u0440\u043e: \u043b\u0438\u043d\u0438\u0438 \u0438 \u0441\u0442\u0430\u043d\u0446\u0438\u0438, \u0431\u043b\u0438\u0436\u0430\u0439\u0448\u0438\u0435 \u043f\u043e\u0435\u0437\u0434\u0430, \u043f\u043e\u0438\u0441\u043a \u0441\u0442\u0430\u043d\u0446\u0438\u0439, \u043f\u043e\u0441\u0442\u0440\u043e\u0435\u043d\u0438\u0435 \u043c\u0430\u0440\u0448\u0440\u0443\u0442\u043e\u0432 \u0441 \u043f\u0435\u0440\u0435\u0441\u0430\u0434\u043a\u0430\u043c\u0438 \u0438 \u043f\u0440\u0438\u0432\u044f\u0437\u043a\u0430 \u043a \u0433\u0435\u043e\u043f\u043e\u0434\u043b\u043e\u0436\u043a\u0435.\n\n\u041e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u043f\u0440\u0438\u0445\u043e\u0434\u044f\u0442 \u043f\u043e \u0432\u043e\u0437\u0434\u0443\u0445\u0443 \u0441 GitHub:\ngithub.com/s0kkia/Transport-Moscow"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/freedgi/moscow/transit/UpdateManager$11;

    invoke-direct {v1, p0}, Lru/freedgi/moscow/transit/UpdateManager$11;-><init>(Landroid/app/Activity;)V

    .line 780
    const-string p0, "\u041f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f"

    invoke-virtual {v0, p0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 786
    const-string v0, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 787
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 788
    return-void
.end method

.method private static showPermissionDialog(Landroid/app/Activity;)V
    .registers 4

    .line 703
    sget-boolean v0, Lru/freedgi/moscow/transit/UpdateManager;->permissionDialogShowing:Z

    if-eqz v0, :cond_5

    .line 704
    return-void

    .line 706
    :cond_5
    const/4 v0, 0x1

    sput-boolean v0, Lru/freedgi/moscow/transit/UpdateManager;->permissionDialogShowing:Z

    .line 707
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 708
    const-string v1, "\u0420\u0430\u0437\u0440\u0435\u0448\u0438\u0442\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0443 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 709
    const-string v1, "Android \u0434\u043e\u043b\u0436\u0435\u043d \u0440\u0430\u0437\u0440\u0435\u0448\u0438\u0442\u044c \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0443 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0439 \u0438\u0437 \u044d\u0442\u043e\u0433\u043e \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f. \u0412\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u0435 \u0438 \u0432\u0435\u0440\u043d\u0438\u0442\u0435\u0441\u044c \u2014 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043d\u0430\u0447\u043d\u0451\u0442\u0441\u044f \u0430\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u0438."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/freedgi/moscow/transit/UpdateManager$10;

    invoke-direct {v1, p0}, Lru/freedgi/moscow/transit/UpdateManager$10;-><init>(Landroid/app/Activity;)V

    .line 712
    const-string v2, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/freedgi/moscow/transit/UpdateManager$9;

    invoke-direct {v1, p0}, Lru/freedgi/moscow/transit/UpdateManager$9;-><init>(Landroid/app/Activity;)V

    .line 729
    const-string v2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/freedgi/moscow/transit/UpdateManager$8;

    invoke-direct {v1, p0}, Lru/freedgi/moscow/transit/UpdateManager$8;-><init>(Landroid/app/Activity;)V

    .line 735
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 741
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 742
    return-void
.end method

.method private static showUpdateDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 8

    .line 267
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 268
    const-string v1, "\u0414\u043e\u0441\u0442\u0443\u043f\u043d\u0430 \u043d\u043e\u0432\u0430\u044f \u0432\u0435\u0440\u0441\u0438\u044f "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 269
    if-eqz p2, :cond_25

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_25

    .line 270
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "\n\n"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 272
    :cond_25
    const-string p2, "\u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u0441\u0435\u0439\u0447\u0430\u0441\u00bb \u2014 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0435 \u0441\u043a\u0430\u0447\u0430\u0435\u0442 \u043d\u043e\u0432\u0443\u044e \u0432\u0435\u0440\u0441\u0438\u044e, \u043f\u0440\u043e\u0432\u0435\u0440\u0438\u0442 SHA-256 \u0438 \u043e\u0442\u043a\u0440\u043e\u0435\u0442 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0449\u0438\u043a. \u041e\u0441\u0442\u0430\u043d\u0435\u0442\u0441\u044f \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438\u0442\u044c \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0443."

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 274
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 275
    const-string v1, "\u041e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f"

    invoke-virtual {p2, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 276
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lru/freedgi/moscow/transit/UpdateManager$5;

    invoke-direct {v0, p0, p3, p1, p4}, Lru/freedgi/moscow/transit/UpdateManager$5;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 277
    const-string p0, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u0441\u0435\u0439\u0447\u0430\u0441"

    invoke-virtual {p2, p0, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 282
    const-string p1, "\u041f\u043e\u0437\u0436\u0435"

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 283
    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 284
    return-void
.end method

.method private static startDownload(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 13

    .line 288
    const-string v0, "download_id"

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_17

    .line 289
    sget-object v0, Lru/freedgi/moscow/transit/UpdateManager;->MAIN:Landroid/os/Handler;

    new-instance v1, Lru/freedgi/moscow/transit/UpdateManager$6;

    invoke-direct {v1, p0, p1, p2, p3}, Lru/freedgi/moscow/transit/UpdateManager$6;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 294
    return-void

    .line 296
    :cond_17
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 297
    return-void

    .line 299
    :cond_1e
    invoke-static {p1}, Lru/freedgi/moscow/transit/UpdateManager;->isAllowedUrl(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_13c

    invoke-static {p3}, Lru/freedgi/moscow/transit/UpdateManager;->isValidSha(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2c

    goto/16 :goto_13c

    .line 304
    :cond_2c
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->canRequestPackageInstalls(Landroid/app/Activity;)Z

    move-result v1

    if-nez v1, :cond_39

    .line 305
    invoke-static {p0, p1, p2, p3}, Lru/freedgi/moscow/transit/UpdateManager;->savePending(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 306
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->showPermissionDialog(Landroid/app/Activity;)V

    .line 307
    return-void

    .line 310
    :cond_39
    :try_start_39
    const-string v1, "download"

    .line 311
    invoke-virtual {p0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/DownloadManager;

    .line 312
    if-nez v1, :cond_49

    .line 313
    const-string p1, "\u0421\u043b\u0443\u0436\u0431\u0430 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0430"

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 314
    return-void

    .line 316
    :cond_49
    const-string v2, "transit_update"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 317
    const-wide/16 v4, -0x1

    invoke-interface {v2, v0, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 318
    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    const/4 v7, 0x1

    if-lez v6, :cond_7c

    .line 319
    invoke-static {v1, v4, v5}, Lru/freedgi/moscow/transit/UpdateManager;->downloadStatus(Landroid/app/DownloadManager;J)I

    move-result v6

    .line 320
    const/4 v8, 0x2

    if-eq v6, v8, :cond_73

    if-ne v6, v7, :cond_67

    goto :goto_73

    .line 326
    :cond_67
    const/16 v8, 0x8

    if-ne v6, v8, :cond_6f

    .line 327
    invoke-static {p0, v4, v5}, Lru/freedgi/moscow/transit/UpdateManager;->finishDownload(Landroid/app/Activity;J)V

    .line 328
    return-void

    .line 330
    :cond_6f
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearDownload(Landroid/app/Activity;)V

    goto :goto_7c

    .line 322
    :cond_73
    :goto_73
    invoke-static {p0, v4, v5}, Lru/freedgi/moscow/transit/UpdateManager;->registerDownloadReceiver(Landroid/app/Activity;J)V

    .line 323
    const-string p1, "\u041e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435 \u0443\u0436\u0435 \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u0435\u0442\u0441\u044f\u2026"

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 324
    return-void

    .line 332
    :cond_7c
    :goto_7c
    if-eqz p2, :cond_8e

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_85

    goto :goto_8e

    .line 333
    :cond_85
    const-string v4, "[^A-Za-z0-9._-]"

    const-string v5, "_"

    invoke-virtual {p2, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_90

    :cond_8e
    :goto_8e
    const-string v4, "update"

    .line 334
    :goto_90
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Transport-Moscow-"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".apk"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 335
    new-instance v5, Landroid/app/DownloadManager$Request;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v5, p1}, Landroid/app/DownloadManager$Request;-><init>(Landroid/net/Uri;)V

    .line 336
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u041c\u043e\u0441\u043a\u0432\u0430 \u0422\u0440\u0430\u043d\u0441\u043f\u043e\u0440\u0442 "

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Landroid/app/DownloadManager$Request;->setTitle(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;

    .line 337
    const-string p1, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f\u2026"

    invoke-virtual {v5, p1}, Landroid/app/DownloadManager$Request;->setDescription(Ljava/lang/CharSequence;)Landroid/app/DownloadManager$Request;

    .line 338
    const-string p1, "application/vnd.android.package-archive"

    invoke-virtual {v5, p1}, Landroid/app/DownloadManager$Request;->setMimeType(Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    .line 339
    invoke-virtual {v5, v7}, Landroid/app/DownloadManager$Request;->setNotificationVisibility(I)Landroid/app/DownloadManager$Request;

    .line 341
    invoke-virtual {v5, v7}, Landroid/app/DownloadManager$Request;->setAllowedOverMetered(Z)Landroid/app/DownloadManager$Request;

    .line 342
    invoke-virtual {v5, v3}, Landroid/app/DownloadManager$Request;->setAllowedOverRoaming(Z)Landroid/app/DownloadManager$Request;

    .line 343
    sget-object p1, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v5, p0, p1, v4}, Landroid/app/DownloadManager$Request;->setDestinationInExternalFilesDir(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/app/DownloadManager$Request;

    .line 345
    sget-object p1, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {p0, p1}, Landroid/app/Activity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 346
    if-eqz p1, :cond_f6

    .line 347
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 348
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_f6

    .line 349
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    .line 352
    :cond_f6
    invoke-virtual {v1, v5}, Landroid/app/DownloadManager;->enqueue(Landroid/app/DownloadManager$Request;)J

    move-result-wide p1

    .line 353
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "download_sha"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 354
    invoke-virtual {p3, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p3

    invoke-interface {v0, v1, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 355
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearPending(Landroid/app/Activity;)V

    .line 356
    invoke-static {p0, p1, p2}, Lru/freedgi/moscow/transit/UpdateManager;->registerDownloadReceiver(Landroid/app/Activity;J)V

    .line 357
    const-string p1, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u043d\u0430\u0447\u0430\u043b\u0430\u0441\u044c\u2026"

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_11c
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_11c} :catch_11d

    .line 361
    goto :goto_13b

    .line 358
    :catch_11d
    move-exception p1

    .line 359
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearPending(Landroid/app/Activity;)V

    .line 360
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043d\u0430\u0447\u0430\u0442\u044c \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0443: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 362
    :goto_13b
    return-void

    .line 300
    :cond_13c
    :goto_13c
    invoke-static {p0}, Lru/freedgi/moscow/transit/UpdateManager;->clearPending(Landroid/app/Activity;)V

    .line 301
    const-string p1, "\u041d\u0435\u043a\u043e\u0440\u0440\u0435\u043a\u0442\u043d\u044b\u0435 \u0434\u0430\u043d\u043d\u044b\u0435 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f"

    invoke-static {p0, p1}, Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V

    .line 302
    return-void
.end method

.method private static startInstallSession(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;J)Ljava/lang/String;
    .registers 15

    .line 548
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->getPackageInstaller()Landroid/content/pm/PackageInstaller;

    move-result-object v0

    .line 549
    if-nez v0, :cond_d

    .line 550
    const-string p0, "\u0421\u043b\u0443\u0436\u0431\u0430 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0430"

    return-object p0

    .line 552
    :cond_d
    nop

    .line 554
    const/4 v1, 0x0

    :try_start_f
    new-instance v2, Landroid/content/pm/PackageInstaller$SessionParams;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/content/pm/PackageInstaller$SessionParams;-><init>(I)V

    .line 556
    invoke-virtual {v2, p3, p4}, Landroid/content/pm/PackageInstaller$SessionParams;->setSize(J)V

    .line 557
    invoke-virtual {v0, v2}, Landroid/content/pm/PackageInstaller;->createSession(Landroid/content/pm/PackageInstaller$SessionParams;)I

    move-result v2

    .line 558
    invoke-virtual {v0, v2}, Landroid/content/pm/PackageInstaller;->openSession(I)Landroid/content/pm/PackageInstaller$Session;

    move-result-object v0
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_20} :catch_c5
    .catchall {:try_start_f .. :try_end_20} :catchall_c3

    .line 559
    :try_start_20
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 560
    if-nez p1, :cond_32

    .line 561
    invoke-static {v0}, Lru/freedgi/moscow/transit/UpdateManager;->abandonQuietly(Landroid/content/pm/PackageInstaller$Session;)V
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_2d} :catch_c0
    .catchall {:try_start_20 .. :try_end_2d} :catchall_bd

    .line 562
    nop

    .line 563
    :try_start_2e
    const-string p0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0444\u0430\u0439\u043b \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437."
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_30} :catch_c5
    .catchall {:try_start_2e .. :try_end_30} :catchall_c3

    .line 612
    nop

    .line 563
    return-object p0

    .line 565
    :cond_32
    :try_start_32
    const-string v2, "SHA-256"

    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2

    .line 566
    const/high16 v3, 0x10000

    new-array v9, v3, [B
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_3c} :catch_c0
    .catchall {:try_start_32 .. :try_end_3c} :catchall_bd

    .line 568
    nop

    .line 570
    :try_start_3d
    const-string v4, "base.apk"

    const-wide/16 v5, 0x0

    move-object v3, v0

    move-wide v7, p3

    invoke-virtual/range {v3 .. v8}, Landroid/content/pm/PackageInstaller$Session;->openWrite(Ljava/lang/String;JJ)Ljava/io/OutputStream;

    move-result-object v3
    :try_end_47
    .catchall {:try_start_3d .. :try_end_47} :catchall_b6

    const-wide/16 v4, 0x0

    .line 572
    :cond_49
    :goto_49
    :try_start_49
    invoke-virtual {p1, v9}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    const/4 v8, 0x0

    if-eq v6, v7, :cond_5c

    .line 573
    if-lez v6, :cond_49

    .line 574
    invoke-virtual {v3, v9, v8, v6}, Ljava/io/OutputStream;->write([BII)V

    .line 575
    invoke-virtual {v2, v9, v8, v6}, Ljava/security/MessageDigest;->update([BII)V

    .line 576
    int-to-long v6, v6

    add-long/2addr v4, v6

    goto :goto_49

    .line 579
    :cond_5c
    invoke-virtual {v0, v3}, Landroid/content/pm/PackageInstaller$Session;->fsync(Ljava/io/OutputStream;)V
    :try_end_5f
    .catchall {:try_start_49 .. :try_end_5f} :catchall_b1

    .line 581
    :try_start_5f
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V
    :try_end_62
    .catchall {:try_start_5f .. :try_end_62} :catchall_b6

    .line 582
    nop

    .line 585
    :try_start_63
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_66
    .catch Ljava/lang/Exception; {:try_start_63 .. :try_end_66} :catch_67
    .catchall {:try_start_63 .. :try_end_66} :catchall_bd

    .line 587
    goto :goto_69

    .line 586
    :catch_67
    move-exception p1

    .line 588
    nop

    .line 589
    :goto_69
    :try_start_69
    invoke-virtual {v2}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    invoke-static {p1}, Lru/freedgi/moscow/transit/UpdateManager;->hex([B)Ljava/lang/String;

    move-result-object p1

    .line 590
    cmp-long p3, v4, p3

    if-nez p3, :cond_a9

    invoke-virtual {p2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_7c

    goto :goto_a9

    .line 595
    :cond_7c
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lru/freedgi/moscow/transit/InstallResultReceiver;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "ru.freedgi.moscow.transit.action.INSTALL_STATUS"

    .line 596
    invoke-virtual {p1, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 597
    nop

    .line 598
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x1f

    if-lt p2, p3, :cond_93

    .line 599
    const/high16 p2, 0xa000000

    goto :goto_95

    .line 598
    :cond_93
    const/high16 p2, 0x8000000

    .line 601
    :goto_95
    invoke-static {p0, v8, p1, p2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    .line 602
    invoke-virtual {p0}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/content/pm/PackageInstaller$Session;->commit(Landroid/content/IntentSender;)V
    :try_end_a0
    .catch Ljava/lang/Exception; {:try_start_69 .. :try_end_a0} :catch_c0
    .catchall {:try_start_69 .. :try_end_a0} :catchall_bd

    .line 603
    nop

    .line 612
    if-eqz v0, :cond_a8

    .line 614
    :try_start_a3
    invoke-virtual {v0}, Landroid/content/pm/PackageInstaller$Session;->close()V
    :try_end_a6
    .catch Ljava/lang/Exception; {:try_start_a3 .. :try_end_a6} :catch_a7

    .line 616
    goto :goto_a8

    .line 615
    :catch_a7
    move-exception p0

    .line 603
    :cond_a8
    :goto_a8
    return-object v1

    .line 591
    :cond_a9
    :goto_a9
    :try_start_a9
    invoke-static {v0}, Lru/freedgi/moscow/transit/UpdateManager;->abandonQuietly(Landroid/content/pm/PackageInstaller$Session;)V
    :try_end_ac
    .catch Ljava/lang/Exception; {:try_start_a9 .. :try_end_ac} :catch_c0
    .catchall {:try_start_a9 .. :try_end_ac} :catchall_bd

    .line 592
    nop

    .line 593
    :try_start_ad
    const-string p0, "\u0424\u0430\u0439\u043b \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437."
    :try_end_af
    .catch Ljava/lang/Exception; {:try_start_ad .. :try_end_af} :catch_c5
    .catchall {:try_start_ad .. :try_end_af} :catchall_c3

    .line 612
    nop

    .line 593
    return-object p0

    .line 581
    :catchall_b1
    move-exception p0

    :try_start_b2
    invoke-virtual {v3}, Ljava/io/OutputStream;->close()V

    .line 582
    throw p0
    :try_end_b6
    .catchall {:try_start_b2 .. :try_end_b6} :catchall_b6

    .line 584
    :catchall_b6
    move-exception p0

    .line 585
    :try_start_b7
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_ba
    .catch Ljava/lang/Exception; {:try_start_b7 .. :try_end_ba} :catch_bb
    .catchall {:try_start_b7 .. :try_end_ba} :catchall_bd

    .line 587
    goto :goto_bc

    .line 586
    :catch_bb
    move-exception p1

    .line 588
    :goto_bc
    :try_start_bc
    throw p0
    :try_end_bd
    .catch Ljava/lang/Exception; {:try_start_bc .. :try_end_bd} :catch_c0
    .catchall {:try_start_bc .. :try_end_bd} :catchall_bd

    .line 612
    :catchall_bd
    move-exception p0

    move-object v1, v0

    goto :goto_108

    .line 604
    :catch_c0
    move-exception p0

    move-object v1, v0

    goto :goto_c6

    .line 612
    :catchall_c3
    move-exception p0

    goto :goto_108

    .line 604
    :catch_c5
    move-exception p0

    .line 605
    :goto_c6
    if-eqz v1, :cond_cb

    .line 606
    :try_start_c8
    invoke-static {v1}, Lru/freedgi/moscow/transit/UpdateManager;->abandonQuietly(Landroid/content/pm/PackageInstaller$Session;)V

    .line 608
    :cond_cb
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 609
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0443"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 610
    if-eqz p0, :cond_f6

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_f6

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, ": "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_f8

    :cond_f6
    const-string p0, ""

    :goto_f8
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_100
    .catchall {:try_start_c8 .. :try_end_100} :catchall_c3

    .line 612
    if-eqz v1, :cond_107

    .line 614
    :try_start_102
    invoke-virtual {v1}, Landroid/content/pm/PackageInstaller$Session;->close()V
    :try_end_105
    .catch Ljava/lang/Exception; {:try_start_102 .. :try_end_105} :catch_106

    .line 616
    goto :goto_107

    .line 615
    :catch_106
    move-exception p1

    .line 609
    :cond_107
    :goto_107
    return-object p0

    .line 612
    :goto_108
    if-eqz v1, :cond_10f

    .line 614
    :try_start_10a
    invoke-virtual {v1}, Landroid/content/pm/PackageInstaller$Session;->close()V
    :try_end_10d
    .catch Ljava/lang/Exception; {:try_start_10a .. :try_end_10d} :catch_10e

    .line 616
    goto :goto_10f

    .line 615
    :catch_10e
    move-exception p1

    .line 618
    :cond_10f
    :goto_10f
    throw p0
.end method

.method private static toast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 841
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    .line 842
    return-void
.end method

.method private static toastUi(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 3

    .line 845
    new-instance v0, Lru/freedgi/moscow/transit/UpdateManager$14;

    invoke-direct {v0, p0, p1}, Lru/freedgi/moscow/transit/UpdateManager$14;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 850
    return-void
.end method

.method private static unregisterActiveReceiver()V
    .registers 2

    .line 762
    sget-object v0, Lru/freedgi/moscow/transit/UpdateManager;->activeReceiver:Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;

    .line 763
    const/4 v1, 0x0

    sput-object v1, Lru/freedgi/moscow/transit/UpdateManager;->activeReceiver:Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;

    .line 764
    if-eqz v0, :cond_a

    .line 765
    invoke-virtual {v0}, Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;->unregisterQuietly()V

    .line 767
    :cond_a
    return-void
.end method
