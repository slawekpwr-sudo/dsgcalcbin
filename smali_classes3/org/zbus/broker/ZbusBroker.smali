.class public Lorg/zbus/broker/ZbusBroker;
.super Ljava/lang/Object;
.source "ZbusBroker.java"

# interfaces
.implements Lorg/zbus/broker/Broker;


# instance fields
.field private support:Lorg/zbus/broker/Broker;


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    new-instance v0, Lorg/zbus/broker/BrokerConfig;

    invoke-direct {v0}, Lorg/zbus/broker/BrokerConfig;-><init>()V

    invoke-direct {p0, v0}, Lorg/zbus/broker/ZbusBroker;-><init>(Lorg/zbus/broker/BrokerConfig;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    new-instance v0, Lorg/zbus/broker/BrokerConfig;

    invoke-direct {v0, p1}, Lorg/zbus/broker/BrokerConfig;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lorg/zbus/broker/ZbusBroker;-><init>(Lorg/zbus/broker/BrokerConfig;)V

    return-void
.end method

.method public constructor <init>(Lorg/zbus/broker/BrokerConfig;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    invoke-virtual {p1}, Lorg/zbus/broker/BrokerConfig;->getBrokerAddress()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 43
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "jvm"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 58
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "["

    .line 60
    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    const-string v1, "]"

    .line 61
    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 62
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {v0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    goto :goto_0

    .line 65
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " broker address invalid"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    :goto_0
    const-string v2, ","

    .line 68
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, ";"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    :cond_3
    const/4 v1, 0x1

    .line 71
    :cond_4
    invoke-virtual {p1, v0}, Lorg/zbus/broker/BrokerConfig;->setBrokerAddress(Ljava/lang/String;)V

    if-eqz v1, :cond_5

    .line 73
    new-instance v0, Lorg/zbus/broker/HaBroker;

    invoke-direct {v0, p1}, Lorg/zbus/broker/HaBroker;-><init>(Lorg/zbus/broker/BrokerConfig;)V

    iput-object v0, p0, Lorg/zbus/broker/ZbusBroker;->support:Lorg/zbus/broker/Broker;

    goto :goto_1

    .line 75
    :cond_5
    new-instance v0, Lorg/zbus/broker/SingleBroker;

    invoke-direct {v0, p1}, Lorg/zbus/broker/SingleBroker;-><init>(Lorg/zbus/broker/BrokerConfig;)V

    iput-object v0, p0, Lorg/zbus/broker/ZbusBroker;->support:Lorg/zbus/broker/Broker;

    :goto_1
    return-void

    .line 44
    :cond_6
    :goto_2
    invoke-virtual {p1}, Lorg/zbus/broker/BrokerConfig;->getMqServer()Lorg/zbus/mq/server/MqServer;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 45
    new-instance v0, Lorg/zbus/broker/JvmBroker;

    invoke-virtual {p1}, Lorg/zbus/broker/BrokerConfig;->getMqServer()Lorg/zbus/mq/server/MqServer;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/zbus/broker/JvmBroker;-><init>(Lorg/zbus/mq/server/MqServer;)V

    iput-object v0, p0, Lorg/zbus/broker/ZbusBroker;->support:Lorg/zbus/broker/Broker;

    goto :goto_3

    .line 47
    :cond_7
    invoke-virtual {p1}, Lorg/zbus/broker/BrokerConfig;->getMqServerConfig()Lorg/zbus/mq/server/MqServerConfig;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 48
    invoke-virtual {p1}, Lorg/zbus/broker/BrokerConfig;->getMqServerConfig()Lorg/zbus/mq/server/MqServerConfig;

    move-result-object v0

    invoke-virtual {v0}, Lorg/zbus/mq/server/MqServerConfig;->getEventDriver()Lorg/zbus/net/IoDriver;

    move-result-object v0

    if-nez v0, :cond_8

    .line 49
    invoke-virtual {p1}, Lorg/zbus/broker/BrokerConfig;->getMqServerConfig()Lorg/zbus/mq/server/MqServerConfig;

    move-result-object v0

    invoke-virtual {p1}, Lorg/zbus/broker/BrokerConfig;->getEventDriver()Lorg/zbus/net/IoDriver;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/zbus/mq/server/MqServerConfig;->setEventDriver(Lorg/zbus/net/IoDriver;)V

    .line 51
    :cond_8
    new-instance v0, Lorg/zbus/broker/JvmBroker;

    invoke-virtual {p1}, Lorg/zbus/broker/BrokerConfig;->getMqServerConfig()Lorg/zbus/mq/server/MqServerConfig;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/zbus/broker/JvmBroker;-><init>(Lorg/zbus/mq/server/MqServerConfig;)V

    iput-object v0, p0, Lorg/zbus/broker/ZbusBroker;->support:Lorg/zbus/broker/Broker;

    goto :goto_3

    .line 53
    :cond_9
    new-instance p1, Lorg/zbus/broker/JvmBroker;

    invoke-direct {p1}, Lorg/zbus/broker/JvmBroker;-><init>()V

    iput-object p1, p0, Lorg/zbus/broker/ZbusBroker;->support:Lorg/zbus/broker/Broker;

    :goto_3
    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    iget-object v0, p0, Lorg/zbus/broker/ZbusBroker;->support:Lorg/zbus/broker/Broker;

    invoke-interface {v0}, Lorg/zbus/broker/Broker;->close()V

    return-void
.end method

.method public closeInvoker(Lorg/zbus/net/http/Message$MessageInvoker;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    iget-object v0, p0, Lorg/zbus/broker/ZbusBroker;->support:Lorg/zbus/broker/Broker;

    invoke-interface {v0, p1}, Lorg/zbus/broker/Broker;->closeInvoker(Lorg/zbus/net/http/Message$MessageInvoker;)V

    return-void
.end method

.method public getInvoker(Lorg/zbus/broker/Broker$BrokerHint;)Lorg/zbus/net/http/Message$MessageInvoker;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    iget-object v0, p0, Lorg/zbus/broker/ZbusBroker;->support:Lorg/zbus/broker/Broker;

    invoke-interface {v0, p1}, Lorg/zbus/broker/Broker;->getInvoker(Lorg/zbus/broker/Broker$BrokerHint;)Lorg/zbus/net/http/Message$MessageInvoker;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invokeAsync(Ljava/lang/Object;Lorg/zbus/net/Sync$ResultCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/broker/ZbusBroker;->invokeAsync(Lorg/zbus/net/http/Message;Lorg/zbus/net/Sync$ResultCallback;)V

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

    .line 86
    iget-object v0, p0, Lorg/zbus/broker/ZbusBroker;->support:Lorg/zbus/broker/Broker;

    invoke-interface {v0, p1, p2}, Lorg/zbus/broker/Broker;->invokeAsync(Ljava/lang/Object;Lorg/zbus/net/Sync$ResultCallback;)V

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

    .line 21
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1}, Lorg/zbus/broker/ZbusBroker;->invokeSync(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;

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

    .line 21
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/broker/ZbusBroker;->invokeSync(Lorg/zbus/net/http/Message;I)Lorg/zbus/net/http/Message;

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

    .line 106
    iget-object v0, p0, Lorg/zbus/broker/ZbusBroker;->support:Lorg/zbus/broker/Broker;

    invoke-interface {v0, p1}, Lorg/zbus/broker/Broker;->invokeSync(Ljava/lang/Object;)Ljava/lang/Object;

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

    .line 81
    iget-object v0, p0, Lorg/zbus/broker/ZbusBroker;->support:Lorg/zbus/broker/Broker;

    invoke-interface {v0, p1, p2}, Lorg/zbus/broker/Broker;->invokeSync(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zbus/net/http/Message;

    return-object p1
.end method
