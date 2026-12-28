.class Lru/freedgi/moscow/transit/UpdateManager$11;
.super Ljava/lang/Object;
.source "UpdateManager.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/freedgi/moscow/transit/UpdateManager;->showAbout(Landroid/app/Activity;)V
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

    .line 781
    iput-object p1, p0, Lru/freedgi/moscow/transit/UpdateManager$11;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 783
    iget-object p1, p0, Lru/freedgi/moscow/transit/UpdateManager$11;->val$activity:Landroid/app/Activity;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lru/freedgi/moscow/transit/UpdateManager;->checkForUpdates(Landroid/app/Activity;Z)V

    .line 784
    return-void
.end method
