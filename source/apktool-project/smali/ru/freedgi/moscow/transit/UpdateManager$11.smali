.class Lru/freedgi/moscow/transit/UpdateManager$11;
.super Ljava/lang/Object;
.source "UpdateManager.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/freedgi/moscow/transit/UpdateManager;->attachMenu(Landroid/app/Activity;Landroid/widget/LinearLayout;)V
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

    .line 640
    iput-object p1, p0, Lru/freedgi/moscow/transit/UpdateManager$11;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 642
    iget-object p1, p0, Lru/freedgi/moscow/transit/UpdateManager$11;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lru/freedgi/moscow/transit/UpdateManager;->showAbout(Landroid/app/Activity;)V

    .line 643
    return-void
.end method
