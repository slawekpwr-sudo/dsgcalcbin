.class public Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;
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
.field isDatanotenough:Z

.field lastreceive:I

.field private mAlreadySendArray:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Lcom/yanhua/femv2/acdp2tcp/SendDataObject;",
            ">;"
        }
    .end annotation
.end field

.field private mCallback:Lcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;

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
            "Lcom/yanhua/femv2/acdp2tcp/SendDataObject;",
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
            "Lcom/yanhua/femv2/acdp2tcp/SendDataObject;",
            ">;"
        }
    .end annotation
.end field

.field private mWriteLogRunnable:Ljava/lang/Runnable;

.field private myTimer:Lcom/my/timer/MyTimer;

.field recvBuff_tmp:[B

.field private remainingBuf:Ljava/nio/ByteBuffer;

.field tmpDataALLLength:S

.field tmpLastCopyIndex:I

.field tmplenbytes:[B


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 48
    const-class v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    const-wide/16 v0, -0x1

    .line 72
    sput-wide v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastActivityTime:J

    const/4 v0, 0x0

    .line 87
    sput-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->LogFileDir:Ljava/lang/String;

    const-string v0, ""

    .line 88
    sput-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->LogPreStr:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;)V
    .locals 7

    const/16 v4, 0x2710

    const/16 v5, 0xbb8

    const v6, 0x36ee80

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    .line 93
    invoke-direct/range {v0 .. v6}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;-><init>(Ljava/lang/String;ILcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;III)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;III)V
    .locals 3

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x2710

    .line 58
    iput v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mConnectTimeout:I

    const v0, 0x36ee80

    .line 59
    iput v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mRecvTimeoutTcp:I

    const/16 v0, 0xbb8

    .line 60
    iput v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mRecvTimeout:I

    const/16 v0, 0x2800

    .line 61
    iput v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mSendBufferSize:I

    .line 62
    iput v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mRecvBufferSize:I

    .line 73
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mWaitForSendQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 74
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLogQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    const/4 v0, 0x0

    .line 82
    iput-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLog:Z

    .line 83
    iput-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLogTimer:Z

    .line 84
    iput-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsIdleCheckModel:Z

    const/16 v1, 0xa

    .line 85
    iput v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIdleTimeout:I

    .line 86
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIdleTimeoutId:J

    const v1, -0x186a0

    .line 358
    iput v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->lastreceive:I

    .line 681
    iget v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mRecvBufferSize:I

    new-array v1, v1, [B

    iput-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->recvBuff_tmp:[B

    .line 682
    iput-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->isDatanotenough:Z

    .line 683
    iput-short v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->tmpDataALLLength:S

    .line 684
    iput v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->tmpLastCopyIndex:I

    const/4 v1, 0x2

    new-array v1, v1, [B

    .line 685
    iput-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->tmplenbytes:[B

    .line 99
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mServerIP:Ljava/lang/String;

    .line 100
    iput p2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mServerPort:I

    .line 101
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo p2, "\u521b\u5efatcp\u5bf9\u8c61 SocketTcpClient 99 mServerIP: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mServerIP:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ",mServerPort: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mServerPort:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ,\u8fde\u63a5\u6a21\u5f0f\uff1a"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    .line 102
    iput-object p3, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mCallback:Lcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;

    mul-int/lit16 p4, p4, 0x3e8

    .line 103
    iput p4, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mConnectTimeout:I

    mul-int/lit16 p5, p5, 0x3e8

    .line 104
    iput p5, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mRecvTimeout:I

    mul-int/lit16 p6, p6, 0x3e8

    .line 105
    iput p6, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mRecvTimeoutTcp:I

    .line 107
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsConnecting:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 108
    new-instance p1, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 p3, -0x1

    invoke-direct {p1, p3, p4}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastRecvTime:Ljava/util/concurrent/atomic/AtomicLong;

    .line 109
    new-instance p1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {p1, p3, p4}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastSendTime:Ljava/util/concurrent/atomic/AtomicLong;

    .line 112
    new-instance p1, Landroid/util/LongSparseArray;

    invoke-direct {p1}, Landroid/util/LongSparseArray;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mReuseSendArray:Landroid/util/LongSparseArray;

    .line 113
    new-instance p1, Landroid/util/LongSparseArray;

    invoke-direct {p1}, Landroid/util/LongSparseArray;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mAlreadySendArray:Landroid/util/LongSparseArray;

    .line 114
    new-instance p1, Landroid/util/LongSparseArray;

    invoke-direct {p1}, Landroid/util/LongSparseArray;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mTimerArray:Landroid/util/LongSparseArray;

    .line 115
    sget-object p1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez p1, :cond_0

    .line 116
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    sput-object p1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 117
    :cond_0
    new-instance p1, Lcom/my/timer/MyTimer;

    const/4 p3, 0x4

    iget p4, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mRecvTimeout:I

    invoke-direct {p1, p3, p0, p4}, Lcom/my/timer/MyTimer;-><init>(ILjava/lang/Object;I)V

    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->myTimer:Lcom/my/timer/MyTimer;

    .line 118
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo p3, "\u521b\u5efatcp\u5bf9\u8c61 mServerIP: "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mServerIP:Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mServerPort:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    .line 119
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result p1

    const/4 p2, 0x1

    if-eq p1, p2, :cond_2

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result p1

    const/16 p2, 0x15

    if-ne p1, p2, :cond_1

    goto :goto_0

    .line 122
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result p1

    const/16 p2, 0x16

    if-ne p1, p2, :cond_3

    .line 125
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->initRunnable()V

    goto :goto_1

    .line 120
    :cond_2
    :goto_0
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->initSocket()V

    .line 121
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->initRunnable()V

    :cond_3
    :goto_1
    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)I
    .locals 0

    .line 47
    iget p0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mServerPort:I

    return p0
.end method

.method static synthetic access$002(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;I)I
    .locals 0

    .line 47
    iput p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mServerPort:I

    return p1
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->callbackConnected()V

    return-void
.end method

.method static synthetic access$1000(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/lang/String;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mServerIP:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;Ljava/lang/String;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)I
    .locals 0

    .line 47
    iget p0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mConnectTimeout:I

    return p0
.end method

.method static synthetic access$1300(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/net/Socket;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/io/InputStream;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mInputStream:Ljava/io/InputStream;

    return-object p0
.end method

.method static synthetic access$1402(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;Ljava/io/InputStream;)Ljava/io/InputStream;
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mInputStream:Ljava/io/InputStream;

    return-object p1
.end method

.method static synthetic access$1500(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/io/OutputStream;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mOutputStream:Ljava/io/OutputStream;

    return-object p0
.end method

.method static synthetic access$1502(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;Ljava/io/OutputStream;)Ljava/io/OutputStream;
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mOutputStream:Ljava/io/OutputStream;

    return-object p1
.end method

.method static synthetic access$1600(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;ILjava/lang/String;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->callbackError(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsConnecting:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)I
    .locals 0

    .line 47
    iget p0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mRecvBufferSize:I

    return p0
.end method

.method static synthetic access$1900()J
    .locals 2

    .line 47
    sget-wide v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastActivityTime:J

    return-wide v0
.end method

.method static synthetic access$1902(J)J
    .locals 0

    .line 47
    sput-wide p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastActivityTime:J

    return-wide p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/lang/Runnable;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mReceiveRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Z
    .locals 0

    .line 47
    iget-boolean p0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLog:Z

    return p0
.end method

.method static synthetic access$2100()Ljava/lang/String;
    .locals 1

    .line 47
    sget-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$2200(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;[BI)V
    .locals 0

    .line 47
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->callbackRecveive([BI)V

    return-void
.end method

.method static synthetic access$2300(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/nio/ByteBuffer;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->remainingBuf:Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method static synthetic access$2302(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->remainingBuf:Ljava/nio/ByteBuffer;

    return-object p1
.end method

.method static synthetic access$2400(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/util/concurrent/atomic/AtomicLong;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastRecvTime:Ljava/util/concurrent/atomic/AtomicLong;

    return-object p0
.end method

.method static synthetic access$2500(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;J)V
    .locals 0

    .line 47
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->callbackTimeout(J)V

    return-void
.end method

.method static synthetic access$2600(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mWaitForSendQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object p0
.end method

.method static synthetic access$2700(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/util/concurrent/atomic/AtomicLong;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastSendTime:Ljava/util/concurrent/atomic/AtomicLong;

    return-object p0
.end method

.method static synthetic access$2800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mAlreadySendArray:Landroid/util/LongSparseArray;

    return-object p0
.end method

.method static synthetic access$2900(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;J)V
    .locals 0

    .line 47
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->callbackSendOk(J)V

    return-void
.end method

.method static synthetic access$300()Ljava/util/concurrent/ExecutorService;
    .locals 1

    .line 47
    sget-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Ljava/lang/Runnable;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mSendRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Z
    .locals 0

    .line 47
    iget-boolean p0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsIdleCheckModel:Z

    return p0
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)J
    .locals 2

    .line 47
    iget-wide v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIdleTimeoutId:J

    return-wide v0
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)I
    .locals 0

    .line 47
    iget p0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIdleTimeout:I

    return p0
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Lcom/my/timer/MyTimer;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->myTimer:Lcom/my/timer/MyTimer;

    return-object p0
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)Landroid/util/LongSparseArray;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mTimerArray:Landroid/util/LongSparseArray;

    return-object p0
.end method

.method private callbackConnected()V
    .locals 2

    .line 884
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_0

    .line 885
    sget-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    const-string v1, "callbackConnected"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 886
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mCallback:Lcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;

    if-eqz v0, :cond_1

    .line 887
    invoke-interface {v0}, Lcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;->tcpConnected()V

    :cond_1
    const-string/jumbo v0, "\uff08\u56de\u8c03\uff09\u5df2\u8fde\u63a5"

    .line 888
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    return-void
.end method

.method private callbackDisConnected()V
    .locals 2

    .line 891
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_0

    .line 892
    sget-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    const-string v1, "callbackDisConnected"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 893
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mCallback:Lcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;

    if-eqz v0, :cond_1

    .line 894
    invoke-interface {v0}, Lcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;->tcpDisconnected()V

    :cond_1
    const-string/jumbo v0, "\uff08\u56de\u8c03\uff09\u5df2\u65ad\u5f00"

    .line 895
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    return-void
.end method

.method private callbackError(ILjava/lang/String;)V
    .locals 3

    .line 877
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_0

    .line 878
    sget-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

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

    .line 879
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mCallback:Lcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;

    if-eqz v0, :cond_1

    .line 880
    invoke-interface {v0, p1, p2}, Lcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;->error(ILjava/lang/String;)V

    .line 881
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v0, "\uff08\u56de\u8c03\uff09\u9519\u8bef\uff1a"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    return-void
.end method

.method private callbackIdleTimeout()V
    .locals 2

    .line 921
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v0, :cond_0

    .line 922
    sget-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    const-string v1, "callbackIdleTimeout."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 923
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mCallback:Lcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;

    if-eqz v0, :cond_1

    .line 924
    invoke-interface {v0}, Lcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;->idle()V

    .line 925
    :cond_1
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v0, :cond_2

    const-string/jumbo v0, "\uff08\u56de\u8c03\uff09\u7a7a\u95f2\u8d85\u65f6"

    .line 926
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method private callbackReSendcountnull(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V
    .locals 2

    .line 954
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v0, :cond_0

    .line 955
    sget-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    const-string v1, "callbackReSendcountnull."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 956
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mCallback:Lcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;

    if-eqz v0, :cond_1

    .line 957
    invoke-interface {v0, p1}, Lcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;->resendcountnull(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V

    :cond_1
    return-void
.end method

.method private callbackRecveive([BI)V
    .locals 3

    .line 898
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_0

    .line 899
    sget-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "callbackRecveive:data.len"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 900
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mCallback:Lcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;

    if-eqz v0, :cond_1

    .line 901
    invoke-interface {v0, p1, p2}, Lcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;->receive([BI)V

    :cond_1
    return-void
.end method

.method private callbackSendOk(J)V
    .locals 3

    .line 904
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_0

    .line 905
    sget-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "callbackSendOk:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 906
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mCallback:Lcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;

    if-eqz v0, :cond_1

    .line 907
    invoke-interface {v0, p1, p2}, Lcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;->sendOk(J)V

    :cond_1
    const-string/jumbo p1, "\uff08\u56de\u8c03\uff09\u53d1\u9001\u6210\u529f"

    .line 908
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    return-void
.end method

.method private callbackTimeout(J)V
    .locals 3

    .line 911
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v0, :cond_0

    .line 912
    sget-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "callbackTimeout:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 913
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mCallback:Lcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;

    if-eqz v0, :cond_1

    .line 914
    invoke-interface {v0, p1, p2}, Lcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;->timeout(J)V

    .line 916
    :cond_1
    iget-boolean p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz p1, :cond_2

    const-string/jumbo p1, "\uff08\u56de\u8c03\uff09\u8d85\u65f6"

    .line 917
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method private cancelTimers()V
    .locals 4

    .line 818
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v0, :cond_0

    const-string/jumbo v0, "\u53d6\u6d88\u6240\u6709\u5b9a\u65f6\u5668"

    .line 819
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    .line 821
    :goto_0
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mTimerArray:Landroid/util/LongSparseArray;

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 822
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->myTimer:Lcom/my/timer/MyTimer;

    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mTimerArray:Landroid/util/LongSparseArray;

    invoke-virtual {v2, v0}, Landroid/util/LongSparseArray;->keyAt(I)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/my/timer/MyTimer;->cancel(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 823
    :cond_1
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v0, :cond_2

    const-string/jumbo v0, "\u53d6\u6d88\u6240\u6709\u5b9a\u65f6\u5668\u6b63\u5e38"

    .line 824
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 826
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 827
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v0, :cond_2

    const-string/jumbo v0, "\u53d6\u6d88\u6240\u6709\u5b9a\u65f6\u5668\u5f02\u5e38"

    .line 828
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 830
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mTimerArray:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Landroid/util/LongSparseArray;->clear()V

    return-void

    :goto_2
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mTimerArray:Landroid/util/LongSparseArray;

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->clear()V

    .line 831
    throw v0
.end method

.method private checkTcpIdle()V
    .locals 8

    .line 929
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 930
    sget-wide v2, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastActivityTime:J

    iget-object v4, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastRecvTime:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4

    iget-object v6, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastSendTime:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    sub-long v2, v0, v2

    iget v4, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIdleTimeout:I

    mul-int/lit16 v4, v4, 0x3e8

    int-to-long v4, v4

    cmp-long v6, v2, v4

    if-lez v6, :cond_1

    .line 931
    iget-boolean v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLog:Z

    const-string v3, "-------mIdleTimeoutId:"

    if-eqz v2, :cond_0

    iget-boolean v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v2, :cond_0

    .line 932
    sget-object v2, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    const-string v4, "-------IdleTimeout"

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 933
    sget-object v2, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "-------mLastRecvTime:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastRecvTime:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 934
    sget-object v2, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "-------mLastSendTime:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastSendTime:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 935
    sget-object v2, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "-------mLastActivityTime:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v5, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastActivityTime:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 936
    sget-object v2, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "-------currentTime:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 937
    sget-object v2, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "-------mIdleTimeout:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIdleTimeout:I

    mul-int/lit16 v5, v5, 0x3e8

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 938
    sget-object v2, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIdleTimeoutId:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 941
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "\uff08\u56de\u8c03\uff09\u7a7a\u95f2\u8d85\u65f6 checkTcpIdle \u5f53\u524d\u65f6\u95f4 l "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "--mLastRecvTime:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastRecvTime:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "--mLastSendTime:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastSendTime:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "--mLastActivityTime:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastActivityTime:J

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "--mIdleTimeout:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIdleTimeout:I

    mul-int/lit16 v0, v0, 0x3e8

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIdleTimeoutId:J

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    .line 942
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->callbackIdleTimeout()V

    .line 943
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mAlreadySendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Landroid/util/LongSparseArray;->size()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_1

    const/4 v0, 0x0

    .line 944
    :goto_0
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mAlreadySendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v2}, Landroid/util/LongSparseArray;->size()I

    move-result v2

    sub-int/2addr v2, v1

    if-ge v0, v2, :cond_1

    .line 945
    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mAlreadySendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v2, v0}, Landroid/util/LongSparseArray;->removeAt(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private closeSocket()V
    .locals 3

    const-string/jumbo v0, "\u5173\u95edsocket"

    .line 834
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 836
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mInputStream:Ljava/io/InputStream;

    if-eqz v1, :cond_0

    .line 837
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mInputStream:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 838
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mOutputStream:Ljava/io/OutputStream;

    if-eqz v1, :cond_1

    .line 839
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mOutputStream:Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 840
    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    if-eqz v1, :cond_2

    .line 841
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->close()V

    :cond_2
    const-string/jumbo v1, "\u5173\u95edsocket\u6b63\u5e38"

    .line 842
    invoke-direct {p0, v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V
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
    const-string/jumbo v2, "\u5173\u95edsocket\u5f02\u5e38"

    .line 844
    invoke-direct {p0, v2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    .line 845
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 847
    :goto_0
    iput-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mInputStream:Ljava/io/InputStream;

    .line 848
    iput-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mOutputStream:Ljava/io/OutputStream;

    .line 849
    iput-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    return-void

    .line 847
    :goto_1
    iput-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mInputStream:Ljava/io/InputStream;

    .line 848
    iput-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mOutputStream:Ljava/io/OutputStream;

    .line 849
    iput-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    .line 850
    throw v1
.end method

.method private initRunnable()V
    .locals 1

    .line 379
    new-instance v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$1;-><init>(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)V

    iput-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mConnectRunnable:Ljava/lang/Runnable;

    .line 426
    new-instance v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$2;-><init>(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)V

    iput-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mReceiveRunnable:Ljava/lang/Runnable;

    .line 589
    new-instance v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient$3;-><init>(Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;)V

    iput-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mSendRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method private initSocket()V
    .locals 3

    const-string/jumbo v0, "\u521d\u59cb\u5316socket"

    .line 360
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    .line 361
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->closeSocket()V

    .line 362
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->cancelTimers()V

    .line 363
    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    const/4 v0, 0x1

    .line 365
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    invoke-virtual {v1, v0}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    .line 366
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    invoke-virtual {v1, v0}, Ljava/net/Socket;->setKeepAlive(Z)V

    .line 367
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    iget v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mSendBufferSize:I

    invoke-virtual {v1, v2}, Ljava/net/Socket;->setSendBufferSize(I)V

    .line 368
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    iget v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mRecvBufferSize:I

    invoke-virtual {v1, v2}, Ljava/net/Socket;->setReceiveBufferSize(I)V

    .line 369
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    const/16 v2, 0x14

    invoke-virtual {v1, v2}, Ljava/net/Socket;->setTrafficClass(I)V

    .line 370
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    iget v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mRecvTimeoutTcp:I

    invoke-virtual {v1, v2}, Ljava/net/Socket;->setSoTimeout(I)V

    const-string/jumbo v1, "\u65b0\u5efasocket\u5b8c\u6210"

    .line 371
    invoke-direct {p0, v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 373
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 374
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->closeSocket()V

    .line 375
    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->callbackError(ILjava/lang/String;)V

    :goto_0
    return-void
.end method

.method private writeLog(Ljava/lang/String;)V
    .locals 1

    .line 870
    :try_start_0
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_0

    .line 871
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLogQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method


# virtual methods
.method public close()V
    .locals 5

    const/4 v0, 0x0

    .line 179
    iput-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mCallback:Lcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;

    .line 180
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->cancelTimers()V

    .line 182
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mWaitForSendQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    .line 183
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mReuseSendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->clear()V

    .line 184
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mAlreadySendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v1}, Landroid/util/LongSparseArray;->clear()V

    .line 185
    sget-object v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    if-eqz v1, :cond_0

    .line 186
    sget-object v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 187
    sget-object v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    const-wide/16 v2, 0x1

    sget-object v4, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v1, v2, v3, v4}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 189
    sget-object v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    if-eqz v1, :cond_0

    .line 190
    sget-object v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 194
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 195
    sget-object v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    if-eqz v1, :cond_0

    .line 196
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 198
    :cond_0
    :goto_0
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->closeSocket()V

    .line 199
    sput-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    const-wide/16 v0, -0x1

    .line 200
    sput-wide v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastActivityTime:J

    return-void
.end method

.method public connect()V
    .locals 2

    .line 144
    invoke-virtual {p0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->isSocketEnable()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 148
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsConnecting:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-nez v0, :cond_2

    .line 149
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->initSocket()V

    .line 150
    sget-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_1

    .line 151
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 152
    :cond_1
    sget-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mConnectRunnable:Ljava/lang/Runnable;

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_2
    const/4 v0, 0x2

    const-string v1, "Socket is connecting."

    .line 155
    invoke-direct {p0, v0, v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->callbackError(ILjava/lang/String;)V

    :goto_0
    return-void
.end method

.method public connect_forSerialPort()V
    .locals 2

    .line 170
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " connect_forSerialPort 163: \u4e32\u53e3\u76f4\u63a5\u542f\u52a8\u6536\u53d1\u7ebf\u7a0b\u4e0d\u542f\u52a8TCP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    .line 171
    sget-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_0

    .line 172
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 173
    :cond_0
    sget-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mConnectRunnable:Ljava/lang/Runnable;

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public getExecutorService()Ljava/util/concurrent/ExecutorService;
    .locals 1

    .line 865
    sget-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public getServerIP()Ljava/lang/String;
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mServerIP:Ljava/lang/String;

    return-object v0
.end method

.method public getServerPort()I
    .locals 1

    .line 137
    iget v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mServerPort:I

    return v0
.end method

.method public isConnected()Z
    .locals 1

    .line 333
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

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
    .locals 2

    .line 337
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v1, 0x16

    if-ne v0, v1, :cond_0

    .line 339
    sget-boolean v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->connected:Z

    return v0

    .line 341
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mSocket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public mReceiveForSerialData([B)V
    .locals 12

    .line 687
    array-length v0, p1

    .line 689
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mTimerArray:Landroid/util/LongSparseArray;

    iget-object v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->myTimer:Lcom/my/timer/MyTimer;

    iget-wide v3, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIdleTimeoutId:J

    iget v5, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIdleTimeout:I

    int-to-long v5, v5

    invoke-virtual {v2, v3, v4, v5, v6}, Lcom/my/timer/MyTimer;->reStart(JJ)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 691
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 692
    sput-wide v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastActivityTime:J

    .line 693
    iget-boolean v3, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLog:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    .line 694
    invoke-static {p1, v4, v0}, Lcom/yanhua/femv2/acdp2tcp/Util;->toHexString([BII)Ljava/lang/String;

    move-result-object v3

    .line 695
    sget-object v5, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Recv from dev<<<:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 696
    sget-object v3, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Recv from len:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 697
    sget-object v3, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "recv currentTimeMillis:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 698
    sget-object v3, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "recv mLastActivityTime:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v6, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastActivityTime:J

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 701
    :cond_0
    iget-boolean v3, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->isDatanotenough:Z

    const/4 v5, 0x1

    if-nez v3, :cond_a

    .line 702
    iget-object v3, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->tmplenbytes:[B

    const/4 v6, 0x5

    aget-byte v7, p1, v6

    aput-byte v7, v3, v4

    const/4 v7, 0x6

    .line 703
    aget-byte v8, p1, v7

    aput-byte v8, v3, v5

    .line 704
    invoke-static {v3}, Lcom/yanhua/femv2/utils/Utility;->byte2Short([B)S

    move-result v3

    iput-short v3, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->tmpDataALLLength:S

    .line 705
    iget-short v3, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->tmpDataALLLength:S

    add-int/lit8 v8, v3, 0x8

    if-ne v8, v0, :cond_1

    .line 707
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->callbackRecveive([BI)V

    .line 708
    iput-short v4, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->tmpDataALLLength:S

    .line 709
    iput v4, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->tmpLastCopyIndex:I

    .line 710
    iput-boolean v4, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->isDatanotenough:Z

    goto/16 :goto_6

    :cond_1
    add-int/lit8 v3, v3, 0x8

    if-le v3, v0, :cond_2

    .line 712
    sget-object v3, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    const-string v6, "Serial\u672a\u63a5\u6536\u5b8c\u5168"

    invoke-static {v3, v6}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 714
    iput-boolean v5, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->isDatanotenough:Z

    :goto_0
    if-ge v4, v0, :cond_c

    .line 716
    iget-object v3, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->recvBuff_tmp:[B

    aget-byte v5, p1, v4

    aput-byte v5, v3, v4

    .line 717
    iput v4, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->tmpLastCopyIndex:I

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 720
    :cond_2
    sget-object v3, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    const-string v8, "Serial\u7c98\u5305"

    invoke-static {v3, v8}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 723
    new-array v3, v0, [B

    .line 724
    invoke-static {p1, v4, v3, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 725
    invoke-static {v3}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->remainingBuf:Ljava/nio/ByteBuffer;

    const/4 v3, 0x7

    const/4 p1, 0x1

    .line 729
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->remainingBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-ge v0, v3, :cond_5

    const/4 p1, 0x0

    .line 732
    :goto_1
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->remainingBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    array-length v0, v0

    if-ge p1, v0, :cond_4

    .line 733
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->recvBuff_tmp:[B

    iget-object v8, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->remainingBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v8

    aget-byte v8, v8, p1

    aput-byte v8, v0, p1

    .line 734
    iput p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->tmpLastCopyIndex:I

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 736
    :cond_4
    iput-boolean v5, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->isDatanotenough:Z

    :goto_2
    const/4 p1, 0x0

    goto/16 :goto_4

    .line 739
    :cond_5
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v8

    .line 740
    sget-object v9, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v8, v9}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 741
    iget-object v9, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->remainingBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v9

    invoke-virtual {v8, v9, v4, v0}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 743
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->remainingBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 744
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->remainingBuf:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_9

    .line 745
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->tmplenbytes:[B

    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    aget-byte v0, v0, v6

    aput-byte v0, p1, v4

    .line 746
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->tmplenbytes:[B

    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    aget-byte v0, v0, v7

    aput-byte v0, p1, v5

    .line 747
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->tmplenbytes:[B

    invoke-static {p1}, Lcom/yanhua/femv2/utils/Utility;->byte2Short([B)S

    move-result p1

    iput-short p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->tmpDataALLLength:S

    .line 748
    iget-short p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->tmpDataALLLength:S

    add-int/2addr p1, v5

    .line 749
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 750
    sget-object v9, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v9}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 752
    iget-object v9, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->remainingBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->position()I

    move-result v9

    .line 753
    iget-object v10, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->remainingBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v10}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v10

    invoke-static {v10, p1}, Ljava/lang/Math;->min(II)I

    move-result v10

    .line 755
    iget-object v11, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->remainingBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v11}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v11

    invoke-virtual {v0, v11, v9, v10}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 757
    iget-object v11, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->remainingBuf:Ljava/nio/ByteBuffer;

    add-int/2addr v9, v10

    invoke-virtual {v11, v9}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    if-ne v10, p1, :cond_7

    .line 761
    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    array-length p1, p1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v9

    array-length v9, v9

    add-int/2addr p1, v9

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 762
    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 763
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    .line 764
    array-length v0, p1

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->callbackRecveive([BI)V

    const-wide/16 v8, 0x3

    .line 766
    :try_start_0
    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 771
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->remainingBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    if-lez p1, :cond_6

    .line 772
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->remainingBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 773
    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 774
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->remainingBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    iget-object v8, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->remainingBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->position()I

    move-result v8

    iget-object v9, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->remainingBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v9

    invoke-virtual {p1, v0, v8, v9}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 775
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->remainingBuf:Ljava/nio/ByteBuffer;

    .line 776
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->remainingBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    const/4 p1, 0x1

    goto :goto_4

    :cond_6
    const/4 p1, 0x0

    .line 780
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->remainingBuf:Ljava/nio/ByteBuffer;

    .line 781
    iput-boolean v4, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->isDatanotenough:Z

    goto/16 :goto_2

    :catch_0
    move-exception p1

    .line 768
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_7
    const/4 p1, 0x0

    .line 787
    :goto_3
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->remainingBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    array-length v0, v0

    if-ge p1, v0, :cond_8

    .line 788
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->recvBuff_tmp:[B

    iget-object v8, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->remainingBuf:Ljava/nio/ByteBuffer;

    invoke-virtual {v8}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v8

    aget-byte v8, v8, p1

    aput-byte v8, v0, p1

    .line 789
    iput p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->tmpLastCopyIndex:I

    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    .line 791
    :cond_8
    iput-boolean v5, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->isDatanotenough:Z

    goto/16 :goto_2

    :cond_9
    :goto_4
    if-nez p1, :cond_3

    goto :goto_6

    .line 801
    :cond_a
    sget-object v3, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    const-string v6, "Serial\u672a\u63a5\u6536\u5b8c"

    invoke-static {v3, v6}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v0, :cond_b

    .line 804
    iget-object v6, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->recvBuff_tmp:[B

    iget v7, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->tmpLastCopyIndex:I

    add-int/2addr v7, v5

    add-int/2addr v7, v3

    aget-byte v8, p1, v3

    aput-byte v8, v6, v7

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    .line 806
    :cond_b
    iget p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->tmpLastCopyIndex:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->tmpLastCopyIndex:I

    .line 807
    iget-short p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->tmpDataALLLength:S

    add-int/lit8 v0, p1, 0x8

    iget v3, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->tmpLastCopyIndex:I

    add-int/2addr v3, v5

    if-ne v0, v3, :cond_c

    .line 808
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->recvBuff_tmp:[B

    add-int/lit8 p1, p1, 0x8

    invoke-direct {p0, v0, p1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->callbackRecveive([BI)V

    .line 809
    iput-short v4, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->tmpDataALLLength:S

    .line 810
    iput v4, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->tmpLastCopyIndex:I

    .line 811
    iput-boolean v4, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->isDatanotenough:Z

    .line 814
    :cond_c
    :goto_6
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastRecvTime:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p1, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    return-void
.end method

.method public myTimeoutCallback(J)V
    .locals 7

    .line 965
    iget-wide v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIdleTimeoutId:J

    cmp-long v2, v0, p1

    if-nez v2, :cond_0

    .line 966
    invoke-direct {p0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->checkTcpIdle()V

    .line 967
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mTimerArray:Landroid/util/LongSparseArray;

    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->myTimer:Lcom/my/timer/MyTimer;

    iget-wide v2, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIdleTimeoutId:J

    iget v4, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIdleTimeout:I

    int-to-long v4, v4

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/my/timer/MyTimer;->reStart(JJ)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 974
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mTimerArray:Landroid/util/LongSparseArray;

    invoke-virtual {v0, p1, p2}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    if-eqz v0, :cond_5

    .line 977
    iget-object v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mAlreadySendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;

    if-eqz v0, :cond_4

    .line 979
    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getLastSendTime()J

    move-result-wide v1

    .line 981
    iget-object v3, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastRecvTime:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    const-string v5, ", pkid:"

    cmp-long v6, v1, v3

    if-lez v6, :cond_2

    .line 984
    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getSendCount()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x1

    .line 986
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->setIsresend(Z)V

    .line 987
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V

    .line 990
    sget-object v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "\u91cd\u53d1"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getSendCount()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 993
    iget-boolean v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v1, :cond_6

    iget-boolean v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v1, :cond_6

    .line 994
    sget-object v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "(Timeout)myTimeoutCallback:>>>Resend, timer id:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 995
    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getId()J

    move-result-wide p1

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 994
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 998
    :cond_1
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->callbackReSendcountnull(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V

    .line 1000
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo p2, "\u5b9a\u65f6\u5668\u8d85\u65f6\uff0c\u91cd\u53d1\uff0c\u6ca1\u6709\u91cd\u53d1\u6b21\u6570\uff0c\u5f39\u51fa\u5bf9\u8bdd\u6846\u8ba9\u7528\u6237\u9009\u62e9\uff0c\u662f\u7ee7\u7eed\u91cd\u53d1\u8fd8\u662f\u9000\u51fa\u4e1a\u52a1\uff1a"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getSendCount()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->writeLog(Ljava/lang/String;)V

    .line 1005
    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getId()J

    move-result-wide p1

    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->callbackTimeout(J)V

    .line 1006
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mAlreadySendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getId()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Landroid/util/LongSparseArray;->remove(J)V

    .line 1007
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mReuseSendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getId()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2, v0}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    goto/16 :goto_0

    .line 1015
    :cond_2
    iget-boolean v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v1, :cond_3

    iget-boolean v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v1, :cond_3

    .line 1016
    sget-object v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "(NoTimeout)myTimeoutCallback:>>>doNothing:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1017
    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getId()J

    move-result-wide p1

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1016
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1019
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mAlreadySendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getId()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Landroid/util/LongSparseArray;->remove(J)V

    .line 1020
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mReuseSendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getId()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/util/LongSparseArray;->remove(J)V

    goto :goto_0

    .line 1024
    :cond_4
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v0, :cond_6

    .line 1025
    sget-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "(No object)myTimeoutCallback:>>>doNothing:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 1029
    :cond_5
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLog:Z

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsShowLogTimer:Z

    if-eqz v0, :cond_6

    .line 1030
    sget-object v0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "\u53d1\u9001\u6570\u636e:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_6
    :goto_0
    return-void
.end method

.method public resend(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V
    .locals 1

    if-nez p1, :cond_0

    const/16 p1, 0x100

    const-string v0, "Data is null."

    .line 236
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->callbackError(ILjava/lang/String;)V

    return-void

    .line 239
    :cond_0
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V

    return-void
.end method

.method public send(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V
    .locals 1

    if-nez p1, :cond_0

    const/16 p1, 0x100

    const-string v0, "SendDataObject is null."

    .line 854
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->callbackError(ILjava/lang/String;)V

    goto :goto_0

    .line 857
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mWaitForSendQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 859
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public send(Ljava/nio/ByteBuffer;)V
    .locals 1

    if-eqz p1, :cond_2

    .line 204
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 208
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
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send([B)V

    return-void

    :cond_2
    :goto_1
    const/16 p1, 0x100

    const-string v0, "Data is null."

    .line 205
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->callbackError(ILjava/lang/String;)V

    return-void
.end method

.method public send([B)V
    .locals 2

    if-nez p1, :cond_0

    const/16 p1, 0x100

    const-string v0, "Data is null."

    .line 213
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->callbackError(ILjava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 216
    array-length v1, p1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, p1, v0, v1}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send([BII)V

    return-void
.end method

.method public send([BII)V
    .locals 8

    if-nez p1, :cond_0

    const/16 p1, 0x100

    const-string p2, "Data is null."

    .line 220
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->callbackError(ILjava/lang/String;)V

    return-void

    :cond_0
    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 223
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    invoke-virtual/range {v0 .. v7}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send([BIIIIJ)V

    return-void
.end method

.method public send([BIIIIJ)V
    .locals 14

    move-object v1, p0

    move-object v0, p1

    move/from16 v5, p2

    move/from16 v6, p3

    .line 244
    :try_start_0
    array-length v2, v0

    const/16 v3, 0x100

    const/4 v4, 0x1

    if-ge v2, v4, :cond_0

    const-string v0, "Data is empty."

    .line 245
    invoke-direct {p0, v3, v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->callbackError(ILjava/lang/String;)V

    goto/16 :goto_2

    :cond_0
    if-ge v5, v6, :cond_a

    if-ltz v5, :cond_a

    .line 247
    array-length v2, v0

    if-lt v6, v2, :cond_1

    goto/16 :goto_1

    .line 251
    :cond_1
    iget-object v2, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mReuseSendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v2}, Landroid/util/LongSparseArray;->size()I

    move-result v2

    const/4 v3, 0x0

    if-lez v2, :cond_2

    .line 254
    iget-object v2, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mReuseSendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v2, v3}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;

    .line 255
    iget-object v2, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mReuseSendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v11}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getId()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Landroid/util/LongSparseArray;->remove(J)V

    .line 256
    iget v3, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mServerPort:I

    move-object v2, v11

    move-object v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    move-wide/from16 v9, p6

    invoke-virtual/range {v2 .. v10}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->reset(I[BIIIIJ)V

    .line 257
    invoke-virtual {p0, v11}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V

    goto/16 :goto_2

    .line 260
    :cond_2
    invoke-static {p1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x8

    const/4 v7, 0x4

    .line 261
    invoke-virtual {v2, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/16 v8, 0x10

    invoke-static {v2, v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v11

    .line 263
    iget v2, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->lastreceive:I

    const v9, -0x186a0

    if-ne v2, v9, :cond_3

    .line 265
    new-instance v12, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;

    iget v3, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mServerPort:I

    move-object v2, v12

    move-object v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    move-wide/from16 v9, p6

    invoke-direct/range {v2 .. v10}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;-><init>(I[BIIIIJ)V

    .line 266
    invoke-virtual {p0, v12}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V

    .line 267
    iput v11, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->lastreceive:I

    goto/16 :goto_2

    .line 271
    :cond_3
    iget v2, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->lastreceive:I

    if-ge v2, v11, :cond_4

    .line 275
    new-instance v12, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;

    iget v3, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mServerPort:I

    move-object v2, v12

    move-object v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    move-wide/from16 v9, p6

    invoke-direct/range {v2 .. v10}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;-><init>(I[BIIIIJ)V

    .line 276
    invoke-virtual {p0, v12}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V

    .line 277
    iput v11, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->lastreceive:I

    goto/16 :goto_2

    .line 278
    :cond_4
    iget v2, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->lastreceive:I

    if-ne v2, v11, :cond_8

    const/16 v2, 0xb

    .line 281
    aget-byte v9, v0, v2

    const/16 v10, 0x9

    if-eq v9, v10, :cond_6

    aget-byte v2, v0, v2

    const/16 v9, 0xa

    if-ne v2, v9, :cond_5

    goto :goto_0

    .line 303
    :cond_5
    new-instance v11, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;

    iget v3, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mServerPort:I

    move-object v2, v11

    move-object v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    move-wide/from16 v9, p6

    invoke-direct/range {v2 .. v10}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;-><init>(I[BIIIIJ)V

    .line 304
    invoke-virtual {p0, v11}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V

    goto/16 :goto_2

    .line 283
    :cond_6
    :goto_0
    iget-object v0, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mAlreadySendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Landroid/util/LongSparseArray;->size()I

    move-result v0

    if-ge v3, v0, :cond_b

    .line 285
    iget-object v0, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mAlreadySendArray:Landroid/util/LongSparseArray;

    invoke-virtual {v0, v3}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;

    .line 286
    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getBuffer()[B

    move-result-object v2

    .line 288
    invoke-static {v2}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object v2

    .line 289
    invoke-virtual {v2, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v11, :cond_7

    .line 292
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 293
    sput-wide v5, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastActivityTime:J

    .line 294
    iget-object v2, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastSendTime:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2, v5, v6}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 295
    invoke-virtual {v0, v5, v6}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->setLastSendTime(J)V

    .line 298
    iget-object v2, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mTimerArray:Landroid/util/LongSparseArray;

    iget-object v5, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->myTimer:Lcom/my/timer/MyTimer;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getId()J

    move-result-wide v9

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;->getTimeout()I

    move-result v0

    int-to-long v12, v0

    invoke-virtual {v5, v9, v10, v12, v13}, Lcom/my/timer/MyTimer;->reStart(JJ)J

    move-result-wide v5

    const-wide/16 v9, 0x0

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v2, v5, v6, v0}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    :cond_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 306
    :cond_8
    iget v2, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->lastreceive:I

    if-le v2, v11, :cond_b

    if-nez v11, :cond_9

    .line 307
    iget v2, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->lastreceive:I

    sub-int/2addr v2, v11

    const/16 v3, 0x2710

    if-le v2, v3, :cond_9

    .line 310
    new-instance v12, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;

    iget v3, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mServerPort:I

    move-object v2, v12

    move-object v4, p1

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    move-wide/from16 v9, p6

    invoke-direct/range {v2 .. v10}, Lcom/yanhua/femv2/acdp2tcp/SendDataObject;-><init>(I[BIIIIJ)V

    .line 311
    invoke-virtual {p0, v12}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V

    .line 312
    iput v11, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->lastreceive:I

    goto :goto_2

    .line 319
    :cond_9
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 320
    sput-wide v2, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastActivityTime:J

    .line 321
    iget-object v0, v1, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mLastSendTime:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    goto :goto_2

    :cond_a
    :goto_1
    const-string v0, "Send index error."

    .line 248
    invoke-direct {p0, v3, v0}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->callbackError(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 329
    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    :cond_b
    :goto_2
    return-void
.end method

.method public send([BIIJ)V
    .locals 8

    if-nez p1, :cond_0

    const/16 p1, 0x100

    const-string p2, "Data is null."

    .line 227
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->callbackError(ILjava/lang/String;)V

    return-void

    :cond_0
    const/4 v2, 0x0

    .line 231
    array-length v0, p1

    add-int/lit8 v3, v0, -0x1

    move-object v0, p0

    move-object v1, p1

    move v4, p2

    move v5, p3

    move-wide v6, p4

    invoke-virtual/range {v0 .. v7}, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->send([BIIIIJ)V

    return-void
.end method

.method public setCallback(Lcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;)V
    .locals 0

    .line 176
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mCallback:Lcom/yanhua/femv2/acdp2tcp/ISocketTcpClientCallback;

    return-void
.end method

.method public setIdleTimeout(I)V
    .locals 1

    .line 356
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIdleTimeout:I

    return-void
.end method

.method public setIsIdleCheckModel(ZI)V
    .locals 5

    .line 346
    iget-boolean v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsIdleCheckModel:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 348
    :cond_0
    iput-boolean p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsIdleCheckModel:Z

    .line 349
    iget-boolean p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIsIdleCheckModel:Z

    if-eqz p1, :cond_1

    .line 350
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->myTimer:Lcom/my/timer/MyTimer;

    iget-wide v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIdleTimeoutId:J

    invoke-virtual {p1, v0, v1}, Lcom/my/timer/MyTimer;->cancel(J)V

    goto :goto_0

    .line 352
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mTimerArray:Landroid/util/LongSparseArray;

    iget-object v0, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->myTimer:Lcom/my/timer/MyTimer;

    iget-wide v1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIdleTimeoutId:J

    iget v3, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mIdleTimeout:I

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

    .line 133
    iput-object p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mServerIP:Ljava/lang/String;

    return-void
.end method

.method public setServerPort(I)V
    .locals 0

    .line 141
    iput p1, p0, Lcom/yanhua/femv2/acdp2tcp/SocketTcpClient;->mServerPort:I

    return-void
.end method
