.class Lru/freedgi/moscow/transit/UpdateManager$8;
.super Ljava/lang/Object;
.source "UpdateManager.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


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

    .line 735
    iput-object p1, p0, Lru/freedgi/moscow/transit/UpdateManager$8;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .registers 2

    .line 737
    const/4 p1, 0x0

    # setter for: Lru/freedgi/moscow/transit/UpdateManager;->permissionDialogShowing:Z
    invoke-static {p1}, Lru/freedgi/moscow/transit/UpdateManager;->access$1302(Z)Z

    .line 738
    iget-object p1, p0, Lru/freedgi/moscow/transit/UpdateManager$8;->val$activity:Landroid/app/Activity;

    # invokes: Lru/freedgi/moscow/transit/UpdateManager;->clearPending(Landroid/app/Activity;)V
    invoke-static {p1}, Lru/freedgi/moscow/transit/UpdateManager;->access$1400(Landroid/app/Activity;)V

    .line 739
    return-void
.end method
