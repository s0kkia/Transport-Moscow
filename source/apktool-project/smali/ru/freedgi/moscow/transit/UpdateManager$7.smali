.class Lru/freedgi/moscow/transit/UpdateManager$7;
.super Ljava/lang/Object;
.source "UpdateManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/freedgi/moscow/transit/UpdateManager;->finishDownload(Landroid/app/Activity;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$dm:Landroid/app/DownloadManager;

.field final synthetic val$id:J

.field final synthetic val$sha:Ljava/lang/String;

.field final synthetic val$size:J

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;JLandroid/app/Activity;Landroid/app/DownloadManager;J)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 486
    iput-object p1, p0, Lru/freedgi/moscow/transit/UpdateManager$7;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lru/freedgi/moscow/transit/UpdateManager$7;->val$uri:Landroid/net/Uri;

    iput-object p3, p0, Lru/freedgi/moscow/transit/UpdateManager$7;->val$sha:Ljava/lang/String;

    iput-wide p4, p0, Lru/freedgi/moscow/transit/UpdateManager$7;->val$size:J

    iput-object p6, p0, Lru/freedgi/moscow/transit/UpdateManager$7;->val$activity:Landroid/app/Activity;

    iput-object p7, p0, Lru/freedgi/moscow/transit/UpdateManager$7;->val$dm:Landroid/app/DownloadManager;

    iput-wide p8, p0, Lru/freedgi/moscow/transit/UpdateManager$7;->val$id:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 488
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$7;->val$context:Landroid/content/Context;

    iget-object v1, p0, Lru/freedgi/moscow/transit/UpdateManager$7;->val$uri:Landroid/net/Uri;

    iget-object v2, p0, Lru/freedgi/moscow/transit/UpdateManager$7;->val$sha:Ljava/lang/String;

    iget-wide v3, p0, Lru/freedgi/moscow/transit/UpdateManager$7;->val$size:J

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->startInstallSession(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;J)Ljava/lang/String;
    invoke-static {v0, v1, v2, v3, v4}, Lru/freedgi/moscow/transit/UpdateManager;->access$900(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v0

    .line 489
    const/4 v1, 0x0

    if-eqz v0, :cond_1d

    .line 490
    # setter for: Lru/freedgi/moscow/transit/UpdateManager;->installInProgress:Z
    invoke-static {v1}, Lru/freedgi/moscow/transit/UpdateManager;->access$1002(Z)Z

    .line 491
    iget-object v1, p0, Lru/freedgi/moscow/transit/UpdateManager$7;->val$activity:Landroid/app/Activity;

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->clearDownload(Landroid/app/Activity;)V
    invoke-static {v1}, Lru/freedgi/moscow/transit/UpdateManager;->access$1100(Landroid/app/Activity;)V

    .line 492
    iget-object v1, p0, Lru/freedgi/moscow/transit/UpdateManager$7;->val$activity:Landroid/app/Activity;

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->toastUi(Landroid/app/Activity;Ljava/lang/String;)V
    invoke-static {v1, v0}, Lru/freedgi/moscow/transit/UpdateManager;->access$1200(Landroid/app/Activity;Ljava/lang/String;)V

    .line 493
    return-void

    .line 496
    :cond_1d
    :try_start_1d
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$7;->val$dm:Landroid/app/DownloadManager;

    const/4 v2, 0x1

    new-array v2, v2, [J

    iget-wide v3, p0, Lru/freedgi/moscow/transit/UpdateManager$7;->val$id:J

    aput-wide v3, v2, v1

    invoke-virtual {v0, v2}, Landroid/app/DownloadManager;->remove([J)I
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_29} :catch_2a

    .line 498
    goto :goto_2b

    .line 497
    :catch_2a
    move-exception v0

    .line 499
    :goto_2b
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$7;->val$activity:Landroid/app/Activity;

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->clearDownload(Landroid/app/Activity;)V
    invoke-static {v0}, Lru/freedgi/moscow/transit/UpdateManager;->access$1100(Landroid/app/Activity;)V

    .line 500
    return-void
.end method
