.class public Lcom/yanhua/femv2/net/tcp/TCPImpl;
.super Ljava/lang/Object;
.source "TCPImpl.java"


# static fields
.field public static HEARTBEAT:I

.field public static final TAG:Ljava/lang/String;

.field private static mInstance:Lcom/yanhua/femv2/net/tcp/TCPImpl;


# instance fields
.field private mTCP:Lcom/yanhua/femv2/net/tcp/MessageClient;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    const-class v0, Lcom/yanhua/femv2/net/tcp/TCPImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/net/tcp/TCPImpl;->TAG:Ljava/lang/String;

    const/4 v0, 0x5

    .line 20
    sput v0, Lcom/yanhua/femv2/net/tcp/TCPImpl;->HEARTBEAT:I

    return-void
.end method

.method private constructor <init>()V
    .locals 4

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Lcom/yanhua/femv2/net/tcp/MessageClient;

    const-string v1, "20080"

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    new-instance v2, Lnet/IoDriver;

    invoke-direct {v2}, Lnet/IoDriver;-><init>()V

    const-string v3, "www.iccdp.com"

    invoke-direct {v0, v3, v1, v2}, Lcom/yanhua/femv2/net/tcp/MessageClient;-><init>(Ljava/lang/String;ILnet/IoDriver;)V

    iput-object v0, p0, Lcom/yanhua/femv2/net/tcp/TCPImpl;->mTCP:Lcom/yanhua/femv2/net/tcp/MessageClient;

    .line 25
    iget-object v0, p0, Lcom/yanhua/femv2/net/tcp/TCPImpl;->mTCP:Lcom/yanhua/femv2/net/tcp/MessageClient;

    invoke-static {}, Lcom/yanhua/femv2/net/tcp/YHTCPListener;->getInstance()Lcom/yanhua/femv2/net/tcp/YHTCPListener;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/net/tcp/MessageClient;->addINetStatus(Lnet/INetStatus;)V

    return-void
.end method

.method public static getInstance()Lcom/yanhua/femv2/net/tcp/TCPImpl;
    .locals 1

    .line 29
    sget-object v0, Lcom/yanhua/femv2/net/tcp/TCPImpl;->mInstance:Lcom/yanhua/femv2/net/tcp/TCPImpl;

    if-nez v0, :cond_0

    .line 30
    new-instance v0, Lcom/yanhua/femv2/net/tcp/TCPImpl;

    invoke-direct {v0}, Lcom/yanhua/femv2/net/tcp/TCPImpl;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/net/tcp/TCPImpl;->mInstance:Lcom/yanhua/femv2/net/tcp/TCPImpl;

    .line 32
    :cond_0
    sget-object v0, Lcom/yanhua/femv2/net/tcp/TCPImpl;->mInstance:Lcom/yanhua/femv2/net/tcp/TCPImpl;

    return-object v0
.end method


# virtual methods
.method public addListener(Lnet/INetStatus;)V
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/yanhua/femv2/net/tcp/TCPImpl;->mTCP:Lcom/yanhua/femv2/net/tcp/MessageClient;

    if-eqz v0, :cond_0

    .line 141
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/tcp/MessageClient;->addINetStatus(Lnet/INetStatus;)V

    :cond_0
    return-void
.end method

.method public connect()V
    .locals 1

    .line 42
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/net/tcp/TCPImpl;->mTCP:Lcom/yanhua/femv2/net/tcp/MessageClient;

    invoke-virtual {v0}, Lcom/yanhua/femv2/net/tcp/MessageClient;->ensureConnectedAsync()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 44
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public hasConnected()Z
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/yanhua/femv2/net/tcp/TCPImpl;->mTCP:Lcom/yanhua/femv2/net/tcp/MessageClient;

    invoke-virtual {v0}, Lcom/yanhua/femv2/net/tcp/MessageClient;->hasConnected()Z

    move-result v0

    return v0
.end method

.method public invokeAsync(Lcom/yanhua/femv2/net/message/YHMessage;Lnet/Sync$ResultCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yanhua/femv2/net/message/YHMessage;",
            "Lnet/Sync$ResultCallback<",
            "Lcom/yanhua/femv2/net/message/YHMessage;",
            ">;)V"
        }
    .end annotation

    .line 100
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/net/tcp/TCPImpl;->mTCP:Lcom/yanhua/femv2/net/tcp/MessageClient;

    invoke-virtual {v0, p1, p2}, Lcom/yanhua/femv2/net/tcp/MessageClient;->invokeAsync(Lnet/Sync$Id;Lnet/Sync$ResultCallback;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 102
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public invokeSync(Lcom/yanhua/femv2/net/message/YHMessage;)Lnet/Sync$Id;
    .locals 1

    .line 114
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/net/tcp/TCPImpl;->mTCP:Lcom/yanhua/femv2/net/tcp/MessageClient;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/tcp/MessageClient;->invokeSync(Lnet/Sync$Id;)Lnet/Sync$Id;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 116
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method

.method public invokeSync(Lcom/yanhua/femv2/net/message/YHMessage;I)Lnet/Sync$Id;
    .locals 1

    .line 130
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/net/tcp/TCPImpl;->mTCP:Lcom/yanhua/femv2/net/tcp/MessageClient;

    invoke-virtual {v0, p1, p2}, Lcom/yanhua/femv2/net/tcp/MessageClient;->invokeSync(Lnet/Sync$Id;I)Lnet/Sync$Id;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 134
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p1

    .line 132
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public removeListener(Lnet/INetStatus;)V
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/yanhua/femv2/net/tcp/TCPImpl;->mTCP:Lcom/yanhua/femv2/net/tcp/MessageClient;

    if-eqz v0, :cond_0

    .line 145
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/tcp/MessageClient;->remoteINetStatus(Lnet/INetStatus;)V

    :cond_0
    return-void
.end method

.method public sendMessage(Lcom/yanhua/femv2/net/message/YHMessage;)V
    .locals 1

    .line 85
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/net/tcp/TCPImpl;->mTCP:Lcom/yanhua/femv2/net/tcp/MessageClient;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/tcp/MessageClient;->sendMessage(Lnet/Sync$Id;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 87
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public shutdown()V
    .locals 1

    .line 63
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/net/tcp/TCPImpl;->mTCP:Lcom/yanhua/femv2/net/tcp/MessageClient;

    invoke-virtual {v0}, Lcom/yanhua/femv2/net/tcp/MessageClient;->shutdown()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 65
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public startHeartbeat()V
    .locals 2

    .line 50
    iget-object v0, p0, Lcom/yanhua/femv2/net/tcp/TCPImpl;->mTCP:Lcom/yanhua/femv2/net/tcp/MessageClient;

    sget v1, Lcom/yanhua/femv2/net/tcp/TCPImpl;->HEARTBEAT:I

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/net/tcp/MessageClient;->startHeartbeat(I)V

    return-void
.end method

.method public stopHeartbeat()V
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/yanhua/femv2/net/tcp/TCPImpl;->mTCP:Lcom/yanhua/femv2/net/tcp/MessageClient;

    invoke-virtual {v0}, Lcom/yanhua/femv2/net/tcp/MessageClient;->stopHeartbeat()V

    return-void
.end method
