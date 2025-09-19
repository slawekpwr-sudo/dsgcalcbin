.class public Lorg/zbus/broker/HaBroker;
.super Ljava/lang/Object;
.source "HaBroker.java"

# interfaces
.implements Lorg/zbus/broker/Broker;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zbus/broker/HaBroker$BrokerSelector;
    }
.end annotation


# static fields
.field private static final log:Lorg/zbus/kit/log/Logger;


# instance fields
.field brokerSelector:Lorg/zbus/broker/HaBroker$BrokerSelector;

.field final ownBrokerSelector:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 38
    const-class v0, Lorg/zbus/broker/HaBroker;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/broker/HaBroker;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public constructor <init>(Lorg/zbus/broker/BrokerConfig;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iget-object v0, p1, Lorg/zbus/broker/BrokerConfig;->brokerSelector:Lorg/zbus/broker/HaBroker$BrokerSelector;

    iput-object v0, p0, Lorg/zbus/broker/HaBroker;->brokerSelector:Lorg/zbus/broker/HaBroker$BrokerSelector;

    .line 45
    iget-object v0, p0, Lorg/zbus/broker/HaBroker;->brokerSelector:Lorg/zbus/broker/HaBroker$BrokerSelector;

    if-nez v0, :cond_0

    .line 46
    new-instance v0, Lorg/zbus/broker/ha/DefaultBrokerSelector;

    invoke-direct {v0, p1}, Lorg/zbus/broker/ha/DefaultBrokerSelector;-><init>(Lorg/zbus/broker/BrokerConfig;)V

    iput-object v0, p0, Lorg/zbus/broker/HaBroker;->brokerSelector:Lorg/zbus/broker/HaBroker$BrokerSelector;

    const/4 p1, 0x1

    .line 47
    iput-boolean p1, p0, Lorg/zbus/broker/HaBroker;->ownBrokerSelector:Z

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 49
    iput-boolean p1, p0, Lorg/zbus/broker/HaBroker;->ownBrokerSelector:Z

    :goto_0
    return-void
.end method

.method public constructor <init>(Lorg/zbus/broker/HaBroker$BrokerSelector;Lorg/zbus/broker/BrokerConfig;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Lorg/zbus/broker/HaBroker;->brokerSelector:Lorg/zbus/broker/HaBroker$BrokerSelector;

    const/4 p1, 0x0

    .line 55
    iput-boolean p1, p0, Lorg/zbus/broker/HaBroker;->ownBrokerSelector:Z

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

    .line 111
    iget-boolean v0, p0, Lorg/zbus/broker/HaBroker;->ownBrokerSelector:Z

    if-eqz v0, :cond_0

    .line 112
    iget-object v0, p0, Lorg/zbus/broker/HaBroker;->brokerSelector:Lorg/zbus/broker/HaBroker$BrokerSelector;

    invoke-interface {v0}, Lorg/zbus/broker/HaBroker$BrokerSelector;->close()V

    :cond_0
    return-void
.end method

.method public closeInvoker(Lorg/zbus/net/http/Message$MessageInvoker;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    instance-of v0, p1, Lorg/zbus/net/http/MessageClient;

    if-eqz v0, :cond_1

    .line 73
    check-cast p1, Lorg/zbus/net/http/MessageClient;

    .line 74
    iget-object v0, p0, Lorg/zbus/broker/HaBroker;->brokerSelector:Lorg/zbus/broker/HaBroker$BrokerSelector;

    invoke-interface {v0, p1}, Lorg/zbus/broker/HaBroker$BrokerSelector;->selectByClient(Lorg/zbus/net/http/MessageClient;)Lorg/zbus/broker/Broker;

    move-result-object v0

    if-nez v0, :cond_0

    .line 76
    sget-object v0, Lorg/zbus/broker/HaBroker;->log:Lorg/zbus/kit/log/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Missing broker for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/zbus/kit/log/Logger;->warn(Ljava/lang/String;)V

    .line 77
    invoke-virtual {p1}, Lorg/zbus/net/http/MessageClient;->close()V

    goto :goto_0

    .line 79
    :cond_0
    invoke-interface {v0, p1}, Lorg/zbus/broker/Broker;->closeInvoker(Lorg/zbus/net/http/Message$MessageInvoker;)V

    :goto_0
    return-void

    .line 70
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "client should be instance of MessageClient"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getInvoker(Lorg/zbus/broker/Broker$BrokerHint;)Lorg/zbus/net/http/Message$MessageInvoker;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 60
    iget-object v0, p0, Lorg/zbus/broker/HaBroker;->brokerSelector:Lorg/zbus/broker/HaBroker$BrokerSelector;

    invoke-interface {v0, p1}, Lorg/zbus/broker/HaBroker$BrokerSelector;->selectByBrokerHint(Lorg/zbus/broker/Broker$BrokerHint;)Lorg/zbus/broker/Broker;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 64
    invoke-interface {v0, p1}, Lorg/zbus/broker/Broker;->getInvoker(Lorg/zbus/broker/Broker$BrokerHint;)Lorg/zbus/net/http/Message$MessageInvoker;

    move-result-object p1

    return-object p1

    .line 62
    :cond_0
    new-instance v0, Lorg/zbus/broker/BrokerException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Missing broker for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/zbus/broker/BrokerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public bridge synthetic invokeAsync(Ljava/lang/Object;Lorg/zbus/net/Sync$ResultCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 37
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/broker/HaBroker;->invokeAsync(Lorg/zbus/net/http/Message;Lorg/zbus/net/Sync$ResultCallback;)V

    return-void
.end method

.method public invokeAsync(Lorg/zbus/net/http/Message;Lorg/zbus/net/Sync$ResultCallback;)V
    .locals 2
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

    .line 100
    iget-object v0, p0, Lorg/zbus/broker/HaBroker;->brokerSelector:Lorg/zbus/broker/HaBroker$BrokerSelector;

    invoke-interface {v0, p1}, Lorg/zbus/broker/HaBroker$BrokerSelector;->selectByRequestMsg(Lorg/zbus/net/http/Message;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 101
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_1

    .line 104
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/broker/Broker;

    .line 105
    invoke-interface {v1, p1, p2}, Lorg/zbus/broker/Broker;->invokeAsync(Ljava/lang/Object;Lorg/zbus/net/Sync$ResultCallback;)V

    goto :goto_0

    :cond_0
    return-void

    .line 102
    :cond_1
    new-instance p2, Lorg/zbus/broker/BrokerException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Missing broker for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/zbus/broker/BrokerException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public bridge synthetic invokeSync(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 37
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1}, Lorg/zbus/broker/HaBroker;->invokeSync(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;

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

    .line 37
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/broker/HaBroker;->invokeSync(Lorg/zbus/net/http/Message;I)Lorg/zbus/net/http/Message;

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

    const/16 v0, 0x2710

    .line 118
    invoke-virtual {p0, p1, v0}, Lorg/zbus/broker/HaBroker;->invokeSync(Lorg/zbus/net/http/Message;I)Lorg/zbus/net/http/Message;

    move-result-object p1

    return-object p1
.end method

.method public invokeSync(Lorg/zbus/net/http/Message;I)Lorg/zbus/net/http/Message;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lorg/zbus/broker/HaBroker;->brokerSelector:Lorg/zbus/broker/HaBroker$BrokerSelector;

    invoke-interface {v0, p1}, Lorg/zbus/broker/HaBroker$BrokerSelector;->selectByRequestMsg(Lorg/zbus/net/http/Message;)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 87
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    .line 91
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/broker/Broker;

    .line 92
    invoke-interface {v1, p1, p2}, Lorg/zbus/broker/Broker;->invokeSync(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/net/http/Message;

    goto :goto_0

    :cond_0
    return-object v1

    .line 88
    :cond_1
    new-instance p2, Lorg/zbus/broker/BrokerException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Missing broker for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/zbus/broker/BrokerException;-><init>(Ljava/lang/String;)V

    throw p2
.end method
