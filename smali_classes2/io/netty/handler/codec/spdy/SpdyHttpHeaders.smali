.class public final Lio/netty/handler/codec/spdy/SpdyHttpHeaders;
.super Ljava/lang/Object;
.source "SpdyHttpHeaders.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/netty/handler/codec/spdy/SpdyHttpHeaders$Names;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAssociatedToStreamId(Lio/netty/handler/codec/http/HttpMessage;)I
    .locals 2

    const-string v0, "x-spdy-associated-to-stream-id"

    const/4 v1, 0x0

    .line 89
    invoke-static {p0, v0, v1}, Lio/netty/handler/codec/http/HttpHeaders;->getIntHeader(Lio/netty/handler/codec/http/HttpMessage;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static getPriority(Lio/netty/handler/codec/http/HttpMessage;)B
    .locals 2

    const-string v0, "x-spdy-priority"

    const/4 v1, 0x0

    .line 113
    invoke-static {p0, v0, v1}, Lio/netty/handler/codec/http/HttpHeaders;->getIntHeader(Lio/netty/handler/codec/http/HttpMessage;Ljava/lang/String;I)I

    move-result p0

    int-to-byte p0, p0

    return p0
.end method

.method public static getScheme(Lio/netty/handler/codec/http/HttpMessage;)Ljava/lang/String;
    .locals 1

    .line 134
    invoke-interface {p0}, Lio/netty/handler/codec/http/HttpMessage;->headers()Lio/netty/handler/codec/http/HttpHeaders;

    move-result-object p0

    const-string v0, "x-spdy-scheme"

    invoke-virtual {p0, v0}, Lio/netty/handler/codec/http/HttpHeaders;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getStreamId(Lio/netty/handler/codec/http/HttpMessage;)I
    .locals 1

    const-string v0, "x-spdy-stream-id"

    .line 65
    invoke-static {p0, v0}, Lio/netty/handler/codec/http/HttpHeaders;->getIntHeader(Lio/netty/handler/codec/http/HttpMessage;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static removeAssociatedToStreamId(Lio/netty/handler/codec/http/HttpMessage;)V
    .locals 1

    .line 79
    invoke-interface {p0}, Lio/netty/handler/codec/http/HttpMessage;->headers()Lio/netty/handler/codec/http/HttpHeaders;

    move-result-object p0

    const-string v0, "x-spdy-associated-to-stream-id"

    invoke-virtual {p0, v0}, Lio/netty/handler/codec/http/HttpHeaders;->remove(Ljava/lang/String;)Lio/netty/handler/codec/http/HttpHeaders;

    return-void
.end method

.method public static removePriority(Lio/netty/handler/codec/http/HttpMessage;)V
    .locals 1

    .line 103
    invoke-interface {p0}, Lio/netty/handler/codec/http/HttpMessage;->headers()Lio/netty/handler/codec/http/HttpHeaders;

    move-result-object p0

    const-string v0, "x-spdy-priority"

    invoke-virtual {p0, v0}, Lio/netty/handler/codec/http/HttpHeaders;->remove(Ljava/lang/String;)Lio/netty/handler/codec/http/HttpHeaders;

    return-void
.end method

.method public static removeScheme(Lio/netty/handler/codec/http/HttpMessage;)V
    .locals 1

    .line 127
    invoke-interface {p0}, Lio/netty/handler/codec/http/HttpMessage;->headers()Lio/netty/handler/codec/http/HttpHeaders;

    move-result-object p0

    const-string v0, "x-spdy-scheme"

    invoke-virtual {p0, v0}, Lio/netty/handler/codec/http/HttpHeaders;->remove(Ljava/lang/String;)Lio/netty/handler/codec/http/HttpHeaders;

    return-void
.end method

.method public static removeStreamId(Lio/netty/handler/codec/http/HttpMessage;)V
    .locals 1

    .line 58
    invoke-interface {p0}, Lio/netty/handler/codec/http/HttpMessage;->headers()Lio/netty/handler/codec/http/HttpHeaders;

    move-result-object p0

    const-string v0, "x-spdy-stream-id"

    invoke-virtual {p0, v0}, Lio/netty/handler/codec/http/HttpHeaders;->remove(Ljava/lang/String;)Lio/netty/handler/codec/http/HttpHeaders;

    return-void
.end method

.method public static setAssociatedToStreamId(Lio/netty/handler/codec/http/HttpMessage;I)V
    .locals 1

    const-string v0, "x-spdy-associated-to-stream-id"

    .line 96
    invoke-static {p0, v0, p1}, Lio/netty/handler/codec/http/HttpHeaders;->setIntHeader(Lio/netty/handler/codec/http/HttpMessage;Ljava/lang/String;I)V

    return-void
.end method

.method public static setPriority(Lio/netty/handler/codec/http/HttpMessage;B)V
    .locals 1

    const-string v0, "x-spdy-priority"

    .line 120
    invoke-static {p0, v0, p1}, Lio/netty/handler/codec/http/HttpHeaders;->setIntHeader(Lio/netty/handler/codec/http/HttpMessage;Ljava/lang/String;I)V

    return-void
.end method

.method public static setScheme(Lio/netty/handler/codec/http/HttpMessage;Ljava/lang/String;)V
    .locals 1

    .line 141
    invoke-interface {p0}, Lio/netty/handler/codec/http/HttpMessage;->headers()Lio/netty/handler/codec/http/HttpHeaders;

    move-result-object p0

    const-string v0, "x-spdy-scheme"

    invoke-virtual {p0, v0, p1}, Lio/netty/handler/codec/http/HttpHeaders;->set(Ljava/lang/String;Ljava/lang/Object;)Lio/netty/handler/codec/http/HttpHeaders;

    return-void
.end method

.method public static setStreamId(Lio/netty/handler/codec/http/HttpMessage;I)V
    .locals 1

    const-string v0, "x-spdy-stream-id"

    .line 72
    invoke-static {p0, v0, p1}, Lio/netty/handler/codec/http/HttpHeaders;->setIntHeader(Lio/netty/handler/codec/http/HttpMessage;Ljava/lang/String;I)V

    return-void
.end method
