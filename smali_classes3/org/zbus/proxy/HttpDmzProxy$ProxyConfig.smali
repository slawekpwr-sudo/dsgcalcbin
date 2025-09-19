.class public Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;
.super Ljava/lang/Object;
.source "HttpDmzProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/proxy/HttpDmzProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ProxyConfig"
.end annotation


# instance fields
.field public broker:Lorg/zbus/broker/Broker;

.field public brokerConfig:Lorg/zbus/broker/BrokerConfig;

.field public consumerCount:I

.field public entry:Ljava/lang/String;

.field public target:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    .line 41
    iput v0, p0, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->consumerCount:I

    return-void
.end method


# virtual methods
.method public getBroker()Lorg/zbus/broker/Broker;
    .locals 1

    .line 57
    iget-object v0, p0, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->broker:Lorg/zbus/broker/Broker;

    return-object v0
.end method

.method public getBrokerConfig()Lorg/zbus/broker/BrokerConfig;
    .locals 1

    .line 45
    iget-object v0, p0, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->brokerConfig:Lorg/zbus/broker/BrokerConfig;

    return-object v0
.end method

.method public getConsumerCount()I
    .locals 1

    .line 61
    iget v0, p0, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->consumerCount:I

    return v0
.end method

.method public getEntry()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->entry:Ljava/lang/String;

    return-object v0
.end method

.method public getTarget()Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->target:Ljava/lang/String;

    return-object v0
.end method

.method public setBroker(Lorg/zbus/broker/Broker;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->broker:Lorg/zbus/broker/Broker;

    return-void
.end method

.method public setBrokerConfig(Lorg/zbus/broker/BrokerConfig;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->brokerConfig:Lorg/zbus/broker/BrokerConfig;

    return-void
.end method

.method public setConsumerCount(I)V
    .locals 0

    .line 81
    iput p1, p0, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->consumerCount:I

    return-void
.end method

.method public setEntry(Ljava/lang/String;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->entry:Ljava/lang/String;

    return-void
.end method

.method public setTarget(Ljava/lang/String;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->target:Ljava/lang/String;

    return-void
.end method
