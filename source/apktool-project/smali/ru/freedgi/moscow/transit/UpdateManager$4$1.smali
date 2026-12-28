.class Lru/freedgi/moscow/transit/UpdateManager$4$1;
.super Ljava/lang/Object;
.source "UpdateManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/freedgi/moscow/transit/UpdateManager$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

.field final synthetic val$err:Ljava/lang/String;

.field final synthetic val$obj:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lru/freedgi/moscow/transit/UpdateManager$4;Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 136
    iput-object p1, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iput-object p2, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->val$obj:Lorg/json/JSONObject;

    iput-object p3, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->val$err:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    const-string v0, "\u041d\u0430\u0439\u0434\u0435\u043d\u043e \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435 "

    .line 138
    # getter for: Lru/freedgi/moscow/transit/UpdateManager;->CHECK_LOCK:Ljava/lang/Object;
    invoke-static {}, Lru/freedgi/moscow/transit/UpdateManager;->access$100()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    const/4 v2, 0x0

    .line 139
    :try_start_8
    # setter for: Lru/freedgi/moscow/transit/UpdateManager;->checking:Z
    invoke-static {v2}, Lru/freedgi/moscow/transit/UpdateManager;->access$202(Z)Z

    .line 140
    monitor-exit v1
    :try_end_c
    .catchall {:try_start_8 .. :try_end_c} :catchall_f7

    .line 141
    iget-object v1, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-object v1, v1, Lru/freedgi/moscow/transit/UpdateManager$4;->val$activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_17

    return-void

    .line 144
    :cond_17
    iget-object v1, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->val$obj:Lorg/json/JSONObject;

    if-nez v1, :cond_3a

    .line 145
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-boolean v0, v0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$manual:Z

    if-eqz v0, :cond_39

    .line 146
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-object v0, v0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$activity:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->val$err:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v0, v1}, Lru/freedgi/moscow/transit/UpdateManager;->access$300(Landroid/content/Context;Ljava/lang/String;)V

    :cond_39
    return-void

    .line 151
    :cond_3a
    :try_start_3a
    const-string v3, "versionCode"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    .line 152
    iget-object v2, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->val$obj:Lorg/json/JSONObject;

    const-string v3, "versionName"

    const-string v4, "version"

    const-string v5, ""

    .line 153
    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 152
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 154
    iget-object v3, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->val$obj:Lorg/json/JSONObject;

    const-string v4, "url"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 155
    iget-object v4, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->val$obj:Lorg/json/JSONObject;

    const-string v5, "sha256"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 156
    iget-object v5, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->val$obj:Lorg/json/JSONObject;

    const-string v6, "changelog"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 157
    iget-object v6, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-object v6, v6, Lru/freedgi/moscow/transit/UpdateManager$4;->val$activity:Landroid/app/Activity;

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->currentVersionCode(Landroid/content/Context;)I
    invoke-static {v6}, Lru/freedgi/moscow/transit/UpdateManager;->access$400(Landroid/content/Context;)I

    move-result v6

    if-le v1, v6, :cond_c5

    .line 159
    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->isAllowedUrl(Ljava/lang/String;)Z
    invoke-static {v3}, Lru/freedgi/moscow/transit/UpdateManager;->access$500(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b5

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->isValidSha(Ljava/lang/String;)Z
    invoke-static {v4}, Lru/freedgi/moscow/transit/UpdateManager;->access$600(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_85

    goto :goto_b5

    .line 166
    :cond_85
    iget-object v1, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-boolean v1, v1, Lru/freedgi/moscow/transit/UpdateManager$4;->val$silent:Z

    if-eqz v1, :cond_93

    .line 167
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-object v0, v0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$activity:Landroid/app/Activity;

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->showUpdateDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v2, v5, v3, v4}, Lru/freedgi/moscow/transit/UpdateManager;->access$700(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_f6

    .line 169
    :cond_93
    iget-object v1, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-object v1, v1, Lru/freedgi/moscow/transit/UpdateManager$4;->val$activity:Landroid/app/Activity;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ". \u0421\u043a\u0430\u0447\u0438\u0432\u0430\u0435\u043c\u2026"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v1, v0}, Lru/freedgi/moscow/transit/UpdateManager;->access$300(Landroid/content/Context;Ljava/lang/String;)V

    .line 171
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-object v0, v0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$activity:Landroid/app/Activity;

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->startDownload(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v3, v2, v4}, Lru/freedgi/moscow/transit/UpdateManager;->access$800(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_f6

    .line 160
    :cond_b5
    :goto_b5
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-boolean v0, v0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$manual:Z

    if-eqz v0, :cond_c4

    .line 161
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-object v0, v0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$activity:Landroid/app/Activity;

    const-string v1, "\u0412 \u0434\u0430\u043d\u043d\u044b\u0445 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u043d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u0441\u0441\u044b\u043b\u043a\u0438 \u0438\u043b\u0438 SHA-256"

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v0, v1}, Lru/freedgi/moscow/transit/UpdateManager;->access$300(Landroid/content/Context;Ljava/lang/String;)V

    :cond_c4
    return-void

    .line 173
    :cond_c5
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-boolean v0, v0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$manual:Z

    if-eqz v0, :cond_f6

    .line 174
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-object v0, v0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$activity:Landroid/app/Activity;

    const-string v1, "\u0423 \u0432\u0430\u0441 \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u044f\u044f \u0432\u0435\u0440\u0441\u0438\u044f 4.4"

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v0, v1}, Lru/freedgi/moscow/transit/UpdateManager;->access$300(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_d4
    .catch Ljava/lang/Exception; {:try_start_3a .. :try_end_d4} :catch_d5

    goto :goto_f6

    :catch_d5
    move-exception v0

    .line 177
    iget-object v1, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-boolean v1, v1, Lru/freedgi/moscow/transit/UpdateManager$4;->val$manual:Z

    if-eqz v1, :cond_f6

    .line 178
    iget-object v1, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-object v1, v1, Lru/freedgi/moscow/transit/UpdateManager$4;->val$activity:Landroid/app/Activity;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u041e\u0448\u0438\u0431\u043a\u0430 \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0438 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v1, v0}, Lru/freedgi/moscow/transit/UpdateManager;->access$300(Landroid/content/Context;Ljava/lang/String;)V

    :cond_f6
    :goto_f6
    return-void

    :catchall_f7
    move-exception v0

    .line 140
    :try_start_f8
    monitor-exit v1
    :try_end_f9
    .catchall {:try_start_f8 .. :try_end_f9} :catchall_f7

    throw v0
.end method
