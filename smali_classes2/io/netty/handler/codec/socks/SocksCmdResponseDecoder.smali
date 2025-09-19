.class public Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;
.super Lio/netty/handler/codec/ReplayingDecoder;
.source "SocksCmdResponseDecoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/netty/handler/codec/socks/SocksCmdResponseDecoder$State;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/netty/handler/codec/ReplayingDecoder<",
        "Lio/netty/handler/codec/socks/SocksCmdResponseDecoder$State;",
        ">;"
    }
.end annotation


# static fields
.field private static final name:Ljava/lang/String; = "SOCKS_CMD_RESPONSE_DECODER"


# instance fields
.field private addressType:Lio/netty/handler/codec/socks/SocksAddressType;

.field private cmdStatus:Lio/netty/handler/codec/socks/SocksCmdStatus;

.field private fieldLength:I

.field private host:Ljava/lang/String;

.field private msg:Lio/netty/handler/codec/socks/SocksResponse;

.field private port:I

.field private reserved:B

.field private version:Lio/netty/handler/codec/socks/SocksProtocolVersion;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 51
    sget-object v0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder$State;->CHECK_PROTOCOL_VERSION:Lio/netty/handler/codec/socks/SocksCmdResponseDecoder$State;

    invoke-direct {p0, v0}, Lio/netty/handler/codec/ReplayingDecoder;-><init>(Ljava/lang/Object;)V

    .line 48
    sget-object v0, Lio/netty/handler/codec/socks/SocksCommonUtils;->UNKNOWN_SOCKS_RESPONSE:Lio/netty/handler/codec/socks/SocksResponse;

    iput-object v0, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->msg:Lio/netty/handler/codec/socks/SocksResponse;

    return-void
.end method

.method public static getName()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "SOCKS_CMD_RESPONSE_DECODER"

    return-object v0
.end method


# virtual methods
.method protected decode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/buffer/ByteBuf;Ljava/util/List;)V
    .locals 5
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

    .line 56
    sget-object v0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder$1;->$SwitchMap$io$netty$handler$codec$socks$SocksCmdResponseDecoder$State:[I

    invoke-virtual {p0}, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->state()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder$State;

    invoke-virtual {v1}, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder$State;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq v0, v3, :cond_0

    if-eq v0, v2, :cond_2

    if-eq v0, v1, :cond_3

    goto/16 :goto_0

    .line 58
    :cond_0
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readByte()B

    move-result v0

    invoke-static {v0}, Lio/netty/handler/codec/socks/SocksProtocolVersion;->valueOf(B)Lio/netty/handler/codec/socks/SocksProtocolVersion;

    move-result-object v0

    iput-object v0, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->version:Lio/netty/handler/codec/socks/SocksProtocolVersion;

    .line 59
    iget-object v0, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->version:Lio/netty/handler/codec/socks/SocksProtocolVersion;

    sget-object v4, Lio/netty/handler/codec/socks/SocksProtocolVersion;->SOCKS5:Lio/netty/handler/codec/socks/SocksProtocolVersion;

    if-eq v0, v4, :cond_1

    goto/16 :goto_0

    .line 62
    :cond_1
    sget-object v0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder$State;->READ_CMD_HEADER:Lio/netty/handler/codec/socks/SocksCmdResponseDecoder$State;

    invoke-virtual {p0, v0}, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->checkpoint(Ljava/lang/Object;)V

    .line 65
    :cond_2
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readByte()B

    move-result v0

    invoke-static {v0}, Lio/netty/handler/codec/socks/SocksCmdStatus;->valueOf(B)Lio/netty/handler/codec/socks/SocksCmdStatus;

    move-result-object v0

    iput-object v0, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->cmdStatus:Lio/netty/handler/codec/socks/SocksCmdStatus;

    .line 66
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readByte()B

    move-result v0

    iput-byte v0, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->reserved:B

    .line 67
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readByte()B

    move-result v0

    invoke-static {v0}, Lio/netty/handler/codec/socks/SocksAddressType;->valueOf(B)Lio/netty/handler/codec/socks/SocksAddressType;

    move-result-object v0

    iput-object v0, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->addressType:Lio/netty/handler/codec/socks/SocksAddressType;

    .line 68
    sget-object v0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder$State;->READ_CMD_ADDRESS:Lio/netty/handler/codec/socks/SocksCmdResponseDecoder$State;

    invoke-virtual {p0, v0}, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->checkpoint(Ljava/lang/Object;)V

    .line 71
    :cond_3
    sget-object v0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder$1;->$SwitchMap$io$netty$handler$codec$socks$SocksAddressType:[I

    iget-object v4, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->addressType:Lio/netty/handler/codec/socks/SocksAddressType;

    invoke-virtual {v4}, Lio/netty/handler/codec/socks/SocksAddressType;->ordinal()I

    move-result v4

    aget v0, v0, v4

    if-eq v0, v3, :cond_6

    if-eq v0, v2, :cond_5

    if-eq v0, v1, :cond_4

    goto :goto_0

    :cond_4
    const/16 v0, 0x10

    .line 86
    invoke-virtual {p2, v0}, Lio/netty/buffer/ByteBuf;->readBytes(I)Lio/netty/buffer/ByteBuf;

    move-result-object v0

    invoke-virtual {v0}, Lio/netty/buffer/ByteBuf;->array()[B

    move-result-object v0

    invoke-static {v0}, Lio/netty/handler/codec/socks/SocksCommonUtils;->ipv6toStr([B)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->host:Ljava/lang/String;

    .line 87
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readUnsignedShort()I

    move-result p2

    iput p2, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->port:I

    .line 88
    new-instance p2, Lio/netty/handler/codec/socks/SocksCmdResponse;

    iget-object v0, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->cmdStatus:Lio/netty/handler/codec/socks/SocksCmdStatus;

    iget-object v1, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->addressType:Lio/netty/handler/codec/socks/SocksAddressType;

    iget-object v2, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->host:Ljava/lang/String;

    iget v3, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->port:I

    invoke-direct {p2, v0, v1, v2, v3}, Lio/netty/handler/codec/socks/SocksCmdResponse;-><init>(Lio/netty/handler/codec/socks/SocksCmdStatus;Lio/netty/handler/codec/socks/SocksAddressType;Ljava/lang/String;I)V

    iput-object p2, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->msg:Lio/netty/handler/codec/socks/SocksResponse;

    goto :goto_0

    .line 79
    :cond_5
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readByte()B

    move-result v0

    iput v0, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->fieldLength:I

    .line 80
    iget v0, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->fieldLength:I

    invoke-virtual {p2, v0}, Lio/netty/buffer/ByteBuf;->readBytes(I)Lio/netty/buffer/ByteBuf;

    move-result-object v0

    sget-object v1, Lio/netty/util/CharsetUtil;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Lio/netty/buffer/ByteBuf;->toString(Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->host:Ljava/lang/String;

    .line 81
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readUnsignedShort()I

    move-result p2

    iput p2, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->port:I

    .line 82
    new-instance p2, Lio/netty/handler/codec/socks/SocksCmdResponse;

    iget-object v0, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->cmdStatus:Lio/netty/handler/codec/socks/SocksCmdStatus;

    iget-object v1, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->addressType:Lio/netty/handler/codec/socks/SocksAddressType;

    iget-object v2, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->host:Ljava/lang/String;

    iget v3, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->port:I

    invoke-direct {p2, v0, v1, v2, v3}, Lio/netty/handler/codec/socks/SocksCmdResponse;-><init>(Lio/netty/handler/codec/socks/SocksCmdStatus;Lio/netty/handler/codec/socks/SocksAddressType;Ljava/lang/String;I)V

    iput-object p2, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->msg:Lio/netty/handler/codec/socks/SocksResponse;

    goto :goto_0

    .line 73
    :cond_6
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readInt()I

    move-result v0

    invoke-static {v0}, Lio/netty/handler/codec/socks/SocksCommonUtils;->intToIp(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->host:Ljava/lang/String;

    .line 74
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readUnsignedShort()I

    move-result p2

    iput p2, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->port:I

    .line 75
    new-instance p2, Lio/netty/handler/codec/socks/SocksCmdResponse;

    iget-object v0, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->cmdStatus:Lio/netty/handler/codec/socks/SocksCmdStatus;

    iget-object v1, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->addressType:Lio/netty/handler/codec/socks/SocksAddressType;

    iget-object v2, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->host:Ljava/lang/String;

    iget v3, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->port:I

    invoke-direct {p2, v0, v1, v2, v3}, Lio/netty/handler/codec/socks/SocksCmdResponse;-><init>(Lio/netty/handler/codec/socks/SocksCmdStatus;Lio/netty/handler/codec/socks/SocksAddressType;Ljava/lang/String;I)V

    iput-object p2, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->msg:Lio/netty/handler/codec/socks/SocksResponse;

    .line 96
    :goto_0
    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->pipeline()Lio/netty/channel/ChannelPipeline;

    move-result-object p1

    invoke-interface {p1, p0}, Lio/netty/channel/ChannelPipeline;->remove(Lio/netty/channel/ChannelHandler;)Lio/netty/channel/ChannelPipeline;

    .line 97
    iget-object p1, p0, Lio/netty/handler/codec/socks/SocksCmdResponseDecoder;->msg:Lio/netty/handler/codec/socks/SocksResponse;

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method
