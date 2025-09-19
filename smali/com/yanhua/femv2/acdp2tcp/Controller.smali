.class public Lcom/yanhua/femv2/acdp2tcp/Controller;
.super Ljava/lang/Object;
.source "Controller.java"

# interfaces
.implements Lcom/my/timer/MyTimer$TimeoutCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/acdp2tcp/Controller$CurrentConnectModeListener;
    }
.end annotation


# static fields
.field public static final LISTENER_1:Ljava/lang/String; = "udpprocessor"

.field public static final LISTENER_2:Ljava/lang/String; = "SerialPortDataCilent"

.field public static final LISTENER_3:Ljava/lang/String; = "HexEditorActivity"

.field private static final TAG:Ljava/lang/String; = "Controller"

.field private static instance:Lcom/yanhua/femv2/acdp2tcp/Controller;


# instance fields
.field public disConnectType:I

.field public isExecutionOfBusiness:Z

.field public isSuccessDev2Js:Z

.field public listenerMap:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private mCodeSendArray:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Lcom/yanhua/femv2/acdp2tcp/SendDataObject;",
            ">;"
        }
    .end annotation
.end field

.field private mCurrentConnectMode:I

.field public mIsAfterBusiness:Z

.field public mIsBeforeBusiness:Z

.field public mIsStartBusiness:Z

.field private mTimeoutId:J

.field private myTimer:Lcom/my/timer/MyTimer;

.field public notifyconnect:Z

.field public taskList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/business/FlowStep;",
            ">;"
        }
    .end annotation
.end field

.field private timerId:J

.field public workConnectIconType:I


# direct methods
.method private constructor <init>()V
    .locals 3

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 50
    iput-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mIsBeforeBusiness:Z

    .line 52
    iput-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mIsStartBusiness:Z

    .line 55
    iput-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mIsAfterBusiness:Z

    .line 58
    iput-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->isExecutionOfBusiness:Z

    const/16 v1, 0x15

    .line 61
    iput v1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mCurrentConnectMode:I

    .line 63
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->listenerMap:Ljava/util/LinkedHashMap;

    .line 65
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->taskList:Ljava/util/List;

    .line 66
    iput-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->notifyconnect:Z

    .line 68
    iput-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->isSuccessDev2Js:Z

    .line 69
    new-instance v0, Landroid/util/LongSparseArray;

    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mCodeSendArray:Landroid/util/LongSparseArray;

    const/4 v0, -0x1

    .line 70
    iput v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->workConnectIconType:I

    .line 76
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mTimeoutId:J

    .line 79
    new-instance v0, Lcom/my/timer/MyTimer;

    const/4 v1, 0x1

    const/16 v2, 0x14

    invoke-direct {v0, v1, p0, v2}, Lcom/my/timer/MyTimer;-><init>(ILjava/lang/Object;I)V

    iput-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->myTimer:Lcom/my/timer/MyTimer;

    return-void
.end method

.method public static getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;
    .locals 2

    .line 84
    sget-object v0, Lcom/yanhua/femv2/acdp2tcp/Controller;->instance:Lcom/yanhua/femv2/acdp2tcp/Controller;

    if-nez v0, :cond_1

    .line 85
    const-class v0, Lcom/yanhua/femv2/acdp2tcp/Controller;

    monitor-enter v0

    .line 86
    :try_start_0
    sget-object v1, Lcom/yanhua/femv2/acdp2tcp/Controller;->instance:Lcom/yanhua/femv2/acdp2tcp/Controller;

    if-nez v1, :cond_0

    .line 87
    new-instance v1, Lcom/yanhua/femv2/acdp2tcp/Controller;

    invoke-direct {v1}, Lcom/yanhua/femv2/acdp2tcp/Controller;-><init>()V

    sput-object v1, Lcom/yanhua/femv2/acdp2tcp/Controller;->instance:Lcom/yanhua/femv2/acdp2tcp/Controller;

    .line 89
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 92
    :cond_1
    :goto_0
    sget-object v0, Lcom/yanhua/femv2/acdp2tcp/Controller;->instance:Lcom/yanhua/femv2/acdp2tcp/Controller;

    return-object v0
.end method

.method private parseContent(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 591
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "\n"

    const-string v1, "<br>"

    .line 592
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method private sendAndroidBroadcast(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 1

    .line 177
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 178
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    if-eqz p2, :cond_0

    .line 180
    invoke-virtual {v0, p2}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 181
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/common/AppContext;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public changeCHVersion(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V
    .locals 2

    .line 597
    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/support/LanguageChange;->isNeedChangeLang(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 598
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/common/AppContext;->currentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Lcom/yanhua/femv2/acdp2tcp/Controller$7;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/acdp2tcp/Controller$7;-><init>(Lcom/yanhua/femv2/acdp2tcp/Controller;Lcom/yanhua/femv2/device/mode/DeviceInfo;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public changeCurrentVersionMode(I)V
    .locals 0

    .line 137
    iput p1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mCurrentConnectMode:I

    return-void
.end method

.method public cleanAllTask()V
    .locals 2

    const-string v0, "Controller"

    const-string v1, "cleanAllTask()\uff1a\u9000\u51fa\u4e1a\u52a1\u6e05\u7a7a\u6240\u6709\u6807\u5fd7"

    .line 402
    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 403
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->taskList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 404
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mCodeSendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Landroid/util/LongSparseArray;->clear()V

    const/4 v0, 0x0

    .line 405
    iput-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->isSuccessDev2Js:Z

    .line 406
    iput-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mIsStartBusiness:Z

    .line 407
    iput-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->isExecutionOfBusiness:Z

    return-void
.end method

.method public cleanAlreadySendArray()V
    .locals 2

    const-string v0, "Controller"

    const-string v1, "cleanAlreadySendArray()\uff1a\u6267\u884c\u5b8c\u4e1a\u52a1\uff0c\u6e05\u7a7a\u5f85\u53d1\u9001\u7f13\u5b58\u6570\u636e"

    .line 411
    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 412
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mCodeSendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Landroid/util/LongSparseArray;->clear()V

    return-void
.end method

.method public cleanConnectModeListener()V
    .locals 1

    .line 438
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->listenerMap:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    return-void
.end method

.method public connect_ACDP2_Net_6002_6004(Ljava/lang/String;)V
    .locals 2

    const-string v0, "Controller"

    const-string/jumbo v1, "\u521b\u5efa\u65e0\u7ebftcp\u8fde\u63a56002&6004"

    .line 189
    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 193
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    iput-object p1, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    .line 194
    invoke-static {}, Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;->getInstance()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/acdp2tcp/Controller$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/acdp2tcp/Controller$2;-><init>(Lcom/yanhua/femv2/acdp2tcp/Controller;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public connect_ACDP2_SerialPort(Ljava/lang/String;)V
    .locals 2

    const-string v0, "Controller"

    const-string/jumbo v1, "\u521b\u5efa\u6709\u7ebf\u8fde\u63a5"

    .line 218
    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 222
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    iput-object p1, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    .line 223
    invoke-static {}, Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;->getInstance()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/acdp2tcp/Controller$3;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/acdp2tcp/Controller$3;-><init>(Lcom/yanhua/femv2/acdp2tcp/Controller;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public dismissProcessState()V
    .locals 3

    .line 146
    invoke-static {}, Lcom/yanhua/femv2/utils/DialogUtils;->getInstance()Lcom/yanhua/femv2/utils/DialogUtils;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/utils/DialogUtils;->hideTip()V

    .line 148
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->myTimer:Lcom/my/timer/MyTimer;

    if-eqz v0, :cond_0

    .line 149
    iget-wide v1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mTimeoutId:J

    invoke-virtual {v0, v1, v2}, Lcom/my/timer/MyTimer;->cancel(J)V

    :cond_0
    return-void
.end method

.method public getCurrentConnectMode()I
    .locals 1

    .line 418
    iget v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mCurrentConnectMode:I

    return v0
.end method

.method public getNetWorkConnectIcon()I
    .locals 1

    .line 472
    iget v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->workConnectIconType:I

    return v0
.end method

.method public isShowWifiDisconnectTip()V
    .locals 2

    .line 479
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->notifyconnect:Z

    if-nez v0, :cond_0

    .line 480
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->isExecutionOfBusiness:Z

    if-eqz v0, :cond_0

    const-string v0, "Controller"

    const-string v1, "isShowWifiDisconnectTip()\uff1a\u663e\u793awifi\u65ad\u5f00\u5bf9\u8bdd\u6846"

    .line 481
    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 482
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->wifiDisConnectTip(Z)V

    :cond_0
    return-void
.end method

.method public isStartTask()Z
    .locals 4

    .line 387
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->taskList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_1

    const/4 v0, 0x0

    .line 388
    :goto_0
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->taskList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 389
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->taskList:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    sget-object v3, Lcom/yanhua/femv2/device/business/FlowStep;->QUERY_DEVICE_REQ:Lcom/yanhua/femv2/device/business/FlowStep;

    if-ne v2, v3, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public myTimeoutCallback(J)V
    .locals 2

    const-string p1, "Controller"

    const-string p2, "-------myTimeoutCallback------->"

    .line 159
    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo p2, "\u8fde\u63a5\u8d85\u65f6\uff0c\u91cd\u65b0\u5f39\u6846\u8fde\u63a5"

    .line 160
    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->myTimer:Lcom/my/timer/MyTimer;

    iget-wide v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mTimeoutId:J

    invoke-virtual {p1, v0, v1}, Lcom/my/timer/MyTimer;->cancel(J)V

    .line 163
    invoke-virtual {p0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->dismissProcessState()V

    .line 164
    iget p1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->disConnectType:I

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    .line 165
    invoke-virtual {p0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->usbDisConnectTip()V

    goto :goto_0

    .line 167
    :cond_0
    sget-boolean p1, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->connected:Z

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    .line 168
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->wifiDisConnectTip(Z)V

    goto :goto_0

    .line 170
    :cond_1
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/acdp2tcp/Controller;->wifiDisConnectTip(Z)V

    :goto_0
    return-void
.end method

.method public registerCurrentConnectModeListener(Ljava/lang/String;Lcom/yanhua/femv2/acdp2tcp/Controller$CurrentConnectModeListener;)V
    .locals 1

    .line 430
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->listenerMap:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public resend_ACDP2_Net_data()V
    .locals 6

    const-string v0, "Controller"

    const-string v1, "resend_ACDP2_Net_data()\uff1a\u65e0\u7ebf\u6a21\u5f0f\u91cd\u65b0\u53d1\u9001\u6570\u636e"

    .line 243
    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 244
    iget v1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mCurrentConnectMode:I

    const/16 v2, 0x15

    if-eq v1, v2, :cond_0

    return-void

    .line 248
    :cond_0
    iget-boolean v1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mIsBeforeBusiness:Z

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mIsStartBusiness:Z

    if-eqz v1, :cond_6

    .line 249
    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mCodeSendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->size()I

    move-result v1

    if-lez v1, :cond_6

    .line 250
    iget-boolean v1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mIsStartBusiness:Z

    if-eqz v1, :cond_2

    .line 251
    iget-boolean v1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->isSuccessDev2Js:Z

    if-nez v1, :cond_2

    .line 253
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/device/mode/Request2Js;

    const/16 v2, 0x3ed

    const/4 v3, 0x0

    const-string v4, "ServerReady"

    invoke-direct {v1, v2, v4, v3}, Lcom/yanhua/femv2/device/mode/Request2Js;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void

    .line 258
    :cond_2
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mCodeSendArray:Landroid/util/LongSparseArray;

    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mCodeSendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v2}, Landroid/util/LongSparseArray;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;

    const/4 v2, 0x6

    .line 259
    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->setSendCount(I)V

    .line 260
    invoke-virtual {v1}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getBuffer()[B

    move-result-object v2

    .line 261
    invoke-virtual {v1}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getSendType()I

    move-result v4

    const/16 v5, 0x2712

    if-ne v4, v5, :cond_4

    .line 263
    aget-byte v0, v2, v3

    const/16 v4, 0x5a

    if-ne v0, v4, :cond_3

    .line 265
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient_ACPD2_6002:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V

    goto :goto_0

    .line 268
    :cond_3
    aput-byte v4, v2, v3

    .line 269
    array-length v0, v2

    sub-int/2addr v0, v3

    const/4 v4, 0x0

    array-length v5, v2

    sub-int/2addr v5, v3

    invoke-static {v2, v4, v5}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->checksum([BII)B

    move-result v3

    aput-byte v3, v2, v0

    .line 270
    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->setBuffer([B)V

    .line 271
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V

    goto :goto_0

    .line 275
    :cond_4
    invoke-virtual {v1}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getSendType()I

    move-result v2

    const/16 v3, 0x1772

    if-ne v2, v3, :cond_5

    const-string v2, "resend_ACDP2_Net_data()\uff1a\u7f51\u7edc\u5207\u6362\u6a21\u5f0f\u6ca1\u5207\u6362\uff0c\u4f9d\u7136\u4e3a\u65e0\u7ebf\u6a21\u5f0f\u5e27\u5934\u5904\u7406\u518d\u91cd\u65b0\u53d1\u9001\u6570\u636e\uff0c\u4f7f\u7528\u7684\u7aef\u53e3\u4e3a\uff1a6002"

    .line 276
    invoke-static {v0, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 277
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient_ACPD2_6002:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V

    goto :goto_0

    .line 279
    :cond_5
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_6
    :goto_0
    return-void
.end method

.method public resend_ACDP2_SerialPort_data()V
    .locals 6

    const-string v0, "Controller"

    const-string v1, "resend_ACDP2_SerialPort_data()\uff1a\u4e32\u53e3\u91cd\u65b0\u53d1\u9001\u6570\u636e"

    .line 295
    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 296
    iget v1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mCurrentConnectMode:I

    const/16 v2, 0x16

    if-eq v1, v2, :cond_0

    return-void

    .line 300
    :cond_0
    iget-boolean v1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mIsStartBusiness:Z

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mIsBeforeBusiness:Z

    if-eqz v1, :cond_4

    .line 301
    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mCodeSendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->size()I

    move-result v1

    if-lez v1, :cond_4

    .line 302
    iget-boolean v1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mIsStartBusiness:Z

    if-eqz v1, :cond_2

    .line 303
    iget-boolean v1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->isSuccessDev2Js:Z

    if-nez v1, :cond_2

    .line 305
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/device/mode/Request2Js;

    const/16 v2, 0x3ed

    const/4 v3, 0x0

    const-string v4, "ServerReady"

    invoke-direct {v1, v2, v4, v3}, Lcom/yanhua/femv2/device/mode/Request2Js;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void

    .line 312
    :cond_2
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mCodeSendArray:Landroid/util/LongSparseArray;

    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mCodeSendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v2}, Landroid/util/LongSparseArray;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;

    const/4 v2, 0x6

    .line 313
    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->setSendCount(I)V

    .line 314
    invoke-virtual {v1}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getBuffer()[B

    move-result-object v2

    .line 315
    invoke-virtual {v1}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getSendType()I

    move-result v4

    const/16 v5, 0x1774

    if-ne v4, v5, :cond_3

    const-string/jumbo v4, "\u65e0\u7ebf\u5207\u6362\u4e3a\u6709\u7ebf\uff0c\u53d1\u9001tcp\u7c7b\u578b\u4e3a\uff1a6004"

    .line 316
    invoke-static {v0, v4}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x5a

    .line 317
    aput-byte v0, v2, v3

    .line 318
    array-length v0, v2

    sub-int/2addr v0, v3

    const/4 v4, 0x0

    array-length v5, v2

    sub-int/2addr v5, v3

    invoke-static {v2, v4, v5}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->checksum([BII)B

    move-result v4

    aput-byte v4, v2, v0

    const/16 v0, 0x7a

    .line 319
    aput-byte v0, v2, v3

    .line 320
    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->setBuffer([B)V

    .line 323
    :cond_3
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_4
    return-void
.end method

.method public saveResendData(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V
    .locals 3

    .line 444
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mCodeSendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Landroid/util/LongSparseArray;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 445
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mCodeSendArray:Landroid/util/LongSparseArray;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2, p1}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    goto :goto_0

    .line 447
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mCodeSendArray:Landroid/util/LongSparseArray;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Landroid/util/LongSparseArray;->setValueAt(ILjava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception p1

    .line 451
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public saveTaskList(Lcom/yanhua/femv2/device/business/FlowStep;)V
    .locals 1

    .line 375
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->taskList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 376
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public setCurrentConnectionMode(I)V
    .locals 3

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setCurrentConnectionMode():mode-->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Controller"

    invoke-static {v1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "\u5207\u6362\u7f51\u7edc(21\u4e3a\u65e0\u7ebf\uff0c22\u4e3a\u6709\u7ebf)\uff0c\u5f53\u524d\u6a21\u5f0f\u4e3a\uff1a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    iput p1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mCurrentConnectMode:I

    .line 101
    iget v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mCurrentConnectMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return-void

    .line 105
    :cond_0
    iput-boolean v1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->notifyconnect:Z

    .line 106
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->listenerMap:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 107
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->listenerMap:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 108
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/acdp2tcp/Controller$CurrentConnectModeListener;

    invoke-interface {v1, p1}, Lcom/yanhua/femv2/acdp2tcp/Controller$CurrentConnectModeListener;->currentMode(I)V

    goto :goto_0

    .line 112
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 113
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->closeSocket()V

    .line 116
    :cond_2
    iget-boolean p1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->isExecutionOfBusiness:Z

    if-eqz p1, :cond_3

    .line 117
    sget-boolean p1, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->connected:Z

    if-eqz p1, :cond_3

    .line 118
    invoke-static {}, Lcom/yanhua/femv2/utils/DialogUtils;->getInstance()Lcom/yanhua/femv2/utils/DialogUtils;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/utils/DialogUtils;->hideTip()V

    .line 119
    invoke-static {}, Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;->getInstance()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/acdp2tcp/Controller$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/acdp2tcp/Controller$1;-><init>(Lcom/yanhua/femv2/acdp2tcp/Controller;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_3
    return-void
.end method

.method public setNetWorkConnectIcon(I)V
    .locals 4

    .line 457
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setNetWorkConnectIcon()\uff1a\u8bbe\u7f6e\u7f51\u7edc\u56fe\u6807\u72b6\u6001-->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Controller"

    invoke-static {v1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 458
    iput p1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->workConnectIconType:I

    .line 459
    iget-boolean p1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->isExecutionOfBusiness:Z

    if-eqz p1, :cond_0

    .line 460
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/device/mode/Request2Js;

    const/16 v1, 0x3f6

    const/4 v2, 0x0

    const-string v3, ""

    invoke-direct {v0, v1, v3, v2}, Lcom/yanhua/femv2/device/mode/Request2Js;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public setVoltage2JS()V
    .locals 5

    .line 466
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->isExecutionOfBusiness:Z

    if-eqz v0, :cond_0

    .line 467
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/device/mode/Request2Js;

    const/16 v2, 0x3f6

    const/4 v3, 0x0

    const-string v4, ""

    invoke-direct {v1, v2, v4, v3}, Lcom/yanhua/femv2/device/mode/Request2Js;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public showProcessState(Ljava/lang/String;)V
    .locals 2

    const-string v0, "Controller"

    const-string/jumbo v1, "\u6b63\u5728\u8fde\u63a5\u4e2d..."

    .line 140
    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    invoke-static {}, Lcom/yanhua/femv2/utils/DialogUtils;->getInstance()Lcom/yanhua/femv2/utils/DialogUtils;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/utils/DialogUtils;->showLoadTip(Ljava/lang/String;)V

    .line 142
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->myTimer:Lcom/my/timer/MyTimer;

    iget-wide v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mTimeoutId:J

    invoke-virtual {p1, v0, v1}, Lcom/my/timer/MyTimer;->reStart(J)J

    return-void
.end method

.method public declared-synchronized startConnect(ILjava/lang/String;)V
    .locals 4

    monitor-enter p0

    :try_start_0
    const-string v0, "Controller"

    .line 339
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startConnect():\u65ad\u5f00\u91cd\u65b0\u8fde\u63a5"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->notifyconnect:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 340
    iput p1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mCurrentConnectMode:I

    .line 341
    invoke-virtual {p0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->dismissProcessState()V

    const/16 v0, 0x15

    const/16 v1, 0x16

    if-ne p1, v1, :cond_0

    const-string v2, "Controller"

    const-string v3, "startConnect():\u5f53\u524d\u6a21\u5f0f\u4e3a\u6709\u7ebf"

    .line 343
    invoke-static {v2, v3}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x2

    .line 344
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/acdp2tcp/Controller;->setNetWorkConnectIcon(I)V

    goto :goto_0

    :cond_0
    if-ne p1, v0, :cond_2

    const-string v2, "Controller"

    const-string v3, "startConnect():\u5f53\u524d\u6a21\u5f0f\u4e3a\u65e0\u7ebf"

    .line 346
    invoke-static {v2, v3}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 348
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v2

    invoke-static {v2}, Lcom/yanhua/femv2/net/HostPot;->isWifiApOpen(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x3

    .line 349
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/acdp2tcp/Controller;->setNetWorkConnectIcon(I)V

    goto :goto_0

    :cond_1
    const/4 v2, 0x1

    .line 351
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/acdp2tcp/Controller;->setNetWorkConnectIcon(I)V

    .line 354
    :cond_2
    :goto_0
    iget-boolean v2, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->notifyconnect:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_3

    .line 355
    monitor-exit p0

    return-void

    .line 358
    :cond_3
    :try_start_1
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 359
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v2

    iput-object p2, v2, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    .line 362
    :cond_4
    invoke-virtual {p0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->isStartTask()Z

    move-result v2

    if-eqz v2, :cond_6

    iget-boolean v2, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->isExecutionOfBusiness:Z

    if-eqz v2, :cond_6

    if-ne p1, v1, :cond_5

    .line 364
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/acdp2tcp/Controller;->connect_ACDP2_SerialPort(Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    if-ne p1, v0, :cond_7

    .line 366
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/acdp2tcp/Controller;->connect_ACDP2_Net_6002_6004(Ljava/lang/String;)V

    goto :goto_1

    :cond_6
    const-string p1, "Controller"

    const-string p2, "startConnect():\u672a\u5728\u4e1a\u52a1\u754c\u9762\u5207\u6362\u7f51\u7edc\uff0c\u4e0d\u91cd\u65b0\u521b\u5efatcp\u8fde\u63a5"

    .line 369
    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    :goto_1
    const/4 p1, 0x0

    .line 371
    iput-boolean p1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->notifyconnect:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 372
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public unRegisterCurrentConnectModeListener(Ljava/lang/String;)V
    .locals 1

    .line 434
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->listenerMap:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public usbDisConnectTip()V
    .locals 7

    .line 557
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/common/AppContext;->currentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f10052e

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 559
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/net/HostPot;->isWifiApOpen(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x0

    const v3, 0x7f100530

    const/4 v4, 0x1

    if-eqz v1, :cond_0

    .line 560
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    iget-object v1, v1, Lcom/yanhua/femv2/common/AppContext;->currentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    new-array v5, v4, [Ljava/lang/Object;

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v6

    invoke-static {v6}, Lcom/yanhua/femv2/net/HostPot;->getWifiApSSID(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v2

    invoke-virtual {v1, v3, v5}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 562
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    iget-object v1, v1, Lcom/yanhua/femv2/common/AppContext;->currentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    new-array v5, v4, [Ljava/lang/Object;

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v6

    invoke-static {v6}, Lcom/yanhua/femv2/utils/NetworkUtil;->getWifiName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v2

    invoke-virtual {v1, v3, v5}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 564
    :goto_0
    iput v4, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->disConnectType:I

    .line 565
    invoke-direct {p0, v1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->parseContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 566
    invoke-static {}, Lcom/yanhua/femv2/utils/DialogUtils;->getInstance()Lcom/yanhua/femv2/utils/DialogUtils;

    move-result-object v2

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v3

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    new-instance v4, Lcom/yanhua/femv2/acdp2tcp/Controller$6;

    invoke-direct {v4, p0}, Lcom/yanhua/femv2/acdp2tcp/Controller$6;-><init>(Lcom/yanhua/femv2/acdp2tcp/Controller;)V

    invoke-virtual {v2, v3, v0, v1, v4}, Lcom/yanhua/femv2/utils/DialogUtils;->showChangeTip(Landroid/content/Context;Ljava/lang/String;Landroid/text/Spanned;Lcom/yanhua/femv2/utils/DialogUtils$ButtonCallBack;)V

    .line 587
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    const/16 v1, 0x15

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->setCurrentConnectionMode(I)V

    return-void
.end method

.method public wifiDisConnectTip(Z)V
    .locals 5

    const-string v0, "Controller"

    if-eqz p1, :cond_1

    const-string p1, "isShowWifiDisconnectTip()\uff1a\u663e\u793awifi\u65ad\u5f00\u5bf9\u8bdd\u6846"

    .line 492
    invoke-static {v0, p1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 495
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/net/HostPot;->isWifiApOpen(Landroid/content/Context;)Z

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    .line 496
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    iget-object p1, p1, Lcom/yanhua/femv2/common/AppContext;->currentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    const v2, 0x7f10051a

    invoke-virtual {p1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 497
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v2

    iget-object v2, v2, Lcom/yanhua/femv2/common/AppContext;->currentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/Activity;

    const v3, 0x7f10051b

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v4

    invoke-static {v4}, Lcom/yanhua/femv2/net/HostPot;->getWifiApSSID(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v0

    invoke-virtual {v2, v3, v1}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    .line 498
    iput v1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->disConnectType:I

    goto :goto_0

    .line 500
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    iget-object p1, p1, Lcom/yanhua/femv2/common/AppContext;->currentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    const v2, 0x7f100535

    invoke-virtual {p1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 501
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v2

    iget-object v2, v2, Lcom/yanhua/femv2/common/AppContext;->currentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/Activity;

    const v3, 0x7f100536

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v4

    invoke-static {v4}, Lcom/yanhua/femv2/utils/NetworkUtil;->getWifiName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v0

    invoke-virtual {v2, v3, v1}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    .line 502
    iput v1, p0, Lcom/yanhua/femv2/acdp2tcp/Controller;->disConnectType:I

    .line 505
    :goto_0
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->parseContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 507
    invoke-static {}, Lcom/yanhua/femv2/utils/DialogUtils;->getInstance()Lcom/yanhua/femv2/utils/DialogUtils;

    move-result-object v1

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v2

    invoke-static {v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    new-instance v3, Lcom/yanhua/femv2/acdp2tcp/Controller$4;

    invoke-direct {v3, p0}, Lcom/yanhua/femv2/acdp2tcp/Controller$4;-><init>(Lcom/yanhua/femv2/acdp2tcp/Controller;)V

    invoke-virtual {v1, v2, p1, v0, v3}, Lcom/yanhua/femv2/utils/DialogUtils;->showChangeTip(Landroid/content/Context;Ljava/lang/String;Landroid/text/Spanned;Lcom/yanhua/femv2/utils/DialogUtils$ButtonCallBack;)V

    .line 527
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    const/16 v0, 0x15

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->setCurrentConnectionMode(I)V

    goto :goto_1

    :cond_1
    const-string p1, "isShowWifiDisconnectTip()\uff1ausb\u8fde\u63a5\uff0c\u5207\u6362\u4e3a\u65e0\u7ebf"

    .line 531
    invoke-static {v0, p1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 532
    invoke-static {}, Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;->getInstance()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/acdp2tcp/Controller$5;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/acdp2tcp/Controller$5;-><init>(Lcom/yanhua/femv2/acdp2tcp/Controller;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :goto_1
    return-void
.end method
