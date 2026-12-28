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

    .line 122
    iput-object p1, p0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$activity:Landroid/app/Activity;

    iput-boolean p2, p0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$manual:Z

    iput-boolean p3, p0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$silent:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    const-string v0, "https://raw.githubusercontent.com/s0kkia/Transport-Moscow/main/version.json?t="

    const/4 v1, 0x0

    .line 127
    :try_start_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->fetchJson(Ljava/lang/String;)Lorg/json/JSONObject;
    invoke-static {v0}, Lru/freedgi/moscow/transit/UpdateManager;->access$000(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_18} :catch_1c

    move-object v5, v1

    move-object v1, v0

    move-object v0, v5

    goto :goto_34

    :catch_1c
    move-exception v0

    .line 129
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2c

    .line 130
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_2a

    goto :goto_2c

    :cond_2a
    move-object v0, v2

    goto :goto_34

    .line 131
    :cond_2c
    :goto_2c
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 136
    :goto_34
    iget-object v2, p0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$activity:Landroid/app/Activity;

    new-instance v3, Lru/freedgi/moscow/transit/UpdateManager$4$1;

    invoke-direct {v3, p0, v1, v0}, Lru/freedgi/moscow/transit/UpdateManager$4$1;-><init>(Lru/freedgi/moscow/transit/UpdateManager$4;Lorg/json/JSONObject;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
