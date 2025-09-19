.class Lorg/zbus/mq/server/MqAdaptor$4;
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

    .line 301
    iput-object p1, p0, Lorg/zbus/mq/server/MqAdaptor$4;->this$0:Lorg/zbus/mq/server/MqAdaptor;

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

    .line 301
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/mq/server/MqAdaptor$4;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "register_token"

    const-string v1, ""

    .line 304
    invoke-virtual {p1, v0, v1}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 305
    iget-object v1, p0, Lorg/zbus/mq/server/MqAdaptor$4;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {v1}, Lorg/zbus/mq/server/MqAdaptor;->access$700(Lorg/zbus/mq/server/MqAdaptor;)Lorg/zbus/mq/server/MqServerConfig;

    move-result-object v1

    invoke-virtual {v1}, Lorg/zbus/mq/server/MqServerConfig;->getRegisterToken()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "registerToken unmatched"

    .line 306
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 307
    invoke-static {p1, p2}, Lorg/zbus/mq/server/ReplyKit;->reply403(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void

    :cond_0
    const-string v0, "mq_name"

    const-string v1, ""

    .line 310
    invoke-virtual {p1, v0, v1}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 311
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    .line 312
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "Missing mq_name"

    .line 313
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 314
    invoke-static {p1, p2}, Lorg/zbus/mq/server/ReplyKit;->reply400(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void

    .line 317
    :cond_1
    iget-object v1, p0, Lorg/zbus/mq/server/MqAdaptor$4;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {v1}, Lorg/zbus/mq/server/MqAdaptor;->access$800(Lorg/zbus/mq/server/MqAdaptor;)Ljava/util/Map;

    move-result-object v1

    monitor-enter v1

    .line 318
    :try_start_0
    iget-object v2, p0, Lorg/zbus/mq/server/MqAdaptor$4;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {v2}, Lorg/zbus/mq/server/MqAdaptor;->access$800(Lorg/zbus/mq/server/MqAdaptor;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/zbus/mq/server/AbstractMQ;

    if-nez v2, :cond_2

    .line 320
    invoke-static {p1, p2}, Lorg/zbus/mq/server/ReplyKit;->reply404(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    .line 321
    monitor-exit v1

    return-void

    .line 323
    :cond_2
    iget-object v3, v2, Lorg/zbus/mq/server/AbstractMQ;->masterMq:Lorg/zbus/mq/server/AbstractMQ;

    if-eqz v3, :cond_3

    .line 324
    iget-object v3, v2, Lorg/zbus/mq/server/AbstractMQ;->masterMq:Lorg/zbus/mq/server/AbstractMQ;

    invoke-virtual {v3, v2}, Lorg/zbus/mq/server/AbstractMQ;->removeSlaveMq(Lorg/zbus/mq/server/AbstractMQ;)V

    .line 327
    :cond_3
    iget-object v3, v2, Lorg/zbus/mq/server/AbstractMQ;->msgQ:Lorg/zbus/mq/disk/MessageQueue;

    instance-of v3, v3, Lorg/zbus/mq/disk/MessageDiskQueue;

    if-eqz v3, :cond_4

    .line 328
    iget-object v3, v2, Lorg/zbus/mq/server/AbstractMQ;->msgQ:Lorg/zbus/mq/disk/MessageQueue;

    check-cast v3, Lorg/zbus/mq/disk/MessageDiskQueue;

    .line 329
    iget-object v4, p0, Lorg/zbus/mq/server/MqAdaptor$4;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {v4}, Lorg/zbus/mq/server/MqAdaptor;->access$900(Lorg/zbus/mq/server/MqAdaptor;)Lorg/zbus/mq/disk/DiskQueuePool;

    move-result-object v4

    invoke-virtual {v3}, Lorg/zbus/mq/disk/MessageDiskQueue;->getDiskQueue()Lorg/zbus/mq/disk/DiskQueue;

    move-result-object v3

    invoke-virtual {v4, v3}, Lorg/zbus/mq/disk/DiskQueuePool;->deleteDiskQueue(Lorg/zbus/mq/disk/DiskQueue;)V

    .line 332
    :cond_4
    iget-object v3, p0, Lorg/zbus/mq/server/MqAdaptor$4;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {v3}, Lorg/zbus/mq/server/MqAdaptor;->access$800(Lorg/zbus/mq/server/MqAdaptor;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 333
    invoke-virtual {v2}, Lorg/zbus/mq/server/AbstractMQ;->close()V

    .line 334
    invoke-static {p1, p2}, Lorg/zbus/mq/server/ReplyKit;->reply200(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    .line 335
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
