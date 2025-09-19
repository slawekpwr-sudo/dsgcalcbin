.class Lnet/TcpClient$3;
.super Lio/netty/channel/ChannelInitializer;
.source "TcpClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/TcpClient;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/netty/channel/ChannelInitializer<",
        "Lio/netty/channel/Channel;",
        ">;"
    }
.end annotation


# instance fields
.field nettyToIoAdaptor:Lnet/NettyToIoAdaptor;

.field final synthetic this$0:Lnet/TcpClient;


# direct methods
.method constructor <init>(Lnet/TcpClient;)V
    .locals 1

    .line 1
    iput-object p1, p0, Lnet/TcpClient$3;->this$0:Lnet/TcpClient;

    .line 111
    invoke-direct {p0}, Lio/netty/channel/ChannelInitializer;-><init>()V

    .line 112
    new-instance v0, Lnet/NettyToIoAdaptor;

    invoke-direct {v0, p1}, Lnet/NettyToIoAdaptor;-><init>(Lnet/IoAdaptor;)V

    iput-object v0, p0, Lnet/TcpClient$3;->nettyToIoAdaptor:Lnet/NettyToIoAdaptor;

    return-void
.end method


# virtual methods
.method protected initChannel(Lio/netty/channel/Channel;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 116
    iget-object v0, p0, Lnet/TcpClient$3;->this$0:Lnet/TcpClient;

    iget-object v0, v0, Lnet/TcpClient;->codecInitializer:Lnet/CodecInitializer;

    if-nez v0, :cond_0

    .line 117
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v1, "codecInitializer is null"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 120
    :cond_0
    invoke-interface {p1}, Lio/netty/channel/Channel;->pipeline()Lio/netty/channel/ChannelPipeline;

    move-result-object v0

    .line 121
    iget-object v1, p0, Lnet/TcpClient$3;->this$0:Lnet/TcpClient;

    iget-object v1, v1, Lnet/TcpClient;->sslCtx:Lio/netty/handler/ssl/SslContext;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    new-array v1, v3, [Lio/netty/channel/ChannelHandler;

    .line 122
    iget-object v4, p0, Lnet/TcpClient$3;->this$0:Lnet/TcpClient;

    iget-object v4, v4, Lnet/TcpClient;->sslCtx:Lio/netty/handler/ssl/SslContext;

    invoke-interface {p1}, Lio/netty/channel/Channel;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object p1

    invoke-virtual {v4, p1}, Lio/netty/handler/ssl/SslContext;->newHandler(Lio/netty/buffer/ByteBufAllocator;)Lio/netty/handler/ssl/SslHandler;

    move-result-object p1

    aput-object p1, v1, v2

    invoke-interface {v0, v1}, Lio/netty/channel/ChannelPipeline;->addLast([Lio/netty/channel/ChannelHandler;)Lio/netty/channel/ChannelPipeline;

    .line 125
    :cond_1
    iget-object p1, p0, Lnet/TcpClient$3;->this$0:Lnet/TcpClient;

    iget-object p1, p1, Lnet/TcpClient;->codecInitializer:Lnet/CodecInitializer;

    if-eqz p1, :cond_3

    .line 126
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 127
    iget-object v1, p0, Lnet/TcpClient$3;->this$0:Lnet/TcpClient;

    iget-object v1, v1, Lnet/TcpClient;->codecInitializer:Lnet/CodecInitializer;

    invoke-interface {v1, p1}, Lnet/CodecInitializer;->initPipeline(Ljava/util/List;)V

    .line 128
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 130
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    .line 131
    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/netty/channel/ChannelHandler;

    new-array v4, v3, [Lio/netty/channel/ChannelHandler;

    aput-object v1, v4, v2

    .line 132
    invoke-interface {v0, v4}, Lio/netty/channel/ChannelPipeline;->addLast([Lio/netty/channel/ChannelHandler;)Lio/netty/channel/ChannelPipeline;

    goto :goto_0

    .line 135
    :cond_3
    :goto_1
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "netty:add ChannelPipeline"

    invoke-virtual {p1, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    new-array p1, v3, [Lio/netty/channel/ChannelHandler;

    .line 136
    iget-object v1, p0, Lnet/TcpClient$3;->nettyToIoAdaptor:Lnet/NettyToIoAdaptor;

    aput-object v1, p1, v2

    invoke-interface {v0, p1}, Lio/netty/channel/ChannelPipeline;->addLast([Lio/netty/channel/ChannelHandler;)Lio/netty/channel/ChannelPipeline;

    return-void
.end method
