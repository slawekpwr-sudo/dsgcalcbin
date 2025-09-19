.class final Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;
.super Ljava/lang/Object;
.source "DefaultSpdyHeaders.java"

# interfaces
.implements Ljava/util/Map$Entry;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "HeaderEntry"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Map$Entry<",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field after:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

.field before:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

.field final hash:I

.field final key:Ljava/lang/String;

.field next:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

.field value:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 335
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 336
    iput p1, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->hash:I

    .line 337
    iput-object p2, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->key:Ljava/lang/String;

    .line 338
    iput-object p3, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->value:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method addBefore(Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;)V
    .locals 0

    .line 347
    iput-object p1, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->after:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    .line 348
    iget-object p1, p1, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->before:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    iput-object p1, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->before:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    .line 349
    iget-object p1, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->before:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    iput-object p0, p1, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->after:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    .line 350
    iget-object p1, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->after:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    iput-object p0, p1, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->before:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    return-void
.end method

.method public bridge synthetic getKey()Ljava/lang/Object;
    .locals 1

    .line 328
    invoke-virtual {p0}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->getKey()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .locals 1

    .line 355
    iget-object v0, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->key:Ljava/lang/String;

    return-object v0
.end method

.method public bridge synthetic getValue()Ljava/lang/Object;
    .locals 1

    .line 328
    invoke-virtual {p0}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->getValue()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getValue()Ljava/lang/String;
    .locals 1

    .line 360
    iget-object v0, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->value:Ljava/lang/String;

    return-object v0
.end method

.method remove()V
    .locals 2

    .line 342
    iget-object v0, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->before:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    iget-object v1, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->after:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    iput-object v1, v0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->after:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    .line 343
    iget-object v1, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->after:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    iput-object v0, v1, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->before:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    return-void
.end method

.method public bridge synthetic setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 328
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->setValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_0

    .line 368
    invoke-static {p1}, Lio/netty/handler/codec/spdy/SpdyCodecUtil;->validateHeaderValue(Ljava/lang/String;)V

    .line 369
    iget-object v0, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->value:Ljava/lang/String;

    .line 370
    iput-object p1, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->value:Ljava/lang/String;

    return-object v0

    .line 366
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "value"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 376
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x3d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->value:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
