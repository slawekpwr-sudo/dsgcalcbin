.class public Lorg/zbus/broker/BrokerConfig;
.super Lorg/zbus/kit/pool/PoolConfig;
.source "BrokerConfig.java"


# instance fields
.field public brokerAddress:Ljava/lang/String;

.field public brokerSelector:Lorg/zbus/broker/HaBroker$BrokerSelector;

.field public eventDriver:Lorg/zbus/net/IoDriver;

.field public mqServer:Lorg/zbus/mq/server/MqServer;

.field public mqServerConfig:Lorg/zbus/mq/server/MqServerConfig;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 84
    invoke-direct {p0}, Lorg/zbus/kit/pool/PoolConfig;-><init>()V

    const-string v0, "127.0.0.1:15555"

    .line 70
    iput-object v0, p0, Lorg/zbus/broker/BrokerConfig;->brokerAddress:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 87
    invoke-direct {p0}, Lorg/zbus/kit/pool/PoolConfig;-><init>()V

    const-string v0, "127.0.0.1:15555"

    .line 70
    iput-object v0, p0, Lorg/zbus/broker/BrokerConfig;->brokerAddress:Ljava/lang/String;

    .line 88
    iput-object p1, p0, Lorg/zbus/broker/BrokerConfig;->brokerAddress:Ljava/lang/String;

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

    .line 64
    invoke-virtual {p0}, Lorg/zbus/broker/BrokerConfig;->clone()Lorg/zbus/broker/BrokerConfig;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/zbus/broker/BrokerConfig;
    .locals 1

    .line 134
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zbus/broker/BrokerConfig;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getBrokerAddress()Ljava/lang/String;
    .locals 1

    .line 92
    iget-object v0, p0, Lorg/zbus/broker/BrokerConfig;->brokerAddress:Ljava/lang/String;

    return-object v0
.end method

.method public getBrokerSelector()Lorg/zbus/broker/HaBroker$BrokerSelector;
    .locals 1

    .line 124
    iget-object v0, p0, Lorg/zbus/broker/BrokerConfig;->brokerSelector:Lorg/zbus/broker/HaBroker$BrokerSelector;

    return-object v0
.end method

.method public getEventDriver()Lorg/zbus/net/IoDriver;
    .locals 1

    .line 100
    iget-object v0, p0, Lorg/zbus/broker/BrokerConfig;->eventDriver:Lorg/zbus/net/IoDriver;

    return-object v0
.end method

.method public getMqServer()Lorg/zbus/mq/server/MqServer;
    .locals 1

    .line 108
    iget-object v0, p0, Lorg/zbus/broker/BrokerConfig;->mqServer:Lorg/zbus/mq/server/MqServer;

    return-object v0
.end method

.method public getMqServerConfig()Lorg/zbus/mq/server/MqServerConfig;
    .locals 1

    .line 116
    iget-object v0, p0, Lorg/zbus/broker/BrokerConfig;->mqServerConfig:Lorg/zbus/mq/server/MqServerConfig;

    return-object v0
.end method

.method public setBrokerAddress(Ljava/lang/String;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lorg/zbus/broker/BrokerConfig;->brokerAddress:Ljava/lang/String;

    return-void
.end method

.method public setBrokerSelector(Lorg/zbus/broker/HaBroker$BrokerSelector;)V
    .locals 0

    .line 128
    iput-object p1, p0, Lorg/zbus/broker/BrokerConfig;->brokerSelector:Lorg/zbus/broker/HaBroker$BrokerSelector;

    return-void
.end method

.method public setEventDriver(Lorg/zbus/net/IoDriver;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lorg/zbus/broker/BrokerConfig;->eventDriver:Lorg/zbus/net/IoDriver;

    return-void
.end method

.method public setMqServer(Lorg/zbus/mq/server/MqServer;)V
    .locals 0

    .line 112
    iput-object p1, p0, Lorg/zbus/broker/BrokerConfig;->mqServer:Lorg/zbus/mq/server/MqServer;

    return-void
.end method

.method public setMqServerConfig(Lorg/zbus/mq/server/MqServerConfig;)V
    .locals 0

    .line 120
    iput-object p1, p0, Lorg/zbus/broker/BrokerConfig;->mqServerConfig:Lorg/zbus/mq/server/MqServerConfig;

    return-void
.end method
