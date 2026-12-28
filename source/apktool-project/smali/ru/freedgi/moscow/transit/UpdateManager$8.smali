.class Lru/freedgi/moscow/transit/UpdateManager$8;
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

    .line 577
    iput-object p1, p0, Lru/freedgi/moscow/transit/UpdateManager$8;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 579
    const/4 p1, 0x0

    # setter for: Lru/freedgi/moscow/transit/UpdateManager;->permissionDialogShowing:Z
    invoke-static {p1}, Lru/freedgi/moscow/transit/UpdateManager;->access$902(Z)Z

    .line 580
    iget-object p1, p0, Lru/freedgi/moscow/transit/UpdateManager$8;->val$activity:Landroid/app/Activity;

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->clearPending(Landroid/app/Activity;)V
    invoke-static {p1}, Lru/freedgi/moscow/transit/UpdateManager;->access$1000(Landroid/app/Activity;)V

    .line 581
    return-void
.end method
