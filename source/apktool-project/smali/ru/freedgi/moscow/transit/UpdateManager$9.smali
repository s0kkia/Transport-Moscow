.class Lru/freedgi/moscow/transit/UpdateManager$9;
.super Ljava/lang/Object;
.source "UpdateManager.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/freedgi/moscow/transit/UpdateManager;->showPermissionDialog(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 561
    iput-object p1, p0, Lru/freedgi/moscow/transit/UpdateManager$9;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    const-string p1, "package:"

    const/4 p2, 0x0

    .line 563
    # setter for: Lru/freedgi/moscow/transit/UpdateManager;->permissionDialogShowing:Z
    invoke-static {p2}, Lru/freedgi/moscow/transit/UpdateManager;->access$902(Z)Z

    .line 565
    :try_start_6
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lru/freedgi/moscow/transit/UpdateManager$9;->val$activity:Landroid/app/Activity;

    .line 567
    invoke-virtual {p1}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p2, v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 568
    iget-object p1, p0, Lru/freedgi/moscow/transit/UpdateManager$9;->val$activity:Landroid/app/Activity;

    invoke-virtual {p1, p2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_29} :catch_2a

    goto :goto_36

    .line 570
    :catch_2a
    iget-object p1, p0, Lru/freedgi/moscow/transit/UpdateManager$9;->val$activity:Landroid/app/Activity;

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->clearPending(Landroid/app/Activity;)V
    invoke-static {p1}, Lru/freedgi/moscow/transit/UpdateManager;->access$1000(Landroid/app/Activity;)V

    .line 571
    iget-object p1, p0, Lru/freedgi/moscow/transit/UpdateManager$9;->val$activity:Landroid/app/Activity;

    const-string p2, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438. \u0420\u0430\u0437\u0440\u0435\u0448\u0438\u0442\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0443 \u0432\u0440\u0443\u0447\u043d\u0443\u044e."

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {p1, p2}, Lru/freedgi/moscow/transit/UpdateManager;->access$300(Landroid/content/Context;Ljava/lang/String;)V

    :goto_36
    return-void
.end method
