.class public Lio/rong/imlib/ReConnectService;
.super Lio/rong/imlib/RongJobIntentService;
.source "ReConnectService.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ReConnectService"

.field private static final UNIQUE_JOB_ID:I = 0x133c976


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Lio/rong/imlib/RongJobIntentService;-><init>()V

    return-void
.end method

.method public static enqueueWork(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 16
    :try_start_0
    const-class v0, Lio/rong/imlib/ReConnectService;

    const v1, 0x133c976

    invoke-static {p0, v0, v1, p1}, Lio/rong/imlib/ReConnectService;->enqueueWork(Landroid/content/Context;Ljava/lang/Class;ILandroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 18
    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "ReConnectService"

    invoke-static {p1, p0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method


# virtual methods
.method protected onHandleWork(Landroid/content/Intent;)V
    .locals 1

    .line 24
    invoke-virtual {p1}, Landroid/content/Intent;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ReConnectService"

    invoke-static {v0, p1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 25
    invoke-static {p1}, Lio/rong/imlib/RongIMClient;->reconnectServer(Lio/rong/imlib/RongIMClient$ConnectCallback;)V

    return-void
.end method
