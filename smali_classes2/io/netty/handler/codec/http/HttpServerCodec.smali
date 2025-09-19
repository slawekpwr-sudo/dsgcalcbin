.class public final Lio/netty/handler/codec/http/HttpServerCodec;
.super Lio/netty/channel/CombinedChannelDuplexHandler;
.source "HttpServerCodec.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/netty/channel/CombinedChannelDuplexHandler<",
        "Lio/netty/handler/codec/http/HttpRequestDecoder;",
        "Lio/netty/handler/codec/http/HttpResponseEncoder;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    const/16 v0, 0x2000

    const/16 v1, 0x1000

    .line 36
    invoke-direct {p0, v1, v0, v0}, Lio/netty/handler/codec/http/HttpServerCodec;-><init>(III)V

    return-void
.end method

.method public constructor <init>(III)V
    .locals 1

    .line 43
    new-instance v0, Lio/netty/handler/codec/http/HttpRequestDecoder;

    invoke-direct {v0, p1, p2, p3}, Lio/netty/handler/codec/http/HttpRequestDecoder;-><init>(III)V

    new-instance p1, Lio/netty/handler/codec/http/HttpResponseEncoder;

    invoke-direct {p1}, Lio/netty/handler/codec/http/HttpResponseEncoder;-><init>()V

    invoke-direct {p0, v0, p1}, Lio/netty/channel/CombinedChannelDuplexHandler;-><init>(Lio/netty/channel/ChannelInboundHandler;Lio/netty/channel/ChannelOutboundHandler;)V

    return-void
.end method

.method public constructor <init>(IIIZ)V
    .locals 1

    .line 50
    new-instance v0, Lio/netty/handler/codec/http/HttpRequestDecoder;

    invoke-direct {v0, p1, p2, p3, p4}, Lio/netty/handler/codec/http/HttpRequestDecoder;-><init>(IIIZ)V

    new-instance p1, Lio/netty/handler/codec/http/HttpResponseEncoder;

    invoke-direct {p1}, Lio/netty/handler/codec/http/HttpResponseEncoder;-><init>()V

    invoke-direct {p0, v0, p1}, Lio/netty/channel/CombinedChannelDuplexHandler;-><init>(Lio/netty/channel/ChannelInboundHandler;Lio/netty/channel/ChannelOutboundHandler;)V

    return-void
.end method
