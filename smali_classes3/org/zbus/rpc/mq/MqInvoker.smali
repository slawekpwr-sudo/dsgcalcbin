.class public Lorg/zbus/rpc/mq/MqInvoker;
.super Ljava/lang/Object;
.source "MqInvoker.java"

# interfaces
.implements Lorg/zbus/net/http/Message$MessageInvoker;


# instance fields
.field private final accessToken:Ljava/lang/String;

.field private final messageInvoker:Lorg/zbus/net/http/Message$MessageInvoker;

.field private final mq:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lorg/zbus/net/http/Message$MessageInvoker;Ljava/lang/String;)V
    .locals 1

    const-string v0, ""

    .line 22
    invoke-direct {p0, p1, p2, v0}, Lorg/zbus/rpc/mq/MqInvoker;-><init>(Lorg/zbus/net/http/Message$MessageInvoker;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lorg/zbus/net/http/Message$MessageInvoker;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object p1, p0, Lorg/zbus/rpc/mq/MqInvoker;->messageInvoker:Lorg/zbus/net/http/Message$MessageInvoker;

    .line 17
    iput-object p2, p0, Lorg/zbus/rpc/mq/MqInvoker;->mq:Ljava/lang/String;

    .line 18
    iput-object p3, p0, Lorg/zbus/rpc/mq/MqInvoker;->accessToken:Ljava/lang/String;

    return-void
.end method

.method private fillBrokerMessage(Lorg/zbus/net/http/Message;)V
    .locals 2

    const-string v0, "produce"

    .line 26
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    const/4 v0, 0x0

    .line 27
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setAck(Z)V

    .line 28
    iget-object v0, p0, Lorg/zbus/rpc/mq/MqInvoker;->mq:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setMq(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 29
    iget-object v0, p0, Lorg/zbus/rpc/mq/MqInvoker;->accessToken:Ljava/lang/String;

    const-string v1, "token"

    invoke-virtual {p1, v1, v0}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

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

    .line 10
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/rpc/mq/MqInvoker;->invokeAsync(Lorg/zbus/net/http/Message;Lorg/zbus/net/Sync$ResultCallback;)V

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

    .line 42
    invoke-direct {p0, p1}, Lorg/zbus/rpc/mq/MqInvoker;->fillBrokerMessage(Lorg/zbus/net/http/Message;)V

    .line 43
    iget-object v0, p0, Lorg/zbus/rpc/mq/MqInvoker;->messageInvoker:Lorg/zbus/net/http/Message$MessageInvoker;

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

    .line 10
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1}, Lorg/zbus/rpc/mq/MqInvoker;->invokeSync(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;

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

    .line 10
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/rpc/mq/MqInvoker;->invokeSync(Lorg/zbus/net/http/Message;I)Lorg/zbus/net/http/Message;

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

    .line 48
    invoke-direct {p0, p1}, Lorg/zbus/rpc/mq/MqInvoker;->fillBrokerMessage(Lorg/zbus/net/http/Message;)V

    .line 49
    iget-object v0, p0, Lorg/zbus/rpc/mq/MqInvoker;->messageInvoker:Lorg/zbus/net/http/Message$MessageInvoker;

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

    .line 35
    invoke-direct {p0, p1}, Lorg/zbus/rpc/mq/MqInvoker;->fillBrokerMessage(Lorg/zbus/net/http/Message;)V

    .line 36
    iget-object v0, p0, Lorg/zbus/rpc/mq/MqInvoker;->messageInvoker:Lorg/zbus/net/http/Message$MessageInvoker;

    invoke-interface {v0, p1, p2}, Lorg/zbus/net/http/Message$MessageInvoker;->invokeSync(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zbus/net/http/Message;

    return-object p1
.end method
