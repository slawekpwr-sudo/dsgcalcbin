.class public Lio/rong/push/platform/RongFirebaseInstanceIDService;
.super Lcom/google/firebase/iid/FirebaseInstanceIdService;
.source "RongFirebaseInstanceIDService.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "RongFirebaseInstanceIDService"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Lcom/google/firebase/iid/FirebaseInstanceIdService;-><init>()V

    return-void
.end method


# virtual methods
.method public onTokenRefresh()V
    .locals 3

    const-string v0, "RongFirebaseInstanceIDService"

    const-string v1, "Refreshed token"

    .line 23
    invoke-static {v0, v1}, Lio/rong/push/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lio/rong/push/core/PushRegistrationService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "pushType"

    const-string v2, "FCM"

    .line 25
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 26
    invoke-virtual {p0}, Lio/rong/push/platform/RongFirebaseInstanceIDService;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lio/rong/push/core/PushRegistrationService;->enqueueWork(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method
