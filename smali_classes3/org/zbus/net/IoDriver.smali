.class public Lorg/zbus/net/IoDriver;
.super Ljava/lang/Object;
.source "IoDriver.java"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field private static final log:Lorg/zbus/kit/log/Logger;


# instance fields
.field private bossGroup:Lio/netty/channel/EventLoopGroup;

.field private idleTimeInSeconds:I

.field private ownBossGroup:Z

.field private ownWorkerGroup:Z

.field private packageSizeLimit:I

.field private sslContext:Lio/netty/handler/ssl/SslContext;

.field private workerGroup:Lio/netty/channel/EventLoopGroup;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    const-class v0, Lorg/zbus/net/IoDriver;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/net/IoDriver;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 21
    iput-boolean v0, p0, Lorg/zbus/net/IoDriver;->ownBossGroup:Z

    .line 22
    iput-boolean v0, p0, Lorg/zbus/net/IoDriver;->ownWorkerGroup:Z

    const/16 v0, 0x12c

    .line 25
    iput v0, p0, Lorg/zbus/net/IoDriver;->idleTimeInSeconds:I

    const/high16 v0, 0x2000000

    .line 26
    iput v0, p0, Lorg/zbus/net/IoDriver;->packageSizeLimit:I

    .line 30
    :try_start_0
    new-instance v0, Lio/netty/channel/nio/NioEventLoopGroup;

    invoke-direct {v0}, Lio/netty/channel/nio/NioEventLoopGroup;-><init>()V

    iput-object v0, p0, Lorg/zbus/net/IoDriver;->bossGroup:Lio/netty/channel/EventLoopGroup;

    .line 31
    new-instance v0, Lio/netty/channel/nio/NioEventLoopGroup;

    invoke-direct {v0}, Lio/netty/channel/nio/NioEventLoopGroup;-><init>()V

    iput-object v0, p0, Lorg/zbus/net/IoDriver;->workerGroup:Lio/netty/channel/EventLoopGroup;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 33
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method public constructor <init>(Lio/netty/channel/EventLoopGroup;)V
    .locals 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 21
    iput-boolean v0, p0, Lorg/zbus/net/IoDriver;->ownBossGroup:Z

    .line 22
    iput-boolean v0, p0, Lorg/zbus/net/IoDriver;->ownWorkerGroup:Z

    const/16 v0, 0x12c

    .line 25
    iput v0, p0, Lorg/zbus/net/IoDriver;->idleTimeInSeconds:I

    const/high16 v0, 0x2000000

    .line 26
    iput v0, p0, Lorg/zbus/net/IoDriver;->packageSizeLimit:I

    .line 38
    iput-object p1, p0, Lorg/zbus/net/IoDriver;->bossGroup:Lio/netty/channel/EventLoopGroup;

    .line 39
    iput-object p1, p0, Lorg/zbus/net/IoDriver;->workerGroup:Lio/netty/channel/EventLoopGroup;

    const/4 p1, 0x0

    .line 40
    iput-boolean p1, p0, Lorg/zbus/net/IoDriver;->ownBossGroup:Z

    .line 41
    iput-boolean p1, p0, Lorg/zbus/net/IoDriver;->ownWorkerGroup:Z

    return-void
.end method

.method public constructor <init>(Lio/netty/channel/EventLoopGroup;Lio/netty/channel/EventLoopGroup;)V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 21
    iput-boolean v0, p0, Lorg/zbus/net/IoDriver;->ownBossGroup:Z

    .line 22
    iput-boolean v0, p0, Lorg/zbus/net/IoDriver;->ownWorkerGroup:Z

    const/16 v0, 0x12c

    .line 25
    iput v0, p0, Lorg/zbus/net/IoDriver;->idleTimeInSeconds:I

    const/high16 v0, 0x2000000

    .line 26
    iput v0, p0, Lorg/zbus/net/IoDriver;->packageSizeLimit:I

    .line 45
    iput-object p1, p0, Lorg/zbus/net/IoDriver;->bossGroup:Lio/netty/channel/EventLoopGroup;

    .line 46
    iput-object p2, p0, Lorg/zbus/net/IoDriver;->workerGroup:Lio/netty/channel/EventLoopGroup;

    const/4 p1, 0x0

    .line 47
    iput-boolean p1, p0, Lorg/zbus/net/IoDriver;->ownBossGroup:Z

    .line 48
    iput-boolean p1, p0, Lorg/zbus/net/IoDriver;->ownWorkerGroup:Z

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

    .line 116
    iget-boolean v0, p0, Lorg/zbus/net/IoDriver;->ownBossGroup:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/zbus/net/IoDriver;->bossGroup:Lio/netty/channel/EventLoopGroup;

    if-eqz v0, :cond_0

    .line 117
    invoke-interface {v0}, Lio/netty/channel/EventLoopGroup;->shutdownGracefully()Lio/netty/util/concurrent/Future;

    .line 118
    iput-object v1, p0, Lorg/zbus/net/IoDriver;->bossGroup:Lio/netty/channel/EventLoopGroup;

    .line 120
    :cond_0
    iget-boolean v0, p0, Lorg/zbus/net/IoDriver;->ownWorkerGroup:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/zbus/net/IoDriver;->workerGroup:Lio/netty/channel/EventLoopGroup;

    if-eqz v0, :cond_1

    .line 121
    invoke-interface {v0}, Lio/netty/channel/EventLoopGroup;->shutdownGracefully()Lio/netty/util/concurrent/Future;

    .line 122
    iput-object v1, p0, Lorg/zbus/net/IoDriver;->workerGroup:Lio/netty/channel/EventLoopGroup;

    :cond_1
    return-void
.end method

.method public getBossGroup()Lio/netty/channel/EventLoopGroup;
    .locals 1

    .line 52
    iget-object v0, p0, Lorg/zbus/net/IoDriver;->bossGroup:Lio/netty/channel/EventLoopGroup;

    return-object v0
.end method

.method public getGroup()Lio/netty/channel/EventLoopGroup;
    .locals 1

    .line 75
    iget-object v0, p0, Lorg/zbus/net/IoDriver;->bossGroup:Lio/netty/channel/EventLoopGroup;

    if-eqz v0, :cond_0

    return-object v0

    .line 78
    :cond_0
    iget-object v0, p0, Lorg/zbus/net/IoDriver;->workerGroup:Lio/netty/channel/EventLoopGroup;

    return-object v0
.end method

.method public getIdleTimeInSeconds()I
    .locals 1

    .line 127
    iget v0, p0, Lorg/zbus/net/IoDriver;->idleTimeInSeconds:I

    return v0
.end method

.method public getPackageSizeLimit()I
    .locals 1

    .line 135
    iget v0, p0, Lorg/zbus/net/IoDriver;->packageSizeLimit:I

    return v0
.end method

.method public getSslContext()Lio/netty/handler/ssl/SslContext;
    .locals 1

    .line 82
    iget-object v0, p0, Lorg/zbus/net/IoDriver;->sslContext:Lio/netty/handler/ssl/SslContext;

    return-object v0
.end method

.method public getWorkerGroup()Lio/netty/channel/EventLoopGroup;
    .locals 1

    .line 63
    iget-object v0, p0, Lorg/zbus/net/IoDriver;->workerGroup:Lio/netty/channel/EventLoopGroup;

    return-object v0
.end method

.method public isSslEnabled()Z
    .locals 1

    .line 86
    iget-object v0, p0, Lorg/zbus/net/IoDriver;->sslContext:Lio/netty/handler/ssl/SslContext;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setBossGroup(Lio/netty/channel/EventLoopGroup;)V
    .locals 2

    .line 56
    iget-object v0, p0, Lorg/zbus/net/IoDriver;->bossGroup:Lio/netty/channel/EventLoopGroup;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lorg/zbus/net/IoDriver;->ownBossGroup:Z

    if-eqz v1, :cond_0

    .line 57
    invoke-interface {v0}, Lio/netty/channel/EventLoopGroup;->shutdownGracefully()Lio/netty/util/concurrent/Future;

    .line 59
    :cond_0
    iput-object p1, p0, Lorg/zbus/net/IoDriver;->bossGroup:Lio/netty/channel/EventLoopGroup;

    return-void
.end method

.method public setIdleTimeInSeconds(I)V
    .locals 0

    .line 131
    iput p1, p0, Lorg/zbus/net/IoDriver;->idleTimeInSeconds:I

    return-void
.end method

.method public setPackageSizeLimit(I)V
    .locals 0

    .line 139
    iput p1, p0, Lorg/zbus/net/IoDriver;->packageSizeLimit:I

    return-void
.end method

.method public setSslContext(Lio/netty/handler/ssl/SslContext;)V
    .locals 2

    .line 90
    sget-object v0, Lorg/zbus/net/IoDriver;->log:Lorg/zbus/kit/log/Logger;

    const-string v1, "SSL: Enabled"

    invoke-virtual {v0, v1}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;)V

    .line 91
    iput-object p1, p0, Lorg/zbus/net/IoDriver;->sslContext:Lio/netty/handler/ssl/SslContext;

    return-void
.end method

.method public setSslContext(Ljava/io/File;Ljava/io/File;)V
    .locals 1

    .line 96
    :try_start_0
    invoke-static {p1, p2}, Lio/netty/handler/ssl/SslContextBuilder;->forServer(Ljava/io/File;Ljava/io/File;)Lio/netty/handler/ssl/SslContextBuilder;

    move-result-object p1

    .line 97
    invoke-virtual {p1}, Lio/netty/handler/ssl/SslContextBuilder;->build()Lio/netty/handler/ssl/SslContext;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/net/IoDriver;->sslContext:Lio/netty/handler/ssl/SslContext;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 99
    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public setSslContextOfSelfSigned()V
    .locals 3

    .line 105
    :try_start_0
    new-instance v0, Lio/netty/handler/ssl/util/SelfSignedCertificate;

    invoke-direct {v0}, Lio/netty/handler/ssl/util/SelfSignedCertificate;-><init>()V

    .line 106
    invoke-virtual {v0}, Lio/netty/handler/ssl/util/SelfSignedCertificate;->certificate()Ljava/io/File;

    move-result-object v1

    .line 107
    invoke-virtual {v0}, Lio/netty/handler/ssl/util/SelfSignedCertificate;->privateKey()Ljava/io/File;

    move-result-object v0

    .line 108
    invoke-virtual {p0, v1, v0}, Lorg/zbus/net/IoDriver;->setSslContext(Ljava/io/File;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 110
    sget-object v1, Lorg/zbus/net/IoDriver;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lorg/zbus/kit/log/Logger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public setWorkerGroup(Lio/netty/channel/EventLoopGroup;)V
    .locals 2

    .line 67
    iget-object v0, p0, Lorg/zbus/net/IoDriver;->workerGroup:Lio/netty/channel/EventLoopGroup;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lorg/zbus/net/IoDriver;->ownWorkerGroup:Z

    if-eqz v1, :cond_0

    .line 68
    invoke-interface {v0}, Lio/netty/channel/EventLoopGroup;->shutdownGracefully()Lio/netty/util/concurrent/Future;

    .line 70
    :cond_0
    iput-object p1, p0, Lorg/zbus/net/IoDriver;->workerGroup:Lio/netty/channel/EventLoopGroup;

    return-void
.end method
