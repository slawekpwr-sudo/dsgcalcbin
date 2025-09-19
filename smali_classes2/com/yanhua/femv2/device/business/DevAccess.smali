.class public abstract Lcom/yanhua/femv2/device/business/DevAccess;
.super Ljava/lang/Object;
.source "DevAccess.java"

# interfaces
.implements Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/device/business/DevAccess$DevAccessListener;
    }
.end annotation


# static fields
.field protected static final STEP_CHK:I = 0x2

.field protected static final STEP_REQ:I = 0x0

.field protected static final STEP_TRA:I = 0x1


# instance fields
.field protected final FRAME_START:S

.field protected mAppNo:S

.field protected mAppVersion:S

.field protected mBusinessNo:S

.field protected mByteBuffer:Ljava/nio/ByteBuffer;

.field protected mData:[B

.field private mDevTcpHelper:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

.field protected mExeStep:I

.field protected mFlowNo:B

.field protected mIsRegNetListener:Z

.field mListener:Lcom/yanhua/femv2/device/business/DevAccess$DevAccessListener;

.field protected mMaxSizeOnePack:I

.field protected mNetTimeout:I


# direct methods
.method public constructor <init>(BSSS[BLcom/yanhua/femv2/device/business/DevAccess$DevAccessListener;)V
    .locals 2

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x1388

    .line 25
    iput v0, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mNetTimeout:I

    const/4 v0, 0x0

    .line 29
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mIsRegNetListener:Z

    const/16 v1, -0x5aa6

    .line 31
    iput-short v1, p0, Lcom/yanhua/femv2/device/business/DevAccess;->FRAME_START:S

    const/16 v1, 0x400

    .line 40
    iput v1, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mMaxSizeOnePack:I

    .line 52
    iput-byte p1, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mFlowNo:B

    .line 53
    iput-short p2, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mBusinessNo:S

    .line 54
    iput-short p3, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mAppNo:S

    .line 55
    iput-short p4, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mAppVersion:S

    .line 56
    iput-object p5, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mData:[B

    .line 57
    iput-object p6, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mListener:Lcom/yanhua/femv2/device/business/DevAccess$DevAccessListener;

    .line 58
    iput v0, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mExeStep:I

    return-void
.end method


# virtual methods
.method protected closeTcpClient()V
    .locals 1

    .line 93
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/DevAccess;->unRegisterNetListener()V

    .line 94
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mDevTcpHelper:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    if-eqz v0, :cond_0

    .line 95
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->close()V

    :cond_0
    return-void
.end method

.method public go()V
    .locals 0

    .line 77
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/DevAccess;->tcpConnect2Dev()V

    return-void
.end method

.method protected notifyListener(ILjava/lang/String;)V
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mListener:Lcom/yanhua/femv2/device/business/DevAccess$DevAccessListener;

    if-eqz v0, :cond_0

    .line 99
    invoke-interface {v0, p1, p2}, Lcom/yanhua/femv2/device/business/DevAccess$DevAccessListener;->result(ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method protected registerNetListener()V
    .locals 1

    .line 62
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mIsRegNetListener:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mDevTcpHelper:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    if-nez v0, :cond_0

    goto :goto_0

    .line 64
    :cond_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 65
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mDevTcpHelper:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->setListener(Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V

    const/4 v0, 0x1

    .line 66
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mIsRegNetListener:Z

    :cond_1
    :goto_0
    return-void
.end method

.method protected sendData([B)V
    .locals 2

    .line 88
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mDevTcpHelper:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    if-eqz v0, :cond_0

    .line 89
    iget-byte v1, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mFlowNo:B

    invoke-virtual {v0, v1, p1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V

    :cond_0
    return-void
.end method

.method protected tcpConnect2Dev()V
    .locals 3

    .line 81
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mDevTcpHelper:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    if-nez v0, :cond_0

    .line 82
    new-instance v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v1

    iget-object v1, v1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mHost:Ljava/lang/String;

    const/16 v2, 0x1772

    invoke-direct {v0, v1, v2, p0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;-><init>(Ljava/lang/String;ILcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V

    iput-object v0, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mDevTcpHelper:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    .line 84
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mDevTcpHelper:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->connect()V

    return-void
.end method

.method protected unRegisterNetListener()V
    .locals 2

    .line 69
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mIsRegNetListener:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mDevTcpHelper:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    if-nez v0, :cond_0

    goto :goto_0

    .line 71
    :cond_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    .line 72
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mDevTcpHelper:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->setListener(Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V

    const/4 v0, 0x0

    .line 73
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/business/DevAccess;->mIsRegNetListener:Z

    :cond_1
    :goto_0
    return-void
.end method
