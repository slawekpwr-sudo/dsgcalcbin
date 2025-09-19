.class Lorg/zbus/mq/server/MqAdaptor$12;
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

    .line 511
    iput-object p1, p0, Lorg/zbus/mq/server/MqAdaptor$12;->this$0:Lorg/zbus/mq/server/MqAdaptor;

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

    .line 511
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/mq/server/MqAdaptor$12;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, ""

    const-string v1, "register_token"

    .line 514
    invoke-virtual {p1, v1, v0}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 515
    iget-object v2, p0, Lorg/zbus/mq/server/MqAdaptor$12;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {v2}, Lorg/zbus/mq/server/MqAdaptor;->access$700(Lorg/zbus/mq/server/MqAdaptor;)Lorg/zbus/mq/server/MqServerConfig;

    move-result-object v2

    invoke-virtual {v2}, Lorg/zbus/mq/server/MqServerConfig;->getRegisterToken()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v0, "registerToken unmatched"

    .line 516
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 517
    invoke-static {p1, p2}, Lorg/zbus/mq/server/ReplyKit;->reply403(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void

    .line 521
    :cond_0
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getMq()Ljava/lang/String;

    move-result-object v1

    .line 522
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getKeyGroup()Ljava/lang/String;

    move-result-object v2

    .line 523
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getKey()Ljava/lang/String;

    move-result-object v3

    .line 525
    iget-object v4, p0, Lorg/zbus/mq/server/MqAdaptor$12;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {v4}, Lorg/zbus/mq/server/MqAdaptor;->access$200(Lorg/zbus/mq/server/MqAdaptor;)Lorg/zbus/mq/server/filter/MqFilter;

    move-result-object v4

    invoke-interface {v4, v1, v2, v3}, Lorg/zbus/mq/server/filter/MqFilter;->removeKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 526
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->isAck()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 527
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 528
    invoke-static {p1, p2}, Lorg/zbus/mq/server/ReplyKit;->reply200WithBody(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    :cond_1
    return-void
.end method
