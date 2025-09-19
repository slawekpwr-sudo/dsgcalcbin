.class public Lorg/zbus/rpc/mq/ServiceConfig;
.super Lorg/zbus/mq/MqConfig;
.source "ServiceConfig.java"


# instance fields
.field private brokers:[Lorg/zbus/broker/Broker;

.field private consumerCount:I

.field private consumerHandler:Lorg/zbus/mq/Consumer$ConsumerHandler;

.field private consumerHandlerPoolSize:I

.field private consumerHandlerRunInPool:Z

.field private inFlightMessageCount:I

.field private messageProcessor:Lorg/zbus/net/http/Message$MessageProcessor;

.field private verbose:Z


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 43
    invoke-direct {p0}, Lorg/zbus/mq/MqConfig;-><init>()V

    const/4 v0, 0x4

    .line 36
    iput v0, p0, Lorg/zbus/rpc/mq/ServiceConfig;->consumerCount:I

    const/4 v0, 0x1

    .line 37
    iput-boolean v0, p0, Lorg/zbus/rpc/mq/ServiceConfig;->consumerHandlerRunInPool:Z

    const/16 v1, 0x3e8

    .line 38
    iput v1, p0, Lorg/zbus/rpc/mq/ServiceConfig;->consumerHandlerPoolSize:I

    const/16 v1, 0x64

    .line 39
    iput v1, p0, Lorg/zbus/rpc/mq/ServiceConfig;->inFlightMessageCount:I

    const/4 v1, 0x0

    .line 40
    iput-boolean v1, p0, Lorg/zbus/rpc/mq/ServiceConfig;->verbose:Z

    const/4 v2, 0x2

    new-array v2, v2, [Lorg/zbus/mq/Protocol$MqMode;

    .line 44
    sget-object v3, Lorg/zbus/mq/Protocol$MqMode;->MQ:Lorg/zbus/mq/Protocol$MqMode;

    aput-object v3, v2, v1

    sget-object v1, Lorg/zbus/mq/Protocol$MqMode;->RPC:Lorg/zbus/mq/Protocol$MqMode;

    aput-object v1, v2, v0

    invoke-static {v2}, Lorg/zbus/mq/Protocol$MqMode;->intValue([Lorg/zbus/mq/Protocol$MqMode;)I

    move-result v0

    iput v0, p0, Lorg/zbus/rpc/mq/ServiceConfig;->mode:I

    return-void
.end method

.method public varargs constructor <init>([Lorg/zbus/broker/Broker;)V
    .locals 3

    .line 47
    invoke-direct {p0}, Lorg/zbus/mq/MqConfig;-><init>()V

    const/4 v0, 0x4

    .line 36
    iput v0, p0, Lorg/zbus/rpc/mq/ServiceConfig;->consumerCount:I

    const/4 v0, 0x1

    .line 37
    iput-boolean v0, p0, Lorg/zbus/rpc/mq/ServiceConfig;->consumerHandlerRunInPool:Z

    const/16 v1, 0x3e8

    .line 38
    iput v1, p0, Lorg/zbus/rpc/mq/ServiceConfig;->consumerHandlerPoolSize:I

    const/16 v1, 0x64

    .line 39
    iput v1, p0, Lorg/zbus/rpc/mq/ServiceConfig;->inFlightMessageCount:I

    const/4 v1, 0x0

    .line 40
    iput-boolean v1, p0, Lorg/zbus/rpc/mq/ServiceConfig;->verbose:Z

    .line 48
    iput-object p1, p0, Lorg/zbus/rpc/mq/ServiceConfig;->brokers:[Lorg/zbus/broker/Broker;

    .line 49
    array-length v2, p1

    if-lez v2, :cond_0

    .line 50
    aget-object p1, p1, v1

    invoke-virtual {p0, p1}, Lorg/zbus/rpc/mq/ServiceConfig;->setBroker(Lorg/zbus/broker/Broker;)V

    :cond_0
    const/4 p1, 0x2

    new-array p1, p1, [Lorg/zbus/mq/Protocol$MqMode;

    .line 52
    sget-object v2, Lorg/zbus/mq/Protocol$MqMode;->MQ:Lorg/zbus/mq/Protocol$MqMode;

    aput-object v2, p1, v1

    sget-object v1, Lorg/zbus/mq/Protocol$MqMode;->RPC:Lorg/zbus/mq/Protocol$MqMode;

    aput-object v1, p1, v0

    invoke-static {p1}, Lorg/zbus/mq/Protocol$MqMode;->intValue([Lorg/zbus/mq/Protocol$MqMode;)I

    move-result p1

    iput p1, p0, Lorg/zbus/rpc/mq/ServiceConfig;->mode:I

    return-void
.end method


# virtual methods
.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 31
    invoke-virtual {p0}, Lorg/zbus/rpc/mq/ServiceConfig;->clone()Lorg/zbus/rpc/mq/ServiceConfig;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic clone()Lorg/zbus/mq/MqConfig;
    .locals 1

    .line 31
    invoke-virtual {p0}, Lorg/zbus/rpc/mq/ServiceConfig;->clone()Lorg/zbus/rpc/mq/ServiceConfig;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/zbus/rpc/mq/ServiceConfig;
    .locals 1

    .line 134
    invoke-super {p0}, Lorg/zbus/mq/MqConfig;->clone()Lorg/zbus/mq/MqConfig;

    move-result-object v0

    check-cast v0, Lorg/zbus/rpc/mq/ServiceConfig;

    return-object v0
.end method

.method public getBrokers()[Lorg/zbus/broker/Broker;
    .locals 3

    .line 64
    iget-object v0, p0, Lorg/zbus/rpc/mq/ServiceConfig;->brokers:[Lorg/zbus/broker/Broker;

    if-eqz v0, :cond_0

    array-length v0, v0

    if-nez v0, :cond_1

    .line 65
    :cond_0
    invoke-virtual {p0}, Lorg/zbus/rpc/mq/ServiceConfig;->getBroker()Lorg/zbus/broker/Broker;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    new-array v0, v0, [Lorg/zbus/broker/Broker;

    const/4 v1, 0x0

    .line 66
    invoke-virtual {p0}, Lorg/zbus/rpc/mq/ServiceConfig;->getBroker()Lorg/zbus/broker/Broker;

    move-result-object v2

    aput-object v2, v0, v1

    iput-object v0, p0, Lorg/zbus/rpc/mq/ServiceConfig;->brokers:[Lorg/zbus/broker/Broker;

    .line 69
    :cond_1
    iget-object v0, p0, Lorg/zbus/rpc/mq/ServiceConfig;->brokers:[Lorg/zbus/broker/Broker;

    return-object v0
.end method

.method public getConsumerCount()I
    .locals 1

    .line 73
    iget v0, p0, Lorg/zbus/rpc/mq/ServiceConfig;->consumerCount:I

    return v0
.end method

.method public getConsumerHandler()Lorg/zbus/mq/Consumer$ConsumerHandler;
    .locals 1

    .line 90
    iget-object v0, p0, Lorg/zbus/rpc/mq/ServiceConfig;->consumerHandler:Lorg/zbus/mq/Consumer$ConsumerHandler;

    return-object v0
.end method

.method public getConsumerHandlerPoolSize()I
    .locals 1

    .line 107
    iget v0, p0, Lorg/zbus/rpc/mq/ServiceConfig;->consumerHandlerPoolSize:I

    return v0
.end method

.method public getInFlightMessageCount()I
    .locals 1

    .line 125
    iget v0, p0, Lorg/zbus/rpc/mq/ServiceConfig;->inFlightMessageCount:I

    return v0
.end method

.method public getMessageProcessor()Lorg/zbus/net/http/Message$MessageProcessor;
    .locals 1

    .line 81
    iget-object v0, p0, Lorg/zbus/rpc/mq/ServiceConfig;->messageProcessor:Lorg/zbus/net/http/Message$MessageProcessor;

    return-object v0
.end method

.method public isConsumerHandlerRunInPool()Z
    .locals 1

    .line 115
    iget-boolean v0, p0, Lorg/zbus/rpc/mq/ServiceConfig;->consumerHandlerRunInPool:Z

    return v0
.end method

.method public isVerbose()Z
    .locals 1

    .line 98
    iget-boolean v0, p0, Lorg/zbus/rpc/mq/ServiceConfig;->verbose:Z

    return v0
.end method

.method public setBrokers([Lorg/zbus/broker/Broker;)V
    .locals 1

    .line 56
    iput-object p1, p0, Lorg/zbus/rpc/mq/ServiceConfig;->brokers:[Lorg/zbus/broker/Broker;

    .line 57
    array-length v0, p1

    if-lez v0, :cond_0

    const/4 v0, 0x0

    .line 58
    aget-object p1, p1, v0

    invoke-virtual {p0, p1}, Lorg/zbus/rpc/mq/ServiceConfig;->setBroker(Lorg/zbus/broker/Broker;)V

    :cond_0
    return-void
.end method

.method public setConsumerCount(I)V
    .locals 0

    .line 77
    iput p1, p0, Lorg/zbus/rpc/mq/ServiceConfig;->consumerCount:I

    return-void
.end method

.method public setConsumerHandler(Lorg/zbus/mq/Consumer$ConsumerHandler;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lorg/zbus/rpc/mq/ServiceConfig;->consumerHandler:Lorg/zbus/mq/Consumer$ConsumerHandler;

    return-void
.end method

.method public setConsumerHandlerPoolSize(I)V
    .locals 0

    .line 111
    iput p1, p0, Lorg/zbus/rpc/mq/ServiceConfig;->consumerHandlerPoolSize:I

    return-void
.end method

.method public setConsumerHandlerRunInPool(Z)V
    .locals 0

    .line 119
    iput-boolean p1, p0, Lorg/zbus/rpc/mq/ServiceConfig;->consumerHandlerRunInPool:Z

    return-void
.end method

.method public setInFlightMessageCount(I)V
    .locals 0

    .line 129
    iput p1, p0, Lorg/zbus/rpc/mq/ServiceConfig;->inFlightMessageCount:I

    return-void
.end method

.method public setMessageProcessor(Lorg/zbus/net/http/Message$MessageProcessor;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lorg/zbus/rpc/mq/ServiceConfig;->messageProcessor:Lorg/zbus/net/http/Message$MessageProcessor;

    return-void
.end method

.method public setVerbose(Z)V
    .locals 0

    .line 102
    iput-boolean p1, p0, Lorg/zbus/rpc/mq/ServiceConfig;->verbose:Z

    return-void
.end method
