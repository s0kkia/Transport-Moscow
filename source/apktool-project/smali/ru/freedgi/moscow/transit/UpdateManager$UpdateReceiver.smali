.class final Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;
.super Landroid/content/BroadcastReceiver;
.source "UpdateManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/freedgi/moscow/transit/UpdateManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "UpdateReceiver"
.end annotation


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final downloadId:J


# direct methods
.method constructor <init>(Landroid/app/Activity;J)V
    .registers 4

    .line 856
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 857
    iput-object p1, p0, Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;->activity:Landroid/app/Activity;

    .line 858
    iput-wide p2, p0, Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;->downloadId:J

    .line 859
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    .line 862
    const-string p1, "extra_download_id"

    const-wide/16 v0, -0x1

    invoke-virtual {p2, p1, v0, v1}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide p1

    .line 863
    iget-wide v0, p0, Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;->downloadId:J

    cmp-long p1, p1, v0

    if-eqz p1, :cond_f

    .line 864
    return-void

    .line 866
    :cond_f
    invoke-virtual {p0}, Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;->unregisterQuietly()V

    .line 867
    # getter for: Lru/freedgi/moscow/transit/UpdateManager;->activeReceiver:Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;
    invoke-static {}, Lru/freedgi/moscow/transit/UpdateManager;->access$1500()Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;

    move-result-object p1

    if-ne p1, p0, :cond_1c

    .line 868
    const/4 p1, 0x0

    # setter for: Lru/freedgi/moscow/transit/UpdateManager;->activeReceiver:Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;
    invoke-static {p1}, Lru/freedgi/moscow/transit/UpdateManager;->access$1502(Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;)Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;

    .line 870
    :cond_1c
    iget-object p1, p0, Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_2b

    .line 871
    iget-object p1, p0, Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;->activity:Landroid/app/Activity;

    iget-wide v0, p0, Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;->downloadId:J

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->onDownloadComplete(Landroid/app/Activity;J)V
    invoke-static {p1, v0, v1}, Lru/freedgi/moscow/transit/UpdateManager;->access$1600(Landroid/app/Activity;J)V

    .line 873
    :cond_2b
    return-void
.end method

.method unregisterQuietly()V
    .registers 2

    .line 877
    :try_start_0
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$UpdateReceiver;->activity:Landroid/app/Activity;

    invoke-virtual {v0, p0}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    .line 879
    goto :goto_7

    .line 878
    :catch_6
    move-exception v0

    .line 880
    :goto_7
    return-void
.end method
