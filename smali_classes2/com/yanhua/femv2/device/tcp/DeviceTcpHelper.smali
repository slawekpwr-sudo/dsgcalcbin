.class public Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;
.super Ljava/lang/Object;
.source "DeviceTcpHelper.java"

# interfaces
.implements Lcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;
.implements Lcom/my/timer/MyTimer$TimeoutCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;
    }
.end annotation


# static fields
.field public static final C0:B = -0x40t

.field private static final DEF_CONN_TIMEOUT:I = 0x5

.field private static final DEF_KEEP_ALIVE_TIME:I = 0xe10

.field public static final DEF_PASSIVE_RECV_TIMEOUT:I = 0x3

.field private static final DEF_SEND_COUNT:I = 0x6

.field private static final DEF_SEND_RECV_TIMEOUT:I = 0x5

.field private static final RECV_BUFF_SIZE:I = 0x2800

.field private static final TAG:Ljava/lang/String;

.field private static final dbgDir:Ljava/lang/String;

.field private static mCurrentFmsn:S

.field private static mInstance:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;


# instance fields
.field private isConnected:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private isLog:Z

.field private mCallback:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;

.field private mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

.field private mErrorDesc:Ljava/lang/String;

.field private mIsPassiveRecvTimerStart:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mIsStop:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mReceiveMessageQueue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "[B>;"
        }
    .end annotation
.end field

.field private mRecvBuffer:Lbuffer/IoBuffer;

.field public mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

.field public mTcpClient_ACPD2_6002:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

.field private mTcpClient_ACPD2_6004:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

.field private mTcpConnTimeout:I

.field public mTcpIp:Ljava/lang/String;

.field private mTcpKeepAliveTime:I

.field private mTcpPort:I

.field private mTcpSendCount:I

.field private mTcpSendRecvTimeout:I

.field private mWorkRunnable:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    const-class v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 73
    sput-object v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mInstance:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    const-string v0, "app_logs"

    .line 76
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->dbgDir:Ljava/lang/String;

    const/4 v0, 0x0

    .line 456
    sput-short v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCurrentFmsn:S

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIIIILcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V
    .locals 11

    move-object v7, p0

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v8, 0x0

    .line 72
    iput-boolean v8, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->isLog:Z

    .line 75
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v8}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mIsPassiveRecvTimerStart:Ljava/util/concurrent/atomic/AtomicBoolean;

    move-object v1, p1

    .line 95
    iput-object v1, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    move v2, p2

    .line 96
    iput v2, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpPort:I

    move v0, p3

    .line 97
    iput v0, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpConnTimeout:I

    move v0, p4

    .line 98
    iput v0, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendRecvTimeout:I

    move/from16 v0, p5

    .line 99
    iput v0, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendCount:I

    move/from16 v0, p6

    .line 100
    iput v0, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpKeepAliveTime:I

    const-string v0, ""

    .line 101
    iput-object v0, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mErrorDesc:Ljava/lang/String;

    move-object/from16 v0, p7

    .line 102
    iput-object v0, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCallback:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;

    .line 103
    sget-object v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->TAG:Ljava/lang/String;

    const-string v3, "-tcp\u5efa\u7acb\u5bf9\u8c61\u3002"

    invoke-static {v0, v3}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    sget-object v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->dbgDir:Ljava/lang/String;

    sput-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->LogFileDir:Ljava/lang/String;

    const-string v0, ">>>tcp:"

    .line 105
    sput-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->LogPreStr:Ljava/lang/String;

    .line 107
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/4 v9, 0x1

    if-eq v0, v9, :cond_1

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v3, 0x16

    if-ne v0, v3, :cond_0

    goto :goto_0

    .line 110
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v3, 0x15

    if-ne v0, v3, :cond_2

    .line 112
    new-instance v10, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    iget v4, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpConnTimeout:I

    iget v5, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendRecvTimeout:I

    iget v6, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpKeepAliveTime:I

    move-object v0, v10

    move-object v1, p1

    move v2, p2

    move-object v3, p0

    invoke-direct/range {v0 .. v6}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;-><init>(Ljava/lang/String;ILcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;III)V

    iput-object v10, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient_ACPD2_6002:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    goto :goto_1

    .line 108
    :cond_1
    :goto_0
    new-instance v10, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    iget v4, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpConnTimeout:I

    iget v5, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendRecvTimeout:I

    iget v6, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpKeepAliveTime:I

    move-object v0, v10

    move-object v1, p1

    move v2, p2

    move-object v3, p0

    invoke-direct/range {v0 .. v6}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;-><init>(Ljava/lang/String;ILcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;III)V

    iput-object v10, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    .line 115
    :cond_2
    :goto_1
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v0, v9}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    .line 116
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v8}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->isConnected:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 117
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v8}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mIsStop:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/16 v0, 0x2800

    .line 118
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    invoke-virtual {v0, v9}, Lbuffer/IoBuffer;->setAutoExpand(Z)Lbuffer/IoBuffer;

    move-result-object v0

    invoke-virtual {v0, v9}, Lbuffer/IoBuffer;->setAutoShrink(Z)Lbuffer/IoBuffer;

    move-result-object v0

    iput-object v0, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mRecvBuffer:Lbuffer/IoBuffer;

    .line 119
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mReceiveMessageQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 121
    invoke-direct {p0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getOrCreateWorkRunnable()Ljava/lang/Runnable;

    move-result-object v0

    iput-object v0, v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mWorkRunnable:Ljava/lang/Runnable;

    .line 122
    sput-object v7, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mInstance:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIIILcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V
    .locals 8

    const/4 v3, 0x5

    const/4 v4, 0x5

    const/4 v5, 0x6

    const/16 v6, 0xe10

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v7, p6

    .line 89
    invoke-direct/range {v0 .. v7}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;-><init>(Ljava/lang/String;IIIIILcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIILcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V
    .locals 7

    const/4 v3, 0x5

    const/4 v4, 0x5

    const/4 v5, 0x6

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v6, p5

    .line 85
    invoke-direct/range {v0 .. v6}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;-><init>(Ljava/lang/String;IIIILcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IILcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V
    .locals 6

    const/4 v3, 0x5

    const/4 v4, 0x5

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v5, p4

    .line 81
    invoke-direct/range {v0 .. v5}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;-><init>(Ljava/lang/String;IIILcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V
    .locals 1

    const/4 v0, 0x5

    .line 78
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;-><init>(Ljava/lang/String;IILcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mIsStop:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;)Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mReceiveMessageQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;)Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCallback:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;

    return-object p0
.end method

.method public static getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;
    .locals 1

    .line 418
    sget-object v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mInstance:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    return-object v0
.end method

.method private getOrCreateWorkRunnable()Ljava/lang/Runnable;
    .locals 1

    .line 393
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mWorkRunnable:Ljava/lang/Runnable;

    if-nez v0, :cond_0

    .line 394
    new-instance v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$1;-><init>(Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;)V

    iput-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mWorkRunnable:Ljava/lang/Runnable;

    :cond_0
    return-object v0
.end method

.method private sendAndroidBroadcast(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 1

    .line 559
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 560
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    if-eqz p2, :cond_0

    .line 562
    invoke-virtual {v0, p2}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 563
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/common/AppContext;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 3

    .line 141
    sget-object v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->TAG:Ljava/lang/String;

    const-string v1, "tcp\u5173\u95ed\u5bf9\u8c61\u3002"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 142
    iput-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCallback:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;

    .line 143
    iget-object v1, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mIsStop:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 144
    iget-object v1, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    if-eqz v1, :cond_0

    .line 145
    invoke-virtual {v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->close()V

    .line 146
    iput-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    .line 148
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient_ACPD2_6002:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    if-eqz v1, :cond_1

    .line 149
    invoke-virtual {v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->close()V

    .line 150
    iput-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient_ACPD2_6002:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    .line 152
    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mReceiveMessageQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    if-eqz v1, :cond_2

    .line 153
    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    .line 155
    :cond_2
    iget-object v1, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mRecvBuffer:Lbuffer/IoBuffer;

    if-eqz v1, :cond_3

    .line 156
    invoke-virtual {v1}, Lbuffer/IoBuffer;->clear()Lbuffer/IoBuffer;

    .line 159
    :cond_3
    iget-object v1, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->isConnected:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 160
    iput-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mWorkRunnable:Ljava/lang/Runnable;

    .line 161
    sput-short v2, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCurrentFmsn:S

    return-void
.end method

.method public closeSocket()V
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    if-eqz v0, :cond_0

    .line 166
    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->close()V

    .line 168
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient_ACPD2_6002:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    if-eqz v0, :cond_1

    .line 169
    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->close()V

    :cond_1
    const/4 v0, 0x0

    .line 171
    iput-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    .line 172
    iput-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient_ACPD2_6002:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    return-void
.end method

.method public connect()V
    .locals 8

    .line 176
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getBindHost()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 177
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mLastBindAddr:Ljava/lang/String;

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getBindHost()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    :goto_0
    iput-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    .line 178
    sget-object v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "tcp\u8fde\u63a5\u53c2\u6570, ip:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    const-string v3, "null"

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    move-object v2, v3

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", port:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpPort:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 181
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCallback:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;

    if-eqz v0, :cond_4

    const/4 v1, -0x1

    .line 182
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalidate IP:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    if-nez v4, :cond_3

    goto :goto_2

    :cond_3
    const-string v3, "empty"

    :goto_2
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;->tcpError(ILjava/lang/String;)V

    :cond_4
    return-void

    .line 186
    :cond_5
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    if-nez v0, :cond_6

    .line 187
    new-instance v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    iget-object v2, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    iget v3, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpPort:I

    iget v5, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpConnTimeout:I

    iget v6, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendRecvTimeout:I

    iget v7, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpKeepAliveTime:I

    move-object v1, v0

    move-object v4, p0

    invoke-direct/range {v1 .. v7}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;-><init>(Ljava/lang/String;ILcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;III)V

    iput-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    .line 189
    :cond_6
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->getServerIP()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 190
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    iget-object v1, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->setServerIP(Ljava/lang/String;)V

    .line 191
    :cond_7
    sget-object v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->TAG:Ljava/lang/String;

    const-string v1, "tcp\u6267\u884c\u8fde\u63a5\u3002"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 192
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->connect()V

    return-void
.end method

.method public connect_ACDP2_Net_6002()V
    .locals 8

    const/16 v0, 0x1772

    .line 195
    iput v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpPort:I

    .line 196
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getBindHost()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 197
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mLastBindAddr:Ljava/lang/String;

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getBindHost()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    :goto_0
    iput-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    .line 198
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 199
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCallback:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;

    if-eqz v0, :cond_3

    const/4 v1, -0x1

    .line 200
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalidate IP:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    if-nez v3, :cond_2

    const-string v3, "null"

    goto :goto_1

    :cond_2
    const-string v3, "empty"

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;->tcpError(ILjava/lang/String;)V

    :cond_3
    return-void

    .line 203
    :cond_4
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient_ACPD2_6002:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    if-nez v0, :cond_5

    .line 204
    new-instance v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    iget-object v2, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    iget v3, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpPort:I

    iget v5, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpConnTimeout:I

    iget v6, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendRecvTimeout:I

    iget v7, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpKeepAliveTime:I

    move-object v1, v0

    move-object v4, p0

    invoke-direct/range {v1 .. v7}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;-><init>(Ljava/lang/String;ILcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;III)V

    iput-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient_ACPD2_6002:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    .line 207
    :cond_5
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient_ACPD2_6002:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->getServerIP()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 208
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient_ACPD2_6002:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    iget-object v1, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->setServerIP(Ljava/lang/String;)V

    .line 209
    :cond_6
    sget-object v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->TAG:Ljava/lang/String;

    const-string v1, "tcp\u6267\u884c\u8fde\u63a5\u3002"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient_ACPD2_6002:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->connect()V

    return-void
.end method

.method public connect_ACDP2_Net_6004()V
    .locals 8

    const/16 v0, 0x1774

    .line 213
    iput v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpPort:I

    .line 214
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getBindHost()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 215
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mLastBindAddr:Ljava/lang/String;

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getBindHost()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    :goto_0
    iput-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    .line 216
    sget-object v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "2\u4ee3\u65e0\u7ebftcp\u8fde\u63a5\u53c2\u6570, ip:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    const-string v3, "null"

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    move-object v2, v3

    :goto_1
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", port:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpPort:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 220
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCallback:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;

    if-eqz v0, :cond_4

    const/4 v1, -0x1

    .line 221
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalidate IP:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    if-nez v4, :cond_3

    goto :goto_2

    :cond_3
    const-string v3, "empty"

    :goto_2
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;->tcpError(ILjava/lang/String;)V

    :cond_4
    return-void

    .line 224
    :cond_5
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    if-nez v0, :cond_6

    .line 225
    new-instance v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    iget-object v2, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    iget v3, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpPort:I

    iget v5, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpConnTimeout:I

    iget v6, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendRecvTimeout:I

    iget v7, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpKeepAliveTime:I

    move-object v1, v0

    move-object v4, p0

    invoke-direct/range {v1 .. v7}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;-><init>(Ljava/lang/String;ILcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;III)V

    iput-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    .line 227
    :cond_6
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->getServerIP()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 228
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    iget-object v1, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->setServerIP(Ljava/lang/String;)V

    .line 229
    :cond_7
    sget-object v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->TAG:Ljava/lang/String;

    const-string v1, "tcp\u6267\u884c\u8fde\u63a5\u3002"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->connect()V

    return-void
.end method

.method public connect_ACDP2_SerialPort()V
    .locals 8

    .line 238
    sget v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->ACDP2PORT_TCP:I

    iput v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpPort:I

    .line 239
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getBindHost()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 240
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->mLastBindAddr:Ljava/lang/String;

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getBindHost()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    :goto_0
    iput-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    .line 242
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 243
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCallback:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;

    if-eqz v0, :cond_3

    const/4 v1, -0x1

    .line 244
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalidate IP:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    if-nez v3, :cond_2

    const-string v3, "null"

    goto :goto_1

    :cond_2
    const-string v3, "empty"

    :goto_1
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;->tcpError(ILjava/lang/String;)V

    :cond_3
    return-void

    .line 247
    :cond_4
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    if-nez v0, :cond_5

    .line 248
    new-instance v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    iget-object v2, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    iget v3, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpPort:I

    iget v5, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpConnTimeout:I

    iget v6, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendRecvTimeout:I

    iget v7, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpKeepAliveTime:I

    move-object v1, v0

    move-object v4, p0

    invoke-direct/range {v1 .. v7}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;-><init>(Ljava/lang/String;ILcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;III)V

    iput-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    .line 251
    :cond_5
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->getServerIP()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 252
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    iget-object v1, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->setServerIP(Ljava/lang/String;)V

    .line 254
    :cond_6
    sget-object v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->TAG:Ljava/lang/String;

    const-string v1, "tcp\u6267\u884c\u8fde\u63a5 connect_ACDP2_SerialPort\u3002"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->connect_forSerialPort()V

    return-void
.end method

.method public error(ILjava/lang/String;)V
    .locals 3

    .line 520
    sget-object v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "tcp\u9519\u8bef\u3002"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 521
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCallback:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;

    if-eqz v0, :cond_0

    .line 522
    invoke-interface {v0, p1, p2}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;->tcpError(ILjava/lang/String;)V

    :cond_0
    const/4 p1, 0x0

    const-string p2, "udp_dev_unnormal_reset_event"

    .line 523
    invoke-direct {p0, p2, p1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->sendAndroidBroadcast(Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method public getErrorDesc()Ljava/lang/String;
    .locals 1

    .line 381
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mErrorDesc:Ljava/lang/String;

    return-object v0
.end method

.method public getServerIp()Ljava/lang/String;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    return-object v0
.end method

.method public getSocket()Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;
    .locals 1

    .line 127
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    return-object v0
.end method

.method public idle()V
    .locals 2

    .line 528
    sget-object v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->TAG:Ljava/lang/String;

    const-string v1, "tcp\u7a7a\u95f2\u3002"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 529
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCallback:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;

    if-eqz v0, :cond_0

    .line 530
    invoke-interface {v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;->idle()V

    :cond_0
    return-void
.end method

.method public isConnected()Z
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->isConnected:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method public myTimeoutCallback(J)V
    .locals 0

    return-void
.end method

.method public receive([BI)V
    .locals 5

    .line 459
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->stop()V

    if-nez p1, :cond_0

    return-void

    :cond_0
    if-lez p2, :cond_4

    const/4 v0, 0x0

    .line 466
    invoke-static {p1, v0, p2}, Lcom/yanhua/femv2/utils/StringConverter;->toHexString([BII)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    const/16 v3, 0x8

    .line 467
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x10

    invoke-static {v2, v3}, Ljava/lang/Short;->parseShort(Ljava/lang/String;I)S

    move-result v2

    .line 469
    sget-short v3, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCurrentFmsn:S

    if-gt v3, v2, :cond_4

    .line 470
    sput-short v2, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCurrentFmsn:S

    .line 471
    sget-short v2, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCurrentFmsn:S

    const/16 v3, 0x7fff

    if-lt v2, v3, :cond_1

    .line 472
    sput-short v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCurrentFmsn:S

    .line 478
    :cond_1
    iget-boolean v2, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->isLog:Z

    if-eqz v2, :cond_2

    .line 479
    sget-object v2, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "(receive)recv:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 480
    :cond_2
    iget-object v1, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mRecvBuffer:Lbuffer/IoBuffer;

    invoke-virtual {v1, p1, v0, p2}, Lbuffer/IoBuffer;->put([BII)Lbuffer/IoBuffer;

    .line 481
    iget-object p1, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mRecvBuffer:Lbuffer/IoBuffer;

    invoke-static {p1}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->_split(Lbuffer/IoBuffer;)Ljava/util/List;

    move-result-object p1

    .line 482
    invoke-static {p1}, Lcom/yanhua/femv2/device/pkg/Validator;->valid(Ljava/util/List;)Z

    move-result p2

    .line 483
    sget-object v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "(receive)bValid:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_3

    const-string v2, "\u6821\u9a8cyes"

    goto :goto_0

    :cond_3
    const-string v2, "\u6821\u9a8cno"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p2, :cond_4

    .line 485
    iget-object p2, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mRecvBuffer:Lbuffer/IoBuffer;

    invoke-virtual {p2}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    .line 486
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [B

    .line 488
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mReceiveMessageQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p2}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p2

    .line 490
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    :cond_4
    return-void
.end method

.method public resend(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V
    .locals 1

    .line 332
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->stop()V

    .line 333
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    if-eqz v0, :cond_0

    .line 334
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->resend(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V

    :cond_0
    return-void
.end method

.method public resendcountnull(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V
    .locals 2

    .line 535
    sget-object v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->TAG:Ljava/lang/String;

    const-string v1, "\u91cd\u53d1\u6b21\u6570\u4e3a0\u3002"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 536
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCallback:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;

    if-eqz v0, :cond_0

    .line 537
    invoke-interface {v0, p1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;->resendcountnull(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V

    :cond_0
    return-void
.end method

.method public send(B[B)V
    .locals 15

    move-object v0, p0

    .line 296
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->stop()V

    .line 298
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_2

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v1

    const/16 v2, 0x15

    if-ne v1, v2, :cond_0

    goto :goto_0

    .line 304
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v1

    const/16 v2, 0x16

    if-ne v1, v2, :cond_4

    .line 305
    iget-object v3, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    if-nez v3, :cond_1

    return-void

    .line 309
    :cond_1
    invoke-static/range {p1 .. p2}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->pack_serialport6004(B[B)[B

    move-result-object v4

    iget v5, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendCount:I

    iget v6, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendRecvTimeout:I

    .line 310
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 309
    invoke-virtual/range {v3 .. v8}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send([BIIJ)V

    goto :goto_1

    .line 299
    :cond_2
    :goto_0
    iget-object v9, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    if-nez v9, :cond_3

    return-void

    .line 302
    :cond_3
    invoke-static/range {p1 .. p2}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->pack(B[B)[B

    move-result-object v10

    iget v11, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendCount:I

    iget v12, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendRecvTimeout:I

    .line 303
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    .line 302
    invoke-virtual/range {v9 .. v14}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send([BIIJ)V

    :cond_4
    :goto_1
    return-void
.end method

.method public send(B[BZ)V
    .locals 17

    move-object/from16 v0, p0

    .line 258
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->stop()V

    .line 261
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v1, v3, :cond_4

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v1

    const/16 v4, 0x15

    if-ne v1, v4, :cond_0

    goto :goto_2

    .line 267
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v1

    const/16 v4, 0x16

    if-ne v1, v4, :cond_8

    .line 268
    iget-object v5, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    if-nez v5, :cond_1

    return-void

    .line 272
    :cond_1
    invoke-static/range {p1 .. p2}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->pack_serialport6004(B[B)[B

    move-result-object v6

    if-eqz p3, :cond_2

    iget v3, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendCount:I

    move v7, v3

    goto :goto_0

    :cond_2
    const/4 v7, 0x1

    :goto_0
    if-eqz p3, :cond_3

    .line 273
    iget v2, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendRecvTimeout:I

    move v8, v2

    goto :goto_1

    :cond_3
    const/4 v8, 0x0

    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    .line 272
    invoke-virtual/range {v5 .. v10}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send([BIIJ)V

    goto :goto_5

    .line 262
    :cond_4
    :goto_2
    iget-object v11, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    if-nez v11, :cond_5

    return-void

    .line 265
    :cond_5
    invoke-static/range {p1 .. p2}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->pack(B[B)[B

    move-result-object v12

    if-eqz p3, :cond_6

    iget v3, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendCount:I

    move v13, v3

    goto :goto_3

    :cond_6
    const/4 v13, 0x1

    :goto_3
    if-eqz p3, :cond_7

    .line 266
    iget v2, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendRecvTimeout:I

    move v14, v2

    goto :goto_4

    :cond_7
    const/4 v14, 0x0

    :goto_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    .line 265
    invoke-virtual/range {v11 .. v16}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send([BIIJ)V

    :cond_8
    :goto_5
    return-void
.end method

.method public send(B[B[B)V
    .locals 15

    move-object v0, p0

    .line 339
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->stop()V

    .line 342
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_2

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v1

    const/16 v2, 0x15

    if-ne v1, v2, :cond_0

    goto :goto_0

    .line 348
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v1

    const/16 v2, 0x16

    if-ne v1, v2, :cond_4

    .line 350
    iget-object v3, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    if-nez v3, :cond_1

    return-void

    .line 354
    :cond_1
    invoke-static/range {p1 .. p3}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->pack_serialport6004(B[B[B)[B

    move-result-object v4

    iget v5, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendCount:I

    iget v6, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendRecvTimeout:I

    .line 355
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 354
    invoke-virtual/range {v3 .. v8}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send([BIIJ)V

    goto :goto_1

    .line 343
    :cond_2
    :goto_0
    iget-object v9, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    if-nez v9, :cond_3

    return-void

    .line 346
    :cond_3
    invoke-static/range {p1 .. p3}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->pack(B[B[B)[B

    move-result-object v10

    iget v11, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendCount:I

    iget v12, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendRecvTimeout:I

    .line 347
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    .line 346
    invoke-virtual/range {v9 .. v14}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send([BIIJ)V

    :cond_4
    :goto_1
    return-void
.end method

.method public send([B)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 359
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->stop()V

    .line 362
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v2

    const/16 v3, -0x40

    const/4 v4, 0x1

    if-eq v2, v4, :cond_2

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v2

    const/16 v4, 0x15

    if-ne v2, v4, :cond_0

    goto :goto_0

    .line 368
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v2

    const/16 v4, 0x16

    if-ne v2, v4, :cond_4

    .line 369
    iget-object v5, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    if-nez v5, :cond_1

    return-void

    .line 373
    :cond_1
    invoke-static {v3, v1}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->pack_serialport6004(B[B)[B

    move-result-object v6

    iget v7, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendCount:I

    iget v8, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendRecvTimeout:I

    .line 374
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    .line 373
    invoke-virtual/range {v5 .. v10}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send([BIIJ)V

    goto :goto_1

    .line 363
    :cond_2
    :goto_0
    iget-object v11, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    if-nez v11, :cond_3

    return-void

    .line 366
    :cond_3
    invoke-static {v3, v1}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->pack(B[B)[B

    move-result-object v12

    iget v13, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendCount:I

    iget v14, v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendRecvTimeout:I

    .line 367
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    .line 366
    invoke-virtual/range {v11 .. v16}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send([BIIJ)V

    :cond_4
    :goto_1
    return-void
.end method

.method public sendOk(J)V
    .locals 0

    .line 507
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->stop()V

    .line 508
    iget-object p1, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCallback:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;

    invoke-interface {p1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;->tcpSendOk()V

    return-void
.end method

.method public send_foracdp2_6002(B[B)V
    .locals 8

    .line 315
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->stop()V

    .line 316
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v1, 0x15

    if-ne v0, v1, :cond_1

    .line 317
    iget-object v2, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient_ACPD2_6002:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    if-nez v2, :cond_0

    return-void

    .line 320
    :cond_0
    invoke-static {p1, p2}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->pack(B[B)[B

    move-result-object v3

    iget v4, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendCount:I

    iget v5, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendRecvTimeout:I

    .line 321
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 320
    invoke-virtual/range {v2 .. v7}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send([BIIJ)V

    goto :goto_0

    .line 322
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v1, 0x16

    if-ne v0, v1, :cond_3

    .line 323
    iget-object v2, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    if-nez v2, :cond_2

    return-void

    .line 327
    :cond_2
    invoke-static {p1, p2}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->pack(B[B)[B

    move-result-object v3

    iget v4, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendCount:I

    iget v5, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendRecvTimeout:I

    .line 328
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 327
    invoke-virtual/range {v2 .. v7}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send([BIIJ)V

    :cond_3
    :goto_0
    return-void
.end method

.method public send_foracdp2_6002(B[BZ)V
    .locals 10

    .line 278
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->stop()V

    .line 280
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/16 v3, 0x15

    if-ne v0, v3, :cond_3

    .line 281
    iget-object v4, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient_ACPD2_6002:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    if-nez v4, :cond_0

    return-void

    .line 284
    :cond_0
    invoke-static {p1, p2}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->pack(B[B)[B

    move-result-object v5

    if-eqz p3, :cond_1

    iget v2, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendCount:I

    move v6, v2

    goto :goto_0

    :cond_1
    const/4 v6, 0x1

    :goto_0
    if-eqz p3, :cond_2

    .line 285
    iget v1, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendRecvTimeout:I

    move v7, v1

    goto :goto_1

    :cond_2
    const/4 v7, 0x0

    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 284
    invoke-virtual/range {v4 .. v9}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send([BIIJ)V

    goto :goto_4

    .line 286
    :cond_3
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v3, 0x16

    if-ne v0, v3, :cond_7

    .line 288
    iget-object v4, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    if-nez v4, :cond_4

    return-void

    .line 291
    :cond_4
    invoke-static {p1, p2}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->pack(B[B)[B

    move-result-object v5

    if-eqz p3, :cond_5

    iget v2, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendCount:I

    move v6, v2

    goto :goto_2

    :cond_5
    const/4 v6, 0x1

    :goto_2
    if-eqz p3, :cond_6

    .line 292
    iget v1, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpSendRecvTimeout:I

    move v7, v1

    goto :goto_3

    :cond_6
    const/4 v7, 0x0

    :goto_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 291
    invoke-virtual/range {v4 .. v9}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send([BIIJ)V

    :cond_7
    :goto_4
    return-void
.end method

.method public setListener(Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V
    .locals 0

    .line 378
    iput-object p1, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCallback:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;

    return-void
.end method

.method public setServerIP(Ljava/lang/String;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpIp:Ljava/lang/String;

    return-void
.end method

.method public startPassiveRecvTimer()V
    .locals 1

    const/4 v0, 0x3

    .line 384
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->startPassiveRecvTimer(I)V

    return-void
.end method

.method public startPassiveRecvTimer(I)V
    .locals 1

    if-ltz p1, :cond_1

    .line 387
    iget-object p1, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mIsPassiveRecvTimerStart:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 389
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mIsPassiveRecvTimerStart:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public tcpConnected()V
    .locals 8

    .line 422
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x5

    const/4 v3, 0x0

    const-string v4, ","

    const-string v5, "tcp\u8fde\u63a5\u6210\u529f\u3002"

    const/4 v6, 0x1

    if-eq v0, v6, :cond_2

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v7, 0x16

    if-ne v0, v7, :cond_0

    goto :goto_0

    .line 433
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v7, 0x15

    if-ne v0, v7, :cond_4

    .line 434
    sget-object v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient_ACPD2_6002:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v5}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->getServerIP()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient_ACPD2_6002:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v4}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->getServerPort()I

    move-result v4

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 435
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCallback:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;

    if-eqz v0, :cond_1

    .line 436
    invoke-interface {v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;->tcpConnected()V

    .line 439
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mIsStop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 441
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient_ACPD2_6002:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    invoke-direct {p0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getOrCreateWorkRunnable()Ljava/lang/Runnable;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 442
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient_ACPD2_6002:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->setIdleTimeout(I)V

    .line 443
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient_ACPD2_6002:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0, v6, v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->setIsIdleCheckModel(ZI)V

    goto :goto_1

    .line 423
    :cond_2
    :goto_0
    sget-object v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v5}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->getServerIP()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v4}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->getServerPort()I

    move-result v4

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 424
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCallback:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;

    if-eqz v0, :cond_3

    .line 425
    invoke-interface {v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;->tcpConnected()V

    .line 428
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mIsStop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 430
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    invoke-direct {p0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getOrCreateWorkRunnable()Ljava/lang/Runnable;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 431
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->setIdleTimeout(I)V

    .line 432
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mTcpClient:Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0, v6, v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->setIsIdleCheckModel(ZI)V

    :cond_4
    :goto_1
    return-void
.end method

.method public tcpDisconnected()V
    .locals 2

    .line 449
    sget-object v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->TAG:Ljava/lang/String;

    const-string v1, "tcp\u5df2\u7ecf\u65ad\u5f00\u3002"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 450
    iget-object v0, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCallback:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;

    if-eqz v0, :cond_0

    .line 451
    invoke-interface {v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;->tcpDisconnected()V

    .line 452
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->close()V

    const/4 v0, 0x0

    .line 453
    sput-short v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCurrentFmsn:S

    return-void
.end method

.method public timeout(J)V
    .locals 0

    .line 513
    sget-object p1, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->TAG:Ljava/lang/String;

    const-string p2, "tcp\u8d85\u65f6\u3002"

    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 514
    iget-object p1, p0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->mCallback:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;

    if-eqz p1, :cond_0

    .line 515
    invoke-interface {p1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;->tcpTimeout()V

    :cond_0
    return-void
.end method
