.class public Lcom/yanhua/femv2/support/UdpForFtp;
.super Landroid/app/Service;
.source "UdpForFtp.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;,
        Lcom/yanhua/femv2/support/UdpForFtp$LocalBinder;
    }
.end annotation


# static fields
.field private static final RECV_BUF_SIZE:I = 0x1000

.field private static final SEND_BUF_SIZE:I = 0x1000


# instance fields
.field private bindPort:I

.field private callback:Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;

.field private ftpIP:Ljava/lang/String;

.field private ftpPort:I

.field private isServiceRunning:Z

.field private isStopService:Z

.field private final mBinder:Landroid/os/IBinder;

.field private recvBufSize:I

.field private sendBufSize:I

.field private socket:Ljava/net/DatagramSocket;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const/16 v0, 0x1000

    .line 23
    iput v0, p0, Lcom/yanhua/femv2/support/UdpForFtp;->recvBufSize:I

    .line 24
    iput v0, p0, Lcom/yanhua/femv2/support/UdpForFtp;->sendBufSize:I

    .line 34
    new-instance v0, Lcom/yanhua/femv2/support/UdpForFtp$LocalBinder;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/support/UdpForFtp$LocalBinder;-><init>(Lcom/yanhua/femv2/support/UdpForFtp;)V

    iput-object v0, p0, Lcom/yanhua/femv2/support/UdpForFtp;->mBinder:Landroid/os/IBinder;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/support/UdpForFtp;)Ljava/net/DatagramSocket;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/yanhua/femv2/support/UdpForFtp;->socket:Ljava/net/DatagramSocket;

    return-object p0
.end method

.method static synthetic access$002(Lcom/yanhua/femv2/support/UdpForFtp;Ljava/net/DatagramSocket;)Ljava/net/DatagramSocket;
    .locals 0

    .line 18
    iput-object p1, p0, Lcom/yanhua/femv2/support/UdpForFtp;->socket:Ljava/net/DatagramSocket;

    return-object p1
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/support/UdpForFtp;I)Ljava/net/DatagramSocket;
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/support/UdpForFtp;->initSocket(I)Ljava/net/DatagramSocket;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/support/UdpForFtp;)Z
    .locals 0

    .line 18
    iget-boolean p0, p0, Lcom/yanhua/femv2/support/UdpForFtp;->isStopService:Z

    return p0
.end method

.method static synthetic access$202(Lcom/yanhua/femv2/support/UdpForFtp;Z)Z
    .locals 0

    .line 18
    iput-boolean p1, p0, Lcom/yanhua/femv2/support/UdpForFtp;->isStopService:Z

    return p1
.end method

.method static synthetic access$302(Lcom/yanhua/femv2/support/UdpForFtp;Z)Z
    .locals 0

    .line 18
    iput-boolean p1, p0, Lcom/yanhua/femv2/support/UdpForFtp;->isServiceRunning:Z

    return p1
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/support/UdpForFtp;)Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/yanhua/femv2/support/UdpForFtp;->callback:Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;

    return-object p0
.end method

.method private initSocket(I)Ljava/net/DatagramSocket;
    .locals 3

    const/4 v0, 0x0

    .line 157
    :try_start_0
    new-instance v1, Ljava/net/DatagramSocket;

    invoke-direct {v1, v0}, Ljava/net/DatagramSocket;-><init>(Ljava/net/SocketAddress;)V

    const/4 v2, 0x1

    .line 158
    invoke-virtual {v1, v2}, Ljava/net/DatagramSocket;->setReuseAddress(Z)V

    .line 159
    new-instance v2, Ljava/net/InetSocketAddress;

    invoke-direct {v2, p1}, Ljava/net/InetSocketAddress;-><init>(I)V

    invoke-virtual {v1, v2}, Ljava/net/DatagramSocket;->bind(Ljava/net/SocketAddress;)V
    :try_end_0
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception p1

    .line 162
    invoke-virtual {p1}, Ljava/net/SocketException;->printStackTrace()V

    return-object v0
.end method


# virtual methods
.method public getBindPort()I
    .locals 1

    .line 50
    iget v0, p0, Lcom/yanhua/femv2/support/UdpForFtp;->bindPort:I

    return v0
.end method

.method public getFtpIP()Ljava/lang/String;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/yanhua/femv2/support/UdpForFtp;->ftpIP:Ljava/lang/String;

    return-object v0
.end method

.method public getFtpPort()I
    .locals 1

    .line 54
    iget v0, p0, Lcom/yanhua/femv2/support/UdpForFtp;->ftpPort:I

    return v0
.end method

.method public getRecvBufSize()I
    .locals 1

    .line 70
    iget v0, p0, Lcom/yanhua/femv2/support/UdpForFtp;->recvBufSize:I

    return v0
.end method

.method public getSendBufSize()I
    .locals 1

    .line 78
    iget v0, p0, Lcom/yanhua/femv2/support/UdpForFtp;->sendBufSize:I

    return v0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 37
    iget-object p1, p0, Lcom/yanhua/femv2/support/UdpForFtp;->mBinder:Landroid/os/IBinder;

    return-object p1
.end method

.method public sendData([BLjava/net/InetAddress;I)V
    .locals 2

    .line 130
    iget-object v0, p0, Lcom/yanhua/femv2/support/UdpForFtp;->socket:Ljava/net/DatagramSocket;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/net/DatagramSocket;->isClosed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 135
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/support/UdpForFtp$2;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/yanhua/femv2/support/UdpForFtp$2;-><init>(Lcom/yanhua/femv2/support/UdpForFtp;[BLjava/net/InetAddress;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 131
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/support/UdpForFtp;->callback:Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;

    if-eqz p1, :cond_2

    const-string p2, "Socket invalidate."

    .line 132
    invoke-interface {p1, p2}, Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;->onError(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public setBindPort(I)V
    .locals 0

    .line 46
    iput p1, p0, Lcom/yanhua/femv2/support/UdpForFtp;->bindPort:I

    return-void
.end method

.method public setFtpIP(Ljava/lang/String;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/yanhua/femv2/support/UdpForFtp;->ftpIP:Ljava/lang/String;

    return-void
.end method

.method public setFtpPort(I)V
    .locals 0

    .line 58
    iput p1, p0, Lcom/yanhua/femv2/support/UdpForFtp;->ftpPort:I

    return-void
.end method

.method public setRecvBufSize(I)V
    .locals 0

    .line 74
    iput p1, p0, Lcom/yanhua/femv2/support/UdpForFtp;->recvBufSize:I

    return-void
.end method

.method public setSendBufSize(I)V
    .locals 0

    .line 82
    iput p1, p0, Lcom/yanhua/femv2/support/UdpForFtp;->sendBufSize:I

    return-void
.end method

.method public startListener(ILjava/lang/String;ILcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;)V
    .locals 1

    .line 86
    iget-boolean v0, p0, Lcom/yanhua/femv2/support/UdpForFtp;->isServiceRunning:Z

    if-eqz v0, :cond_1

    if-eqz p4, :cond_0

    const-string p1, "Service already running."

    .line 88
    invoke-interface {p4, p1}, Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;->onError(Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    .line 92
    iput-boolean v0, p0, Lcom/yanhua/femv2/support/UdpForFtp;->isStopService:Z

    .line 93
    iput-object p4, p0, Lcom/yanhua/femv2/support/UdpForFtp;->callback:Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;

    .line 94
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/support/UdpForFtp;->setBindPort(I)V

    .line 95
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/support/UdpForFtp;->setFtpIP(Ljava/lang/String;)V

    .line 96
    invoke-virtual {p0, p3}, Lcom/yanhua/femv2/support/UdpForFtp;->setFtpPort(I)V

    .line 98
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance p2, Lcom/yanhua/femv2/support/UdpForFtp$1;

    invoke-direct {p2, p0, p4}, Lcom/yanhua/femv2/support/UdpForFtp$1;-><init>(Lcom/yanhua/femv2/support/UdpForFtp;Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public stopLIstener()V
    .locals 1

    const/4 v0, 0x1

    .line 126
    iput-boolean v0, p0, Lcom/yanhua/femv2/support/UdpForFtp;->isStopService:Z

    return-void
.end method
