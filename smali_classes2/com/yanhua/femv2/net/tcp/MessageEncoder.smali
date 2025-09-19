.class public Lcom/yanhua/femv2/net/tcp/MessageEncoder;
.super Lio/netty/handler/codec/MessageToByteEncoder;
.source "MessageEncoder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/netty/handler/codec/MessageToByteEncoder<",
        "Lcom/yanhua/femv2/net/message/YHMessage;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Lio/netty/handler/codec/MessageToByteEncoder;-><init>()V

    return-void
.end method


# virtual methods
.method protected encode(Lio/netty/channel/ChannelHandlerContext;Lcom/yanhua/femv2/net/message/YHMessage;Lio/netty/buffer/ByteBuf;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 15
    invoke-static {p2}, Lcom/yanhua/femv2/net/message/YHMessageParser;->parser(Lcom/yanhua/femv2/net/message/YHMessage;)Lbuffer/IoBuffer;

    move-result-object p2

    invoke-virtual {p2}, Lbuffer/IoBuffer;->array()[B

    move-result-object p2

    .line 16
    invoke-virtual {p3, p2}, Lio/netty/buffer/ByteBuf;->writeBytes([B)Lio/netty/buffer/ByteBuf;

    .line 17
    sget-object p3, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-static {p2}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 18
    invoke-interface {p1}, Lio/netty/channel/ChannelHandlerContext;->flush()Lio/netty/channel/ChannelHandlerContext;

    return-void
.end method

.method protected bridge synthetic encode(Lio/netty/channel/ChannelHandlerContext;Ljava/lang/Object;Lio/netty/buffer/ByteBuf;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 11
    check-cast p2, Lcom/yanhua/femv2/net/message/YHMessage;

    invoke-virtual {p0, p1, p2, p3}, Lcom/yanhua/femv2/net/tcp/MessageEncoder;->encode(Lio/netty/channel/ChannelHandlerContext;Lcom/yanhua/femv2/net/message/YHMessage;Lio/netty/buffer/ByteBuf;)V

    return-void
.end method
