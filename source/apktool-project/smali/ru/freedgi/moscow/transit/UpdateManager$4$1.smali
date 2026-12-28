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
    .registers 8

    .line 138
    # getter for: Lru/freedgi/moscow/transit/UpdateManager;->CHECK_LOCK:Ljava/lang/Object;
    invoke-static {}, Lru/freedgi/moscow/transit/UpdateManager;->access$100()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 139
    const/4 v1, 0x0

    :try_start_6
    # setter for: Lru/freedgi/moscow/transit/UpdateManager;->checking:Z
    invoke-static {v1}, Lru/freedgi/moscow/transit/UpdateManager;->access$202(Z)Z

    .line 140
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_107

    .line 141
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-object v0, v0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 142
    return-void

    .line 144
    :cond_15
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->val$obj:Lorg/json/JSONObject;

    if-nez v0, :cond_3c

    .line 145
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-boolean v0, v0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$manual:Z

    if-eqz v0, :cond_3b

    .line 146
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-object v0, v0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$activity:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->val$err:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v0, v1}, Lru/freedgi/moscow/transit/UpdateManager;->access$300(Landroid/content/Context;Ljava/lang/String;)V

    .line 148
    :cond_3b
    return-void

    .line 151
    :cond_3c
    :try_start_3c
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->val$obj:Lorg/json/JSONObject;

    const-string v2, "versionCode"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 152
    iget-object v1, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->val$obj:Lorg/json/JSONObject;

    const-string v2, "versionName"

    iget-object v3, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->val$obj:Lorg/json/JSONObject;

    const-string v4, "version"

    const-string v5, ""

    .line 153
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 152
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 154
    iget-object v2, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->val$obj:Lorg/json/JSONObject;

    const-string v3, "url"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 155
    iget-object v3, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->val$obj:Lorg/json/JSONObject;

    const-string v4, "sha256"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 156
    iget-object v4, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->val$obj:Lorg/json/JSONObject;

    const-string v5, "changelog"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 157
    iget-object v5, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-object v5, v5, Lru/freedgi/moscow/transit/UpdateManager$4;->val$activity:Landroid/app/Activity;

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->currentVersionCode(Landroid/content/Context;)I
    invoke-static {v5}, Lru/freedgi/moscow/transit/UpdateManager;->access$400(Landroid/content/Context;)I

    move-result v5

    .line 158
    if-le v0, v5, :cond_d1

    .line 159
    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->isAllowedUrl(Ljava/lang/String;)Z
    invoke-static {v2}, Lru/freedgi/moscow/transit/UpdateManager;->access$500(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c1

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->isValidSha(Ljava/lang/String;)Z
    invoke-static {v3}, Lru/freedgi/moscow/transit/UpdateManager;->access$600(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8b

    goto :goto_c1

    .line 166
    :cond_8b
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-boolean v0, v0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$silent:Z

    if-eqz v0, :cond_99

    .line 167
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-object v0, v0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$activity:Landroid/app/Activity;

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->showUpdateDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v1, v4, v2, v3}, Lru/freedgi/moscow/transit/UpdateManager;->access$700(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_e0

    .line 169
    :cond_99
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-object v0, v0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$activity:Landroid/app/Activity;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u041d\u0430\u0439\u0434\u0435\u043d\u043e \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ". \u0421\u043a\u0430\u0447\u0438\u0432\u0430\u0435\u043c\u2026"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v0, v4}, Lru/freedgi/moscow/transit/UpdateManager;->access$300(Landroid/content/Context;Ljava/lang/String;)V

    .line 171
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-object v0, v0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$activity:Landroid/app/Activity;

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->startDownload(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v0, v2, v1, v3}, Lru/freedgi/moscow/transit/UpdateManager;->access$800(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_e0

    .line 160
    :cond_c1
    :goto_c1
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-boolean v0, v0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$manual:Z

    if-eqz v0, :cond_d0

    .line 161
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-object v0, v0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$activity:Landroid/app/Activity;

    const-string v1, "\u0412 \u0434\u0430\u043d\u043d\u044b\u0445 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u043d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u0441\u0441\u044b\u043b\u043a\u0438 \u0438\u043b\u0438 SHA-256"

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v0, v1}, Lru/freedgi/moscow/transit/UpdateManager;->access$300(Landroid/content/Context;Ljava/lang/String;)V

    .line 164
    :cond_d0
    return-void

    .line 173
    :cond_d1
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-boolean v0, v0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$manual:Z

    if-eqz v0, :cond_e0

    .line 174
    iget-object v0, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-object v0, v0, Lru/freedgi/moscow/transit/UpdateManager$4;->val$activity:Landroid/app/Activity;

    const-string v1, "\u0423 \u0432\u0430\u0441 \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u044f\u044f \u0432\u0435\u0440\u0441\u0438\u044f 4.5"

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v0, v1}, Lru/freedgi/moscow/transit/UpdateManager;->access$300(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_e0
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_e0} :catch_e1

    .line 180
    :cond_e0
    :goto_e0
    goto :goto_106

    .line 176
    :catch_e1
    move-exception v0

    .line 177
    iget-object v1, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-boolean v1, v1, Lru/freedgi/moscow/transit/UpdateManager$4;->val$manual:Z

    if-eqz v1, :cond_106

    .line 178
    iget-object v1, p0, Lru/freedgi/moscow/transit/UpdateManager$4$1;->this$0:Lru/freedgi/moscow/transit/UpdateManager$4;

    iget-object v1, v1, Lru/freedgi/moscow/transit/UpdateManager$4;->val$activity:Landroid/app/Activity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041e\u0448\u0438\u0431\u043a\u0430 \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0438 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {v1, v0}, Lru/freedgi/moscow/transit/UpdateManager;->access$300(Landroid/content/Context;Ljava/lang/String;)V

    .line 181
    :cond_106
    :goto_106
    return-void

    .line 140
    :catchall_107
    move-exception v1

    :try_start_108
    monitor-exit v0
    :try_end_109
    .catchall {:try_start_108 .. :try_end_109} :catchall_107

    throw v1
.end method
