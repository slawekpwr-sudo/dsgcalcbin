.class public Lio/netty/handler/ssl/SniHandler;
.super Lio/netty/handler/codec/ByteToMessageDecoder;
.source "SniHandler.java"


# static fields
.field private static final logger:Lio/netty/util/internal/logging/InternalLogger;


# instance fields
.field private handshaken:Z

.field private volatile hostname:Ljava/lang/String;

.field private final mapping:Lio/netty/util/DomainNameMapping;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/netty/util/DomainNameMapping<",
            "Lio/netty/handler/ssl/SslContext;",
            ">;"
        }
    .end annotation
.end field

.field private volatile selectedContext:Lio/netty/handler/ssl/SslContext;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 40
    const-class v0, Lio/netty/handler/ssl/SniHandler;

    invoke-static {v0}, Lio/netty/util/internal/logging/InternalLoggerFactory;->getInstance(Ljava/lang/Class;)Lio/netty/util/internal/logging/InternalLogger;

    move-result-object v0

    sput-object v0, Lio/netty/handler/ssl/SniHandler;->logger:Lio/netty/util/internal/logging/InternalLogger;

    return-void
.end method

.method public constructor <init>(Lio/netty/util/DomainNameMapping;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/netty/util/DomainNameMapping<",
            "+",
            "Lio/netty/handler/ssl/SslContext;",
            ">;)V"
        }
    .end annotation

    .line 56
    invoke-direct {p0}, Lio/netty/handler/codec/ByteToMessageDecoder;-><init>()V

    if-eqz p1, :cond_0

    .line 61
    iput-object p1, p0, Lio/netty/handler/ssl/SniHandler;->mapping:Lio/netty/util/DomainNameMapping;

    const/4 p1, 0x0

    .line 62
    iput-boolean p1, p0, Lio/netty/handler/ssl/SniHandler;->handshaken:Z

    return-void

    .line 58
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "mapping"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private sniHostNameFromHandshakeInfo(Lio/netty/buffer/ByteBuf;)Ljava/lang/String;
    .locals 6

    .line 99
    invoke-virtual {p1}, Lio/netty/buffer/ByteBuf;->readerIndex()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 101
    :try_start_0
    invoke-virtual {p1, v0}, Lio/netty/buffer/ByteBuf;->getUnsignedByte(I)S

    move-result v3

    packed-switch v3, :pswitch_data_0

    .line 113
    iput-boolean v2, p0, Lio/netty/handler/ssl/SniHandler;->handshaken:Z

    goto :goto_1

    :pswitch_0
    add-int/lit8 v3, v0, 0x1

    .line 117
    invoke-virtual {p1, v3}, Lio/netty/buffer/ByteBuf;->getUnsignedByte(I)S

    move-result v3

    const/4 v4, 0x3

    if-ne v3, v4, :cond_4

    add-int/lit8 v3, v0, 0x3

    .line 122
    invoke-virtual {p1, v3}, Lio/netty/buffer/ByteBuf;->getUnsignedShort(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x5

    .line 124
    invoke-virtual {p1}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result v4

    if-lt v4, v3, :cond_3

    add-int/lit8 v0, v0, 0x2b

    .line 129
    invoke-virtual {p1, v0}, Lio/netty/buffer/ByteBuf;->getUnsignedByte(I)S

    move-result v3

    add-int/2addr v3, v2

    add-int/2addr v0, v3

    .line 132
    invoke-virtual {p1, v0}, Lio/netty/buffer/ByteBuf;->getUnsignedShort(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x2

    add-int/2addr v0, v3

    .line 135
    invoke-virtual {p1, v0}, Lio/netty/buffer/ByteBuf;->getUnsignedByte(I)S

    move-result v3

    add-int/2addr v3, v2

    add-int/2addr v0, v3

    .line 138
    invoke-virtual {p1, v0}, Lio/netty/buffer/ByteBuf;->getUnsignedShort(I)I

    move-result v3

    add-int/lit8 v0, v0, 0x2

    add-int/2addr v3, v0

    :goto_0
    if-ge v0, v3, :cond_2

    .line 143
    invoke-virtual {p1, v0}, Lio/netty/buffer/ByteBuf;->getUnsignedShort(I)I

    move-result v4

    add-int/lit8 v0, v0, 0x2

    .line 146
    invoke-virtual {p1, v0}, Lio/netty/buffer/ByteBuf;->getUnsignedShort(I)I

    move-result v5

    add-int/lit8 v0, v0, 0x2

    if-nez v4, :cond_1

    .line 151
    iput-boolean v2, p0, Lio/netty/handler/ssl/SniHandler;->handshaken:Z

    add-int/lit8 v3, v0, 0x2

    .line 152
    invoke-virtual {p1, v3}, Lio/netty/buffer/ByteBuf;->getUnsignedByte(I)S

    move-result v3

    if-nez v3, :cond_0

    add-int/lit8 v3, v0, 0x3

    .line 154
    invoke-virtual {p1, v3}, Lio/netty/buffer/ByteBuf;->getUnsignedShort(I)I

    move-result v3

    add-int/lit8 v0, v0, 0x5

    .line 155
    sget-object v4, Lio/netty/util/CharsetUtil;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0, v3, v4}, Lio/netty/buffer/ByteBuf;->toString(IILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    return-object v1

    :cond_1
    add-int/2addr v0, v5

    goto :goto_0

    .line 166
    :cond_2
    iput-boolean v2, p0, Lio/netty/handler/ssl/SniHandler;->handshaken:Z

    :cond_3
    return-object v1

    .line 173
    :cond_4
    iput-boolean v2, p0, Lio/netty/handler/ssl/SniHandler;->handshaken:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    :pswitch_1
    return-object v1

    :catchall_0
    move-exception v0

    .line 178
    sget-object v3, Lio/netty/handler/ssl/SniHandler;->logger:Lio/netty/util/internal/logging/InternalLogger;

    invoke-interface {v3}, Lio/netty/util/internal/logging/InternalLogger;->isDebugEnabled()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 179
    sget-object v3, Lio/netty/handler/ssl/SniHandler;->logger:Lio/netty/util/internal/logging/InternalLogger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unexpected client hello packet: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lio/netty/buffer/ByteBufUtil;->hexDump(Lio/netty/buffer/ByteBuf;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v3, p1, v0}, Lio/netty/util/internal/logging/InternalLogger;->debug(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 181
    :cond_5
    iput-boolean v2, p0, Lio/netty/handler/ssl/SniHandler;->handshaken:Z

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x14
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method


# virtual methods
.method protected decode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/buffer/ByteBuf;Ljava/util/List;)V
    .locals 1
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

    .line 81
    iget-boolean p3, p0, Lio/netty/handler/ssl/SniHandler;->handshaken:Z

    if-nez p3, :cond_1

    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readableBytes()I

    move-result p3

    const/4 v0, 0x5

    if-lt p3, v0, :cond_1

    .line 82
    invoke-direct {p0, p2}, Lio/netty/handler/ssl/SniHandler;->sniHostNameFromHandshakeInfo(Lio/netty/buffer/ByteBuf;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_0

    const/4 p3, 0x1

    .line 84
    invoke-static {p2, p3}, Ljava/net/IDN;->toASCII(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    sget-object p3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, p3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    .line 86
    :cond_0
    iput-object p2, p0, Lio/netty/handler/ssl/SniHandler;->hostname:Ljava/lang/String;

    .line 89
    iget-object p3, p0, Lio/netty/handler/ssl/SniHandler;->mapping:Lio/netty/util/DomainNameMapping;

    invoke-virtual {p3, p2}, Lio/netty/util/DomainNameMapping;->map(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/netty/handler/ssl/SslContext;

    iput-object p2, p0, Lio/netty/handler/ssl/SniHandler;->selectedContext:Lio/netty/handler/ssl/SslContext;

    .line 92
    :cond_1
    iget-boolean p2, p0, Lio/netty/handler/ssl/SniHandler;->handshaken:Z

    if-eqz p2, :cond_2

    .line 93
    iget-object p2, p0, Lio/netty/handler/ssl/SniHandler;->selectedContext:Lio/netty/handler/ssl/SslContext;

    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->alloc()Lio/netty/buffer/ByteBufAllocator;

    move-result-object p3

    invoke-virtual {p2, p3}, Lio/netty/handler/ssl/SslContext;->newHandler(Lio/netty/buffer/ByteBufAllocator;)Lio/netty/handler/ssl/SslHandler;

    move-result-object p2

    .line 94
    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->pipeline()Lio/netty/channel/ChannelPipeline;

    move-result-object p1

    const-class p3, Lio/netty/handler/ssl/SslHandler;

    invoke-virtual {p3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p0, p3, p2}, Lio/netty/channel/ChannelPipeline;->replace(Lio/netty/channel/ChannelHandler;Ljava/lang/String;Lio/netty/channel/ChannelHandler;)Lio/netty/channel/ChannelPipeline;

    :cond_2
    return-void
.end method

.method public hostname()Ljava/lang/String;
    .locals 1

    .line 69
    iget-object v0, p0, Lio/netty/handler/ssl/SniHandler;->hostname:Ljava/lang/String;

    return-object v0
.end method

.method public sslContext()Lio/netty/handler/ssl/SslContext;
    .locals 1

    .line 76
    iget-object v0, p0, Lio/netty/handler/ssl/SniHandler;->selectedContext:Lio/netty/handler/ssl/SslContext;

    return-object v0
.end method
