.class public Lio/netty/handler/codec/socks/SocksMessageEncoder;
.super Lio/netty/handler/codec/MessageToByteEncoder;
.source "SocksMessageEncoder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/netty/handler/codec/MessageToByteEncoder<",
        "Lio/netty/handler/codec/socks/SocksMessage;",
        ">;"
    }
.end annotation

.annotation runtime Lio/netty/channel/ChannelHandler$Sharable;
.end annotation


# static fields
.field private static final name:Ljava/lang/String; = "SOCKS_MESSAGE_ENCODER"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Lio/netty/handler/codec/MessageToByteEncoder;-><init>()V

    return-void
.end method

.method public static getName()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-string v0, "SOCKS_MESSAGE_ENCODER"

    return-object v0
.end method


# virtual methods
.method protected encode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/socks/SocksMessage;Lio/netty/buffer/ByteBuf;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 44
    invoke-virtual {p2, p3}, Lio/netty/handler/codec/socks/SocksMessage;->encodeAsByteBuf(Lio/netty/buffer/ByteBuf;)V

    return-void
.end method

.method protected bridge synthetic encode(Lio/netty/channel/ChannelHandlerContext;Ljava/lang/Object;Lio/netty/buffer/ByteBuf;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 29
    check-cast p2, Lio/netty/handler/codec/socks/SocksMessage;

    invoke-virtual {p0, p1, p2, p3}, Lio/netty/handler/codec/socks/SocksMessageEncoder;->encode(Lio/netty/channel/ChannelHandlerContext;Lio/netty/handler/codec/socks/SocksMessage;Lio/netty/buffer/ByteBuf;)V

    return-void
.end method
