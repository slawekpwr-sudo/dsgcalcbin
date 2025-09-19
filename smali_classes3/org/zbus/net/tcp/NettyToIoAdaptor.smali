.class public Lorg/zbus/net/tcp/NettyToIoAdaptor;
.super Lio/netty/channel/ChannelInboundHandlerAdapter;
.source "NettyToIoAdaptor.java"


# annotations
.annotation runtime Lio/netty/channel/ChannelHandler$Sharable;
.end annotation


# static fields
.field private static final sessionKey:Lio/netty/util/AttributeKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/util/AttributeKey<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final ioAdaptor:Lorg/zbus/net/IoAdaptor;

.field private sessionMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zbus/net/Session;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "session"

    .line 18
    invoke-static {v0}, Lio/netty/util/AttributeKey;->valueOf(Ljava/lang/String;)Lio/netty/util/AttributeKey;

    move-result-object v0

    sput-object v0, Lorg/zbus/net/tcp/NettyToIoAdaptor;->sessionKey:Lio/netty/util/AttributeKey;

    return-void
.end method

.method public constructor <init>(Lorg/zbus/net/IoAdaptor;)V
    .locals 1

    .line 22
    invoke-direct {p0}, Lio/netty/channel/ChannelInboundHandlerAdapter;-><init>()V

    .line 19
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/net/tcp/NettyToIoAdaptor;->sessionMap:Ljava/util/Map;

    .line 23
    iput-object p1, p0, Lorg/zbus/net/tcp/NettyToIoAdaptor;->ioAdaptor:Lorg/zbus/net/IoAdaptor;

    return-void
.end method

.method private attachSession(Lio/netty/channel/ChannelHandlerContext;)Lorg/zbus/net/Session;
    .locals 2

    .line 64
    new-instance v0, Lorg/zbus/net/tcp/TcpSession;

    invoke-direct {v0, p1}, Lorg/zbus/net/tcp/TcpSession;-><init>(Lio/netty/channel/ChannelHandlerContext;)V

    .line 65
    sget-object v1, Lorg/zbus/net/tcp/NettyToIoAdaptor;->sessionKey:Lio/netty/util/AttributeKey;

    invoke-interface {p1, v1}, Lio/netty/channel/ChannelHandlerContext;->attr(Lio/netty/util/AttributeKey;)Lio/netty/util/Attribute;

    move-result-object p1

    .line 66
    invoke-interface {v0}, Lorg/zbus/net/Session;->id()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Lio/netty/util/Attribute;->set(Ljava/lang/Object;)V

    .line 67
    iget-object p1, p0, Lorg/zbus/net/tcp/NettyToIoAdaptor;->sessionMap:Ljava/util/Map;

    invoke-interface {v0}, Lorg/zbus/net/Session;->id()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private getSession(Lio/netty/channel/ChannelHandlerContext;)Lorg/zbus/net/Session;
    .locals 1

    .line 72
    sget-object v0, Lorg/zbus/net/tcp/NettyToIoAdaptor;->sessionKey:Lio/netty/util/AttributeKey;

    invoke-interface {p1, v0}, Lio/netty/channel/ChannelHandlerContext;->attr(Lio/netty/util/AttributeKey;)Lio/netty/util/Attribute;

    move-result-object p1

    .line 73
    invoke-interface {p1}, Lio/netty/util/Attribute;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 76
    iget-object v0, p0, Lorg/zbus/net/tcp/NettyToIoAdaptor;->sessionMap:Ljava/util/Map;

    invoke-interface {p1}, Lio/netty/util/Attribute;->get()Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zbus/net/Session;

    if-eqz p1, :cond_0

    return-object p1

    .line 78
    :cond_0
    new-instance p1, Ljava/lang/IllegalThreadStateException;

    const-string v0, "Session and ChannelHandlerContext mapping not found"

    invoke-direct {p1, v0}, Ljava/lang/IllegalThreadStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 74
    :cond_1
    new-instance p1, Ljava/lang/IllegalThreadStateException;

    const-string v0, "Missing sessionKey"

    invoke-direct {p1, v0}, Ljava/lang/IllegalThreadStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public channelActive(Lio/netty/channel/ChannelHandlerContext;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 45
    invoke-direct {p0, p1}, Lorg/zbus/net/tcp/NettyToIoAdaptor;->attachSession(Lio/netty/channel/ChannelHandlerContext;)Lorg/zbus/net/Session;

    move-result-object p1

    .line 46
    iget-object v0, p0, Lorg/zbus/net/tcp/NettyToIoAdaptor;->ioAdaptor:Lorg/zbus/net/IoAdaptor;

    invoke-interface {v0, p1}, Lorg/zbus/net/IoAdaptor;->onSessionCreated(Lorg/zbus/net/Session;)V

    return-void
.end method

.method public channelInactive(Lio/netty/channel/ChannelHandlerContext;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 51
    invoke-direct {p0, p1}, Lorg/zbus/net/tcp/NettyToIoAdaptor;->getSession(Lio/netty/channel/ChannelHandlerContext;)Lorg/zbus/net/Session;

    move-result-object p1

    .line 52
    iget-object v0, p0, Lorg/zbus/net/tcp/NettyToIoAdaptor;->ioAdaptor:Lorg/zbus/net/IoAdaptor;

    invoke-interface {v0, p1}, Lorg/zbus/net/IoAdaptor;->onSessionToDestroy(Lorg/zbus/net/Session;)V

    return-void
.end method

.method public channelRead(Lio/netty/channel/ChannelHandlerContext;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 33
    invoke-direct {p0, p1}, Lorg/zbus/net/tcp/NettyToIoAdaptor;->getSession(Lio/netty/channel/ChannelHandlerContext;)Lorg/zbus/net/Session;

    move-result-object p1

    .line 34
    iget-object v0, p0, Lorg/zbus/net/tcp/NettyToIoAdaptor;->ioAdaptor:Lorg/zbus/net/IoAdaptor;

    invoke-interface {v0, p2, p1}, Lorg/zbus/net/IoAdaptor;->onSessionMessage(Ljava/lang/Object;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public channelReadComplete(Lio/netty/channel/ChannelHandlerContext;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 28
    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->flush()Lio/netty/channel/ChannelHandlerContext;

    return-void
.end method

.method public exceptionCaught(Lio/netty/channel/ChannelHandlerContext;Ljava/lang/Throwable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 39
    invoke-direct {p0, p1}, Lorg/zbus/net/tcp/NettyToIoAdaptor;->getSession(Lio/netty/channel/ChannelHandlerContext;)Lorg/zbus/net/Session;

    move-result-object p1

    .line 40
    iget-object v0, p0, Lorg/zbus/net/tcp/NettyToIoAdaptor;->ioAdaptor:Lorg/zbus/net/IoAdaptor;

    invoke-interface {v0, p2, p1}, Lorg/zbus/net/IoAdaptor;->onSessionError(Ljava/lang/Throwable;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public userEventTriggered(Lio/netty/channel/ChannelHandlerContext;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 57
    instance-of p2, p2, Lio/netty/handler/timeout/IdleStateEvent;

    if-eqz p2, :cond_0

    .line 58
    invoke-direct {p0, p1}, Lorg/zbus/net/tcp/NettyToIoAdaptor;->getSession(Lio/netty/channel/ChannelHandlerContext;)Lorg/zbus/net/Session;

    move-result-object p1

    .line 59
    iget-object p2, p0, Lorg/zbus/net/tcp/NettyToIoAdaptor;->ioAdaptor:Lorg/zbus/net/IoAdaptor;

    invoke-interface {p2, p1}, Lorg/zbus/net/IoAdaptor;->onSessionIdle(Lorg/zbus/net/Session;)V

    :cond_0
    return-void
.end method
