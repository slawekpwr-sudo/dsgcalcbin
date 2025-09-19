.class Lorg/zbus/net/tcp/TcpClient$3;
.super Lio/netty/channel/ChannelInitializer;
.source "TcpClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/net/tcp/TcpClient;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/netty/channel/ChannelInitializer<",
        "Lio/netty/channel/socket/SocketChannel;",
        ">;"
    }
.end annotation


# instance fields
.field nettyToIoAdaptor:Lorg/zbus/net/tcp/NettyToIoAdaptor;

.field final synthetic this$0:Lorg/zbus/net/tcp/TcpClient;


# direct methods
.method constructor <init>(Lorg/zbus/net/tcp/TcpClient;)V
    .locals 1

    .line 104
    iput-object p1, p0, Lorg/zbus/net/tcp/TcpClient$3;->this$0:Lorg/zbus/net/tcp/TcpClient;

    invoke-direct {p0}, Lio/netty/channel/ChannelInitializer;-><init>()V

    .line 105
    new-instance p1, Lorg/zbus/net/tcp/NettyToIoAdaptor;

    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient$3;->this$0:Lorg/zbus/net/tcp/TcpClient;

    invoke-direct {p1, v0}, Lorg/zbus/net/tcp/NettyToIoAdaptor;-><init>(Lorg/zbus/net/IoAdaptor;)V

    iput-object p1, p0, Lorg/zbus/net/tcp/TcpClient$3;->nettyToIoAdaptor:Lorg/zbus/net/tcp/NettyToIoAdaptor;

    return-void
.end method


# virtual methods
.method protected bridge synthetic initChannel(Lio/netty/channel/Channel;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 104
    check-cast p1, Lio/netty/channel/socket/SocketChannel;

    invoke-virtual {p0, p1}, Lorg/zbus/net/tcp/TcpClient$3;->initChannel(Lio/netty/channel/socket/SocketChannel;)V

    return-void
.end method

.method protected initChannel(Lio/netty/channel/socket/SocketChannel;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 108
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpClient$3;->this$0:Lorg/zbus/net/tcp/TcpClient;

    iget-object v0, v0, Lorg/zbus/net/tcp/TcpClient;->codecInitializer:Lorg/zbus/net/CodecInitializer;

    if-nez v0, :cond_0

    .line 109
    invoke-static {}, Lorg/zbus/net/tcp/TcpClient;->access$000()Lorg/zbus/kit/log/Logger;

    move-result-object v0

    const-string v1, "Missing codecInitializer"

    invoke-virtual {v0, v1}, Lorg/zbus/kit/log/Logger;->warn(Ljava/lang/String;)V

    .line 111
    :cond_0
    invoke-interface {p1}, Lio/netty/channel/socket/SocketChannel;->pipeline()Lio/netty/channel/ChannelPipeline;

    move-result-object v0

    .line 112
    iget-object v1, p0, Lorg/zbus/net/tcp/TcpClient$3;->this$0:Lorg/zbus/net/tcp/TcpClient;

    iget-object v1, v1, Lorg/zbus/net/tcp/TcpClient;->sslCtx:Lio/netty/handler/ssl/SslContext;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    new-array v1, v3, [Lio/netty/channel/ChannelHandler;

    .line 113
    iget-object v4, p0, Lorg/zbus/net/tcp/TcpClient$3;->this$0:Lorg/zbus/net/tcp/TcpClient;

    iget-object v4, v4, Lorg/zbus/net/tcp/TcpClient;->sslCtx:Lio/netty/handler/ssl/SslContext;

    invoke-interface {p1}, Lio/netty/channel/socket/SocketChannel;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object p1

    invoke-virtual {v4, p1}, Lio/netty/handler/ssl/SslContext;->newHandler(Lio/netty/buffer/ByteBufAllocator;)Lio/netty/handler/ssl/SslHandler;

    move-result-object p1

    aput-object p1, v1, v2

    invoke-interface {v0, v1}, Lio/netty/channel/ChannelPipeline;->addLast([Lio/netty/channel/ChannelHandler;)Lio/netty/channel/ChannelPipeline;

    .line 115
    :cond_1
    iget-object p1, p0, Lorg/zbus/net/tcp/TcpClient$3;->this$0:Lorg/zbus/net/tcp/TcpClient;

    iget-object p1, p1, Lorg/zbus/net/tcp/TcpClient;->codecInitializer:Lorg/zbus/net/CodecInitializer;

    if-eqz p1, :cond_2

    .line 116
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 117
    iget-object v1, p0, Lorg/zbus/net/tcp/TcpClient$3;->this$0:Lorg/zbus/net/tcp/TcpClient;

    iget-object v1, v1, Lorg/zbus/net/tcp/TcpClient;->codecInitializer:Lorg/zbus/net/CodecInitializer;

    invoke-interface {v1, p1}, Lorg/zbus/net/CodecInitializer;->initPipeline(Ljava/util/List;)V

    .line 118
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/netty/channel/ChannelHandler;

    new-array v4, v3, [Lio/netty/channel/ChannelHandler;

    aput-object v1, v4, v2

    .line 119
    invoke-interface {v0, v4}, Lio/netty/channel/ChannelPipeline;->addLast([Lio/netty/channel/ChannelHandler;)Lio/netty/channel/ChannelPipeline;

    goto :goto_0

    :cond_2
    new-array p1, v3, [Lio/netty/channel/ChannelHandler;

    .line 122
    iget-object v1, p0, Lorg/zbus/net/tcp/TcpClient$3;->nettyToIoAdaptor:Lorg/zbus/net/tcp/NettyToIoAdaptor;

    aput-object v1, p1, v2

    invoke-interface {v0, p1}, Lio/netty/channel/ChannelPipeline;->addLast([Lio/netty/channel/ChannelHandler;)Lio/netty/channel/ChannelPipeline;

    return-void
.end method
