.class Lorg/zbus/mq/server/MqAdaptor$10;
.super Ljava/lang/Object;
.source "MqAdaptor.java"

# interfaces
.implements Lorg/zbus/net/http/Message$MessageHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/mq/server/MqAdaptor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zbus/mq/server/MqAdaptor;


# direct methods
.method constructor <init>(Lorg/zbus/mq/server/MqAdaptor;)V
    .locals 0

    .line 466
    iput-object p1, p0, Lorg/zbus/mq/server/MqAdaptor$10;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic handle(Ljava/lang/Object;Lorg/zbus/net/Session;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 466
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/mq/server/MqAdaptor$10;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 469
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getMq()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 470
    iget-object v0, p0, Lorg/zbus/mq/server/MqAdaptor$10;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-virtual {v0}, Lorg/zbus/mq/server/MqAdaptor;->getStatInfo()Lorg/zbus/mq/Protocol$BrokerInfo;

    move-result-object v0

    .line 471
    invoke-static {v0}, Lorg/zbus/kit/JsonKit;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 473
    :cond_0
    iget-object v0, p0, Lorg/zbus/mq/server/MqAdaptor$10;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {v0, p1, p2}, Lorg/zbus/mq/server/MqAdaptor;->access$000(Lorg/zbus/mq/server/MqAdaptor;Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)Lorg/zbus/mq/server/AbstractMQ;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 477
    :cond_1
    invoke-virtual {v0}, Lorg/zbus/mq/server/AbstractMQ;->getMqInfo()Lorg/zbus/mq/Protocol$MqInfo;

    move-result-object v0

    invoke-static {v0}, Lorg/zbus/kit/JsonKit;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 481
    :goto_0
    new-instance v1, Lorg/zbus/net/http/Message;

    invoke-direct {v1}, Lorg/zbus/net/http/Message;-><init>()V

    const-string v2, "200"

    .line 482
    invoke-virtual {v1, v2}, Lorg/zbus/net/http/Message;->setStatus(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 483
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    const-string p1, "content-type"

    const-string v2, "application/json"

    .line 484
    invoke-virtual {v1, p1, v2}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    .line 485
    invoke-virtual {v1, v0}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 486
    invoke-interface {p2, v1}, Lorg/zbus/net/Session;->write(Ljava/lang/Object;)V

    return-void
.end method
