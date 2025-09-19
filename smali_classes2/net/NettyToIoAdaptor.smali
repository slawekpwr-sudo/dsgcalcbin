.class public Lnet/NettyToIoAdaptor;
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
.field private final ioAdaptor:Lnet/IoAdaptor;

.field private sessionMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lnet/Session;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "session"

    .line 19
    invoke-static {v0}, Lio/netty/util/AttributeKey;->valueOf(Ljava/lang/String;)Lio/netty/util/AttributeKey;

    move-result-object v0

    sput-object v0, Lnet/NettyToIoAdaptor;->sessionKey:Lio/netty/util/AttributeKey;

    return-void
.end method

.method public constructor <init>(Lnet/IoAdaptor;)V
    .locals 1

    .line 23
    invoke-direct {p0}, Lio/netty/channel/ChannelInboundHandlerAdapter;-><init>()V

    .line 20
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lnet/NettyToIoAdaptor;->sessionMap:Ljava/util/Map;

    .line 24
    iput-object p1, p0, Lnet/NettyToIoAdaptor;->ioAdaptor:Lnet/IoAdaptor;

    return-void
.end method

.method private attachSession(Lio/netty/channel/ChannelHandlerContext;)Lnet/Session;
    .locals 2

    .line 60
    new-instance v0, Lnet/TcpSession;

    invoke-direct {v0, p1}, Lnet/TcpSession;-><init>(Lio/netty/channel/ChannelHandlerContext;)V

    .line 61
    sget-object v1, Lnet/NettyToIoAdaptor;->sessionKey:Lio/netty/util/AttributeKey;

    invoke-interface {p1, v1}, Lio/netty/channel/ChannelHandlerContext;->attr(Lio/netty/util/AttributeKey;)Lio/netty/util/Attribute;

    move-result-object p1

    .line 62
    invoke-virtual {v0}, Lnet/TcpSession;->id()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Lio/netty/util/Attribute;->set(Ljava/lang/Object;)V

    .line 63
    iget-object p1, p0, Lnet/NettyToIoAdaptor;->sessionMap:Ljava/util/Map;

    invoke-virtual {v0}, Lnet/TcpSession;->id()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private getSession(Lio/netty/channel/ChannelHandlerContext;)Lnet/Session;
    .locals 1

    .line 68
    sget-object v0, Lnet/NettyToIoAdaptor;->sessionKey:Lio/netty/util/AttributeKey;

    invoke-interface {p1, v0}, Lio/netty/channel/ChannelHandlerContext;->attr(Lio/netty/util/AttributeKey;)Lio/netty/util/Attribute;

    move-result-object p1

    .line 69
    invoke-interface {p1}, Lio/netty/util/Attribute;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 72
    iget-object v0, p0, Lnet/NettyToIoAdaptor;->sessionMap:Ljava/util/Map;

    invoke-interface {p1}, Lio/netty/util/Attribute;->get()Ljava/lang/Object;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnet/Session;

    if-eqz p1, :cond_0

    return-object p1

    .line 74
    :cond_0
    new-instance p1, Ljava/lang/IllegalThreadStateException;

    const-string v0, "Session and ChannelHandlerContext mapping not found"

    invoke-direct {p1, v0}, Ljava/lang/IllegalThreadStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 70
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

    .line 42
    invoke-direct {p0, p1}, Lnet/NettyToIoAdaptor;->attachSession(Lio/netty/channel/ChannelHandlerContext;)Lnet/Session;

    move-result-object p1

    .line 43
    iget-object v0, p0, Lnet/NettyToIoAdaptor;->ioAdaptor:Lnet/IoAdaptor;

    invoke-interface {v0, p1}, Lnet/IoAdaptor;->onSessionCreated(Lnet/Session;)V

    return-void
.end method

.method public channelInactive(Lio/netty/channel/ChannelHandlerContext;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 47
    invoke-direct {p0, p1}, Lnet/NettyToIoAdaptor;->getSession(Lio/netty/channel/ChannelHandlerContext;)Lnet/Session;

    move-result-object p1

    .line 48
    iget-object v0, p0, Lnet/NettyToIoAdaptor;->ioAdaptor:Lnet/IoAdaptor;

    invoke-interface {v0, p1}, Lnet/IoAdaptor;->onSessionToDestroy(Lnet/Session;)V

    return-void
.end method

.method public channelRead(Lio/netty/channel/ChannelHandlerContext;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 32
    invoke-direct {p0, p1}, Lnet/NettyToIoAdaptor;->getSession(Lio/netty/channel/ChannelHandlerContext;)Lnet/Session;

    move-result-object p1

    .line 33
    iget-object v0, p0, Lnet/NettyToIoAdaptor;->ioAdaptor:Lnet/IoAdaptor;

    invoke-interface {v0, p2, p1}, Lnet/IoAdaptor;->onSessionMessage(Ljava/lang/Object;Lnet/Session;)V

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

    .line 37
    invoke-direct {p0, p1}, Lnet/NettyToIoAdaptor;->getSession(Lio/netty/channel/ChannelHandlerContext;)Lnet/Session;

    move-result-object p1

    .line 38
    iget-object v0, p0, Lnet/NettyToIoAdaptor;->ioAdaptor:Lnet/IoAdaptor;

    invoke-interface {v0, p2, p1}, Lnet/IoAdaptor;->onSessionError(Ljava/lang/Throwable;Lnet/Session;)V

    return-void
.end method

.method public userEventTriggered(Lio/netty/channel/ChannelHandlerContext;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 52
    instance-of p2, p2, Lio/netty/handler/timeout/IdleStateEvent;

    if-eqz p2, :cond_0

    .line 53
    invoke-direct {p0, p1}, Lnet/NettyToIoAdaptor;->getSession(Lio/netty/channel/ChannelHandlerContext;)Lnet/Session;

    move-result-object p1

    .line 54
    iget-object p2, p0, Lnet/NettyToIoAdaptor;->ioAdaptor:Lnet/IoAdaptor;

    invoke-interface {p2, p1}, Lnet/IoAdaptor;->onSessionIdle(Lnet/Session;)V

    :cond_0
    return-void
.end method
