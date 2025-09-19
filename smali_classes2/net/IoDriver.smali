.class public Lnet/IoDriver;
.super Ljava/lang/Object;
.source "IoDriver.java"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field private bossGroup:Lio/netty/channel/EventLoopGroup;

.field private idleTimeInSeconds:I

.field private ownBossGroup:Z

.field private ownWorkerGroup:Z

.field private packageSizeLimit:I

.field private sslContext:Lio/netty/handler/ssl/SslContext;

.field private workerGroup:Lio/netty/channel/EventLoopGroup;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 20
    iput-boolean v0, p0, Lnet/IoDriver;->ownBossGroup:Z

    .line 21
    iput-boolean v0, p0, Lnet/IoDriver;->ownWorkerGroup:Z

    const/16 v0, 0x12c

    .line 23
    iput v0, p0, Lnet/IoDriver;->idleTimeInSeconds:I

    const/high16 v0, 0x2000000

    .line 24
    iput v0, p0, Lnet/IoDriver;->packageSizeLimit:I

    .line 28
    :try_start_0
    new-instance v0, Lio/netty/channel/nio/NioEventLoopGroup;

    invoke-direct {v0}, Lio/netty/channel/nio/NioEventLoopGroup;-><init>()V

    iput-object v0, p0, Lnet/IoDriver;->bossGroup:Lio/netty/channel/EventLoopGroup;

    .line 29
    new-instance v0, Lio/netty/channel/nio/NioEventLoopGroup;

    invoke-direct {v0}, Lio/netty/channel/nio/NioEventLoopGroup;-><init>()V

    iput-object v0, p0, Lnet/IoDriver;->workerGroup:Lio/netty/channel/EventLoopGroup;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 31
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public constructor <init>(Lio/netty/channel/EventLoopGroup;)V
    .locals 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 20
    iput-boolean v0, p0, Lnet/IoDriver;->ownBossGroup:Z

    .line 21
    iput-boolean v0, p0, Lnet/IoDriver;->ownWorkerGroup:Z

    const/16 v0, 0x12c

    .line 23
    iput v0, p0, Lnet/IoDriver;->idleTimeInSeconds:I

    const/high16 v0, 0x2000000

    .line 24
    iput v0, p0, Lnet/IoDriver;->packageSizeLimit:I

    .line 36
    iput-object p1, p0, Lnet/IoDriver;->bossGroup:Lio/netty/channel/EventLoopGroup;

    .line 37
    iput-object p1, p0, Lnet/IoDriver;->workerGroup:Lio/netty/channel/EventLoopGroup;

    const/4 p1, 0x0

    .line 38
    iput-boolean p1, p0, Lnet/IoDriver;->ownBossGroup:Z

    .line 39
    iput-boolean p1, p0, Lnet/IoDriver;->ownWorkerGroup:Z

    return-void
.end method

.method public constructor <init>(Lio/netty/channel/EventLoopGroup;Lio/netty/channel/EventLoopGroup;)V
    .locals 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 20
    iput-boolean v0, p0, Lnet/IoDriver;->ownBossGroup:Z

    .line 21
    iput-boolean v0, p0, Lnet/IoDriver;->ownWorkerGroup:Z

    const/16 v0, 0x12c

    .line 23
    iput v0, p0, Lnet/IoDriver;->idleTimeInSeconds:I

    const/high16 v0, 0x2000000

    .line 24
    iput v0, p0, Lnet/IoDriver;->packageSizeLimit:I

    .line 43
    iput-object p1, p0, Lnet/IoDriver;->bossGroup:Lio/netty/channel/EventLoopGroup;

    .line 44
    iput-object p2, p0, Lnet/IoDriver;->workerGroup:Lio/netty/channel/EventLoopGroup;

    const/4 p1, 0x0

    .line 45
    iput-boolean p1, p0, Lnet/IoDriver;->ownBossGroup:Z

    .line 46
    iput-boolean p1, p0, Lnet/IoDriver;->ownWorkerGroup:Z

    return-void
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 111
    iget-boolean v0, p0, Lnet/IoDriver;->ownBossGroup:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/IoDriver;->bossGroup:Lio/netty/channel/EventLoopGroup;

    if-eqz v0, :cond_0

    .line 112
    invoke-interface {v0}, Lio/netty/channel/EventLoopGroup;->shutdownGracefully()Lio/netty/util/concurrent/Future;

    .line 113
    iput-object v1, p0, Lnet/IoDriver;->bossGroup:Lio/netty/channel/EventLoopGroup;

    .line 116
    :cond_0
    iget-boolean v0, p0, Lnet/IoDriver;->ownWorkerGroup:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lnet/IoDriver;->workerGroup:Lio/netty/channel/EventLoopGroup;

    if-eqz v0, :cond_1

    .line 117
    invoke-interface {v0}, Lio/netty/channel/EventLoopGroup;->shutdownGracefully()Lio/netty/util/concurrent/Future;

    .line 118
    iput-object v1, p0, Lnet/IoDriver;->workerGroup:Lio/netty/channel/EventLoopGroup;

    :cond_1
    return-void
.end method

.method public getBossGroup()Lio/netty/channel/EventLoopGroup;
    .locals 1

    .line 50
    iget-object v0, p0, Lnet/IoDriver;->bossGroup:Lio/netty/channel/EventLoopGroup;

    return-object v0
.end method

.method public getGroup()Lio/netty/channel/EventLoopGroup;
    .locals 1

    .line 74
    iget-object v0, p0, Lnet/IoDriver;->bossGroup:Lio/netty/channel/EventLoopGroup;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lnet/IoDriver;->workerGroup:Lio/netty/channel/EventLoopGroup;

    :goto_0
    return-object v0
.end method

.method public getIdleTimeInSeconds()I
    .locals 1

    .line 124
    iget v0, p0, Lnet/IoDriver;->idleTimeInSeconds:I

    return v0
.end method

.method public getPackageSizeLimit()I
    .locals 1

    .line 132
    iget v0, p0, Lnet/IoDriver;->packageSizeLimit:I

    return v0
.end method

.method public getSslContext()Lio/netty/handler/ssl/SslContext;
    .locals 1

    .line 78
    iget-object v0, p0, Lnet/IoDriver;->sslContext:Lio/netty/handler/ssl/SslContext;

    return-object v0
.end method

.method public getWorkerGroup()Lio/netty/channel/EventLoopGroup;
    .locals 1

    .line 62
    iget-object v0, p0, Lnet/IoDriver;->workerGroup:Lio/netty/channel/EventLoopGroup;

    return-object v0
.end method

.method public isSslEnabled()Z
    .locals 1

    .line 82
    iget-object v0, p0, Lnet/IoDriver;->sslContext:Lio/netty/handler/ssl/SslContext;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public setBossGroup(Lio/netty/channel/EventLoopGroup;)V
    .locals 2

    .line 54
    iget-object v0, p0, Lnet/IoDriver;->bossGroup:Lio/netty/channel/EventLoopGroup;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lnet/IoDriver;->ownBossGroup:Z

    if-eqz v1, :cond_0

    .line 55
    invoke-interface {v0}, Lio/netty/channel/EventLoopGroup;->shutdownGracefully()Lio/netty/util/concurrent/Future;

    .line 58
    :cond_0
    iput-object p1, p0, Lnet/IoDriver;->bossGroup:Lio/netty/channel/EventLoopGroup;

    return-void
.end method

.method public setIdleTimeInSeconds(I)V
    .locals 0

    .line 128
    iput p1, p0, Lnet/IoDriver;->idleTimeInSeconds:I

    return-void
.end method

.method public setPackageSizeLimit(I)V
    .locals 0

    .line 136
    iput p1, p0, Lnet/IoDriver;->packageSizeLimit:I

    return-void
.end method

.method public setSslContext(Lio/netty/handler/ssl/SslContext;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lnet/IoDriver;->sslContext:Lio/netty/handler/ssl/SslContext;

    return-void
.end method

.method public setSslContext(Ljava/io/File;Ljava/io/File;)V
    .locals 1

    .line 91
    :try_start_0
    invoke-static {p1, p2}, Lio/netty/handler/ssl/SslContextBuilder;->forServer(Ljava/io/File;Ljava/io/File;)Lio/netty/handler/ssl/SslContextBuilder;

    move-result-object p1

    .line 92
    invoke-virtual {p1}, Lio/netty/handler/ssl/SslContextBuilder;->build()Lio/netty/handler/ssl/SslContext;

    move-result-object p1

    iput-object p1, p0, Lnet/IoDriver;->sslContext:Lio/netty/handler/ssl/SslContext;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 94
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public setSslContextOfSelfSigned()V
    .locals 2

    .line 100
    :try_start_0
    new-instance v0, Lio/netty/handler/ssl/util/SelfSignedCertificate;

    invoke-direct {v0}, Lio/netty/handler/ssl/util/SelfSignedCertificate;-><init>()V

    .line 101
    invoke-virtual {v0}, Lio/netty/handler/ssl/util/SelfSignedCertificate;->certificate()Ljava/io/File;

    move-result-object v1

    .line 102
    invoke-virtual {v0}, Lio/netty/handler/ssl/util/SelfSignedCertificate;->privateKey()Ljava/io/File;

    move-result-object v0

    .line 103
    invoke-virtual {p0, v1, v0}, Lnet/IoDriver;->setSslContext(Ljava/io/File;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 105
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public setWorkerGroup(Lio/netty/channel/EventLoopGroup;)V
    .locals 2

    .line 66
    iget-object v0, p0, Lnet/IoDriver;->workerGroup:Lio/netty/channel/EventLoopGroup;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lnet/IoDriver;->ownWorkerGroup:Z

    if-eqz v1, :cond_0

    .line 67
    invoke-interface {v0}, Lio/netty/channel/EventLoopGroup;->shutdownGracefully()Lio/netty/util/concurrent/Future;

    .line 70
    :cond_0
    iput-object p1, p0, Lnet/IoDriver;->workerGroup:Lio/netty/channel/EventLoopGroup;

    return-void
.end method
