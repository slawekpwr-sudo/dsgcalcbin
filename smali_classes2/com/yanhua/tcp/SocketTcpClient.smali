.class public Lcom/yanhua/tcp/SocketTcpClient;
.super Ljava/lang/Object;
.source "SocketTcpClient.java"

# interfaces
.implements Lcom/my/timer/MyTimer$TimeoutCallback;


# static fields
.field public static LogFileDir:Ljava/lang/String;

.field public static LogPreStr:Ljava/lang/String;

.field private static final TAG:Ljava/lang/String;

.field private static mExecutorService:Ljava/util/concurrent/ExecutorService;

.field private static mLastActivityTime:J


# instance fields
.field lastreceive:I

.field private mAlreadySendArray:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Lcom/yanhua/tcp/SendDataObject;",
            ">;"
        }
    .end annotation
.end field

.field private mCallback:Lcom/yanhua/tcp/ISocketTcpClientCallback;

.field private mConnectRunnable:Ljava/lang/Runnable;

.field private mConnectTimeout:I

.field private mIdleTimeout:I

.field private final mIdleTimeoutId:J

.field private mInputStream:Ljava/io/InputStream;

.field private mIsConnecting:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mIsIdleCheckModel:Z

.field private mIsShowLog:Z

.field private mIsShowLogTimer:Z

.field private mLastRecvTime:Ljava/util/concurrent/atomic/AtomicLong;

.field private mLastSendTime:Ljava/util/concurrent/atomic/AtomicLong;

.field private mLogQueue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mOutputStream:Ljava/io/OutputStream;

.field private mReceiveRunnable:Ljava/lang/Runnable;

.field private mRecvBufferSize:I

.field private mRecvTimeout:I

.field private mRecvTimeoutTcp:I

.field private mReuseSendArray:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Lcom/yanhua/tcp/SendDataObject;",
            ">;"
        }
    .end annotation
.end field

.field private mSendBufferSize:I

.field private mSendRunnable:Ljava/lang/Runnable;

.field private mServerIP:Ljava/lang/String;

.field private mServerPort:I

.field private mSocket:Ljava/net/Socket;

.field private mTimerArray:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private mWaitForSendQueue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Lcom/yanhua/tcp/SendDataObject;",
            ">;"
        }
    .end annotation
.end field

.field private mWriteLogRunnable:Ljava/lang/Runnable;

.field private myTimer:Lcom/my/timer/MyTimer;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 50
    const-class v0, Lcom/yanhua/tcp/SocketTcpClient;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    const-wide/16 v0, -0x1

    .line 74
    sput-wide v0, Lcom/yanhua/tcp/SocketTcpClient;->mLastActivityTime:J

    const/4 v0, 0x0

    .line 89
    sput-object v0, Lcom/yanhua/tcp/SocketTcpClient;->LogFileDir:Ljava/lang/String;

    const-string v0, ""

    .line 90
    sput-object v0, Lcom/yanhua/tcp/SocketTcpClient;->LogPreStr:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILcom/yanhua/tcp/ISocketTcpClientCallback;)V
    .locals 7

    const/16 v4, 0x2710

    const/16 v5, 0xbb8

    const v6, 0x36ee80

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    .line 93
    invoke-direct/range {v0 .. v6}, Lcom/yanhua/tcp/SocketTcpClient;-><init>(Ljava/lang/String;ILcom/yanhua/tcp/ISocketTcpClientCallback;III)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILcom/yanhua/tcp/ISocketTcpClientCallback;III)V
    .locals 3

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x2710

    .line 60
    iput v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mConnectTimeout:I

    const v0, 0x36ee80

    .line 61
    iput v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mRecvTimeoutTcp:I

    const/16 v0, 0xbb8

    .line 62
    iput v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mRecvTimeout:I

    const/16 v0, 0x2800

    .line 63
    iput v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mSendBufferSize:I

    .line 64
    iput v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mRecvBufferSize:I

    .line 75
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mWaitForSendQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 76
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mLogQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    const/4 v0, 0x1

    .line 84
    iput-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLog:Z

    .line 85
    iput-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLogTimer:Z

    const/4 v0, 0x0

    .line 86
    iput-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsIdleCheckModel:Z

    const/4 v1, 0x5

    .line 87
    iput v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIdleTimeout:I

    .line 88
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIdleTimeoutId:J

    const v1, -0x186a0

    .line 327
    iput v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->lastreceive:I

    .line 99
    iput-object p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mServerIP:Ljava/lang/String;

    .line 100
    iput p2, p0, Lcom/yanhua/tcp/SocketTcpClient;->mServerPort:I

    .line 101
    iput-object p3, p0, Lcom/yanhua/tcp/SocketTcpClient;->mCallback:Lcom/yanhua/tcp/ISocketTcpClientCallback;

    mul-int/lit16 p4, p4, 0x3e8

    .line 102
    iput p4, p0, Lcom/yanhua/tcp/SocketTcpClient;->mConnectTimeout:I

    mul-int/lit16 p5, p5, 0x3e8

    .line 103
    iput p5, p0, Lcom/yanhua/tcp/SocketTcpClient;->mRecvTimeout:I

    mul-int/lit16 p6, p6, 0x3e8

    .line 104
    iput p6, p0, Lcom/yanhua/tcp/SocketTcpClient;->mRecvTimeoutTcp:I

    .line 106
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsConnecting:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 107
    new-instance p1, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 p2, -0x1

    invoke-direct {p1, p2, p3}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mLastRecvTime:Ljava/util/concurrent/atomic/AtomicLong;

    .line 108
    new-instance p1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {p1, p2, p3}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mLastSendTime:Ljava/util/concurrent/atomic/AtomicLong;

    .line 111
    new-instance p1, Landroid/util/LongSparseArray;

    invoke-direct {p1}, Landroid/util/LongSparseArray;-><init>()V

    iput-object p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mReuseSendArray:Landroid/util/LongSparseArray;

    .line 112
    new-instance p1, Landroid/util/LongSparseArray;

    invoke-direct {p1}, Landroid/util/LongSparseArray;-><init>()V

    iput-object p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mAlreadySendArray:Landroid/util/LongSparseArray;

    .line 113
    new-instance p1, Landroid/util/LongSparseArray;

    invoke-direct {p1}, Landroid/util/LongSparseArray;-><init>()V

    iput-object p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mTimerArray:Landroid/util/LongSparseArray;

    .line 114
    sget-object p1, Lcom/yanhua/tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez p1, :cond_0

    .line 115
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    sput-object p1, Lcom/yanhua/tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 116
    :cond_0
    new-instance p1, Lcom/my/timer/MyTimer;

    const/4 p2, 0x4

    iget p3, p0, Lcom/yanhua/tcp/SocketTcpClient;->mRecvTimeout:I

    invoke-direct {p1, p2, p0, p3}, Lcom/my/timer/MyTimer;-><init>(ILjava/lang/Object;I)V

    iput-object p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->myTimer:Lcom/my/timer/MyTimer;

    const-string p1, "\u521b\u5efatcp\u5bf9\u8c61"

    .line 117
    invoke-direct {p0, p1}, Lcom/yanhua/tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    .line 118
    invoke-direct {p0}, Lcom/yanhua/tcp/SocketTcpClient;->initSocket()V

    .line 119
    invoke-direct {p0}, Lcom/yanhua/tcp/SocketTcpClient;->initRunnable()V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/lang/String;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mServerIP:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/yanhua/tcp/SocketTcpClient;)I
    .locals 0

    .line 49
    iget p0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mServerPort:I

    return p0
.end method

.method static synthetic access$1000(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/lang/Runnable;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mWriteLogRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/yanhua/tcp/SocketTcpClient;)Z
    .locals 0

    .line 49
    iget-boolean p0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsIdleCheckModel:Z

    return p0
.end method

.method static synthetic access$1200(Lcom/yanhua/tcp/SocketTcpClient;)J
    .locals 2

    .line 49
    iget-wide v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIdleTimeoutId:J

    return-wide v0
.end method

.method static synthetic access$1300(Lcom/yanhua/tcp/SocketTcpClient;)I
    .locals 0

    .line 49
    iget p0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIdleTimeout:I

    return p0
.end method

.method static synthetic access$1400(Lcom/yanhua/tcp/SocketTcpClient;)Lcom/my/timer/MyTimer;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/yanhua/tcp/SocketTcpClient;->myTimer:Lcom/my/timer/MyTimer;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/yanhua/tcp/SocketTcpClient;)Landroid/util/LongSparseArray;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mTimerArray:Landroid/util/LongSparseArray;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/yanhua/tcp/SocketTcpClient;ILjava/lang/String;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/yanhua/tcp/SocketTcpClient;->callbackError(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsConnecting:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/yanhua/tcp/SocketTcpClient;)I
    .locals 0

    .line 49
    iget p0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mRecvBufferSize:I

    return p0
.end method

.method static synthetic access$1900()J
    .locals 2

    .line 49
    sget-wide v0, Lcom/yanhua/tcp/SocketTcpClient;->mLastActivityTime:J

    return-wide v0
.end method

.method static synthetic access$1902(J)J
    .locals 0

    .line 49
    sput-wide p0, Lcom/yanhua/tcp/SocketTcpClient;->mLastActivityTime:J

    return-wide p0
.end method

.method static synthetic access$200(Lcom/yanhua/tcp/SocketTcpClient;)I
    .locals 0

    .line 49
    iget p0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mConnectTimeout:I

    return p0
.end method

.method static synthetic access$2000(Lcom/yanhua/tcp/SocketTcpClient;)Z
    .locals 0

    .line 49
    iget-boolean p0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLog:Z

    return p0
.end method

.method static synthetic access$2100()Ljava/lang/String;
    .locals 1

    .line 49
    sget-object v0, Lcom/yanhua/tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2200(Lcom/yanhua/tcp/SocketTcpClient;Ljava/lang/String;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/yanhua/tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2300(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/util/concurrent/atomic/AtomicLong;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mLastRecvTime:Ljava/util/concurrent/atomic/AtomicLong;

    return-object p0
.end method

.method static synthetic access$2400(Lcom/yanhua/tcp/SocketTcpClient;[BI)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/yanhua/tcp/SocketTcpClient;->callbackRecveive([BI)V

    return-void
.end method

.method static synthetic access$2500(Lcom/yanhua/tcp/SocketTcpClient;J)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/yanhua/tcp/SocketTcpClient;->callbackTimeout(J)V

    return-void
.end method

.method static synthetic access$2600(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mWaitForSendQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object p0
.end method

.method static synthetic access$2700(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/util/concurrent/atomic/AtomicLong;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mLastSendTime:Ljava/util/concurrent/atomic/AtomicLong;

    return-object p0
.end method

.method static synthetic access$2800(Lcom/yanhua/tcp/SocketTcpClient;)Landroid/util/LongSparseArray;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mAlreadySendArray:Landroid/util/LongSparseArray;

    return-object p0
.end method

.method static synthetic access$2900(Lcom/yanhua/tcp/SocketTcpClient;J)V
    .locals 0

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/yanhua/tcp/SocketTcpClient;->callbackSendOk(J)V

    return-void
.end method

.method static synthetic access$300(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/net/Socket;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    return-object p0
.end method

.method static synthetic access$3000(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mLogQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object p0
.end method

.method static synthetic access$400(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/io/InputStream;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mInputStream:Ljava/io/InputStream;

    return-object p0
.end method

.method static synthetic access$402(Lcom/yanhua/tcp/SocketTcpClient;Ljava/io/InputStream;)Ljava/io/InputStream;
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mInputStream:Ljava/io/InputStream;

    return-object p1
.end method

.method static synthetic access$500(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/io/OutputStream;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mOutputStream:Ljava/io/OutputStream;

    return-object p0
.end method

.method static synthetic access$502(Lcom/yanhua/tcp/SocketTcpClient;Ljava/io/OutputStream;)Ljava/io/OutputStream;
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mOutputStream:Ljava/io/OutputStream;

    return-object p1
.end method

.method static synthetic access$600(Lcom/yanhua/tcp/SocketTcpClient;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/yanhua/tcp/SocketTcpClient;->callbackConnected()V

    return-void
.end method

.method static synthetic access$700(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/lang/Runnable;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mReceiveRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$800()Ljava/util/concurrent/ExecutorService;
    .locals 1

    .line 49
    sget-object v0, Lcom/yanhua/tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method static synthetic access$900(Lcom/yanhua/tcp/SocketTcpClient;)Ljava/lang/Runnable;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mSendRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method private callbackConnected()V
    .locals 2

    .line 552
    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_0

    .line 553
    sget-object v0, Lcom/yanhua/tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    const-string v1, "callbackConnected"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 554
    :cond_0
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mCallback:Lcom/yanhua/tcp/ISocketTcpClientCallback;

    if-eqz v0, :cond_1

    .line 555
    invoke-interface {v0}, Lcom/yanhua/tcp/ISocketTcpClientCallback;->tcpConnected()V

    :cond_1
    const-string v0, "\uff08\u56de\u8c03\uff09\u5df2\u8fde\u63a5"

    .line 556
    invoke-direct {p0, v0}, Lcom/yanhua/tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    return-void
.end method

.method private callbackDisConnected()V
    .locals 2

    .line 559
    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_0

    .line 560
    sget-object v0, Lcom/yanhua/tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    const-string v1, "callbackDisConnected"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 561
    :cond_0
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mCallback:Lcom/yanhua/tcp/ISocketTcpClientCallback;

    if-eqz v0, :cond_1

    .line 562
    invoke-interface {v0}, Lcom/yanhua/tcp/ISocketTcpClientCallback;->tcpDisconnected()V

    :cond_1
    const-string v0, "\uff08\u56de\u8c03\uff09\u5df2\u65ad\u5f00"

    .line 563
    invoke-direct {p0, v0}, Lcom/yanhua/tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    return-void
.end method

.method private callbackError(ILjava/lang/String;)V
    .locals 3

    .line 545
    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_0

    .line 546
    sget-object v0, Lcom/yanhua/tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "callbackError:Error number:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", error string:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 547
    :cond_0
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mCallback:Lcom/yanhua/tcp/ISocketTcpClientCallback;

    if-eqz v0, :cond_1

    .line 548
    invoke-interface {v0, p1, p2}, Lcom/yanhua/tcp/ISocketTcpClientCallback;->error(ILjava/lang/String;)V

    .line 549
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\uff08\u56de\u8c03\uff09\u9519\u8bef\uff1a"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    return-void
.end method

.method private callbackIdleTimeout()V
    .locals 2

    .line 589
    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v0, :cond_0

    .line 590
    sget-object v0, Lcom/yanhua/tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    const-string v1, "callbackIdleTimeout."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 591
    :cond_0
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mCallback:Lcom/yanhua/tcp/ISocketTcpClientCallback;

    if-eqz v0, :cond_1

    .line 592
    invoke-interface {v0}, Lcom/yanhua/tcp/ISocketTcpClientCallback;->idle()V

    .line 593
    :cond_1
    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v0, :cond_2

    const-string v0, "\uff08\u56de\u8c03\uff09\u7a7a\u95f2\u8d85\u65f6"

    .line 594
    invoke-direct {p0, v0}, Lcom/yanhua/tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method private callbackReSendcountnull(Lcom/yanhua/tcp/SendDataObject;)V
    .locals 2

    .line 616
    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v0, :cond_0

    .line 617
    sget-object v0, Lcom/yanhua/tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    const-string v1, "callbackReSendcountnull."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 618
    :cond_0
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mCallback:Lcom/yanhua/tcp/ISocketTcpClientCallback;

    if-eqz v0, :cond_1

    .line 619
    invoke-interface {v0, p1}, Lcom/yanhua/tcp/ISocketTcpClientCallback;->resendcountnull(Lcom/yanhua/tcp/SendDataObject;)V

    :cond_1
    return-void
.end method

.method private callbackRecveive([BI)V
    .locals 3

    .line 566
    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_0

    .line 567
    sget-object v0, Lcom/yanhua/tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "callbackRecveive:data.len"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 568
    :cond_0
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mCallback:Lcom/yanhua/tcp/ISocketTcpClientCallback;

    if-eqz v0, :cond_1

    .line 569
    invoke-interface {v0, p1, p2}, Lcom/yanhua/tcp/ISocketTcpClientCallback;->receive([BI)V

    :cond_1
    return-void
.end method

.method private callbackSendOk(J)V
    .locals 3

    .line 572
    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_0

    .line 573
    sget-object v0, Lcom/yanhua/tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "callbackSendOk:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 574
    :cond_0
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mCallback:Lcom/yanhua/tcp/ISocketTcpClientCallback;

    if-eqz v0, :cond_1

    .line 575
    invoke-interface {v0, p1, p2}, Lcom/yanhua/tcp/ISocketTcpClientCallback;->sendOk(J)V

    :cond_1
    const-string p1, "\uff08\u56de\u8c03\uff09\u53d1\u9001\u6210\u529f"

    .line 576
    invoke-direct {p0, p1}, Lcom/yanhua/tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    return-void
.end method

.method private callbackTimeout(J)V
    .locals 3

    .line 579
    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v0, :cond_0

    .line 580
    sget-object v0, Lcom/yanhua/tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "callbackTimeout:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 581
    :cond_0
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mCallback:Lcom/yanhua/tcp/ISocketTcpClientCallback;

    if-eqz v0, :cond_1

    .line 582
    invoke-interface {v0, p1, p2}, Lcom/yanhua/tcp/ISocketTcpClientCallback;->timeout(J)V

    .line 584
    :cond_1
    iget-boolean p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz p1, :cond_2

    const-string p1, "\uff08\u56de\u8c03\uff09\u8d85\u65f6"

    .line 585
    invoke-direct {p0, p1}, Lcom/yanhua/tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method private cancelTimers()V
    .locals 4

    .line 487
    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v0, :cond_0

    const-string v0, "\u53d6\u6d88\u6240\u6709\u5b9a\u65f6\u5668"

    .line 488
    invoke-direct {p0, v0}, Lcom/yanhua/tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    .line 490
    :goto_0
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mTimerArray:Landroid/util/LongSparseArray;

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 491
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->myTimer:Lcom/my/timer/MyTimer;

    iget-object v2, p0, Lcom/yanhua/tcp/SocketTcpClient;->mTimerArray:Landroid/util/LongSparseArray;

    invoke-virtual {v2, v0}, Landroid/util/LongSparseArray;->keyAt(I)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/my/timer/MyTimer;->cancel(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 492
    :cond_1
    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v0, :cond_2

    const-string v0, "\u53d6\u6d88\u6240\u6709\u5b9a\u65f6\u5668\u6b63\u5e38"

    .line 493
    invoke-direct {p0, v0}, Lcom/yanhua/tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 495
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 496
    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v0, :cond_2

    const-string v0, "\u53d6\u6d88\u6240\u6709\u5b9a\u65f6\u5668\u5f02\u5e38"

    .line 497
    invoke-direct {p0, v0}, Lcom/yanhua/tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 499
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mTimerArray:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Landroid/util/LongSparseArray;->clear()V

    return-void

    :goto_2
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mTimerArray:Landroid/util/LongSparseArray;

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->clear()V

    .line 500
    throw v0
.end method

.method private checkTcpIdle()V
    .locals 8

    .line 597
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 598
    sget-wide v2, Lcom/yanhua/tcp/SocketTcpClient;->mLastActivityTime:J

    iget-object v4, p0, Lcom/yanhua/tcp/SocketTcpClient;->mLastRecvTime:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    iget-object v6, p0, Lcom/yanhua/tcp/SocketTcpClient;->mLastSendTime:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    sub-long v2, v0, v2

    iget v4, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIdleTimeout:I

    mul-int/lit16 v4, v4, 0x3e8

    int-to-long v4, v4

    cmp-long v6, v2, v4

    if-lez v6, :cond_1

    .line 599
    iget-boolean v2, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLog:Z

    const-string v3, "-------mIdleTimeoutId:"

    if-eqz v2, :cond_0

    iget-boolean v2, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v2, :cond_0

    .line 600
    sget-object v2, Lcom/yanhua/tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    const-string v4, "-------IdleTimeout"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 601
    sget-object v2, Lcom/yanhua/tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "-------mLastRecvTime:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/yanhua/tcp/SocketTcpClient;->mLastRecvTime:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 602
    sget-object v2, Lcom/yanhua/tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "-------mLastSendTime:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/yanhua/tcp/SocketTcpClient;->mLastSendTime:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 603
    sget-object v2, Lcom/yanhua/tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "-------mLastActivityTime:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v5, Lcom/yanhua/tcp/SocketTcpClient;->mLastActivityTime:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 604
    sget-object v2, Lcom/yanhua/tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "-------currentTime:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 605
    sget-object v2, Lcom/yanhua/tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "-------mIdleTimeout:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIdleTimeout:I

    mul-int/lit16 v5, v5, 0x3e8

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 606
    sget-object v2, Lcom/yanhua/tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIdleTimeoutId:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 609
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\uff08\u56de\u8c03\uff09\u7a7a\u95f2\u8d85\u65f6 checkTcpIdle \u5f53\u524d\u65f6\u95f4 l "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "--mLastRecvTime:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mLastRecvTime:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "--mLastSendTime:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mLastSendTime:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "--mLastActivityTime:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v0, Lcom/yanhua/tcp/SocketTcpClient;->mLastActivityTime:J

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "--mIdleTimeout:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIdleTimeout:I

    mul-int/lit16 v0, v0, 0x3e8

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIdleTimeoutId:J

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/yanhua/tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    .line 610
    invoke-direct {p0}, Lcom/yanhua/tcp/SocketTcpClient;->callbackIdleTimeout()V

    :cond_1
    return-void
.end method

.method private closeSocket()V
    .locals 3

    const-string v0, "\u5173\u95edsocket"

    .line 503
    invoke-direct {p0, v0}, Lcom/yanhua/tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 505
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mInputStream:Ljava/io/InputStream;

    if-eqz v1, :cond_0

    .line 506
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mInputStream:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 507
    :cond_0
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mOutputStream:Ljava/io/OutputStream;

    if-eqz v1, :cond_1

    .line 508
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mOutputStream:Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 509
    :cond_1
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    if-eqz v1, :cond_2

    .line 510
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->close()V

    :cond_2
    const-string v1, "\u5173\u95edsocket\u6b63\u5e38"

    .line 511
    invoke-direct {p0, v1}, Lcom/yanhua/tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    :try_start_1
    const-string v2, "\u5173\u95edsocket\u5f02\u5e38"

    .line 513
    invoke-direct {p0, v2}, Lcom/yanhua/tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    .line 514
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 516
    :goto_0
    iput-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mInputStream:Ljava/io/InputStream;

    .line 517
    iput-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mOutputStream:Ljava/io/OutputStream;

    .line 518
    iput-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    return-void

    .line 516
    :goto_1
    iput-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mInputStream:Ljava/io/InputStream;

    .line 517
    iput-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mOutputStream:Ljava/io/OutputStream;

    .line 518
    iput-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    .line 519
    throw v1
.end method

.method private initRunnable()V
    .locals 1

    .line 348
    new-instance v0, Lcom/yanhua/tcp/SocketTcpClient$1;

    invoke-direct {v0, p0}, Lcom/yanhua/tcp/SocketTcpClient$1;-><init>(Lcom/yanhua/tcp/SocketTcpClient;)V

    iput-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mConnectRunnable:Ljava/lang/Runnable;

    .line 376
    new-instance v0, Lcom/yanhua/tcp/SocketTcpClient$2;

    invoke-direct {v0, p0}, Lcom/yanhua/tcp/SocketTcpClient$2;-><init>(Lcom/yanhua/tcp/SocketTcpClient;)V

    iput-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mReceiveRunnable:Ljava/lang/Runnable;

    .line 418
    new-instance v0, Lcom/yanhua/tcp/SocketTcpClient$3;

    invoke-direct {v0, p0}, Lcom/yanhua/tcp/SocketTcpClient$3;-><init>(Lcom/yanhua/tcp/SocketTcpClient;)V

    iput-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mSendRunnable:Ljava/lang/Runnable;

    .line 471
    new-instance v0, Lcom/yanhua/tcp/SocketTcpClient$4;

    invoke-direct {v0, p0}, Lcom/yanhua/tcp/SocketTcpClient$4;-><init>(Lcom/yanhua/tcp/SocketTcpClient;)V

    iput-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mWriteLogRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method private initSocket()V
    .locals 3

    const-string v0, "\u521d\u59cb\u5316socket"

    .line 329
    invoke-direct {p0, v0}, Lcom/yanhua/tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    .line 330
    invoke-direct {p0}, Lcom/yanhua/tcp/SocketTcpClient;->closeSocket()V

    .line 331
    invoke-direct {p0}, Lcom/yanhua/tcp/SocketTcpClient;->cancelTimers()V

    .line 332
    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    iput-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    const/4 v0, 0x1

    .line 334
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    invoke-virtual {v1, v0}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    .line 335
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    invoke-virtual {v1, v0}, Ljava/net/Socket;->setKeepAlive(Z)V

    .line 336
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    iget v2, p0, Lcom/yanhua/tcp/SocketTcpClient;->mSendBufferSize:I

    invoke-virtual {v1, v2}, Ljava/net/Socket;->setSendBufferSize(I)V

    .line 337
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    iget v2, p0, Lcom/yanhua/tcp/SocketTcpClient;->mRecvBufferSize:I

    invoke-virtual {v1, v2}, Ljava/net/Socket;->setReceiveBufferSize(I)V

    .line 338
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    const/16 v2, 0x14

    invoke-virtual {v1, v2}, Ljava/net/Socket;->setTrafficClass(I)V

    .line 339
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    iget v2, p0, Lcom/yanhua/tcp/SocketTcpClient;->mRecvTimeoutTcp:I

    invoke-virtual {v1, v2}, Ljava/net/Socket;->setSoTimeout(I)V

    const-string v1, "\u65b0\u5efasocket\u5b8c\u6210"

    .line 340
    invoke-direct {p0, v1}, Lcom/yanhua/tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 342
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 343
    invoke-direct {p0}, Lcom/yanhua/tcp/SocketTcpClient;->closeSocket()V

    .line 344
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/yanhua/tcp/SocketTcpClient;->callbackError(ILjava/lang/String;)V

    :goto_0
    return-void
.end method

.method private send(Lcom/yanhua/tcp/SendDataObject;)V
    .locals 1

    if-nez p1, :cond_0

    const/16 p1, 0x100

    const-string v0, "SendDataObject is null."

    .line 523
    invoke-direct {p0, p1, v0}, Lcom/yanhua/tcp/SocketTcpClient;->callbackError(ILjava/lang/String;)V

    goto :goto_0

    .line 527
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mWaitForSendQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 529
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private writeLog(Ljava/lang/String;)V
    .locals 1

    .line 540
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mLogQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method


# virtual methods
.method public close()V
    .locals 5

    const/4 v0, 0x0

    .line 155
    iput-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mCallback:Lcom/yanhua/tcp/ISocketTcpClientCallback;

    .line 156
    invoke-direct {p0}, Lcom/yanhua/tcp/SocketTcpClient;->cancelTimers()V

    .line 158
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mWaitForSendQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    .line 159
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mReuseSendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->clear()V

    .line 160
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mAlreadySendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->clear()V

    .line 161
    sget-object v1, Lcom/yanhua/tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    if-eqz v1, :cond_0

    .line 162
    sget-object v1, Lcom/yanhua/tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 163
    sget-object v1, Lcom/yanhua/tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    const-wide/16 v2, 0x1

    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v1, v2, v3, v4}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 165
    sget-object v1, Lcom/yanhua/tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    if-eqz v1, :cond_0

    .line 166
    sget-object v1, Lcom/yanhua/tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 170
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 171
    sget-object v1, Lcom/yanhua/tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    if-eqz v1, :cond_0

    .line 172
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 174
    :cond_0
    :goto_0
    invoke-direct {p0}, Lcom/yanhua/tcp/SocketTcpClient;->closeSocket()V

    .line 175
    sput-object v0, Lcom/yanhua/tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    const-wide/16 v0, -0x1

    .line 176
    sput-wide v0, Lcom/yanhua/tcp/SocketTcpClient;->mLastActivityTime:J

    return-void
.end method

.method public connect()V
    .locals 3

    .line 137
    invoke-virtual {p0}, Lcom/yanhua/tcp/SocketTcpClient;->isSocketEnable()Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    const-string v0, "Socket already enable."

    .line 138
    invoke-direct {p0, v1, v0}, Lcom/yanhua/tcp/SocketTcpClient;->callbackError(ILjava/lang/String;)V

    return-void

    .line 141
    :cond_0
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsConnecting:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-nez v0, :cond_2

    .line 142
    invoke-direct {p0}, Lcom/yanhua/tcp/SocketTcpClient;->initSocket()V

    .line 143
    sget-object v0, Lcom/yanhua/tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_1

    .line 144
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/yanhua/tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 145
    :cond_1
    sget-object v0, Lcom/yanhua/tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mConnectRunnable:Ljava/lang/Runnable;

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_2
    const-string v0, "Socket is connecting."

    .line 148
    invoke-direct {p0, v1, v0}, Lcom/yanhua/tcp/SocketTcpClient;->callbackError(ILjava/lang/String;)V

    :goto_0
    return-void
.end method

.method public getExecutorService()Ljava/util/concurrent/ExecutorService;
    .locals 1

    .line 535
    sget-object v0, Lcom/yanhua/tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public getServerIP()Ljava/lang/String;
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mServerIP:Ljava/lang/String;

    return-object v0
.end method

.method public getServerPort()I
    .locals 1

    .line 130
    iget v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mServerPort:I

    return v0
.end method

.method public isConnected()Z
    .locals 1

    .line 307
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/Socket;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isSocketEnable()Z
    .locals 1

    .line 311
    invoke-virtual {p0}, Lcom/yanhua/tcp/SocketTcpClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public myTimeoutCallback(J)V
    .locals 7

    .line 627
    iget-wide v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIdleTimeoutId:J

    cmp-long v2, v0, p1

    if-nez v2, :cond_0

    .line 628
    invoke-direct {p0}, Lcom/yanhua/tcp/SocketTcpClient;->checkTcpIdle()V

    .line 629
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mTimerArray:Landroid/util/LongSparseArray;

    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->myTimer:Lcom/my/timer/MyTimer;

    iget-wide v2, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIdleTimeoutId:J

    iget v4, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIdleTimeout:I

    int-to-long v4, v4

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/my/timer/MyTimer;->reStart(JJ)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 636
    :cond_0
    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mTimerArray:Landroid/util/LongSparseArray;

    invoke-virtual {v0, p1, p2}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_6

    .line 639
    iget-object v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mAlreadySendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/tcp/SendDataObject;

    if-eqz v0, :cond_5

    .line 641
    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getLastSendTime()J

    move-result-wide v1

    .line 643
    iget-object v3, p0, Lcom/yanhua/tcp/SocketTcpClient;->mLastRecvTime:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    const-string v5, ", pkid:"

    cmp-long v6, v1, v3

    if-lez v6, :cond_3

    .line 646
    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getSendCount()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x1

    .line 648
    invoke-virtual {v0, v1}, Lcom/yanhua/tcp/SendDataObject;->setIsresend(Z)V

    .line 649
    invoke-direct {p0, v0}, Lcom/yanhua/tcp/SocketTcpClient;->send(Lcom/yanhua/tcp/SendDataObject;)V

    .line 650
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5b9a\u65f6\u5668\u8d85\u65f6\uff0c\u91cd\u53d1\uff0c\u5269\u4f59\u91cd\u53d1\u6b21\u6570\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getSendCount()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",\u5185\u5bb9\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getBuffer()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/yanhua/tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    .line 651
    iget-boolean v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v1, :cond_7

    iget-boolean v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v1, :cond_7

    .line 652
    sget-object v1, Lcom/yanhua/tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "(Timeout)myTimeoutCallback:>>>Resend, timer id:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 653
    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getId()J

    move-result-wide p1

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 652
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 656
    :cond_1
    invoke-direct {p0, v0}, Lcom/yanhua/tcp/SocketTcpClient;->callbackReSendcountnull(Lcom/yanhua/tcp/SendDataObject;)V

    .line 657
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u5b9a\u65f6\u5668\u8d85\u65f6\uff0c\u91cd\u53d1\uff0c\u6ca1\u6709\u91cd\u53d1\u6b21\u6570\uff0c\u5f39\u51fa\u5bf9\u8bdd\u6846\u8ba9\u7528\u6237\u9009\u62e9\uff0c\u662f\u7ee7\u7eed\u91cd\u53d1\u8fd8\u662f\u9000\u51fa\u4e1a\u52a1\uff1a"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getSendCount()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    .line 659
    iget-boolean p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz p1, :cond_2

    .line 662
    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getId()J

    move-result-wide p1

    invoke-direct {p0, p1, p2}, Lcom/yanhua/tcp/SocketTcpClient;->callbackTimeout(J)V

    .line 663
    :cond_2
    iget-object p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mAlreadySendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getId()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Landroid/util/LongSparseArray;->remove(J)V

    .line 664
    iget-object p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mReuseSendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getId()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2, v0}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    goto/16 :goto_0

    .line 672
    :cond_3
    iget-boolean v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v1, :cond_4

    iget-boolean v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v1, :cond_4

    .line 673
    sget-object v1, Lcom/yanhua/tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "(NoTimeout)myTimeoutCallback:>>>doNothing:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 674
    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getId()J

    move-result-wide p1

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 673
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 676
    :cond_4
    iget-object p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mAlreadySendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getId()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Landroid/util/LongSparseArray;->remove(J)V

    .line 677
    iget-object p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mReuseSendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Lcom/yanhua/tcp/SendDataObject;->getId()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/util/LongSparseArray;->remove(J)V

    goto :goto_0

    .line 681
    :cond_5
    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v0, :cond_7

    .line 682
    sget-object v0, Lcom/yanhua/tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "(No object)myTimeoutCallback:>>>doNothing:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 686
    :cond_6
    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v0, :cond_7

    .line 687
    sget-object v0, Lcom/yanhua/tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u53d1\u9001\u6570\u636e:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    :goto_0
    return-void
.end method

.method public resend(Lcom/yanhua/tcp/SendDataObject;)V
    .locals 1

    if-nez p1, :cond_0

    const/16 p1, 0x100

    const-string v0, "Data is null."

    .line 211
    invoke-direct {p0, p1, v0}, Lcom/yanhua/tcp/SocketTcpClient;->callbackError(ILjava/lang/String;)V

    return-void

    .line 214
    :cond_0
    invoke-direct {p0, p1}, Lcom/yanhua/tcp/SocketTcpClient;->send(Lcom/yanhua/tcp/SendDataObject;)V

    return-void
.end method

.method public send(Ljava/nio/ByteBuffer;)V
    .locals 1

    if-eqz p1, :cond_2

    .line 180
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 184
    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0, p1}, Lcom/yanhua/tcp/SocketTcpClient;->send([B)V

    return-void

    :cond_2
    :goto_1
    const/16 p1, 0x100

    const-string v0, "Data is null."

    .line 181
    invoke-direct {p0, p1, v0}, Lcom/yanhua/tcp/SocketTcpClient;->callbackError(ILjava/lang/String;)V

    return-void
.end method

.method public send([B)V
    .locals 2

    if-nez p1, :cond_0

    const/16 p1, 0x100

    const-string v0, "Data is null."

    .line 189
    invoke-direct {p0, p1, v0}, Lcom/yanhua/tcp/SocketTcpClient;->callbackError(ILjava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 192
    array-length v1, p1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, p1, v0, v1}, Lcom/yanhua/tcp/SocketTcpClient;->send([BII)V

    return-void
.end method

.method public send([BII)V
    .locals 8

    if-nez p1, :cond_0

    const/16 p1, 0x100

    const-string p2, "Data is null."

    .line 196
    invoke-direct {p0, p1, p2}, Lcom/yanhua/tcp/SocketTcpClient;->callbackError(ILjava/lang/String;)V

    return-void

    :cond_0
    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 199
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    invoke-virtual/range {v0 .. v7}, Lcom/yanhua/tcp/SocketTcpClient;->send([BIIIIJ)V

    return-void
.end method

.method public send([BIIIIJ)V
    .locals 15

    move-object v1, p0

    move-object/from16 v0, p1

    move/from16 v4, p2

    move/from16 v5, p3

    .line 219
    :try_start_0
    array-length v2, v0

    const/16 v3, 0x100

    const/4 v6, 0x1

    if-ge v2, v6, :cond_0

    const-string v0, "Data is empty."

    .line 220
    invoke-direct {p0, v3, v0}, Lcom/yanhua/tcp/SocketTcpClient;->callbackError(ILjava/lang/String;)V

    goto/16 :goto_3

    :cond_0
    if-ge v4, v5, :cond_a

    if-ltz v4, :cond_a

    .line 222
    array-length v2, v0

    if-lt v5, v2, :cond_1

    goto/16 :goto_2

    .line 226
    :cond_1
    iget-object v2, v1, Lcom/yanhua/tcp/SocketTcpClient;->mReuseSendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v2}, Landroid/util/LongSparseArray;->size()I

    move-result v2

    const/4 v3, 0x0

    if-lez v2, :cond_2

    .line 229
    iget-object v2, v1, Lcom/yanhua/tcp/SocketTcpClient;->mReuseSendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v2, v3}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    move-object v10, v2

    check-cast v10, Lcom/yanhua/tcp/SendDataObject;

    .line 230
    iget-object v2, v1, Lcom/yanhua/tcp/SocketTcpClient;->mReuseSendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v10}, Lcom/yanhua/tcp/SendDataObject;->getId()J

    move-result-wide v6

    invoke-virtual {v2, v6, v7}, Landroid/util/LongSparseArray;->remove(J)V

    move-object v2, v10

    move-object/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move-wide/from16 v8, p6

    .line 231
    invoke-virtual/range {v2 .. v9}, Lcom/yanhua/tcp/SendDataObject;->reset([BIIIIJ)V

    .line 232
    invoke-direct {p0, v10}, Lcom/yanhua/tcp/SocketTcpClient;->send(Lcom/yanhua/tcp/SendDataObject;)V

    goto/16 :goto_3

    .line 235
    :cond_2
    invoke-static/range {p1 .. p3}, Lcom/yanhua/tcp/Util;->toHexString([BII)Ljava/lang/String;

    move-result-object v2

    const/16 v6, 0x8

    const/4 v7, 0x4

    .line 236
    invoke-virtual {v2, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/16 v8, 0x10

    invoke-static {v2, v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v10

    .line 238
    iget v2, v1, Lcom/yanhua/tcp/SocketTcpClient;->lastreceive:I

    const v9, -0x186a0

    if-ne v2, v9, :cond_3

    .line 240
    new-instance v11, Lcom/yanhua/tcp/SendDataObject;

    move-object v2, v11

    move-object/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move-wide/from16 v8, p6

    invoke-direct/range {v2 .. v9}, Lcom/yanhua/tcp/SendDataObject;-><init>([BIIIIJ)V

    .line 241
    invoke-direct {p0, v11}, Lcom/yanhua/tcp/SocketTcpClient;->send(Lcom/yanhua/tcp/SendDataObject;)V

    .line 242
    iput v10, v1, Lcom/yanhua/tcp/SocketTcpClient;->lastreceive:I

    goto/16 :goto_3

    .line 246
    :cond_3
    iget v2, v1, Lcom/yanhua/tcp/SocketTcpClient;->lastreceive:I

    if-ge v2, v10, :cond_4

    .line 250
    new-instance v11, Lcom/yanhua/tcp/SendDataObject;

    move-object v2, v11

    move-object/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move-wide/from16 v8, p6

    invoke-direct/range {v2 .. v9}, Lcom/yanhua/tcp/SendDataObject;-><init>([BIIIIJ)V

    .line 251
    invoke-direct {p0, v11}, Lcom/yanhua/tcp/SocketTcpClient;->send(Lcom/yanhua/tcp/SendDataObject;)V

    .line 252
    iput v10, v1, Lcom/yanhua/tcp/SocketTcpClient;->lastreceive:I

    goto/16 :goto_3

    .line 253
    :cond_4
    iget v2, v1, Lcom/yanhua/tcp/SocketTcpClient;->lastreceive:I

    if-ne v2, v10, :cond_8

    const/16 v2, 0xb

    .line 256
    aget-byte v9, v0, v2

    const/16 v11, 0x9

    if-eq v9, v11, :cond_6

    aget-byte v2, v0, v2

    const/16 v9, 0xa

    if-ne v2, v9, :cond_5

    goto :goto_0

    .line 277
    :cond_5
    new-instance v10, Lcom/yanhua/tcp/SendDataObject;

    move-object v2, v10

    move-object/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move-wide/from16 v8, p6

    invoke-direct/range {v2 .. v9}, Lcom/yanhua/tcp/SendDataObject;-><init>([BIIIIJ)V

    .line 278
    invoke-direct {p0, v10}, Lcom/yanhua/tcp/SocketTcpClient;->send(Lcom/yanhua/tcp/SendDataObject;)V

    goto/16 :goto_3

    :cond_6
    :goto_0
    const/4 v0, 0x0

    .line 258
    :goto_1
    iget-object v2, v1, Lcom/yanhua/tcp/SocketTcpClient;->mAlreadySendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v2}, Landroid/util/LongSparseArray;->size()I

    move-result v2

    if-ge v0, v2, :cond_b

    .line 260
    iget-object v2, v1, Lcom/yanhua/tcp/SocketTcpClient;->mAlreadySendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v2, v0}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/tcp/SendDataObject;

    .line 261
    invoke-virtual {v2}, Lcom/yanhua/tcp/SendDataObject;->getBuffer()[B

    move-result-object v4

    .line 263
    array-length v5, v4

    invoke-static {v4, v3, v5}, Lcom/yanhua/tcp/Util;->toHexString([BII)Ljava/lang/String;

    move-result-object v4

    .line 264
    invoke-virtual {v4, v7, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v10, :cond_7

    .line 267
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 268
    sput-wide v4, Lcom/yanhua/tcp/SocketTcpClient;->mLastActivityTime:J

    .line 269
    iget-object v9, v1, Lcom/yanhua/tcp/SocketTcpClient;->mLastSendTime:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v9, v4, v5}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 270
    invoke-virtual {v2, v4, v5}, Lcom/yanhua/tcp/SendDataObject;->setLastSendTime(J)V

    .line 273
    iget-object v4, v1, Lcom/yanhua/tcp/SocketTcpClient;->mTimerArray:Landroid/util/LongSparseArray;

    iget-object v5, v1, Lcom/yanhua/tcp/SocketTcpClient;->myTimer:Lcom/my/timer/MyTimer;

    invoke-virtual {v2}, Lcom/yanhua/tcp/SendDataObject;->getId()J

    move-result-wide v11

    invoke-virtual {v2}, Lcom/yanhua/tcp/SendDataObject;->getTimeout()I

    move-result v2

    int-to-long v13, v2

    invoke-virtual {v5, v11, v12, v13, v14}, Lcom/my/timer/MyTimer;->reStart(JJ)J

    move-result-wide v11

    const-wide/16 v13, 0x0

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v4, v11, v12, v2}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    :cond_7
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 280
    :cond_8
    iget v2, v1, Lcom/yanhua/tcp/SocketTcpClient;->lastreceive:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-le v2, v10, :cond_b

    const-string v2, " , lastreceive "

    if-nez v10, :cond_9

    .line 281
    :try_start_1
    iget v3, v1, Lcom/yanhua/tcp/SocketTcpClient;->lastreceive:I

    sub-int/2addr v3, v10

    const/16 v6, 0x2710

    if-le v3, v6, :cond_9

    .line 283
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "send \u5e27ID\u5224\u65ad\uff1acc \u6b63\u5e38\u53d1\u9001 currentID : "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v1, Lcom/yanhua/tcp/SocketTcpClient;->lastreceive:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/yanhua/tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    .line 284
    new-instance v11, Lcom/yanhua/tcp/SendDataObject;

    move-object v2, v11

    move-object/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move-wide/from16 v8, p6

    invoke-direct/range {v2 .. v9}, Lcom/yanhua/tcp/SendDataObject;-><init>([BIIIIJ)V

    .line 285
    invoke-direct {p0, v11}, Lcom/yanhua/tcp/SocketTcpClient;->send(Lcom/yanhua/tcp/SendDataObject;)V

    .line 286
    iput v10, v1, Lcom/yanhua/tcp/SocketTcpClient;->lastreceive:I

    goto :goto_3

    .line 288
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "send \u5e27ID\u5224\u65ad\uff1add currentID : "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v1, Lcom/yanhua/tcp/SocketTcpClient;->lastreceive:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\uff0c\u5f53\u524d\u5e27ID\u5c0f\u4e8e\u4e0a\u4e00\u5e27ID\uff0c\u91cd\u590d\u63a5\u6536\uff0c\u4e0d\u505a\u5904\u7406\uff0c\u53ea\u5237\u65b0\u65f6\u95f4"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/yanhua/tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    .line 293
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 294
    sput-wide v2, Lcom/yanhua/tcp/SocketTcpClient;->mLastActivityTime:J

    .line 295
    iget-object v0, v1, Lcom/yanhua/tcp/SocketTcpClient;->mLastSendTime:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    goto :goto_3

    :cond_a
    :goto_2
    const-string v0, "Send index error."

    .line 223
    invoke-direct {p0, v3, v0}, Lcom/yanhua/tcp/SocketTcpClient;->callbackError(ILjava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 303
    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    :cond_b
    :goto_3
    return-void
.end method

.method public send([BIIJ)V
    .locals 8

    if-nez p1, :cond_0

    const/16 p1, 0x100

    const-string p2, "Data is null."

    .line 203
    invoke-direct {p0, p1, p2}, Lcom/yanhua/tcp/SocketTcpClient;->callbackError(ILjava/lang/String;)V

    return-void

    :cond_0
    const/4 v2, 0x0

    .line 206
    array-length v0, p1

    add-int/lit8 v3, v0, -0x1

    move-object v0, p0

    move-object v1, p1

    move v4, p2

    move v5, p3

    move-wide v6, p4

    invoke-virtual/range {v0 .. v7}, Lcom/yanhua/tcp/SocketTcpClient;->send([BIIIIJ)V

    return-void
.end method

.method public setCallback(Lcom/yanhua/tcp/ISocketTcpClientCallback;)V
    .locals 0

    .line 152
    iput-object p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mCallback:Lcom/yanhua/tcp/ISocketTcpClientCallback;

    return-void
.end method

.method public setIdleTimeout(I)V
    .locals 1

    .line 325
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIdleTimeout:I

    return-void
.end method

.method public setIsIdleCheckModel(ZI)V
    .locals 5

    .line 315
    iget-boolean v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsIdleCheckModel:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 317
    :cond_0
    iput-boolean p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsIdleCheckModel:Z

    .line 318
    iget-boolean p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIsIdleCheckModel:Z

    if-eqz p1, :cond_1

    .line 319
    iget-object p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->myTimer:Lcom/my/timer/MyTimer;

    iget-wide v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIdleTimeoutId:J

    invoke-virtual {p1, v0, v1}, Lcom/my/timer/MyTimer;->cancel(J)V

    goto :goto_0

    .line 321
    :cond_1
    iget-object p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mTimerArray:Landroid/util/LongSparseArray;

    iget-object v0, p0, Lcom/yanhua/tcp/SocketTcpClient;->myTimer:Lcom/my/timer/MyTimer;

    iget-wide v1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIdleTimeoutId:J

    iget v3, p0, Lcom/yanhua/tcp/SocketTcpClient;->mIdleTimeout:I

    add-int/2addr v3, p2

    int-to-long v3, v3

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/my/timer/MyTimer;->reStart(JJ)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, v0, v1, p2}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public setServerIP(Ljava/lang/String;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mServerIP:Ljava/lang/String;

    return-void
.end method

.method public setServerPort(I)V
    .locals 0

    .line 134
    iput p1, p0, Lcom/yanhua/tcp/SocketTcpClient;->mServerPort:I

    return-void
.end method
