.class Lru/freedgi/moscow/transit/UpdateManager$12;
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

    .line 792
    iput-object p1, p0, Lru/freedgi/moscow/transit/UpdateManager$12;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 794
    iget-object p1, p0, Lru/freedgi/moscow/transit/UpdateManager$12;->val$activity:Landroid/app/Activity;

    invoke-static {p1}, Lru/freedgi/moscow/transit/UpdateManager;->showAbout(Landroid/app/Activity;)V

    .line 795
    return-void
.end method
