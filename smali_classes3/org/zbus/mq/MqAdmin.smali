.class public Lorg/zbus/mq/MqAdmin;
.super Ljava/lang/Object;
.source "MqAdmin.java"


# instance fields
.field protected accessToken:Ljava/lang/String;

.field protected final broker:Lorg/zbus/broker/Broker;

.field protected masterMq:Ljava/lang/String;

.field protected masterToken:Ljava/lang/String;

.field protected final mode:I

.field protected mq:Ljava/lang/String;

.field protected registerToken:Ljava/lang/String;


# direct methods
.method public varargs constructor <init>(Lorg/zbus/broker/Broker;Ljava/lang/String;[Lorg/zbus/mq/Protocol$MqMode;)V
    .locals 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 37
    iput-object v0, p0, Lorg/zbus/mq/MqAdmin;->accessToken:Ljava/lang/String;

    .line 38
    iput-object v0, p0, Lorg/zbus/mq/MqAdmin;->registerToken:Ljava/lang/String;

    const/4 v0, 0x0

    .line 39
    iput-object v0, p0, Lorg/zbus/mq/MqAdmin;->masterMq:Ljava/lang/String;

    .line 40
    iput-object v0, p0, Lorg/zbus/mq/MqAdmin;->masterToken:Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lorg/zbus/mq/MqAdmin;->broker:Lorg/zbus/broker/Broker;

    .line 44
    iput-object p2, p0, Lorg/zbus/mq/MqAdmin;->mq:Ljava/lang/String;

    .line 45
    array-length p1, p3

    if-nez p1, :cond_0

    const/4 p1, 0x1

    new-array p1, p1, [Lorg/zbus/mq/Protocol$MqMode;

    const/4 p2, 0x0

    .line 46
    sget-object p3, Lorg/zbus/mq/Protocol$MqMode;->MQ:Lorg/zbus/mq/Protocol$MqMode;

    aput-object p3, p1, p2

    invoke-static {p1}, Lorg/zbus/mq/Protocol$MqMode;->intValue([Lorg/zbus/mq/Protocol$MqMode;)I

    move-result p1

    iput p1, p0, Lorg/zbus/mq/MqAdmin;->mode:I

    goto :goto_0

    .line 48
    :cond_0
    invoke-static {p3}, Lorg/zbus/mq/Protocol$MqMode;->intValue([Lorg/zbus/mq/Protocol$MqMode;)I

    move-result p1

    iput p1, p0, Lorg/zbus/mq/MqAdmin;->mode:I

    :goto_0
    return-void
.end method

.method public constructor <init>(Lorg/zbus/mq/MqConfig;)V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 37
    iput-object v0, p0, Lorg/zbus/mq/MqAdmin;->accessToken:Ljava/lang/String;

    .line 38
    iput-object v0, p0, Lorg/zbus/mq/MqAdmin;->registerToken:Ljava/lang/String;

    const/4 v0, 0x0

    .line 39
    iput-object v0, p0, Lorg/zbus/mq/MqAdmin;->masterMq:Ljava/lang/String;

    .line 40
    iput-object v0, p0, Lorg/zbus/mq/MqAdmin;->masterToken:Ljava/lang/String;

    .line 53
    invoke-virtual {p1}, Lorg/zbus/mq/MqConfig;->getBroker()Lorg/zbus/broker/Broker;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/mq/MqAdmin;->broker:Lorg/zbus/broker/Broker;

    .line 54
    invoke-virtual {p1}, Lorg/zbus/mq/MqConfig;->getMq()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/mq/MqAdmin;->mq:Ljava/lang/String;

    .line 55
    invoke-virtual {p1}, Lorg/zbus/mq/MqConfig;->getMode()I

    move-result v0

    iput v0, p0, Lorg/zbus/mq/MqAdmin;->mode:I

    .line 56
    invoke-virtual {p1}, Lorg/zbus/mq/MqConfig;->getAccessToken()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/mq/MqAdmin;->accessToken:Ljava/lang/String;

    .line 57
    invoke-virtual {p1}, Lorg/zbus/mq/MqConfig;->getRegisterToken()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/mq/MqAdmin;->registerToken:Ljava/lang/String;

    .line 58
    invoke-virtual {p1}, Lorg/zbus/mq/MqConfig;->getMasterMq()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/mq/MqAdmin;->masterMq:Ljava/lang/String;

    .line 59
    invoke-virtual {p1}, Lorg/zbus/mq/MqConfig;->getMasterToken()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/mq/MqAdmin;->masterToken:Ljava/lang/String;

    return-void
.end method

.method private buildCreateMQMessage()Lorg/zbus/net/http/Message;
    .locals 3

    .line 81
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    const-string v1, "create_mq"

    .line 82
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 83
    iget-object v1, p0, Lorg/zbus/mq/MqAdmin;->mq:Ljava/lang/String;

    const-string v2, "mq_name"

    invoke-virtual {v0, v2, v1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lorg/zbus/mq/MqAdmin;->mode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "mq_mode"

    invoke-virtual {v0, v2, v1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    iget-object v1, p0, Lorg/zbus/mq/MqAdmin;->registerToken:Ljava/lang/String;

    const-string v2, "register_token"

    invoke-virtual {v0, v2, v1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    iget-object v1, p0, Lorg/zbus/mq/MqAdmin;->accessToken:Ljava/lang/String;

    const-string v2, "access_token"

    invoke-virtual {v0, v2, v1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    iget-object v1, p0, Lorg/zbus/mq/MqAdmin;->masterMq:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setMasterMq(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 88
    iget-object v1, p0, Lorg/zbus/mq/MqAdmin;->masterToken:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setMasterToken(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    return-object v0
.end method


# virtual methods
.method public addKey(Ljava/lang/String;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 116
    invoke-virtual {p0, v0, p1}, Lorg/zbus/mq/MqAdmin;->addKey(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public addKey(Ljava/lang/String;Ljava/lang/String;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 120
    iget-object v0, p0, Lorg/zbus/mq/MqAdmin;->mq:Ljava/lang/String;

    invoke-virtual {p0, v0, p1, p2}, Lorg/zbus/mq/MqAdmin;->addKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public addKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 124
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    const-string v1, "add_key"

    .line 125
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 126
    invoke-virtual {v0, p1}, Lorg/zbus/net/http/Message;->setMq(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 127
    invoke-virtual {v0, p2}, Lorg/zbus/net/http/Message;->setKeyGroup(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 128
    invoke-virtual {v0, p3}, Lorg/zbus/net/http/Message;->setKey(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 129
    iget-object p1, p0, Lorg/zbus/mq/MqAdmin;->registerToken:Ljava/lang/String;

    const-string p2, "register_token"

    invoke-virtual {v0, p2, p1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    .line 131
    invoke-virtual {p0, v0}, Lorg/zbus/mq/MqAdmin;->invokeSync(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;

    move-result-object p1

    const/4 p2, 0x0

    if-nez p1, :cond_0

    return p2

    .line 133
    :cond_0
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->isStatus200()Z

    move-result p3

    if-nez p3, :cond_1

    return p2

    .line 136
    :cond_1
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getBodyString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public createMQ()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 93
    invoke-direct {p0}, Lorg/zbus/mq/MqAdmin;->buildCreateMQMessage()Lorg/zbus/net/http/Message;

    move-result-object v0

    .line 94
    invoke-virtual {p0, v0}, Lorg/zbus/mq/MqAdmin;->invokeSync(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 96
    :cond_0
    invoke-virtual {v0}, Lorg/zbus/net/http/Message;->isStatus200()Z

    move-result v0

    return v0
.end method

.method public createMQAsync(Lorg/zbus/net/Sync$ResultCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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
    invoke-direct {p0}, Lorg/zbus/mq/MqAdmin;->buildCreateMQMessage()Lorg/zbus/net/http/Message;

    move-result-object v0

    .line 101
    invoke-virtual {p0, v0, p1}, Lorg/zbus/mq/MqAdmin;->invokeAsync(Lorg/zbus/net/http/Message;Lorg/zbus/net/Sync$ResultCallback;)V

    return-void
.end method

.method public getAccessToken()Ljava/lang/String;
    .locals 1

    .line 185
    iget-object v0, p0, Lorg/zbus/mq/MqAdmin;->accessToken:Ljava/lang/String;

    return-object v0
.end method

.method public getMasterMq()Ljava/lang/String;
    .locals 1

    .line 201
    iget-object v0, p0, Lorg/zbus/mq/MqAdmin;->masterMq:Ljava/lang/String;

    return-object v0
.end method

.method public getMasterToken()Ljava/lang/String;
    .locals 1

    .line 209
    iget-object v0, p0, Lorg/zbus/mq/MqAdmin;->masterToken:Ljava/lang/String;

    return-object v0
.end method

.method public getMode()I
    .locals 1

    .line 181
    iget v0, p0, Lorg/zbus/mq/MqAdmin;->mode:I

    return v0
.end method

.method public getMq()Ljava/lang/String;
    .locals 1

    .line 173
    iget-object v0, p0, Lorg/zbus/mq/MqAdmin;->mq:Ljava/lang/String;

    return-object v0
.end method

.method public getRegisterToken()Ljava/lang/String;
    .locals 1

    .line 193
    iget-object v0, p0, Lorg/zbus/mq/MqAdmin;->registerToken:Ljava/lang/String;

    return-object v0
.end method

.method protected invokeAsync(Lorg/zbus/net/http/Message;Lorg/zbus/net/Sync$ResultCallback;)V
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

    .line 67
    iget-object v0, p0, Lorg/zbus/mq/MqAdmin;->broker:Lorg/zbus/broker/Broker;

    invoke-interface {v0, p1, p2}, Lorg/zbus/broker/Broker;->invokeAsync(Ljava/lang/Object;Lorg/zbus/net/Sync$ResultCallback;)V

    return-void
.end method

.method protected invokeSync(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 63
    iget-object v0, p0, Lorg/zbus/mq/MqAdmin;->broker:Lorg/zbus/broker/Broker;

    const/16 v1, 0x2710

    invoke-interface {v0, p1, v1}, Lorg/zbus/broker/Broker;->invokeSync(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zbus/net/http/Message;

    return-object p1
.end method

.method public queryMQ()Lorg/zbus/net/http/Message;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 71
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    const-string v1, "query_mq"

    .line 72
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 73
    iget-object v1, p0, Lorg/zbus/mq/MqAdmin;->mq:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setMq(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 74
    iget-object v1, p0, Lorg/zbus/mq/MqAdmin;->registerToken:Ljava/lang/String;

    const-string v2, "register_token"

    invoke-virtual {v0, v2, v1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    iget-object v1, p0, Lorg/zbus/mq/MqAdmin;->accessToken:Ljava/lang/String;

    const-string v2, "access_token"

    invoke-virtual {v0, v2, v1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    invoke-virtual {p0, v0}, Lorg/zbus/mq/MqAdmin;->invokeSync(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;

    move-result-object v0

    return-object v0
.end method

.method public removeGroup(Ljava/lang/String;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 169
    iget-object v0, p0, Lorg/zbus/mq/MqAdmin;->mq:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Lorg/zbus/mq/MqAdmin;->removeKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public removeGroup(Ljava/lang/String;Ljava/lang/String;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 165
    invoke-virtual {p0, p1, p2, v0}, Lorg/zbus/mq/MqAdmin;->removeKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public removeKey(Ljava/lang/String;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 140
    iget-object v0, p0, Lorg/zbus/mq/MqAdmin;->mq:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, p1}, Lorg/zbus/mq/MqAdmin;->removeKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public removeKey(Ljava/lang/String;Ljava/lang/String;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 144
    iget-object v0, p0, Lorg/zbus/mq/MqAdmin;->mq:Ljava/lang/String;

    invoke-virtual {p0, v0, p1, p2}, Lorg/zbus/mq/MqAdmin;->removeKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public removeKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 148
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    const-string v1, "remove_key"

    .line 149
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 150
    invoke-virtual {v0, p1}, Lorg/zbus/net/http/Message;->setMq(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 151
    invoke-virtual {v0, p2}, Lorg/zbus/net/http/Message;->setKeyGroup(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 152
    invoke-virtual {v0, p3}, Lorg/zbus/net/http/Message;->setKey(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 153
    iget-object p1, p0, Lorg/zbus/mq/MqAdmin;->registerToken:Ljava/lang/String;

    const-string p2, "register_token"

    invoke-virtual {v0, p2, p1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    invoke-virtual {p0, v0}, Lorg/zbus/mq/MqAdmin;->invokeSync(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;

    move-result-object p1

    const/4 p2, 0x0

    if-nez p1, :cond_0

    return p2

    .line 157
    :cond_0
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->isStatus200()Z

    move-result p3

    if-nez p3, :cond_1

    return p2

    .line 160
    :cond_1
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getBodyString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public removeMQ()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 105
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    const-string v1, "remove_mq"

    .line 106
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 107
    iget-object v1, p0, Lorg/zbus/mq/MqAdmin;->mq:Ljava/lang/String;

    const-string v2, "mq_name"

    invoke-virtual {v0, v2, v1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    iget-object v1, p0, Lorg/zbus/mq/MqAdmin;->registerToken:Ljava/lang/String;

    const-string v2, "register_token"

    invoke-virtual {v0, v2, v1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    .line 110
    invoke-virtual {p0, v0}, Lorg/zbus/mq/MqAdmin;->invokeSync(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 112
    :cond_0
    invoke-virtual {v0}, Lorg/zbus/net/http/Message;->isStatus200()Z

    move-result v0

    return v0
.end method

.method public setAccessToken(Ljava/lang/String;)V
    .locals 0

    .line 189
    iput-object p1, p0, Lorg/zbus/mq/MqAdmin;->accessToken:Ljava/lang/String;

    return-void
.end method

.method public setMasterMq(Ljava/lang/String;)V
    .locals 0

    .line 205
    iput-object p1, p0, Lorg/zbus/mq/MqAdmin;->masterMq:Ljava/lang/String;

    return-void
.end method

.method public setMasterToken(Ljava/lang/String;)V
    .locals 0

    .line 213
    iput-object p1, p0, Lorg/zbus/mq/MqAdmin;->masterToken:Ljava/lang/String;

    return-void
.end method

.method public setMq(Ljava/lang/String;)V
    .locals 0

    .line 177
    iput-object p1, p0, Lorg/zbus/mq/MqAdmin;->mq:Ljava/lang/String;

    return-void
.end method

.method public setRegisterToken(Ljava/lang/String;)V
    .locals 0

    .line 197
    iput-object p1, p0, Lorg/zbus/mq/MqAdmin;->registerToken:Ljava/lang/String;

    return-void
.end method
