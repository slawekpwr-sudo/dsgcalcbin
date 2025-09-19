.class public Lio/netty/handler/codec/http/websocketx/WebSocketFrameAggregator;
.super Lio/netty/handler/codec/MessageToMessageDecoder;
.source "WebSocketFrameAggregator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/netty/handler/codec/MessageToMessageDecoder<",
        "Lio/netty/handler/codec/http/websocketx/WebSocketFrame;",
        ">;"
    }
.end annotation


# instance fields
.field private currentFrame:Lio/netty/handler/codec/http/websocketx/WebSocketFrame;

.field private final maxFrameSize:I

.field private tooLongFrameFound:Z


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 43
    invoke-direct {p0}, Lio/netty/handler/codec/MessageToMessageDecoder;-><init>()V

    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    .line 47
    iput p1, p0, Lio/netty/handler/codec/http/websocketx/WebSocketFrameAggregator;->maxFrameSize:I

    return-void

    .line 45
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "maxFrameSize must be > 0"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public channelInactive(Lio/netty/channel/ChannelHandlerContext;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 107
    invoke-super {p0, p1}, Lio/netty/handler/codec/MessageToMessageDecoder;->channelInactive(Lio/netty/channel/ChannelHandlerContext;)V

    .line 109
    iget-object p1, p0, Lio/netty/handler/codec/http/websocketx/WebSocketFrameAggregator;->currentFrame:Lio/netty/handler/codec/http/websocketx/WebSocketFrame;

    if-eqz p1, :cond_0

    .line 110
    invoke-virtual {p1}, Lio/netty/handler/codec/http/websocketx/WebSocketFrame;->release()Z

    const/4 p1, 0x0

    .line 111
    iput-object p1, p0, Lio/netty/handler/codec/http/websocketx/WebSocketFrameAggregator;->currentFrame:Lio/netty/handler/codec/http/websocketx/WebSocketFrame;

    :cond_0
    return-void
.end method

.method protected decode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/http/websocketx/WebSocketFrame;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/netty/channel/ChannelHandlerContext;",
            "Lio/netty/handler/codec/http/websocketx/WebSocketFrame;",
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

    .line 52
    iget-object v0, p0, Lio/netty/handler/codec/http/websocketx/WebSocketFrameAggregator;->currentFrame:Lio/netty/handler/codec/http/websocketx/WebSocketFrame;

    const/4 v1, 0x1

    if-nez v0, :cond_3

    const/4 v0, 0x0

    .line 53
    iput-boolean v0, p0, Lio/netty/handler/codec/http/websocketx/WebSocketFrameAggregator;->tooLongFrameFound:Z

    .line 54
    invoke-virtual {p2}, Lio/netty/handler/codec/http/websocketx/WebSocketFrame;->isFinalFragment()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 55
    invoke-virtual {p2}, Lio/netty/handler/codec/http/websocketx/WebSocketFrame;->retain()Lio/netty/handler/codec/http/websocketx/WebSocketFrame;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 58
    :cond_0
    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object p1

    invoke-interface {p1}, Lio/netty/buffer/ByteBufAllocator;->compositeBuffer()Lio/netty/buffer/CompositeByteBuf;

    move-result-object p1

    invoke-virtual {p2}, Lio/netty/handler/codec/http/websocketx/WebSocketFrame;->content()Lio/netty/buffer/ByteBuf;

    move-result-object p3

    invoke-virtual {p3}, Lio/netty/buffer/ByteBuf;->retain()Lio/netty/buffer/ByteBuf;

    move-result-object p3

    invoke-virtual {p1, p3}, Lio/netty/buffer/CompositeByteBuf;->addComponent(Lio/netty/buffer/ByteBuf;)Lio/netty/buffer/CompositeByteBuf;

    move-result-object p1

    .line 59
    invoke-virtual {p1}, Lio/netty/buffer/ByteBuf;->writerIndex()I

    move-result p3

    invoke-virtual {p2}, Lio/netty/handler/codec/http/websocketx/WebSocketFrame;->content()Lio/netty/buffer/ByteBuf;

    move-result-object v0

    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result v0

    add-int/2addr p3, v0

    invoke-virtual {p1, p3}, Lio/netty/buffer/ByteBuf;->writerIndex(I)Lio/netty/buffer/ByteBuf;

    .line 61
    instance-of p3, p2, Lio/netty/handler/codec/http/websocketx/TextWebSocketFrame;

    if-eqz p3, :cond_1

    .line 62
    new-instance p3, Lio/netty/handler/codec/http/websocketx/TextWebSocketFrame;

    invoke-virtual {p2}, Lio/netty/handler/codec/http/websocketx/WebSocketFrame;->rsv()I

    move-result p2

    invoke-direct {p3, v1, p2, p1}, Lio/netty/handler/codec/http/websocketx/TextWebSocketFrame;-><init>(ZILio/netty/buffer/ByteBuf;)V

    iput-object p3, p0, Lio/netty/handler/codec/http/websocketx/WebSocketFrameAggregator;->currentFrame:Lio/netty/handler/codec/http/websocketx/WebSocketFrame;

    goto :goto_0

    .line 63
    :cond_1
    instance-of p3, p2, Lio/netty/handler/codec/http/websocketx/BinaryWebSocketFrame;

    if-eqz p3, :cond_2

    .line 64
    new-instance p3, Lio/netty/handler/codec/http/websocketx/BinaryWebSocketFrame;

    invoke-virtual {p2}, Lio/netty/handler/codec/http/websocketx/WebSocketFrame;->rsv()I

    move-result p2

    invoke-direct {p3, v1, p2, p1}, Lio/netty/handler/codec/http/websocketx/BinaryWebSocketFrame;-><init>(ZILio/netty/buffer/ByteBuf;)V

    iput-object p3, p0, Lio/netty/handler/codec/http/websocketx/WebSocketFrameAggregator;->currentFrame:Lio/netty/handler/codec/http/websocketx/WebSocketFrame;

    :goto_0
    return-void

    .line 66
    :cond_2
    invoke-virtual {p1}, Lio/netty/buffer/ByteBuf;->release()Z

    .line 67
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "WebSocket frame was not of type TextWebSocketFrame or BinaryWebSocketFrame"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 72
    :cond_3
    instance-of p1, p2, Lio/netty/handler/codec/http/websocketx/ContinuationWebSocketFrame;

    if-eqz p1, :cond_8

    .line 73
    iget-boolean p1, p0, Lio/netty/handler/codec/http/websocketx/WebSocketFrameAggregator;->tooLongFrameFound:Z

    const/4 v2, 0x0

    if-eqz p1, :cond_5

    .line 74
    invoke-virtual {p2}, Lio/netty/handler/codec/http/websocketx/WebSocketFrame;->isFinalFragment()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 75
    iput-object v2, p0, Lio/netty/handler/codec/http/websocketx/WebSocketFrameAggregator;->currentFrame:Lio/netty/handler/codec/http/websocketx/WebSocketFrame;

    :cond_4
    return-void

    .line 79
    :cond_5
    invoke-virtual {v0}, Lio/netty/handler/codec/http/websocketx/WebSocketFrame;->content()Lio/netty/buffer/ByteBuf;

    move-result-object p1

    check-cast p1, Lio/netty/buffer/CompositeByteBuf;

    .line 80
    invoke-virtual {p1}, Lio/netty/buffer/CompositeByteBuf;->readableBytes()I

    move-result v0

    iget v3, p0, Lio/netty/handler/codec/http/websocketx/WebSocketFrameAggregator;->maxFrameSize:I

    invoke-virtual {p2}, Lio/netty/handler/codec/http/websocketx/WebSocketFrame;->content()Lio/netty/buffer/ByteBuf;

    move-result-object v4

    invoke-virtual {v4}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result v4

    sub-int/2addr v3, v4

    if-gt v0, v3, :cond_7

    .line 88
    invoke-virtual {p2}, Lio/netty/handler/codec/http/websocketx/WebSocketFrame;->content()Lio/netty/buffer/ByteBuf;

    move-result-object v0

    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->retain()Lio/netty/buffer/ByteBuf;

    move-result-object v0

    invoke-virtual {p1, v0}, Lio/netty/buffer/CompositeByteBuf;->addComponent(Lio/netty/buffer/ByteBuf;)Lio/netty/buffer/CompositeByteBuf;

    .line 89
    invoke-virtual {p1}, Lio/netty/buffer/CompositeByteBuf;->writerIndex()I

    move-result v0

    invoke-virtual {p2}, Lio/netty/handler/codec/http/websocketx/WebSocketFrame;->content()Lio/netty/buffer/ByteBuf;

    move-result-object v1

    invoke-virtual {v1}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p1, v0}, Lio/netty/buffer/CompositeByteBuf;->writerIndex(I)Lio/netty/buffer/CompositeByteBuf;

    .line 91
    invoke-virtual {p2}, Lio/netty/handler/codec/http/websocketx/WebSocketFrame;->isFinalFragment()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 92
    iget-object p1, p0, Lio/netty/handler/codec/http/websocketx/WebSocketFrameAggregator;->currentFrame:Lio/netty/handler/codec/http/websocketx/WebSocketFrame;

    .line 93
    iput-object v2, p0, Lio/netty/handler/codec/http/websocketx/WebSocketFrameAggregator;->currentFrame:Lio/netty/handler/codec/http/websocketx/WebSocketFrame;

    .line 94
    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    return-void

    .line 82
    :cond_7
    iget-object p2, p0, Lio/netty/handler/codec/http/websocketx/WebSocketFrameAggregator;->currentFrame:Lio/netty/handler/codec/http/websocketx/WebSocketFrame;

    invoke-virtual {p2}, Lio/netty/handler/codec/http/websocketx/WebSocketFrame;->release()Z

    .line 83
    iput-boolean v1, p0, Lio/netty/handler/codec/http/websocketx/WebSocketFrameAggregator;->tooLongFrameFound:Z

    .line 84
    new-instance p2, Lio/netty/handler/codec/TooLongFrameException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "WebSocketFrame length exceeded "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " bytes."

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lio/netty/handler/codec/TooLongFrameException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 102
    :cond_8
    invoke-virtual {p2}, Lio/netty/handler/codec/http/websocketx/WebSocketFrame;->retain()Lio/netty/handler/codec/http/websocketx/WebSocketFrame;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected bridge synthetic decode(Lio/netty/channel/ChannelHandlerContext;Ljava/lang/Object;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 32
    check-cast p2, Lio/netty/handler/codec/http/websocketx/WebSocketFrame;

    invoke-virtual {p0, p1, p2, p3}, Lio/netty/handler/codec/http/websocketx/WebSocketFrameAggregator;->decode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/http/websocketx/WebSocketFrame;Ljava/util/List;)V

    return-void
.end method

.method public handlerRemoved(Lio/netty/channel/ChannelHandlerContext;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 117
    invoke-super {p0, p1}, Lio/netty/handler/codec/MessageToMessageDecoder;->handlerRemoved(Lio/netty/channel/ChannelHandlerContext;)V

    .line 120
    iget-object p1, p0, Lio/netty/handler/codec/http/websocketx/WebSocketFrameAggregator;->currentFrame:Lio/netty/handler/codec/http/websocketx/WebSocketFrame;

    if-eqz p1, :cond_0

    .line 121
    invoke-virtual {p1}, Lio/netty/handler/codec/http/websocketx/WebSocketFrame;->release()Z

    const/4 p1, 0x0

    .line 122
    iput-object p1, p0, Lio/netty/handler/codec/http/websocketx/WebSocketFrameAggregator;->currentFrame:Lio/netty/handler/codec/http/websocketx/WebSocketFrame;

    :cond_0
    return-void
.end method
