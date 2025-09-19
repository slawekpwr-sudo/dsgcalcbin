.class public abstract Lio/netty/handler/codec/spdy/SpdyOrHttpChooser;
.super Lio/netty/handler/codec/ByteToMessageDecoder;
.source "SpdyOrHttpChooser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;
    }
.end annotation


# static fields
.field private static final logger:Lio/netty/util/internal/logging/InternalLogger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    const-class v0, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser;

    invoke-static {v0}, Lio/netty/util/internal/logging/InternalLoggerFactory;->getInstance(Ljava/lang/Class;)Lio/netty/util/internal/logging/InternalLogger;

    move-result-object v0

    sput-object v0, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser;->logger:Lio/netty/util/internal/logging/InternalLogger;

    return-void
.end method

.method protected constructor <init>()V
    .locals 0

    .line 70
    invoke-direct {p0}, Lio/netty/handler/codec/ByteToMessageDecoder;-><init>()V

    return-void
.end method

.method private configurePipeline(Lio/netty/channel/ChannelHandlerContext;)Z
    .locals 3

    .line 86
    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->pipeline()Lio/netty/channel/ChannelPipeline;

    move-result-object v0

    const-class v1, Lio/netty/handler/ssl/SslHandler;

    invoke-interface {v0, v1}, Lio/netty/channel/ChannelPipeline;->get(Ljava/lang/Class;)Lio/netty/channel/ChannelHandler;

    move-result-object v0

    check-cast v0, Lio/netty/handler/ssl/SslHandler;

    if-eqz v0, :cond_4

    .line 92
    invoke-virtual {v0}, Lio/netty/handler/ssl/SslHandler;->handshakeFuture()Lio/netty/util/concurrent/Future;

    move-result-object v1

    invoke-interface {v1}, Lio/netty/util/concurrent/Future;->isDone()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 98
    :cond_0
    :try_start_0
    invoke-virtual {p0, v0}, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser;->selectProtocol(Lio/netty/handler/ssl/SslHandler;)Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz v0, :cond_3

    .line 107
    sget-object v1, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$1;->$SwitchMap$io$netty$handler$codec$spdy$SpdyOrHttpChooser$SelectedProtocol:[I

    invoke-virtual {v0}, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    const/4 v2, 0x3

    if-eq v0, v2, :cond_1

    goto :goto_0

    .line 118
    :cond_1
    :try_start_1
    invoke-virtual {p0, p1}, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser;->configureHttp1(Lio/netty/channel/ChannelHandlerContext;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 120
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "failed to configure a HTTP/1 pipeline"

    invoke-direct {v0, v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 110
    :cond_2
    :try_start_2
    sget-object v0, Lio/netty/handler/codec/spdy/SpdyVersion;->SPDY_3_1:Lio/netty/handler/codec/spdy/SpdyVersion;

    invoke-virtual {p0, p1, v0}, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser;->configureSpdy(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/spdy/SpdyVersion;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :goto_0
    return v1

    :catch_1
    move-exception p1

    .line 112
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "failed to configure a SPDY pipeline"

    invoke-direct {v0, v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 104
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "unknown protocol"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_2
    move-exception p1

    .line 100
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "failed to get the selected protocol"

    invoke-direct {v0, v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 89
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "cannot find a SslHandler in the pipeline (required for SPDY)"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method protected abstract configureHttp1(Lio/netty/channel/ChannelHandlerContext;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method protected abstract configureSpdy(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/spdy/SpdyVersion;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method protected decode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/buffer/ByteBuf;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/netty/channel/ChannelHandlerContext;",
            "Lio/netty/buffer/ByteBuf;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 74
    invoke-direct {p0, p1}, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser;->configurePipeline(Lio/netty/channel/ChannelHandlerContext;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 79
    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->pipeline()Lio/netty/channel/ChannelPipeline;

    move-result-object p1

    invoke-interface {p1, p0}, Lio/netty/channel/ChannelPipeline;->remove(Lio/netty/channel/ChannelHandler;)Lio/netty/channel/ChannelPipeline;

    :cond_0
    return-void
.end method

.method public exceptionCaught(Lio/netty/channel/ChannelHandlerContext;Ljava/lang/Throwable;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 171
    sget-object v0, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser;->logger:Lio/netty/util/internal/logging/InternalLogger;

    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->channel()Lio/netty/channel/Channel;

    move-result-object v1

    const-string v2, "{} Failed to select the application-level protocol:"

    invoke-interface {v0, v2, v1, p2}, Lio/netty/util/internal/logging/InternalLogger;->warn(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 172
    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->close()Lio/netty/channel/ChannelFuture;

    return-void
.end method

.method protected selectProtocol(Lio/netty/handler/ssl/SslHandler;)Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 135
    invoke-virtual {p1}, Lio/netty/handler/ssl/SslHandler;->applicationProtocol()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 136
    invoke-static {p1}, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;->protocol(Ljava/lang/String;)Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

    move-result-object p1

    goto :goto_0

    :cond_0
    sget-object p1, Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;->HTTP_1_1:Lio/netty/handler/codec/spdy/SpdyOrHttpChooser$SelectedProtocol;

    :goto_0
    return-object p1
.end method
