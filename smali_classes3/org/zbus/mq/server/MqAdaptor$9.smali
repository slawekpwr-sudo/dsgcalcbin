.class Lorg/zbus/mq/server/MqAdaptor$9;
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

    .line 453
    iput-object p1, p0, Lorg/zbus/mq/server/MqAdaptor$9;->this$0:Lorg/zbus/mq/server/MqAdaptor;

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

    .line 453
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/mq/server/MqAdaptor$9;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 455
    iget-object v0, p0, Lorg/zbus/mq/server/MqAdaptor$9;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-virtual {v0}, Lorg/zbus/mq/server/MqAdaptor;->getStatInfo()Lorg/zbus/mq/Protocol$BrokerInfo;

    move-result-object v0

    .line 457
    new-instance v1, Lorg/zbus/net/http/Message;

    invoke-direct {v1}, Lorg/zbus/net/http/Message;-><init>()V

    const-string v2, "200"

    .line 458
    invoke-virtual {v1, v2}, Lorg/zbus/net/http/Message;->setStatus(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 459
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    const-string p1, "content-type"

    const-string v2, "application/json"

    .line 460
    invoke-virtual {v1, p1, v2}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    .line 461
    invoke-static {v0}, Lorg/zbus/kit/JsonKit;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 462
    invoke-interface {p2, v1}, Lorg/zbus/net/Session;->write(Ljava/lang/Object;)V

    return-void
.end method
