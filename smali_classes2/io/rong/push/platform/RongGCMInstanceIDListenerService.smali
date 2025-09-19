.class public Lio/rong/push/platform/RongGCMInstanceIDListenerService;
.super Lcom/google/android/gms/iid/InstanceIDListenerService;
.source "RongGCMInstanceIDListenerService.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Lcom/google/android/gms/iid/InstanceIDListenerService;-><init>()V

    return-void
.end method


# virtual methods
.method public onTokenRefresh()V
    .locals 3

    .line 16
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lio/rong/push/core/PushRegistrationService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "pushType"

    const-string v2, "GCM"

    .line 17
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 18
    invoke-virtual {p0}, Lio/rong/push/platform/RongGCMInstanceIDListenerService;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lio/rong/push/core/PushRegistrationService;->enqueueWork(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method
