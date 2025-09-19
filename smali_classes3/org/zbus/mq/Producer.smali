.class public Lorg/zbus/mq/Producer;
.super Lorg/zbus/mq/MqAdmin;
.source "Producer.java"


# direct methods
.method public varargs constructor <init>(Lorg/zbus/broker/Broker;Ljava/lang/String;[Lorg/zbus/mq/Protocol$MqMode;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2, p3}, Lorg/zbus/mq/MqAdmin;-><init>(Lorg/zbus/broker/Broker;Ljava/lang/String;[Lorg/zbus/mq/Protocol$MqMode;)V

    return-void
.end method

.method public constructor <init>(Lorg/zbus/mq/MqConfig;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Lorg/zbus/mq/MqAdmin;-><init>(Lorg/zbus/mq/MqConfig;)V

    return-void
.end method

.method private fillCommonHeaders(Lorg/zbus/net/http/Message;)V
    .locals 2

    const-string v0, "produce"

    .line 43
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 44
    iget-object v0, p0, Lorg/zbus/mq/Producer;->mq:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setMq(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 45
    iget-object v0, p0, Lorg/zbus/mq/Producer;->accessToken:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/zbus/mq/Producer;->accessToken:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "token"

    .line 46
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    .line 47
    iget-object v1, p0, Lorg/zbus/mq/Producer;->accessToken:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public sendAsync(Lorg/zbus/net/http/Message;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 58
    invoke-virtual {p0, p1, v0}, Lorg/zbus/mq/Producer;->sendAsync(Lorg/zbus/net/http/Message;Lorg/zbus/net/Sync$ResultCallback;)V

    return-void
.end method

.method public sendAsync(Lorg/zbus/net/http/Message;Lorg/zbus/net/Sync$ResultCallback;)V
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

    .line 53
    invoke-direct {p0, p1}, Lorg/zbus/mq/Producer;->fillCommonHeaders(Lorg/zbus/net/http/Message;)V

    .line 54
    iget-object v0, p0, Lorg/zbus/mq/Producer;->broker:Lorg/zbus/broker/Broker;

    invoke-interface {v0, p1, p2}, Lorg/zbus/broker/Broker;->invokeAsync(Ljava/lang/Object;Lorg/zbus/net/Sync$ResultCallback;)V

    return-void
.end method

.method public sendSync(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const/16 v0, 0x2710

    .line 67
    invoke-virtual {p0, p1, v0}, Lorg/zbus/mq/Producer;->sendSync(Lorg/zbus/net/http/Message;I)Lorg/zbus/net/http/Message;

    move-result-object p1

    return-object p1
.end method

.method public sendSync(Lorg/zbus/net/http/Message;I)Lorg/zbus/net/http/Message;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 62
    invoke-direct {p0, p1}, Lorg/zbus/mq/Producer;->fillCommonHeaders(Lorg/zbus/net/http/Message;)V

    .line 63
    iget-object v0, p0, Lorg/zbus/mq/Producer;->broker:Lorg/zbus/broker/Broker;

    invoke-interface {v0, p1, p2}, Lorg/zbus/broker/Broker;->invokeSync(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zbus/net/http/Message;

    return-object p1
.end method
