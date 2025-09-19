.class public Lio/netty/handler/codec/socks/SocksInitResponseDecoder;
.super Lio/netty/handler/codec/ReplayingDecoder;
.source "SocksInitResponseDecoder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/netty/handler/codec/socks/SocksInitResponseDecoder$State;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/netty/handler/codec/ReplayingDecoder<",
        "Lio/netty/handler/codec/socks/SocksInitResponseDecoder$State;",
        ">;"
    }
.end annotation


# static fields
.field private static final name:Ljava/lang/String; = "SOCKS_INIT_RESPONSE_DECODER"


# instance fields
.field private authScheme:Lio/netty/handler/codec/socks/SocksAuthScheme;

.field private msg:Lio/netty/handler/codec/socks/SocksResponse;

.field private version:Lio/netty/handler/codec/socks/SocksProtocolVersion;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 46
    sget-object v0, Lio/netty/handler/codec/socks/SocksInitResponseDecoder$State;->CHECK_PROTOCOL_VERSION:Lio/netty/handler/codec/socks/SocksInitResponseDecoder$State;

    invoke-direct {p0, v0}, Lio/netty/handler/codec/ReplayingDecoder;-><init>(Ljava/lang/Object;)V

    .line 43
    sget-object v0, Lio/netty/handler/codec/socks/SocksCommonUtils;->UNKNOWN_SOCKS_RESPONSE:Lio/netty/handler/codec/socks/SocksResponse;

    iput-object v0, p0, Lio/netty/handler/codec/socks/SocksInitResponseDecoder;->msg:Lio/netty/handler/codec/socks/SocksResponse;

    return-void
.end method

.method public static getName()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "SOCKS_INIT_RESPONSE_DECODER"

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

    .line 51
    sget-object v0, Lio/netty/handler/codec/socks/SocksInitResponseDecoder$1;->$SwitchMap$io$netty$handler$codec$socks$SocksInitResponseDecoder$State:[I

    invoke-virtual {p0}, Lio/netty/handler/codec/socks/SocksInitResponseDecoder;->state()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/netty/handler/codec/socks/SocksInitResponseDecoder$State;

    invoke-virtual {v1}, Lio/netty/handler/codec/socks/SocksInitResponseDecoder$State;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    goto :goto_0

    .line 53
    :cond_0
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readByte()B

    move-result v0

    invoke-static {v0}, Lio/netty/handler/codec/socks/SocksProtocolVersion;->valueOf(B)Lio/netty/handler/codec/socks/SocksProtocolVersion;

    move-result-object v0

    iput-object v0, p0, Lio/netty/handler/codec/socks/SocksInitResponseDecoder;->version:Lio/netty/handler/codec/socks/SocksProtocolVersion;

    .line 54
    iget-object v0, p0, Lio/netty/handler/codec/socks/SocksInitResponseDecoder;->version:Lio/netty/handler/codec/socks/SocksProtocolVersion;

    sget-object v1, Lio/netty/handler/codec/socks/SocksProtocolVersion;->SOCKS5:Lio/netty/handler/codec/socks/SocksProtocolVersion;

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 57
    :cond_1
    sget-object v0, Lio/netty/handler/codec/socks/SocksInitResponseDecoder$State;->READ_PREFFERED_AUTH_TYPE:Lio/netty/handler/codec/socks/SocksInitResponseDecoder$State;

    invoke-virtual {p0, v0}, Lio/netty/handler/codec/socks/SocksInitResponseDecoder;->checkpoint(Ljava/lang/Object;)V

    .line 60
    :cond_2
    invoke-virtual {p2}, Lio/netty/buffer/ByteBuf;->readByte()B

    move-result p2

    invoke-static {p2}, Lio/netty/handler/codec/socks/SocksAuthScheme;->valueOf(B)Lio/netty/handler/codec/socks/SocksAuthScheme;

    move-result-object p2

    iput-object p2, p0, Lio/netty/handler/codec/socks/SocksInitResponseDecoder;->authScheme:Lio/netty/handler/codec/socks/SocksAuthScheme;

    .line 61
    new-instance p2, Lio/netty/handler/codec/socks/SocksInitResponse;

    iget-object v0, p0, Lio/netty/handler/codec/socks/SocksInitResponseDecoder;->authScheme:Lio/netty/handler/codec/socks/SocksAuthScheme;

    invoke-direct {p2, v0}, Lio/netty/handler/codec/socks/SocksInitResponse;-><init>(Lio/netty/handler/codec/socks/SocksAuthScheme;)V

    iput-object p2, p0, Lio/netty/handler/codec/socks/SocksInitResponseDecoder;->msg:Lio/netty/handler/codec/socks/SocksResponse;

    .line 65
    :goto_0
    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->pipeline()Lio/netty/channel/ChannelPipeline;

    move-result-object p1

    invoke-interface {p1, p0}, Lio/netty/channel/ChannelPipeline;->remove(Lio/netty/channel/ChannelHandler;)Lio/netty/channel/ChannelPipeline;

    .line 66
    iget-object p1, p0, Lio/netty/handler/codec/socks/SocksInitResponseDecoder;->msg:Lio/netty/handler/codec/socks/SocksResponse;

    invoke-interface {p3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method
