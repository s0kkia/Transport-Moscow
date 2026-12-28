.class public final Lru/freedgi/moscow/transit/InstallResultReceiver;
.super Landroid/content/BroadcastReceiver;
.source "InstallResultReceiver.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 10
    invoke-static {p1, p2}, Lru/freedgi/moscow/transit/UpdateManager;->handleInstallResult(Landroid/content/Context;Landroid/content/Intent;)V

    .line 11
    return-void
.end method
