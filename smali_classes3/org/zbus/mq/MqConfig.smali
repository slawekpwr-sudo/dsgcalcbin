.class public Lorg/zbus/mq/MqConfig;
.super Ljava/lang/Object;
.source "MqConfig.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field protected accessToken:Ljava/lang/String;

.field protected broker:Lorg/zbus/broker/Broker;

.field protected masterMq:Ljava/lang/String;

.field protected masterToken:Ljava/lang/String;

.field protected mode:I

.field protected mq:Ljava/lang/String;

.field protected registerToken:Ljava/lang/String;

.field protected topic:Ljava/lang/String;

.field protected verbose:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    sget-object v0, Lorg/zbus/mq/Protocol$MqMode;->MQ:Lorg/zbus/mq/Protocol$MqMode;

    invoke-virtual {v0}, Lorg/zbus/mq/Protocol$MqMode;->intValue()I

    move-result v0

    iput v0, p0, Lorg/zbus/mq/MqConfig;->mode:I

    const/4 v0, 0x0

    .line 32
    iput-object v0, p0, Lorg/zbus/mq/MqConfig;->topic:Ljava/lang/String;

    const/4 v1, 0x0

    .line 33
    iput-boolean v1, p0, Lorg/zbus/mq/MqConfig;->verbose:Z

    const-string v1, ""

    .line 34
    iput-object v1, p0, Lorg/zbus/mq/MqConfig;->registerToken:Ljava/lang/String;

    .line 35
    iput-object v1, p0, Lorg/zbus/mq/MqConfig;->accessToken:Ljava/lang/String;

    .line 36
    iput-object v0, p0, Lorg/zbus/mq/MqConfig;->masterMq:Ljava/lang/String;

    .line 37
    iput-object v0, p0, Lorg/zbus/mq/MqConfig;->masterToken:Ljava/lang/String;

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

    .line 28
    invoke-virtual {p0}, Lorg/zbus/mq/MqConfig;->clone()Lorg/zbus/mq/MqConfig;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/zbus/mq/MqConfig;
    .locals 1

    .line 123
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zbus/mq/MqConfig;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getAccessToken()Ljava/lang/String;
    .locals 1

    .line 95
    iget-object v0, p0, Lorg/zbus/mq/MqConfig;->accessToken:Ljava/lang/String;

    return-object v0
.end method

.method public getBroker()Lorg/zbus/broker/Broker;
    .locals 1

    .line 41
    iget-object v0, p0, Lorg/zbus/mq/MqConfig;->broker:Lorg/zbus/broker/Broker;

    return-object v0
.end method

.method public getMasterMq()Ljava/lang/String;
    .locals 1

    .line 104
    iget-object v0, p0, Lorg/zbus/mq/MqConfig;->masterMq:Ljava/lang/String;

    return-object v0
.end method

.method public getMasterToken()Ljava/lang/String;
    .locals 1

    .line 113
    iget-object v0, p0, Lorg/zbus/mq/MqConfig;->masterToken:Ljava/lang/String;

    return-object v0
.end method

.method public getMode()I
    .locals 1

    .line 57
    iget v0, p0, Lorg/zbus/mq/MqConfig;->mode:I

    return v0
.end method

.method public getMq()Ljava/lang/String;
    .locals 1

    .line 49
    iget-object v0, p0, Lorg/zbus/mq/MqConfig;->mq:Ljava/lang/String;

    return-object v0
.end method

.method public getRegisterToken()Ljava/lang/String;
    .locals 1

    .line 87
    iget-object v0, p0, Lorg/zbus/mq/MqConfig;->registerToken:Ljava/lang/String;

    return-object v0
.end method

.method public getTopic()Ljava/lang/String;
    .locals 1

    .line 69
    iget-object v0, p0, Lorg/zbus/mq/MqConfig;->topic:Ljava/lang/String;

    return-object v0
.end method

.method public isVerbose()Z
    .locals 1

    .line 77
    iget-boolean v0, p0, Lorg/zbus/mq/MqConfig;->verbose:Z

    return v0
.end method

.method public setAccessToken(Ljava/lang/String;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lorg/zbus/mq/MqConfig;->accessToken:Ljava/lang/String;

    return-void
.end method

.method public setBroker(Lorg/zbus/broker/Broker;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lorg/zbus/mq/MqConfig;->broker:Lorg/zbus/broker/Broker;

    return-void
.end method

.method public setMasterMq(Ljava/lang/String;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lorg/zbus/mq/MqConfig;->masterMq:Ljava/lang/String;

    return-void
.end method

.method public setMasterToken(Ljava/lang/String;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lorg/zbus/mq/MqConfig;->masterToken:Ljava/lang/String;

    return-void
.end method

.method public setMode(I)V
    .locals 0

    .line 61
    iput p1, p0, Lorg/zbus/mq/MqConfig;->mode:I

    return-void
.end method

.method public varargs setMode([Lorg/zbus/mq/Protocol$MqMode;)V
    .locals 0

    .line 65
    invoke-static {p1}, Lorg/zbus/mq/Protocol$MqMode;->intValue([Lorg/zbus/mq/Protocol$MqMode;)I

    move-result p1

    iput p1, p0, Lorg/zbus/mq/MqConfig;->mode:I

    return-void
.end method

.method public setMq(Ljava/lang/String;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lorg/zbus/mq/MqConfig;->mq:Ljava/lang/String;

    return-void
.end method

.method public setRegisterToken(Ljava/lang/String;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lorg/zbus/mq/MqConfig;->registerToken:Ljava/lang/String;

    return-void
.end method

.method public setTopic(Ljava/lang/String;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lorg/zbus/mq/MqConfig;->topic:Ljava/lang/String;

    return-void
.end method

.method public setVerbose(Z)V
    .locals 0

    .line 81
    iput-boolean p1, p0, Lorg/zbus/mq/MqConfig;->verbose:Z

    return-void
.end method
