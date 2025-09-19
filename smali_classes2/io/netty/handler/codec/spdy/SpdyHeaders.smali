.class public abstract Lio/netty/handler/codec/spdy/SpdyHeaders;
.super Ljava/lang/Object;
.source "SpdyHeaders.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/netty/handler/codec/spdy/SpdyHeaders$HttpNames;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Ljava/util/Map$Entry<",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation


# static fields
.field public static final EMPTY_HEADERS:Lio/netty/handler/codec/spdy/SpdyHeaders;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    new-instance v0, Lio/netty/handler/codec/spdy/SpdyHeaders$1;

    invoke-direct {v0}, Lio/netty/handler/codec/spdy/SpdyHeaders$1;-><init>()V

    sput-object v0, Lio/netty/handler/codec/spdy/SpdyHeaders;->EMPTY_HEADERS:Lio/netty/handler/codec/spdy/SpdyHeaders;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addHeader(Lio/netty/handler/codec/spdy/SpdyHeadersFrame;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 181
    invoke-interface {p0}, Lio/netty/handler/codec/spdy/SpdyHeadersFrame;->headers()Lio/netty/handler/codec/spdy/SpdyHeaders;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lio/netty/handler/codec/spdy/SpdyHeaders;->add(Ljava/lang/String;Ljava/lang/Object;)Lio/netty/handler/codec/spdy/SpdyHeaders;

    return-void
.end method

.method public static getHeader(Lio/netty/handler/codec/spdy/SpdyHeadersFrame;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 142
    invoke-interface {p0}, Lio/netty/handler/codec/spdy/SpdyHeadersFrame;->headers()Lio/netty/handler/codec/spdy/SpdyHeaders;

    move-result-object p0

    invoke-virtual {p0, p1}, Lio/netty/handler/codec/spdy/SpdyHeaders;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getHeader(Lio/netty/handler/codec/spdy/SpdyHeadersFrame;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 154
    invoke-interface {p0}, Lio/netty/handler/codec/spdy/SpdyHeadersFrame;->headers()Lio/netty/handler/codec/spdy/SpdyHeaders;

    move-result-object p0

    invoke-virtual {p0, p1}, Lio/netty/handler/codec/spdy/SpdyHeaders;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    return-object p2

    :cond_0
    return-object p0
.end method

.method public static getHost(Lio/netty/handler/codec/spdy/SpdyHeadersFrame;)Ljava/lang/String;
    .locals 1

    .line 195
    invoke-interface {p0}, Lio/netty/handler/codec/spdy/SpdyHeadersFrame;->headers()Lio/netty/handler/codec/spdy/SpdyHeaders;

    move-result-object p0

    const-string v0, ":host"

    invoke-virtual {p0, v0}, Lio/netty/handler/codec/spdy/SpdyHeaders;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getMethod(ILio/netty/handler/codec/spdy/SpdyHeadersFrame;)Lio/netty/handler/codec/http/HttpMethod;
    .locals 0

    .line 217
    :try_start_0
    invoke-interface {p1}, Lio/netty/handler/codec/spdy/SpdyHeadersFrame;->headers()Lio/netty/handler/codec/spdy/SpdyHeaders;

    move-result-object p0

    const-string p1, ":method"

    invoke-virtual {p0, p1}, Lio/netty/handler/codec/spdy/SpdyHeaders;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/netty/handler/codec/http/HttpMethod;->valueOf(Ljava/lang/String;)Lio/netty/handler/codec/http/HttpMethod;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getScheme(ILio/netty/handler/codec/spdy/SpdyHeadersFrame;)Ljava/lang/String;
    .locals 0

    .line 241
    invoke-interface {p1}, Lio/netty/handler/codec/spdy/SpdyHeadersFrame;->headers()Lio/netty/handler/codec/spdy/SpdyHeaders;

    move-result-object p0

    const-string p1, ":scheme"

    invoke-virtual {p0, p1}, Lio/netty/handler/codec/spdy/SpdyHeaders;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getStatus(ILio/netty/handler/codec/spdy/SpdyHeadersFrame;)Lio/netty/handler/codec/http/HttpResponseStatus;
    .locals 2

    .line 263
    :try_start_0
    invoke-interface {p1}, Lio/netty/handler/codec/spdy/SpdyHeadersFrame;->headers()Lio/netty/handler/codec/spdy/SpdyHeaders;

    move-result-object p0

    const-string p1, ":status"

    invoke-virtual {p0, p1}, Lio/netty/handler/codec/spdy/SpdyHeaders;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x20

    .line 264
    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    .line 266
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Lio/netty/handler/codec/http/HttpResponseStatus;->valueOf(I)Lio/netty/handler/codec/http/HttpResponseStatus;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 v0, 0x0

    .line 268
    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    .line 269
    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 270
    invoke-static {v0}, Lio/netty/handler/codec/http/HttpResponseStatus;->valueOf(I)Lio/netty/handler/codec/http/HttpResponseStatus;

    move-result-object p1

    .line 271
    invoke-virtual {p1}, Lio/netty/handler/codec/http/HttpResponseStatus;->reasonPhrase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object p1

    .line 274
    :cond_1
    new-instance p1, Lio/netty/handler/codec/http/HttpResponseStatus;

    invoke-direct {p1, v0, p0}, Lio/netty/handler/codec/http/HttpResponseStatus;-><init>(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getUrl(ILio/netty/handler/codec/spdy/SpdyHeadersFrame;)Ljava/lang/String;
    .locals 0

    .line 300
    invoke-interface {p1}, Lio/netty/handler/codec/spdy/SpdyHeadersFrame;->headers()Lio/netty/handler/codec/spdy/SpdyHeaders;

    move-result-object p0

    const-string p1, ":path"

    invoke-virtual {p0, p1}, Lio/netty/handler/codec/spdy/SpdyHeaders;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getVersion(ILio/netty/handler/codec/spdy/SpdyHeadersFrame;)Lio/netty/handler/codec/http/HttpVersion;
    .locals 0

    .line 322
    :try_start_0
    invoke-interface {p1}, Lio/netty/handler/codec/spdy/SpdyHeadersFrame;->headers()Lio/netty/handler/codec/spdy/SpdyHeaders;

    move-result-object p0

    const-string p1, ":version"

    invoke-virtual {p0, p1}, Lio/netty/handler/codec/spdy/SpdyHeaders;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lio/netty/handler/codec/http/HttpVersion;->valueOf(Ljava/lang/String;)Lio/netty/handler/codec/http/HttpVersion;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static removeHost(Lio/netty/handler/codec/spdy/SpdyHeadersFrame;)V
    .locals 1

    .line 188
    invoke-interface {p0}, Lio/netty/handler/codec/spdy/SpdyHeadersFrame;->headers()Lio/netty/handler/codec/spdy/SpdyHeaders;

    move-result-object p0

    const-string v0, ":host"

    invoke-virtual {p0, v0}, Lio/netty/handler/codec/spdy/SpdyHeaders;->remove(Ljava/lang/String;)Lio/netty/handler/codec/spdy/SpdyHeaders;

    return-void
.end method

.method public static removeMethod(ILio/netty/handler/codec/spdy/SpdyHeadersFrame;)V
    .locals 0

    .line 209
    invoke-interface {p1}, Lio/netty/handler/codec/spdy/SpdyHeadersFrame;->headers()Lio/netty/handler/codec/spdy/SpdyHeaders;

    move-result-object p0

    const-string p1, ":method"

    invoke-virtual {p0, p1}, Lio/netty/handler/codec/spdy/SpdyHeaders;->remove(Ljava/lang/String;)Lio/netty/handler/codec/spdy/SpdyHeaders;

    return-void
.end method

.method public static removeScheme(ILio/netty/handler/codec/spdy/SpdyHeadersFrame;)V
    .locals 0

    .line 234
    invoke-interface {p1}, Lio/netty/handler/codec/spdy/SpdyHeadersFrame;->headers()Lio/netty/handler/codec/spdy/SpdyHeaders;

    move-result-object p0

    const-string p1, ":scheme"

    invoke-virtual {p0, p1}, Lio/netty/handler/codec/spdy/SpdyHeaders;->remove(Ljava/lang/String;)Lio/netty/handler/codec/spdy/SpdyHeaders;

    return-void
.end method

.method public static removeStatus(ILio/netty/handler/codec/spdy/SpdyHeadersFrame;)V
    .locals 0

    .line 255
    invoke-interface {p1}, Lio/netty/handler/codec/spdy/SpdyHeadersFrame;->headers()Lio/netty/handler/codec/spdy/SpdyHeaders;

    move-result-object p0

    const-string p1, ":status"

    invoke-virtual {p0, p1}, Lio/netty/handler/codec/spdy/SpdyHeaders;->remove(Ljava/lang/String;)Lio/netty/handler/codec/spdy/SpdyHeaders;

    return-void
.end method

.method public static removeUrl(ILio/netty/handler/codec/spdy/SpdyHeadersFrame;)V
    .locals 0

    .line 293
    invoke-interface {p1}, Lio/netty/handler/codec/spdy/SpdyHeadersFrame;->headers()Lio/netty/handler/codec/spdy/SpdyHeaders;

    move-result-object p0

    const-string p1, ":path"

    invoke-virtual {p0, p1}, Lio/netty/handler/codec/spdy/SpdyHeaders;->remove(Ljava/lang/String;)Lio/netty/handler/codec/spdy/SpdyHeaders;

    return-void
.end method

.method public static removeVersion(ILio/netty/handler/codec/spdy/SpdyHeadersFrame;)V
    .locals 0

    .line 314
    invoke-interface {p1}, Lio/netty/handler/codec/spdy/SpdyHeadersFrame;->headers()Lio/netty/handler/codec/spdy/SpdyHeaders;

    move-result-object p0

    const-string p1, ":version"

    invoke-virtual {p0, p1}, Lio/netty/handler/codec/spdy/SpdyHeaders;->remove(Ljava/lang/String;)Lio/netty/handler/codec/spdy/SpdyHeaders;

    return-void
.end method

.method public static setHeader(Lio/netty/handler/codec/spdy/SpdyHeadersFrame;Ljava/lang/String;Ljava/lang/Iterable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/netty/handler/codec/spdy/SpdyHeadersFrame;",
            "Ljava/lang/String;",
            "Ljava/lang/Iterable<",
            "*>;)V"
        }
    .end annotation

    .line 174
    invoke-interface {p0}, Lio/netty/handler/codec/spdy/SpdyHeadersFrame;->headers()Lio/netty/handler/codec/spdy/SpdyHeaders;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lio/netty/handler/codec/spdy/SpdyHeaders;->set(Ljava/lang/String;Ljava/lang/Iterable;)Lio/netty/handler/codec/spdy/SpdyHeaders;

    return-void
.end method

.method public static setHeader(Lio/netty/handler/codec/spdy/SpdyHeadersFrame;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 166
    invoke-interface {p0}, Lio/netty/handler/codec/spdy/SpdyHeadersFrame;->headers()Lio/netty/handler/codec/spdy/SpdyHeaders;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lio/netty/handler/codec/spdy/SpdyHeaders;->set(Ljava/lang/String;Ljava/lang/Object;)Lio/netty/handler/codec/spdy/SpdyHeaders;

    return-void
.end method

.method public static setHost(Lio/netty/handler/codec/spdy/SpdyHeadersFrame;Ljava/lang/String;)V
    .locals 1

    .line 202
    invoke-interface {p0}, Lio/netty/handler/codec/spdy/SpdyHeadersFrame;->headers()Lio/netty/handler/codec/spdy/SpdyHeaders;

    move-result-object p0

    const-string v0, ":host"

    invoke-virtual {p0, v0, p1}, Lio/netty/handler/codec/spdy/SpdyHeaders;->set(Ljava/lang/String;Ljava/lang/Object;)Lio/netty/handler/codec/spdy/SpdyHeaders;

    return-void
.end method

.method public static setMethod(ILio/netty/handler/codec/spdy/SpdyHeadersFrame;Lio/netty/handler/codec/http/HttpMethod;)V
    .locals 0

    .line 227
    invoke-interface {p1}, Lio/netty/handler/codec/spdy/SpdyHeadersFrame;->headers()Lio/netty/handler/codec/spdy/SpdyHeaders;

    move-result-object p0

    invoke-virtual {p2}, Lio/netty/handler/codec/http/HttpMethod;->name()Ljava/lang/String;

    move-result-object p1

    const-string p2, ":method"

    invoke-virtual {p0, p2, p1}, Lio/netty/handler/codec/spdy/SpdyHeaders;->set(Ljava/lang/String;Ljava/lang/Object;)Lio/netty/handler/codec/spdy/SpdyHeaders;

    return-void
.end method

.method public static setScheme(ILio/netty/handler/codec/spdy/SpdyHeadersFrame;Ljava/lang/String;)V
    .locals 0

    .line 248
    invoke-interface {p1}, Lio/netty/handler/codec/spdy/SpdyHeadersFrame;->headers()Lio/netty/handler/codec/spdy/SpdyHeaders;

    move-result-object p0

    const-string p1, ":scheme"

    invoke-virtual {p0, p1, p2}, Lio/netty/handler/codec/spdy/SpdyHeaders;->set(Ljava/lang/String;Ljava/lang/Object;)Lio/netty/handler/codec/spdy/SpdyHeaders;

    return-void
.end method

.method public static setStatus(ILio/netty/handler/codec/spdy/SpdyHeadersFrame;Lio/netty/handler/codec/http/HttpResponseStatus;)V
    .locals 0

    .line 286
    invoke-interface {p1}, Lio/netty/handler/codec/spdy/SpdyHeadersFrame;->headers()Lio/netty/handler/codec/spdy/SpdyHeaders;

    move-result-object p0

    invoke-virtual {p2}, Lio/netty/handler/codec/http/HttpResponseStatus;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, ":status"

    invoke-virtual {p0, p2, p1}, Lio/netty/handler/codec/spdy/SpdyHeaders;->set(Ljava/lang/String;Ljava/lang/Object;)Lio/netty/handler/codec/spdy/SpdyHeaders;

    return-void
.end method

.method public static setUrl(ILio/netty/handler/codec/spdy/SpdyHeadersFrame;Ljava/lang/String;)V
    .locals 0

    .line 307
    invoke-interface {p1}, Lio/netty/handler/codec/spdy/SpdyHeadersFrame;->headers()Lio/netty/handler/codec/spdy/SpdyHeaders;

    move-result-object p0

    const-string p1, ":path"

    invoke-virtual {p0, p1, p2}, Lio/netty/handler/codec/spdy/SpdyHeaders;->set(Ljava/lang/String;Ljava/lang/Object;)Lio/netty/handler/codec/spdy/SpdyHeaders;

    return-void
.end method

.method public static setVersion(ILio/netty/handler/codec/spdy/SpdyHeadersFrame;Lio/netty/handler/codec/http/HttpVersion;)V
    .locals 0

    .line 332
    invoke-interface {p1}, Lio/netty/handler/codec/spdy/SpdyHeadersFrame;->headers()Lio/netty/handler/codec/spdy/SpdyHeaders;

    move-result-object p0

    invoke-virtual {p2}, Lio/netty/handler/codec/http/HttpVersion;->text()Ljava/lang/String;

    move-result-object p1

    const-string p2, ":version"

    invoke-virtual {p0, p2, p1}, Lio/netty/handler/codec/spdy/SpdyHeaders;->set(Ljava/lang/String;Ljava/lang/Object;)Lio/netty/handler/codec/spdy/SpdyHeaders;

    return-void
.end method


# virtual methods
.method public abstract add(Ljava/lang/String;Ljava/lang/Iterable;)Lio/netty/handler/codec/spdy/SpdyHeaders;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Iterable<",
            "*>;)",
            "Lio/netty/handler/codec/spdy/SpdyHeaders;"
        }
    .end annotation
.end method

.method public abstract add(Ljava/lang/String;Ljava/lang/Object;)Lio/netty/handler/codec/spdy/SpdyHeaders;
.end method

.method public abstract clear()Lio/netty/handler/codec/spdy/SpdyHeaders;
.end method

.method public abstract contains(Ljava/lang/String;)Z
.end method

.method public abstract entries()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end method

.method public abstract get(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract getAll(Ljava/lang/String;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract isEmpty()Z
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 337
    invoke-virtual {p0}, Lio/netty/handler/codec/spdy/SpdyHeaders;->entries()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public abstract names()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract remove(Ljava/lang/String;)Lio/netty/handler/codec/spdy/SpdyHeaders;
.end method

.method public abstract set(Ljava/lang/String;Ljava/lang/Iterable;)Lio/netty/handler/codec/spdy/SpdyHeaders;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Iterable<",
            "*>;)",
            "Lio/netty/handler/codec/spdy/SpdyHeaders;"
        }
    .end annotation
.end method

.method public abstract set(Ljava/lang/String;Ljava/lang/Object;)Lio/netty/handler/codec/spdy/SpdyHeaders;
.end method
