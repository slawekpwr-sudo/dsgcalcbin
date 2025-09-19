.class Lorg/zbus/net/tcp/TcpServer$MyChannelInitializer;
.super Lio/netty/channel/ChannelInitializer;
.source "TcpServer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/net/tcp/TcpServer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MyChannelInitializer"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/netty/channel/ChannelInitializer<",
        "Lio/netty/channel/socket/SocketChannel;",
        ">;"
    }
.end annotation


# instance fields
.field private codecInitializer:Lorg/zbus/net/CodecInitializer;

.field private nettyToIoAdaptor:Lorg/zbus/net/tcp/NettyToIoAdaptor;

.field final synthetic this$0:Lorg/zbus/net/tcp/TcpServer;


# direct methods
.method public constructor <init>(Lorg/zbus/net/tcp/TcpServer;Lorg/zbus/net/IoAdaptor;)V
    .locals 1

    const/4 v0, 0x0

    .line 135
    invoke-direct {p0, p1, p2, v0}, Lorg/zbus/net/tcp/TcpServer$MyChannelInitializer;-><init>(Lorg/zbus/net/tcp/TcpServer;Lorg/zbus/net/IoAdaptor;Lorg/zbus/net/CodecInitializer;)V

    return-void
.end method

.method public constructor <init>(Lorg/zbus/net/tcp/TcpServer;Lorg/zbus/net/IoAdaptor;Lorg/zbus/net/CodecInitializer;)V
    .locals 0

    .line 137
    iput-object p1, p0, Lorg/zbus/net/tcp/TcpServer$MyChannelInitializer;->this$0:Lorg/zbus/net/tcp/TcpServer;

    invoke-direct {p0}, Lio/netty/channel/ChannelInitializer;-><init>()V

    .line 138
    new-instance p1, Lorg/zbus/net/tcp/NettyToIoAdaptor;

    invoke-direct {p1, p2}, Lorg/zbus/net/tcp/NettyToIoAdaptor;-><init>(Lorg/zbus/net/IoAdaptor;)V

    iput-object p1, p0, Lorg/zbus/net/tcp/TcpServer$MyChannelInitializer;->nettyToIoAdaptor:Lorg/zbus/net/tcp/NettyToIoAdaptor;

    .line 139
    iput-object p3, p0, Lorg/zbus/net/tcp/TcpServer$MyChannelInitializer;->codecInitializer:Lorg/zbus/net/CodecInitializer;

    return-void
.end method

.method private getCodecInitializer()Lorg/zbus/net/CodecInitializer;
    .locals 1

    .line 143
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpServer$MyChannelInitializer;->codecInitializer:Lorg/zbus/net/CodecInitializer;

    if-eqz v0, :cond_0

    return-object v0

    .line 144
    :cond_0
    iget-object v0, p0, Lorg/zbus/net/tcp/TcpServer$MyChannelInitializer;->this$0:Lorg/zbus/net/tcp/TcpServer;

    iget-object v0, v0, Lorg/zbus/net/tcp/TcpServer;->codecInitializer:Lorg/zbus/net/CodecInitializer;

    return-object v0
.end method


# virtual methods
.method protected bridge synthetic initChannel(Lio/netty/channel/Channel;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 130
    check-cast p1, Lio/netty/channel/socket/SocketChannel;

    invoke-virtual {p0, p1}, Lorg/zbus/net/tcp/TcpServer$MyChannelInitializer;->initChannel(Lio/netty/channel/socket/SocketChannel;)V

    return-void
.end method

.method protected initChannel(Lio/netty/channel/socket/SocketChannel;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 149
    invoke-interface {p1}, Lio/netty/channel/socket/SocketChannel;->pipeline()Lio/netty/channel/ChannelPipeline;

    move-result-object v0

    .line 150
    iget-object v1, p0, Lorg/zbus/net/tcp/TcpServer$MyChannelInitializer;->this$0:Lorg/zbus/net/tcp/TcpServer;

    iget-object v1, v1, Lorg/zbus/net/tcp/TcpServer;->ioDriver:Lorg/zbus/net/IoDriver;

    invoke-virtual {v1}, Lorg/zbus/net/IoDriver;->getIdleTimeInSeconds()I

    move-result v1

    const/4 v2, 0x1

    new-array v3, v2, [Lio/netty/channel/ChannelHandler;

    .line 151
    new-instance v4, Lio/netty/handler/timeout/IdleStateHandler;

    const/4 v5, 0x0

    invoke-direct {v4, v5, v5, v1}, Lio/netty/handler/timeout/IdleStateHandler;-><init>(III)V

    aput-object v4, v3, v5

    invoke-interface {v0, v3}, Lio/netty/channel/ChannelPipeline;->addLast([Lio/netty/channel/ChannelHandler;)Lio/netty/channel/ChannelPipeline;

    .line 152
    iget-object v1, p0, Lorg/zbus/net/tcp/TcpServer$MyChannelInitializer;->this$0:Lorg/zbus/net/tcp/TcpServer;

    iget-object v1, v1, Lorg/zbus/net/tcp/TcpServer;->ioDriver:Lorg/zbus/net/IoDriver;

    invoke-virtual {v1}, Lorg/zbus/net/IoDriver;->getSslContext()Lio/netty/handler/ssl/SslContext;

    move-result-object v1

    if-eqz v1, :cond_0

    new-array v3, v2, [Lio/netty/channel/ChannelHandler;

    .line 154
    invoke-interface {p1}, Lio/netty/channel/socket/SocketChannel;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object p1

    invoke-virtual {v1, p1}, Lio/netty/handler/ssl/SslContext;->newHandler(Lio/netty/buffer/ByteBufAllocator;)Lio/netty/handler/ssl/SslHandler;

    move-result-object p1

    aput-object p1, v3, v5

    invoke-interface {v0, v3}, Lio/netty/channel/ChannelPipeline;->addLast([Lio/netty/channel/ChannelHandler;)Lio/netty/channel/ChannelPipeline;

    .line 156
    :cond_0
    invoke-direct {p0}, Lorg/zbus/net/tcp/TcpServer$MyChannelInitializer;->getCodecInitializer()Lorg/zbus/net/CodecInitializer;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 158
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 159
    invoke-interface {p1, v1}, Lorg/zbus/net/CodecInitializer;->initPipeline(Ljava/util/List;)V

    .line 160
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/netty/channel/ChannelHandler;

    new-array v3, v2, [Lio/netty/channel/ChannelHandler;

    aput-object v1, v3, v5

    .line 161
    invoke-interface {v0, v3}, Lio/netty/channel/ChannelPipeline;->addLast([Lio/netty/channel/ChannelHandler;)Lio/netty/channel/ChannelPipeline;

    goto :goto_0

    :cond_1
    new-array p1, v2, [Lio/netty/channel/ChannelHandler;

    .line 164
    iget-object v1, p0, Lorg/zbus/net/tcp/TcpServer$MyChannelInitializer;->nettyToIoAdaptor:Lorg/zbus/net/tcp/NettyToIoAdaptor;

    aput-object v1, p1, v5

    invoke-interface {v0, p1}, Lio/netty/channel/ChannelPipeline;->addLast([Lio/netty/channel/ChannelHandler;)Lio/netty/channel/ChannelPipeline;

    return-void
.end method
