.class Lru/freedgi/moscow/transit/UpdateManager$4;
.super Ljava/lang/Object;
.source "UpdateManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/freedgi/moscow/transit/UpdateManager;->checkForUpdates(Landroid/app/Activity;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$manual:Z

.field final synthetic val$silent:Z


# direct methods
.method constructor <init>(Landroid/app/Activity;ZZ)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 129
    iput-object p1, p0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$activity:Landroid/app/Activity;

    iput-boolean p2, p0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$manual:Z

    iput-boolean p3, p0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$silent:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 131
    nop

    .line 132
    nop

    .line 134
    const/4 v0, 0x0

    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://raw.githubusercontent.com/s0kkia/Transport-Moscow/main/version.json?t="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->fetchJson(Ljava/lang/String;)Lorg/json/JSONObject;
    invoke-static {v1}, Lru/freedgi/moscow/transit/UpdateManager;->access$000(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_1e} :catch_22

    .line 140
    move-object v4, v1

    move-object v1, v0

    move-object v0, v4

    goto :goto_3a

    .line 135
    :catch_22
    move-exception v1

    .line 136
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 137
    if-eqz v2, :cond_32

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_30

    goto :goto_32

    :cond_30
    move-object v1, v2

    goto :goto_3a

    .line 138
    :cond_32
    :goto_32
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    .line 141
    :goto_3a
    nop

    .line 142
    nop

    .line 143
    iget-object v2, p0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$activity:Landroid/app/Activity;

    new-instance v3, Lru/freedgi/moscow/transit/UpdateManager$4$1;

    invoke-direct {v3, p0, v0, v1}, Lru/freedgi/moscow/transit/UpdateManager$4$1;-><init>(Lru/freedgi/moscow/transit/UpdateManager$4;Lorg/json/JSONObject;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 190
    return-void
.end method
