.class Lorg/zbus/mq/server/MqAdaptor$2;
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

    .line 249
    iput-object p1, p0, Lorg/zbus/mq/server/MqAdaptor$2;->this$0:Lorg/zbus/mq/server/MqAdaptor;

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

    .line 249
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/mq/server/MqAdaptor$2;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 252
    iget-object v0, p0, Lorg/zbus/mq/server/MqAdaptor$2;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {v0, p1, p2}, Lorg/zbus/mq/server/MqAdaptor;->access$000(Lorg/zbus/mq/server/MqAdaptor;Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)Lorg/zbus/mq/server/AbstractMQ;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 254
    :cond_0
    iget-object v1, p0, Lorg/zbus/mq/server/MqAdaptor$2;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {v1, v0, p1}, Lorg/zbus/mq/server/MqAdaptor;->access$100(Lorg/zbus/mq/server/MqAdaptor;Lorg/zbus/mq/server/AbstractMQ;Lorg/zbus/net/http/Message;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 255
    invoke-static {p1, p2}, Lorg/zbus/mq/server/ReplyKit;->reply403(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void

    .line 259
    :cond_1
    invoke-virtual {v0, p1, p2}, Lorg/zbus/mq/server/AbstractMQ;->consume(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    const-string v1, "mq"

    .line 261
    invoke-interface {p2, v1}, Lorg/zbus/net/Session;->attr(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 262
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getMq()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 263
    invoke-virtual {v0}, Lorg/zbus/mq/server/AbstractMQ;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, v1, p1}, Lorg/zbus/net/Session;->attr(Ljava/lang/String;Ljava/lang/Object;)V

    .line 264
    iget-object p1, p0, Lorg/zbus/mq/server/MqAdaptor$2;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {p1}, Lorg/zbus/mq/server/MqAdaptor;->access$500(Lorg/zbus/mq/server/MqAdaptor;)Lorg/zbus/mq/server/MqServer;

    move-result-object p1

    invoke-virtual {p1, v0}, Lorg/zbus/mq/server/MqServer;->pubEntryUpdate(Lorg/zbus/mq/server/AbstractMQ;)V

    :cond_2
    return-void
.end method
