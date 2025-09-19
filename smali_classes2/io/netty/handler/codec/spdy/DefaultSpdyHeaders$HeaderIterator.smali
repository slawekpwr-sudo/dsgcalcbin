.class final Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderIterator;
.super Ljava/lang/Object;
.source "DefaultSpdyHeaders.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "HeaderIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Ljava/util/Map$Entry<",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation


# instance fields
.field private current:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

.field final synthetic this$0:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;


# direct methods
.method private constructor <init>(Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;)V
    .locals 0

    .line 302
    iput-object p1, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderIterator;->this$0:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 304
    iget-object p1, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderIterator;->this$0:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;

    invoke-static {p1}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->access$100(Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;)Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    move-result-object p1

    iput-object p1, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderIterator;->current:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    return-void
.end method

.method synthetic constructor <init>(Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$1;)V
    .locals 0

    .line 302
    invoke-direct {p0, p1}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderIterator;-><init>(Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;)V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 2

    .line 308
    iget-object v0, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderIterator;->current:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    iget-object v0, v0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->after:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    iget-object v1, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderIterator;->this$0:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;

    invoke-static {v1}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->access$100(Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;)Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    move-result-object v1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .line 302
    invoke-virtual {p0}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderIterator;->next()Ljava/util/Map$Entry;

    move-result-object v0

    return-object v0
.end method

.method public next()Ljava/util/Map$Entry;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 313
    iget-object v0, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderIterator;->current:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    iget-object v0, v0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->after:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    iput-object v0, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderIterator;->current:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    .line 315
    iget-object v0, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderIterator;->current:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    iget-object v1, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderIterator;->this$0:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;

    invoke-static {v1}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->access$100(Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;)Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 319
    iget-object v0, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderIterator;->current:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    return-object v0

    .line 316
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public remove()V
    .locals 1

    .line 324
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
