.class public Lorg/zbus/rpc/direct/HaInvoker;
.super Ljava/lang/Object;
.source "HaInvoker.java"

# interfaces
.implements Lorg/zbus/net/http/Message$MessageInvoker;


# instance fields
.field private final entryId:Ljava/lang/String;

.field private final messageInvoker:Lorg/zbus/net/http/Message$MessageInvoker;


# direct methods
.method public constructor <init>(Lorg/zbus/net/http/Message$MessageInvoker;Ljava/lang/String;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lorg/zbus/rpc/direct/HaInvoker;->messageInvoker:Lorg/zbus/net/http/Message$MessageInvoker;

    .line 15
    iput-object p2, p0, Lorg/zbus/rpc/direct/HaInvoker;->entryId:Ljava/lang/String;

    return-void
.end method

.method private prepare(Lorg/zbus/net/http/Message;)V
    .locals 1

    .line 19
    iget-object v0, p0, Lorg/zbus/rpc/direct/HaInvoker;->entryId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setMq(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    return-void
.end method


# virtual methods
.method public bridge synthetic invokeAsync(Ljava/lang/Object;Lorg/zbus/net/Sync$ResultCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 9
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/rpc/direct/HaInvoker;->invokeAsync(Lorg/zbus/net/http/Message;Lorg/zbus/net/Sync$ResultCallback;)V

    return-void
.end method

.method public invokeAsync(Lorg/zbus/net/http/Message;Lorg/zbus/net/Sync$ResultCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zbus/net/http/Message;",
            "Lorg/zbus/net/Sync$ResultCallback<",
            "Lorg/zbus/net/http/Message;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    invoke-direct {p0, p1}, Lorg/zbus/rpc/direct/HaInvoker;->prepare(Lorg/zbus/net/http/Message;)V

    .line 33
    iget-object v0, p0, Lorg/zbus/rpc/direct/HaInvoker;->messageInvoker:Lorg/zbus/net/http/Message$MessageInvoker;

    invoke-interface {v0, p1, p2}, Lorg/zbus/net/http/Message$MessageInvoker;->invokeAsync(Ljava/lang/Object;Lorg/zbus/net/Sync$ResultCallback;)V

    return-void
.end method

.method public bridge synthetic invokeSync(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 9
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1}, Lorg/zbus/rpc/direct/HaInvoker;->invokeSync(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invokeSync(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 9
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/rpc/direct/HaInvoker;->invokeSync(Lorg/zbus/net/http/Message;I)Lorg/zbus/net/http/Message;

    move-result-object p1

    return-object p1
.end method

.method public invokeSync(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 38
    invoke-direct {p0, p1}, Lorg/zbus/rpc/direct/HaInvoker;->prepare(Lorg/zbus/net/http/Message;)V

    .line 39
    iget-object v0, p0, Lorg/zbus/rpc/direct/HaInvoker;->messageInvoker:Lorg/zbus/net/http/Message$MessageInvoker;

    invoke-interface {v0, p1}, Lorg/zbus/net/http/Message$MessageInvoker;->invokeSync(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zbus/net/http/Message;

    return-object p1
.end method

.method public invokeSync(Lorg/zbus/net/http/Message;I)Lorg/zbus/net/http/Message;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 25
    invoke-direct {p0, p1}, Lorg/zbus/rpc/direct/HaInvoker;->prepare(Lorg/zbus/net/http/Message;)V

    .line 26
    iget-object v0, p0, Lorg/zbus/rpc/direct/HaInvoker;->messageInvoker:Lorg/zbus/net/http/Message$MessageInvoker;

    invoke-interface {v0, p1, p2}, Lorg/zbus/net/http/Message$MessageInvoker;->invokeSync(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zbus/net/http/Message;

    return-object p1
.end method
