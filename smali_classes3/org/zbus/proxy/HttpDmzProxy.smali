.class public Lorg/zbus/proxy/HttpDmzProxy;
.super Ljava/lang/Object;
.source "HttpDmzProxy.java"

# interfaces
.implements Lorg/zbus/mq/Consumer$ConsumerHandler;
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;
    }
.end annotation


# static fields
.field private static final log:Lorg/zbus/kit/log/Logger;


# instance fields
.field private broker:Lorg/zbus/broker/Broker;

.field private consumerCount:I

.field private final entry:Ljava/lang/String;

.field private ownBroker:Z

.field private final prefix:Ljava/lang/String;

.field private service:Lorg/zbus/rpc/mq/Service;

.field private final target:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 34
    const-class v0, Lorg/zbus/proxy/HttpDmzProxy;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/proxy/HttpDmzProxy;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public constructor <init>(Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    .line 90
    iput v0, p0, Lorg/zbus/proxy/HttpDmzProxy;->consumerCount:I

    const/4 v0, 0x0

    .line 92
    iput-boolean v0, p0, Lorg/zbus/proxy/HttpDmzProxy;->ownBroker:Z

    .line 95
    iget v0, p1, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->consumerCount:I

    iput v0, p0, Lorg/zbus/proxy/HttpDmzProxy;->consumerCount:I

    .line 96
    iget-object v0, p1, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->entry:Ljava/lang/String;

    iput-object v0, p0, Lorg/zbus/proxy/HttpDmzProxy;->entry:Ljava/lang/String;

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lorg/zbus/proxy/HttpDmzProxy;->entry:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/proxy/HttpDmzProxy;->prefix:Ljava/lang/String;

    .line 98
    iget-object v0, p1, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->target:Ljava/lang/String;

    iput-object v0, p0, Lorg/zbus/proxy/HttpDmzProxy;->target:Ljava/lang/String;

    .line 99
    iget-object v0, p1, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->broker:Lorg/zbus/broker/Broker;

    if-eqz v0, :cond_0

    .line 100
    iget-object p1, p1, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->broker:Lorg/zbus/broker/Broker;

    iput-object p1, p0, Lorg/zbus/proxy/HttpDmzProxy;->broker:Lorg/zbus/broker/Broker;

    goto :goto_0

    .line 102
    :cond_0
    iget-object v0, p1, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->brokerConfig:Lorg/zbus/broker/BrokerConfig;

    if-eqz v0, :cond_1

    .line 105
    new-instance v0, Lorg/zbus/broker/ZbusBroker;

    iget-object p1, p1, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->brokerConfig:Lorg/zbus/broker/BrokerConfig;

    invoke-direct {v0, p1}, Lorg/zbus/broker/ZbusBroker;-><init>(Lorg/zbus/broker/BrokerConfig;)V

    iput-object v0, p0, Lorg/zbus/proxy/HttpDmzProxy;->broker:Lorg/zbus/broker/Broker;

    const/4 p1, 0x1

    .line 106
    iput-boolean p1, p0, Lorg/zbus/proxy/HttpDmzProxy;->ownBroker:Z

    :goto_0
    return-void

    .line 103
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Missing broker and brokerAddress config"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static main([Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 206
    new-instance v0, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;

    invoke-direct {v0}, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;-><init>()V

    const-string v1, "-mq"

    const-string v2, "HttpProxyExample"

    .line 207
    invoke-static {p0, v1, v2}, Lorg/zbus/kit/ConfigKit;->option([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->entry:Ljava/lang/String;

    const-string v1, "-t"

    const-string v2, "127.0.0.1:8080"

    .line 208
    invoke-static {p0, v1, v2}, Lorg/zbus/kit/ConfigKit;->option([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->target:Ljava/lang/String;

    .line 209
    new-instance v1, Lorg/zbus/broker/BrokerConfig;

    const-string v2, "-b"

    const-string v3, "127.0.0.1:15555"

    invoke-static {p0, v2, v3}, Lorg/zbus/kit/ConfigKit;->option([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lorg/zbus/broker/BrokerConfig;-><init>(Ljava/lang/String;)V

    iput-object v1, v0, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->brokerConfig:Lorg/zbus/broker/BrokerConfig;

    .line 211
    new-instance p0, Lorg/zbus/proxy/HttpDmzProxy;

    invoke-direct {p0, v0}, Lorg/zbus/proxy/HttpDmzProxy;-><init>(Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;)V

    .line 212
    invoke-virtual {p0}, Lorg/zbus/proxy/HttpDmzProxy;->start()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 183
    iget-object v0, p0, Lorg/zbus/proxy/HttpDmzProxy;->service:Lorg/zbus/rpc/mq/Service;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 184
    invoke-virtual {v0}, Lorg/zbus/rpc/mq/Service;->close()V

    .line 185
    iput-object v1, p0, Lorg/zbus/proxy/HttpDmzProxy;->service:Lorg/zbus/rpc/mq/Service;

    .line 187
    :cond_0
    iget-boolean v0, p0, Lorg/zbus/proxy/HttpDmzProxy;->ownBroker:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/zbus/proxy/HttpDmzProxy;->broker:Lorg/zbus/broker/Broker;

    if-eqz v0, :cond_1

    .line 188
    invoke-interface {v0}, Lorg/zbus/broker/Broker;->close()V

    .line 189
    iput-object v1, p0, Lorg/zbus/proxy/HttpDmzProxy;->broker:Lorg/zbus/broker/Broker;

    :cond_1
    return-void
.end method

.method public getConsumerCount()I
    .locals 1

    .line 196
    iget v0, p0, Lorg/zbus/proxy/HttpDmzProxy;->consumerCount:I

    return v0
.end method

.method public handle(Lorg/zbus/net/http/Message;Lorg/zbus/mq/Consumer;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 112
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getMq()Ljava/lang/String;

    move-result-object v0

    .line 113
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object v1

    .line 114
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getSender()Ljava/lang/String;

    move-result-object v2

    .line 115
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getUrl()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    .line 118
    sget-object p1, Lorg/zbus/proxy/HttpDmzProxy;->log:Lorg/zbus/kit/log/Logger;

    const-string p2, "missing url"

    invoke-virtual {p1, p2}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;)V

    return-void

    .line 121
    :cond_0
    iget-object v4, p0, Lorg/zbus/proxy/HttpDmzProxy;->prefix:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 122
    iget-object v4, p0, Lorg/zbus/proxy/HttpDmzProxy;->prefix:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "/"

    .line 123
    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    .line 124
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    :cond_1
    const-string v3, "mq"

    .line 127
    invoke-virtual {p1, v3}, Lorg/zbus/net/http/Message;->removeHead(Ljava/lang/String;)Ljava/lang/String;

    const-string v3, "id"

    .line 128
    invoke-virtual {p1, v3}, Lorg/zbus/net/http/Message;->removeHead(Ljava/lang/String;)Ljava/lang/String;

    const-string v3, "sender"

    .line 129
    invoke-virtual {p1, v3}, Lorg/zbus/net/http/Message;->removeHead(Ljava/lang/String;)Ljava/lang/String;

    const-string v3, "server"

    .line 130
    invoke-virtual {p1, v3}, Lorg/zbus/net/http/Message;->removeHead(Ljava/lang/String;)Ljava/lang/String;

    .line 132
    iget-object v3, p0, Lorg/zbus/proxy/HttpDmzProxy;->target:Ljava/lang/String;

    invoke-virtual {p1, v3}, Lorg/zbus/net/http/Message;->setServer(Ljava/lang/String;)V

    .line 136
    :try_start_0
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->invokeSimpleHttp()Lorg/zbus/net/http/Message;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 138
    new-instance v3, Lorg/zbus/net/http/Message;

    invoke-direct {v3}, Lorg/zbus/net/http/Message;-><init>()V

    .line 139
    instance-of v4, p1, Ljava/io/FileNotFoundException;

    if-eqz v4, :cond_2

    const/16 v4, 0x194

    .line 140
    invoke-virtual {v3, v4}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;

    .line 141
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " Not Found"

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    goto :goto_0

    :cond_2
    const/16 v4, 0x1f4

    .line 143
    invoke-virtual {v3, v4}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    .line 144
    iget-object v6, p0, Lorg/zbus/proxy/HttpDmzProxy;->target:Ljava/lang/String;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    invoke-virtual {p1}, Ljava/io/IOException;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v4, v5

    const-string p1, "Target(%s) invoke error, reason: %s"

    invoke-static {p1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 145
    invoke-virtual {v3, p1}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    :goto_0
    move-object p1, v3

    .line 149
    :goto_1
    invoke-virtual {p1, v1}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    .line 150
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setMq(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 151
    invoke-virtual {p1, v2}, Lorg/zbus/net/http/Message;->setRecver(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 154
    :try_start_1
    invoke-virtual {p2, p1}, Lorg/zbus/mq/Consumer;->routeMessage(Lorg/zbus/net/http/Message;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 156
    sget-object p2, Lorg/zbus/proxy/HttpDmzProxy;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0, p1}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_2
    return-void
.end method

.method public setConsumerCount(I)V
    .locals 0

    .line 200
    iput p1, p0, Lorg/zbus/proxy/HttpDmzProxy;->consumerCount:I

    return-void
.end method

.method public start()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 165
    iget-object v0, p0, Lorg/zbus/proxy/HttpDmzProxy;->service:Lorg/zbus/rpc/mq/Service;

    if-eqz v0, :cond_0

    return-void

    .line 167
    :cond_0
    iget-object v0, p0, Lorg/zbus/proxy/HttpDmzProxy;->broker:Lorg/zbus/broker/Broker;

    if-eqz v0, :cond_1

    .line 170
    new-instance v0, Lorg/zbus/rpc/mq/ServiceConfig;

    invoke-direct {v0}, Lorg/zbus/rpc/mq/ServiceConfig;-><init>()V

    .line 171
    iget v1, p0, Lorg/zbus/proxy/HttpDmzProxy;->consumerCount:I

    invoke-virtual {v0, v1}, Lorg/zbus/rpc/mq/ServiceConfig;->setConsumerCount(I)V

    .line 172
    iget-object v1, p0, Lorg/zbus/proxy/HttpDmzProxy;->entry:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/zbus/rpc/mq/ServiceConfig;->setMq(Ljava/lang/String;)V

    .line 173
    iget-object v1, p0, Lorg/zbus/proxy/HttpDmzProxy;->broker:Lorg/zbus/broker/Broker;

    invoke-virtual {v0, v1}, Lorg/zbus/rpc/mq/ServiceConfig;->setBroker(Lorg/zbus/broker/Broker;)V

    .line 174
    invoke-virtual {v0, p0}, Lorg/zbus/rpc/mq/ServiceConfig;->setConsumerHandler(Lorg/zbus/mq/Consumer$ConsumerHandler;)V

    const/4 v1, 0x2

    new-array v1, v1, [Lorg/zbus/mq/Protocol$MqMode;

    const/4 v2, 0x0

    .line 175
    sget-object v3, Lorg/zbus/mq/Protocol$MqMode;->MQ:Lorg/zbus/mq/Protocol$MqMode;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    sget-object v3, Lorg/zbus/mq/Protocol$MqMode;->Memory:Lorg/zbus/mq/Protocol$MqMode;

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Lorg/zbus/rpc/mq/ServiceConfig;->setMode([Lorg/zbus/mq/Protocol$MqMode;)V

    .line 177
    new-instance v1, Lorg/zbus/rpc/mq/Service;

    invoke-direct {v1, v0}, Lorg/zbus/rpc/mq/Service;-><init>(Lorg/zbus/rpc/mq/ServiceConfig;)V

    iput-object v1, p0, Lorg/zbus/proxy/HttpDmzProxy;->service:Lorg/zbus/rpc/mq/Service;

    .line 178
    iget-object v0, p0, Lorg/zbus/proxy/HttpDmzProxy;->service:Lorg/zbus/rpc/mq/Service;

    invoke-virtual {v0}, Lorg/zbus/rpc/mq/Service;->start()V

    return-void

    .line 168
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "missing broker"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
