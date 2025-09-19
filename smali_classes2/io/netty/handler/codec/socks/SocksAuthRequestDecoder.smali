.class public Lio/netty/handler/codec/socks/SocksAuthRequestDecoder;
.super Lio/netty/handler/codec/ReplayingDecoder;
.source "SocksAuthRequestDecoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/netty/handler/codec/socks/SocksAuthRequestDecoder$State;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/netty/handler/codec/ReplayingDecoder<",
        "Lio/netty/handler/codec/socks/SocksAuthRequestDecoder$State;",
        ">;"
    }
.end annotation


# static fields
.field private static final name:Ljava/lang/String; = "SOCKS_AUTH_REQUEST_DECODER"


# instance fields
.field private fieldLength:I

.field private msg:Lio/netty/handler/codec/socks/SocksRequest;

.field private password:Ljava/lang/String;

.field private username:Ljava/lang/String;

.field private version:Lio/netty/handler/codec/socks/SocksSubnegotiationVersion;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 48
    sget-object v0, Lio/netty/handler/codec/socks/SocksAuthRequestDecoder$State;->CHECK_PROTOCOL_VERSION:Lio/netty/handler/codec/socks/SocksAuthRequestDecoder$State;

    invoke-direct {p0, v0}, Lio/netty/handler/codec/ReplayingDecoder;-><init>(Ljava/lang/Object;)V

    .line 45
    sget-object v0, Lio/netty/handler/codec/socks/SocksCommonUtils;->UNKNOWN_SOCKS_REQUEST:Lio/netty/handler/codec/socks/SocksRequest;

    iput-object v0, p0, Lio/netty/handler/codec/socks/SocksAuthRequestDecoder;->msg:Lio/netty/handler/codec/socks/SocksRequest;

    return-void
.end method

.method public static getName()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "SOCKS_AUTH_REQUEST_DECODER"

    return-object v0
.end method


# virtual methods
.method protected decode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/buffer/ByteBuf;Ljava/util/List;)V
    .locals 2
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

    .line 53
    sget-object v0, Lio/netty/handler/codec/socks/SocksAuthRequestDecoder$1;->$SwitchMap$io$netty$handler$codec$socks$SocksAuthRequestDecoder$State:[I

    invoke-virtual {p0}, Lio/netty/handler/codec/socks/SocksAuthRequestDecoder;->state()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/netty/handler/codec/socks/SocksAuthRequestDecoder$State;

    invoke-virtual {v1}, Lio/netty/handler/codec/socks/SocksAuthRequestDecoder$State;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3

    goto :goto_0

    .line 55
    :cond_0
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readByte()B

    move-result v0

    invoke-static {v0}, Lio/netty/handler/codec/socks/SocksSubnegotiationVersion;->valueOf(B)Lio/netty/handler/codec/socks/SocksSubnegotiationVersion;

    move-result-object v0

    iput-object v0, p0, Lio/netty/handler/codec/socks/SocksAuthRequestDecoder;->version:Lio/netty/handler/codec/socks/SocksSubnegotiationVersion;

    .line 56
    iget-object v0, p0, Lio/netty/handler/codec/socks/SocksAuthRequestDecoder;->version:Lio/netty/handler/codec/socks/SocksSubnegotiationVersion;

    sget-object v1, Lio/netty/handler/codec/socks/SocksSubnegotiationVersion;->AUTH_PASSWORD:Lio/netty/handler/codec/socks/SocksSubnegotiationVersion;

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 59
    :cond_1
    sget-object v0, Lio/netty/handler/codec/socks/SocksAuthRequestDecoder$State;->READ_USERNAME:Lio/netty/handler/codec/socks/SocksAuthRequestDecoder$State;

    invoke-virtual {p0, v0}, Lio/netty/handler/codec/socks/SocksAuthRequestDecoder;->checkpoint(Ljava/lang/Object;)V

    .line 62
    :cond_2
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readByte()B

    move-result v0

    iput v0, p0, Lio/netty/handler/codec/socks/SocksAuthRequestDecoder;->fieldLength:I

    .line 63
    iget v0, p0, Lio/netty/handler/codec/socks/SocksAuthRequestDecoder;->fieldLength:I

    invoke-virtual {p2, v0}, Lio/netty/buffer/ByteBuf;->readBytes(I)Lio/netty/buffer/ByteBuf;

    move-result-object v0

    sget-object v1, Lio/netty/util/CharsetUtil;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Lio/netty/buffer/ByteBuf;->toString(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/netty/handler/codec/socks/SocksAuthRequestDecoder;->username:Ljava/lang/String;

    .line 64
    sget-object v0, Lio/netty/handler/codec/socks/SocksAuthRequestDecoder$State;->READ_PASSWORD:Lio/netty/handler/codec/socks/SocksAuthRequestDecoder$State;

    invoke-virtual {p0, v0}, Lio/netty/handler/codec/socks/SocksAuthRequestDecoder;->checkpoint(Ljava/lang/Object;)V

    .line 67
    :cond_3
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readByte()B

    move-result v0

    iput v0, p0, Lio/netty/handler/codec/socks/SocksAuthRequestDecoder;->fieldLength:I

    .line 68
    iget v0, p0, Lio/netty/handler/codec/socks/SocksAuthRequestDecoder;->fieldLength:I

    invoke-virtual {p2, v0}, Lio/netty/buffer/ByteBuf;->readBytes(I)Lio/netty/buffer/ByteBuf;

    move-result-object p2

    sget-object v0, Lio/netty/util/CharsetUtil;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Lio/netty/buffer/ByteBuf;->toString(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lio/netty/handler/codec/socks/SocksAuthRequestDecoder;->password:Ljava/lang/String;

    .line 69
    new-instance p2, Lio/netty/handler/codec/socks/SocksAuthRequest;

    iget-object v0, p0, Lio/netty/handler/codec/socks/SocksAuthRequestDecoder;->username:Ljava/lang/String;

    iget-object v1, p0, Lio/netty/handler/codec/socks/SocksAuthRequestDecoder;->password:Ljava/lang/String;

    invoke-direct {p2, v0, v1}, Lio/netty/handler/codec/socks/SocksAuthRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p2, p0, Lio/netty/handler/codec/socks/SocksAuthRequestDecoder;->msg:Lio/netty/handler/codec/socks/SocksRequest;

    .line 72
    :goto_0
    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->pipeline()Lio/netty/channel/ChannelPipeline;

    move-result-object p1

    invoke-interface {p1, p0}, Lio/netty/channel/ChannelPipeline;->remove(Lio/netty/channel/ChannelHandler;)Lio/netty/channel/ChannelPipeline;

    .line 73
    iget-object p1, p0, Lio/netty/handler/codec/socks/SocksAuthRequestDecoder;->msg:Lio/netty/handler/codec/socks/SocksRequest;

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method
