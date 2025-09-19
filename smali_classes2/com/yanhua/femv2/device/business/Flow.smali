.class public abstract Lcom/yanhua/femv2/device/business/Flow;
.super Ljava/lang/Object;
.source "Flow.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/device/business/Flow$DeviceUDP;
    }
.end annotation


# static fields
.field public static final DLG_TYPE_DEV_LOST:I = 0x1

.field public static final DLG_TYPE_DEV_RESTART:I = 0x4

.field private static final TAG:Ljava/lang/String;

.field protected static mDlg:Landroid/app/Dialog;

.field protected static mDlgType:I


# instance fields
.field protected devRestartBReceiver:Landroid/content/BroadcastReceiver;

.field intentFilter:Landroid/content/IntentFilter;

.field protected isRegBReceiver:Z

.field protected mContext:Landroid/content/Context;

.field protected mDeviceTCP:Lcom/yanhua/femv2/device/notice/IDeviceTCP;

.field protected mDeviceUDP:Lcom/yanhua/femv2/device/notice/IDeviceUDP;

.field protected mHandler:Landroid/os/Handler;

.field protected mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

.field protected mIsInBeforeBusiness:Z

.field protected mIsInBusiness:Z

.field protected mProcessedPkgList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Short;",
            ">;"
        }
    .end annotation
.end field

.field protected mStub:Lcom/yanhua/femv2/device/business/IFlowStub;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    const-class v0, Lcom/yanhua/femv2/device/business/Flow;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/Flow;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;)V
    .locals 2

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/device/business/Flow;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 46
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/business/Flow;->isRegBReceiver:Z

    .line 47
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    iput-object v1, p0, Lcom/yanhua/femv2/device/business/Flow;->intentFilter:Landroid/content/IntentFilter;

    .line 51
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/business/Flow;->mIsInBeforeBusiness:Z

    .line 52
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/business/Flow;->mIsInBusiness:Z

    .line 55
    new-instance v0, Lcom/yanhua/femv2/device/business/Flow$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/device/business/Flow$1;-><init>(Lcom/yanhua/femv2/device/business/Flow;)V

    iput-object v0, p0, Lcom/yanhua/femv2/device/business/Flow;->devRestartBReceiver:Landroid/content/BroadcastReceiver;

    .line 75
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/Flow;->mContext:Landroid/content/Context;

    .line 76
    iput-object p2, p0, Lcom/yanhua/femv2/device/business/Flow;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    .line 78
    new-instance p1, Lcom/yanhua/femv2/device/business/Flow$DeviceUDP;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/device/business/Flow$DeviceUDP;-><init>(Lcom/yanhua/femv2/device/business/Flow;)V

    iput-object p1, p0, Lcom/yanhua/femv2/device/business/Flow;->mDeviceUDP:Lcom/yanhua/femv2/device/notice/IDeviceUDP;

    .line 79
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/Flow;->intentFilter:Landroid/content/IntentFilter;

    const-string p2, "udp_dev_unnormal_reset_event"

    invoke-virtual {p1, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 80
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/Flow;->intentFilter:Landroid/content/IntentFilter;

    const-string p2, "udp_dev_bind_event"

    invoke-virtual {p1, p2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 83
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/device/business/Flow;->mProcessedPkgList:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 32
    sget-object v0, Lcom/yanhua/femv2/device/business/Flow;->TAG:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method protected changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V
    .locals 1

    .line 229
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->saveTaskList(Lcom/yanhua/femv2/device/business/FlowStep;)V

    .line 230
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/Flow;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    if-eqz v0, :cond_0

    .line 231
    invoke-interface {v0, p1}, Lcom/yanhua/femv2/device/business/IFlowStub;->changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V

    :cond_0
    return-void
.end method

.method public closeDialog(Landroid/app/Dialog;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 248
    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 249
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method

.method public deviceLost()V
    .locals 4

    .line 240
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/Flow;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/Flow;->mContext:Landroid/content/Context;

    const v2, 0x7f100141

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x3ef

    const-string v3, ""

    invoke-interface {v0, v2, v1, v3}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method public deviceRestart()V
    .locals 4

    .line 244
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/Flow;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/Flow;->mContext:Landroid/content/Context;

    const v2, 0x7f100128

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x3ef

    const-string v3, ""

    invoke-interface {v0, v2, v1, v3}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    return-void
.end method

.method protected device_exception(Lcom/yanhua/femv2/device/business/Business$CommunicationCode;)V
    .locals 1

    .line 154
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/Flow;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    invoke-interface {v0, p1}, Lcom/yanhua/femv2/device/business/IFlowStub;->device_exception(Lcom/yanhua/femv2/device/business/Business$CommunicationCode;)V

    return-void
.end method

.method protected device_exception(Ljava/lang/String;)V
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/Flow;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    invoke-interface {v0, p1}, Lcom/yanhua/femv2/device/business/IFlowStub;->device_exception(Ljava/lang/String;)V

    return-void
.end method

.method protected finalize()V
    .locals 1

    .line 126
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/Flow;->unRegisterBReceiver()V

    .line 127
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/Flow;->mProcessedPkgList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 128
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/business/Flow;->mIsInBusiness:Z

    return-void
.end method

.method protected getStep()Lcom/yanhua/femv2/device/business/FlowStep;
    .locals 1

    .line 167
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mCurrentStep:Lcom/yanhua/femv2/device/business/FlowStep;

    return-object v0
.end method

.method public goon(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method protected initialization()V
    .locals 1

    .line 118
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/Flow;->registerBReceiver()V

    .line 120
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/Flow;->mProcessedPkgList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x1

    .line 121
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/business/Flow;->mIsInBusiness:Z

    return-void
.end method

.method public registerBReceiver()V
    .locals 4

    .line 87
    sget-object v0, Lcom/yanhua/femv2/device/business/Flow;->TAG:Ljava/lang/String;

    const-string v1, "\u6ce8\u518cUDP\u4e8b\u4ef6\u63a5\u6536\u5668"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/business/Flow;->isRegBReceiver:Z

    if-nez v0, :cond_0

    .line 90
    :try_start_0
    sget-object v0, Lcom/yanhua/femv2/device/business/Flow;->TAG:Ljava/lang/String;

    const-string v1, "\u6ce8\u518cUDP\u4e8b\u4ef6\u63a5\u6536\u5668(\u8fdb\u884c\u6ce8\u518c)"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/Flow;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/Flow;->devRestartBReceiver:Landroid/content/BroadcastReceiver;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/Flow;->intentFilter:Landroid/content/IntentFilter;

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 93
    sget-object v1, Lcom/yanhua/femv2/device/business/Flow;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6ce8\u518cUDP\u4e8b\u4ef6\u63a5\u6536\u5668(\u6ce8\u518c\u5f02\u5e38)\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    const/4 v0, 0x1

    .line 96
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/business/Flow;->isRegBReceiver:Z

    goto :goto_1

    .line 98
    :cond_0
    sget-object v0, Lcom/yanhua/femv2/device/business/Flow;->TAG:Ljava/lang/String;

    const-string v1, "\u6ce8\u518cUDP\u4e8b\u4ef6\u63a5\u6536\u5668(\u5df2\u8df3\u8fc7)"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method protected sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 177
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/Flow;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    if-eqz v0, :cond_0

    .line 178
    invoke-interface {v0, p1, p2, p3}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method protected sendAppResultToJavascript(Ljava/lang/String;)V
    .locals 2

    const/16 v0, 0x3e9

    const/4 v1, 0x0

    .line 188
    invoke-virtual {p0, v0, p1, v1}, Lcom/yanhua/femv2/device/business/Flow;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected sendAppStatusToJavascript(Ljava/lang/String;)V
    .locals 2

    const/16 v0, 0x3ea

    const/4 v1, 0x0

    .line 197
    invoke-virtual {p0, v0, p1, v1}, Lcom/yanhua/femv2/device/business/Flow;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected sendDeviceDataToJavascript(ILjava/lang/String;)V
    .locals 1

    .line 171
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/Flow;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    if-eqz v0, :cond_0

    .line 172
    invoke-interface {v0, p1, p2}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendDeviceDataToJavascript(ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method protected sendServerDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 222
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/Flow;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    if-eqz v0, :cond_0

    .line 223
    invoke-interface {v0, p1, p2, p3}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendServerDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public sendToDevice(B[B)V
    .locals 1

    .line 137
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 138
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V

    :cond_0
    return-void
.end method

.method public sendToDevice(B[B[B)V
    .locals 0

    return-void
.end method

.method protected setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V
    .locals 1

    .line 162
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->saveTaskList(Lcom/yanhua/femv2/device/business/FlowStep;)V

    .line 163
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iput-object p1, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mCurrentStep:Lcom/yanhua/femv2/device/business/FlowStep;

    return-void
.end method

.method public abstract start()V
.end method

.method public abstract stop()V
.end method

.method protected text(I)Ljava/lang/String;
    .locals 1

    .line 207
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/Flow;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected varargs text(I[Ljava/lang/Object;)Ljava/lang/String;
    .locals 1

    .line 218
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/Flow;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public unRegisterBReceiver()V
    .locals 4

    .line 102
    sget-object v0, Lcom/yanhua/femv2/device/business/Flow;->TAG:Ljava/lang/String;

    const-string v1, "\u89e3\u9664\u6ce8\u518cUDP\u4e8b\u4ef6\u63a5\u6536\u5668"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/business/Flow;->isRegBReceiver:Z

    if-eqz v0, :cond_0

    .line 105
    :try_start_0
    sget-object v0, Lcom/yanhua/femv2/device/business/Flow;->TAG:Ljava/lang/String;

    const-string v1, "\u89e3\u9664\u6ce8\u518cUDP\u4e8b\u4ef6\u63a5\u6536\u5668\uff08\u8fdb\u884c\u89e3\u9664\uff09"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/Flow;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/Flow;->devRestartBReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 108
    sget-object v1, Lcom/yanhua/femv2/device/business/Flow;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u89e3\u9664\u6ce8\u518cUDP\u4e8b\u4ef6\u63a5\u6536\u5668(\u89e3\u9664\u5f02\u5e38)\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    const/4 v0, 0x0

    .line 111
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/business/Flow;->isRegBReceiver:Z

    goto :goto_1

    .line 113
    :cond_0
    sget-object v0, Lcom/yanhua/femv2/device/business/Flow;->TAG:Ljava/lang/String;

    const-string v1, "\u89e3\u9664\u6ce8\u518cUDP\u4e8b\u4ef6\u63a5\u6536\u5668(\u8df3\u8fc7\u89e3\u9664)"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method
