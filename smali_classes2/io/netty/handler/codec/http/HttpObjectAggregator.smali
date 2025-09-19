.class public Lio/netty/handler/codec/http/HttpObjectAggregator;
.super Lio/netty/handler/codec/MessageToMessageDecoder;
.source "HttpObjectAggregator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpResponse;,
        Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpRequest;,
        Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpMessage;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/netty/handler/codec/MessageToMessageDecoder<",
        "Lio/netty/handler/codec/http/HttpObject;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final CONTINUE:Lio/netty/handler/codec/http/FullHttpResponse;

.field public static final DEFAULT_MAX_COMPOSITEBUFFER_COMPONENTS:I = 0x400

.field private static final EXPECTATION_FAILED:Lio/netty/handler/codec/http/FullHttpResponse;


# instance fields
.field private final closeOnExpectationFailed:Z

.field private ctx:Lio/netty/channel/ChannelHandlerContext;

.field private currentMessage:Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpMessage;

.field private final maxContentLength:I

.field private maxCumulationBufferComponents:I

.field private tooLongFrameFound:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 59
    new-instance v0, Lio/netty/handler/codec/http/DefaultFullHttpResponse;

    sget-object v1, Lio/netty/handler/codec/http/HttpVersion;->HTTP_1_1:Lio/netty/handler/codec/http/HttpVersion;

    sget-object v2, Lio/netty/handler/codec/http/HttpResponseStatus;->CONTINUE:Lio/netty/handler/codec/http/HttpResponseStatus;

    sget-object v3, Lio/netty/buffer/Unpooled;->EMPTY_BUFFER:Lio/netty/buffer/ByteBuf;

    invoke-direct {v0, v1, v2, v3}, Lio/netty/handler/codec/http/DefaultFullHttpResponse;-><init>(Lio/netty/handler/codec/http/HttpVersion;Lio/netty/handler/codec/http/HttpResponseStatus;Lio/netty/buffer/ByteBuf;)V

    sput-object v0, Lio/netty/handler/codec/http/HttpObjectAggregator;->CONTINUE:Lio/netty/handler/codec/http/FullHttpResponse;

    .line 61
    new-instance v0, Lio/netty/handler/codec/http/DefaultFullHttpResponse;

    sget-object v1, Lio/netty/handler/codec/http/HttpVersion;->HTTP_1_1:Lio/netty/handler/codec/http/HttpVersion;

    sget-object v2, Lio/netty/handler/codec/http/HttpResponseStatus;->EXPECTATION_FAILED:Lio/netty/handler/codec/http/HttpResponseStatus;

    sget-object v3, Lio/netty/buffer/Unpooled;->EMPTY_BUFFER:Lio/netty/buffer/ByteBuf;

    invoke-direct {v0, v1, v2, v3}, Lio/netty/handler/codec/http/DefaultFullHttpResponse;-><init>(Lio/netty/handler/codec/http/HttpVersion;Lio/netty/handler/codec/http/HttpResponseStatus;Lio/netty/buffer/ByteBuf;)V

    sput-object v0, Lio/netty/handler/codec/http/HttpObjectAggregator;->EXPECTATION_FAILED:Lio/netty/handler/codec/http/FullHttpResponse;

    .line 65
    sget-object v0, Lio/netty/handler/codec/http/HttpObjectAggregator;->EXPECTATION_FAILED:Lio/netty/handler/codec/http/FullHttpResponse;

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Lio/netty/handler/codec/http/HttpHeaders;->setContentLength(Lio/netty/handler/codec/http/HttpMessage;J)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    const/4 v0, 0x0

    .line 85
    invoke-direct {p0, p1, v0}, Lio/netty/handler/codec/http/HttpObjectAggregator;-><init>(IZ)V

    return-void
.end method

.method public constructor <init>(IZ)V
    .locals 2

    .line 98
    invoke-direct {p0}, Lio/netty/handler/codec/MessageToMessageDecoder;-><init>()V

    const/16 v0, 0x400

    .line 73
    iput v0, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->maxCumulationBufferComponents:I

    if-lez p1, :cond_0

    .line 102
    iput p1, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->maxContentLength:I

    .line 103
    iput-boolean p2, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->closeOnExpectationFailed:Z

    return-void

    .line 100
    :cond_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "maxContentLength must be a positive integer: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private static toFullMessage(Lio/netty/handler/codec/http/HttpMessage;)Lio/netty/handler/codec/http/FullHttpMessage;
    .locals 3

    .line 297
    instance-of v0, p0, Lio/netty/handler/codec/http/FullHttpMessage;

    if-eqz v0, :cond_0

    .line 298
    check-cast p0, Lio/netty/handler/codec/http/FullHttpMessage;

    invoke-interface {p0}, Lio/netty/handler/codec/http/FullHttpMessage;->retain()Lio/netty/handler/codec/http/FullHttpMessage;

    move-result-object p0

    return-object p0

    .line 302
    :cond_0
    instance-of v0, p0, Lio/netty/handler/codec/http/HttpRequest;

    if-eqz v0, :cond_1

    .line 303
    new-instance v0, Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpRequest;

    check-cast p0, Lio/netty/handler/codec/http/HttpRequest;

    sget-object v1, Lio/netty/buffer/Unpooled;->EMPTY_BUFFER:Lio/netty/buffer/ByteBuf;

    new-instance v2, Lio/netty/handler/codec/http/DefaultHttpHeaders;

    invoke-direct {v2}, Lio/netty/handler/codec/http/DefaultHttpHeaders;-><init>()V

    invoke-direct {v0, p0, v1, v2}, Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpRequest;-><init>(Lio/netty/handler/codec/http/HttpRequest;Lio/netty/buffer/ByteBuf;Lio/netty/handler/codec/http/HttpHeaders;)V

    goto :goto_0

    .line 305
    :cond_1
    instance-of v0, p0, Lio/netty/handler/codec/http/HttpResponse;

    if-eqz v0, :cond_2

    .line 306
    new-instance v0, Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpResponse;

    check-cast p0, Lio/netty/handler/codec/http/HttpResponse;

    sget-object v1, Lio/netty/buffer/Unpooled;->EMPTY_BUFFER:Lio/netty/buffer/ByteBuf;

    new-instance v2, Lio/netty/handler/codec/http/DefaultHttpHeaders;

    invoke-direct {v2}, Lio/netty/handler/codec/http/DefaultHttpHeaders;-><init>()V

    invoke-direct {v0, p0, v1, v2}, Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpResponse;-><init>(Lio/netty/handler/codec/http/HttpResponse;Lio/netty/buffer/ByteBuf;Lio/netty/handler/codec/http/HttpHeaders;)V

    :goto_0
    return-object v0

    .line 309
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method


# virtual methods
.method public channelInactive(Lio/netty/channel/ChannelHandlerContext;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 271
    invoke-super {p0, p1}, Lio/netty/handler/codec/MessageToMessageDecoder;->channelInactive(Lio/netty/channel/ChannelHandlerContext;)V

    .line 274
    iget-object p1, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->currentMessage:Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpMessage;

    if-eqz p1, :cond_0

    .line 275
    invoke-virtual {p1}, Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpMessage;->release()Z

    const/4 p1, 0x0

    .line 276
    iput-object p1, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->currentMessage:Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpMessage;

    :cond_0
    return-void
.end method

.method protected decode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/http/HttpObject;Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/netty/channel/ChannelHandlerContext;",
            "Lio/netty/handler/codec/http/HttpObject;",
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

    .line 139
    iget-object v0, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->currentMessage:Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpMessage;

    .line 141
    instance-of v1, p2, Lio/netty/handler/codec/http/HttpMessage;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_6

    const/4 v0, 0x0

    .line 142
    iput-boolean v0, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->tooLongFrameFound:Z

    .line 145
    move-object v0, p2

    check-cast v0, Lio/netty/handler/codec/http/HttpMessage;

    .line 148
    invoke-static {v0}, Lio/netty/handler/codec/http/HttpHeaders;->is100ContinueExpected(Lio/netty/handler/codec/http/HttpMessage;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-wide/16 v4, 0x0

    .line 149
    invoke-static {v0, v4, v5}, Lio/netty/handler/codec/http/HttpHeaders;->getContentLength(Lio/netty/handler/codec/http/HttpMessage;J)J

    move-result-wide v4

    iget v1, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->maxContentLength:I

    int-to-long v6, v1

    cmp-long v1, v4, v6

    if-lez v1, :cond_1

    .line 150
    iput-boolean v2, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->tooLongFrameFound:Z

    .line 151
    sget-object p2, Lio/netty/handler/codec/http/HttpObjectAggregator;->EXPECTATION_FAILED:Lio/netty/handler/codec/http/FullHttpResponse;

    invoke-interface {p2}, Lio/netty/handler/codec/http/FullHttpResponse;->duplicate()Lio/netty/handler/codec/http/HttpContent;

    move-result-object p2

    invoke-interface {p2}, Lio/netty/handler/codec/http/HttpContent;->retain()Lio/netty/handler/codec/http/HttpContent;

    move-result-object p2

    invoke-interface {p1, p2}, Lio/netty/channel/ChannelHandlerContext;->writeAndFlush(Ljava/lang/Object;)Lio/netty/channel/ChannelFuture;

    move-result-object p2

    .line 152
    new-instance p3, Lio/netty/handler/codec/http/HttpObjectAggregator$1;

    invoke-direct {p3, p0, p1}, Lio/netty/handler/codec/http/HttpObjectAggregator$1;-><init>(Lio/netty/handler/codec/http/HttpObjectAggregator;Lio/netty/channel/ChannelHandlerContext;)V

    invoke-interface {p2, p3}, Lio/netty/channel/ChannelFuture;->addListener(Lio/netty/util/concurrent/GenericFutureListener;)Lio/netty/channel/ChannelFuture;

    .line 160
    iget-boolean p3, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->closeOnExpectationFailed:Z

    if-eqz p3, :cond_0

    .line 161
    sget-object p3, Lio/netty/channel/ChannelFutureListener;->CLOSE:Lio/netty/channel/ChannelFutureListener;

    invoke-interface {p2, p3}, Lio/netty/channel/ChannelFuture;->addListener(Lio/netty/util/concurrent/GenericFutureListener;)Lio/netty/channel/ChannelFuture;

    .line 163
    :cond_0
    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->pipeline()Lio/netty/channel/ChannelPipeline;

    move-result-object p1

    sget-object p2, Lio/netty/handler/codec/http/HttpExpectationFailedEvent;->INSTANCE:Lio/netty/handler/codec/http/HttpExpectationFailedEvent;

    invoke-interface {p1, p2}, Lio/netty/channel/ChannelPipeline;->fireUserEventTriggered(Ljava/lang/Object;)Lio/netty/channel/ChannelPipeline;

    return-void

    .line 166
    :cond_1
    sget-object v1, Lio/netty/handler/codec/http/HttpObjectAggregator;->CONTINUE:Lio/netty/handler/codec/http/FullHttpResponse;

    invoke-interface {v1}, Lio/netty/handler/codec/http/FullHttpResponse;->duplicate()Lio/netty/handler/codec/http/HttpContent;

    move-result-object v1

    invoke-interface {v1}, Lio/netty/handler/codec/http/HttpContent;->retain()Lio/netty/handler/codec/http/HttpContent;

    move-result-object v1

    invoke-interface {p1, v1}, Lio/netty/channel/ChannelHandlerContext;->writeAndFlush(Ljava/lang/Object;)Lio/netty/channel/ChannelFuture;

    move-result-object v1

    new-instance v2, Lio/netty/handler/codec/http/HttpObjectAggregator$2;

    invoke-direct {v2, p0, p1}, Lio/netty/handler/codec/http/HttpObjectAggregator$2;-><init>(Lio/netty/handler/codec/http/HttpObjectAggregator;Lio/netty/channel/ChannelHandlerContext;)V

    invoke-interface {v1, v2}, Lio/netty/channel/ChannelFuture;->addListener(Lio/netty/util/concurrent/GenericFutureListener;)Lio/netty/channel/ChannelFuture;

    .line 176
    :cond_2
    invoke-interface {v0}, Lio/netty/handler/codec/http/HttpMessage;->getDecoderResult()Lio/netty/handler/codec/DecoderResult;

    move-result-object v1

    invoke-virtual {v1}, Lio/netty/handler/codec/DecoderResult;->isSuccess()Z

    move-result v1

    if-nez v1, :cond_3

    .line 177
    invoke-static {v0}, Lio/netty/handler/codec/http/HttpHeaders;->removeTransferEncodingChunked(Lio/netty/handler/codec/http/HttpMessage;)V

    .line 178
    invoke-static {v0}, Lio/netty/handler/codec/http/HttpObjectAggregator;->toFullMessage(Lio/netty/handler/codec/http/HttpMessage;)Lio/netty/handler/codec/http/FullHttpMessage;

    move-result-object p1

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 179
    iput-object v3, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->currentMessage:Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpMessage;

    return-void

    .line 182
    :cond_3
    instance-of p3, p2, Lio/netty/handler/codec/http/HttpRequest;

    if-eqz p3, :cond_4

    .line 183
    check-cast p2, Lio/netty/handler/codec/http/HttpRequest;

    .line 184
    new-instance p3, Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpRequest;

    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object p1

    iget v0, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->maxCumulationBufferComponents:I

    invoke-interface {p1, v0}, Lio/netty/buffer/ByteBufAllocator;->compositeBuffer(I)Lio/netty/buffer/CompositeByteBuf;

    move-result-object p1

    invoke-direct {p3, p2, p1, v3}, Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpRequest;-><init>(Lio/netty/handler/codec/http/HttpRequest;Lio/netty/buffer/ByteBuf;Lio/netty/handler/codec/http/HttpHeaders;)V

    iput-object p3, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->currentMessage:Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpMessage;

    goto :goto_0

    .line 186
    :cond_4
    instance-of p1, p2, Lio/netty/handler/codec/http/HttpResponse;

    if-eqz p1, :cond_5

    .line 187
    check-cast p2, Lio/netty/handler/codec/http/HttpResponse;

    .line 188
    new-instance p3, Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpResponse;

    iget p1, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->maxCumulationBufferComponents:I

    invoke-static {p1}, Lio/netty/buffer/Unpooled;->compositeBuffer(I)Lio/netty/buffer/CompositeByteBuf;

    move-result-object p1

    invoke-direct {p3, p2, p1, v3}, Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpResponse;-><init>(Lio/netty/handler/codec/http/HttpResponse;Lio/netty/buffer/ByteBuf;Lio/netty/handler/codec/http/HttpHeaders;)V

    iput-object p3, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->currentMessage:Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpMessage;

    .line 196
    :goto_0
    invoke-static {p3}, Lio/netty/handler/codec/http/HttpHeaders;->removeTransferEncodingChunked(Lio/netty/handler/codec/http/HttpMessage;)V

    goto/16 :goto_3

    .line 192
    :cond_5
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1

    .line 197
    :cond_6
    instance-of p1, p2, Lio/netty/handler/codec/http/HttpContent;

    if-eqz p1, :cond_f

    .line 198
    iget-boolean p1, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->tooLongFrameFound:Z

    if-eqz p1, :cond_8

    .line 199
    instance-of p1, p2, Lio/netty/handler/codec/http/LastHttpContent;

    if-eqz p1, :cond_7

    .line 200
    iput-object v3, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->currentMessage:Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpMessage;

    :cond_7
    return-void

    .line 208
    :cond_8
    check-cast p2, Lio/netty/handler/codec/http/HttpContent;

    .line 209
    invoke-virtual {v0}, Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpMessage;->content()Lio/netty/buffer/ByteBuf;

    move-result-object p1

    check-cast p1, Lio/netty/buffer/CompositeByteBuf;

    .line 211
    invoke-virtual {p1}, Lio/netty/buffer/CompositeByteBuf;->readableBytes()I

    move-result v1

    iget v4, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->maxContentLength:I

    invoke-interface {p2}, Lio/netty/handler/codec/http/HttpContent;->content()Lio/netty/buffer/ByteBuf;

    move-result-object v5

    invoke-virtual {v5}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result v5

    sub-int/2addr v4, v5

    if-gt v1, v4, :cond_e

    .line 224
    invoke-interface {p2}, Lio/netty/handler/codec/http/HttpContent;->content()Lio/netty/buffer/ByteBuf;

    move-result-object v1

    invoke-virtual {v1}, Lio/netty/buffer/ByteBuf;->isReadable()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 225
    invoke-interface {p2}, Lio/netty/handler/codec/http/HttpContent;->retain()Lio/netty/handler/codec/http/HttpContent;

    .line 226
    invoke-interface {p2}, Lio/netty/handler/codec/http/HttpContent;->content()Lio/netty/buffer/ByteBuf;

    move-result-object v1

    invoke-virtual {p1, v1}, Lio/netty/buffer/CompositeByteBuf;->addComponent(Lio/netty/buffer/ByteBuf;)Lio/netty/buffer/CompositeByteBuf;

    .line 227
    invoke-virtual {p1}, Lio/netty/buffer/CompositeByteBuf;->writerIndex()I

    move-result v1

    invoke-interface {p2}, Lio/netty/handler/codec/http/HttpContent;->content()Lio/netty/buffer/ByteBuf;

    move-result-object v4

    invoke-virtual {v4}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result v4

    add-int/2addr v1, v4

    invoke-virtual {p1, v1}, Lio/netty/buffer/CompositeByteBuf;->writerIndex(I)Lio/netty/buffer/CompositeByteBuf;

    .line 231
    :cond_9
    invoke-interface {p2}, Lio/netty/handler/codec/http/HttpContent;->getDecoderResult()Lio/netty/handler/codec/DecoderResult;

    move-result-object v1

    invoke-virtual {v1}, Lio/netty/handler/codec/DecoderResult;->isSuccess()Z

    move-result v1

    if-nez v1, :cond_a

    .line 232
    invoke-interface {p2}, Lio/netty/handler/codec/http/HttpContent;->getDecoderResult()Lio/netty/handler/codec/DecoderResult;

    move-result-object v1

    invoke-virtual {v1}, Lio/netty/handler/codec/DecoderResult;->cause()Ljava/lang/Throwable;

    move-result-object v1

    invoke-static {v1}, Lio/netty/handler/codec/DecoderResult;->failure(Ljava/lang/Throwable;)Lio/netty/handler/codec/DecoderResult;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpMessage;->setDecoderResult(Lio/netty/handler/codec/DecoderResult;)V

    goto :goto_1

    .line 236
    :cond_a
    instance-of v2, p2, Lio/netty/handler/codec/http/LastHttpContent;

    :goto_1
    if-eqz v2, :cond_d

    .line 240
    iput-object v3, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->currentMessage:Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpMessage;

    .line 243
    instance-of v1, p2, Lio/netty/handler/codec/http/LastHttpContent;

    if-eqz v1, :cond_b

    .line 244
    check-cast p2, Lio/netty/handler/codec/http/LastHttpContent;

    .line 245
    invoke-interface {p2}, Lio/netty/handler/codec/http/LastHttpContent;->trailingHeaders()Lio/netty/handler/codec/http/HttpHeaders;

    move-result-object p2

    invoke-virtual {v0, p2}, Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpMessage;->setTrailingHeaders(Lio/netty/handler/codec/http/HttpHeaders;)V

    goto :goto_2

    .line 247
    :cond_b
    new-instance p2, Lio/netty/handler/codec/http/DefaultHttpHeaders;

    invoke-direct {p2}, Lio/netty/handler/codec/http/DefaultHttpHeaders;-><init>()V

    invoke-virtual {v0, p2}, Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpMessage;->setTrailingHeaders(Lio/netty/handler/codec/http/HttpHeaders;)V

    .line 256
    :goto_2
    invoke-static {v0}, Lio/netty/handler/codec/http/HttpHeaders;->isContentLengthSet(Lio/netty/handler/codec/http/HttpMessage;)Z

    move-result p2

    if-nez p2, :cond_c

    .line 257
    invoke-virtual {v0}, Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpMessage;->headers()Lio/netty/handler/codec/http/HttpHeaders;

    move-result-object p2

    invoke-virtual {p1}, Lio/netty/buffer/CompositeByteBuf;->readableBytes()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "Content-Length"

    invoke-virtual {p2, v1, p1}, Lio/netty/handler/codec/http/HttpHeaders;->set(Ljava/lang/String;Ljava/lang/Object;)Lio/netty/handler/codec/http/HttpHeaders;

    .line 262
    :cond_c
    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_d
    :goto_3
    return-void

    .line 212
    :cond_e
    iput-boolean v2, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->tooLongFrameFound:Z

    .line 215
    invoke-virtual {v0}, Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpMessage;->release()Z

    .line 216
    iput-object v3, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->currentMessage:Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpMessage;

    .line 218
    new-instance p1, Lio/netty/handler/codec/TooLongFrameException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "HTTP content length exceeded "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p3, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->maxContentLength:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " bytes."

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lio/netty/handler/codec/TooLongFrameException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 265
    :cond_f
    new-instance p1, Ljava/lang/Error;

    invoke-direct {p1}, Ljava/lang/Error;-><init>()V

    throw p1
.end method

.method protected bridge synthetic decode(Lio/netty/channel/ChannelHandlerContext;Ljava/lang/Object;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 57
    check-cast p2, Lio/netty/handler/codec/http/HttpObject;

    invoke-virtual {p0, p1, p2, p3}, Lio/netty/handler/codec/http/HttpObjectAggregator;->decode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/http/HttpObject;Ljava/util/List;)V

    return-void
.end method

.method public final getMaxCumulationBufferComponents()I
    .locals 1

    .line 112
    iget v0, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->maxCumulationBufferComponents:I

    return v0
.end method

.method public handlerAdded(Lio/netty/channel/ChannelHandlerContext;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 282
    iput-object p1, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->ctx:Lio/netty/channel/ChannelHandlerContext;

    return-void
.end method

.method public handlerRemoved(Lio/netty/channel/ChannelHandlerContext;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 287
    invoke-super {p0, p1}, Lio/netty/handler/codec/MessageToMessageDecoder;->handlerRemoved(Lio/netty/channel/ChannelHandlerContext;)V

    .line 290
    iget-object p1, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->currentMessage:Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpMessage;

    if-eqz p1, :cond_0

    .line 291
    invoke-virtual {p1}, Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpMessage;->release()Z

    const/4 p1, 0x0

    .line 292
    iput-object p1, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->currentMessage:Lio/netty/handler/codec/http/HttpObjectAggregator$AggregatedFullHttpMessage;

    :cond_0
    return-void
.end method

.method public final setMaxCumulationBufferComponents(I)V
    .locals 3

    const/4 v0, 0x2

    if-lt p1, v0, :cond_1

    .line 129
    iget-object v0, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->ctx:Lio/netty/channel/ChannelHandlerContext;

    if-nez v0, :cond_0

    .line 130
    iput p1, p0, Lio/netty/handler/codec/http/HttpObjectAggregator;->maxCumulationBufferComponents:I

    return-void

    .line 132
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "decoder properties cannot be changed once the decoder is added to a pipeline."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 124
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "maxCumulationBufferComponents: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " (expected: >= 2)"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
