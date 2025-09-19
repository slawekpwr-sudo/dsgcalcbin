.class Lorg/zbus/mq/server/MqAdaptor$5;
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

    .line 339
    iput-object p1, p0, Lorg/zbus/mq/server/MqAdaptor$5;->this$0:Lorg/zbus/mq/server/MqAdaptor;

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

    .line 339
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/mq/server/MqAdaptor$5;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "register_token"

    const-string v1, ""

    .line 342
    invoke-virtual {p1, v0, v1}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 343
    iget-object v1, p0, Lorg/zbus/mq/server/MqAdaptor$5;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {v1}, Lorg/zbus/mq/server/MqAdaptor;->access$700(Lorg/zbus/mq/server/MqAdaptor;)Lorg/zbus/mq/server/MqServerConfig;

    move-result-object v1

    invoke-virtual {v1}, Lorg/zbus/mq/server/MqServerConfig;->getRegisterToken()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "registerToken unmatched"

    .line 344
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 345
    invoke-static {p1, p2}, Lorg/zbus/mq/server/ReplyKit;->reply403(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void

    :cond_0
    const-string v0, "mq_name"

    const-string v1, ""

    .line 349
    invoke-virtual {p1, v0, v1}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 350
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    .line 351
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "Missing mq_name"

    .line 352
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 353
    invoke-static {p1, p2}, Lorg/zbus/mq/server/ReplyKit;->reply400(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void

    .line 356
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lorg/zbus/mq/Protocol$MqMode;->MQ:Lorg/zbus/mq/Protocol$MqMode;

    invoke-virtual {v2}, Lorg/zbus/mq/Protocol$MqMode;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "mq_mode"

    invoke-virtual {p1, v2, v1}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 357
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 360
    :try_start_0
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "access_token"

    const-string v3, ""

    .line 367
    invoke-virtual {p1, v2, v3}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 368
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getMasterMq()Ljava/lang/String;

    move-result-object v3

    .line 369
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getMasterToken()Ljava/lang/String;

    move-result-object v4

    .line 372
    iget-object v5, p0, Lorg/zbus/mq/server/MqAdaptor$5;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {v5}, Lorg/zbus/mq/server/MqAdaptor;->access$800(Lorg/zbus/mq/server/MqAdaptor;)Ljava/util/Map;

    move-result-object v5

    monitor-enter v5

    .line 373
    :try_start_1
    iget-object v6, p0, Lorg/zbus/mq/server/MqAdaptor$5;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {v6}, Lorg/zbus/mq/server/MqAdaptor;->access$800(Lorg/zbus/mq/server/MqAdaptor;)Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/zbus/mq/server/AbstractMQ;

    if-eqz v6, :cond_2

    .line 375
    invoke-static {p1, p2}, Lorg/zbus/mq/server/ReplyKit;->reply200(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    .line 376
    monitor-exit v5

    return-void

    .line 380
    :cond_2
    sget-object v6, Lorg/zbus/mq/Protocol$MqMode;->Memory:Lorg/zbus/mq/Protocol$MqMode;

    invoke-static {v1, v6}, Lorg/zbus/mq/Protocol$MqMode;->isEnabled(ILorg/zbus/mq/Protocol$MqMode;)Z

    move-result v6

    if-nez v6, :cond_4

    sget-object v6, Lorg/zbus/mq/Protocol$MqMode;->RPC:Lorg/zbus/mq/Protocol$MqMode;

    .line 381
    invoke-static {v1, v6}, Lorg/zbus/mq/Protocol$MqMode;->isEnabled(ILorg/zbus/mq/Protocol$MqMode;)Z

    move-result v6

    if-nez v6, :cond_4

    sget-object v6, Lorg/zbus/mq/Protocol$MqMode;->PubSub:Lorg/zbus/mq/Protocol$MqMode;

    .line 382
    invoke-static {v1, v6}, Lorg/zbus/mq/Protocol$MqMode;->isEnabled(ILorg/zbus/mq/Protocol$MqMode;)Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_0

    .line 385
    :cond_3
    iget-object v6, p0, Lorg/zbus/mq/server/MqAdaptor$5;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {v6}, Lorg/zbus/mq/server/MqAdaptor;->access$900(Lorg/zbus/mq/server/MqAdaptor;)Lorg/zbus/mq/disk/DiskQueuePool;

    move-result-object v6

    invoke-virtual {v6, v0}, Lorg/zbus/mq/disk/DiskQueuePool;->getDiskQueue(Ljava/lang/String;)Lorg/zbus/mq/disk/DiskQueue;

    move-result-object v6

    .line 386
    new-instance v7, Lorg/zbus/mq/disk/MessageDiskQueue;

    invoke-direct {v7, v0, v1, v6}, Lorg/zbus/mq/disk/MessageDiskQueue;-><init>(Ljava/lang/String;ILorg/zbus/mq/disk/DiskQueue;)V

    goto :goto_1

    .line 383
    :cond_4
    :goto_0
    new-instance v7, Lorg/zbus/mq/disk/MessageMemoryQueue;

    invoke-direct {v7}, Lorg/zbus/mq/disk/MessageMemoryQueue;-><init>()V

    .line 389
    :goto_1
    sget-object v6, Lorg/zbus/mq/Protocol$MqMode;->PubSub:Lorg/zbus/mq/Protocol$MqMode;

    invoke-static {v1, v6}, Lorg/zbus/mq/Protocol$MqMode;->isEnabled(ILorg/zbus/mq/Protocol$MqMode;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 390
    new-instance v6, Lorg/zbus/mq/server/PubSub;

    invoke-direct {v6, v0, v7}, Lorg/zbus/mq/server/PubSub;-><init>(Ljava/lang/String;Lorg/zbus/mq/disk/MessageQueue;)V

    goto :goto_2

    .line 392
    :cond_5
    new-instance v6, Lorg/zbus/mq/server/MQ;

    invoke-direct {v6, v0, v7}, Lorg/zbus/mq/server/MQ;-><init>(Ljava/lang/String;Lorg/zbus/mq/disk/MessageQueue;)V

    .line 394
    :goto_2
    invoke-virtual {v6, v1}, Lorg/zbus/mq/server/AbstractMQ;->setMode(I)V

    .line 395
    invoke-interface {p2}, Lorg/zbus/net/Session;->getRemoteAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Lorg/zbus/mq/server/AbstractMQ;->setCreator(Ljava/lang/String;)V

    .line 396
    invoke-virtual {v6, v2}, Lorg/zbus/mq/server/AbstractMQ;->setAccessToken(Ljava/lang/String;)V

    if-eqz v3, :cond_7

    .line 398
    iget-object v1, p0, Lorg/zbus/mq/server/MqAdaptor$5;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {v1}, Lorg/zbus/mq/server/MqAdaptor;->access$800(Lorg/zbus/mq/server/MqAdaptor;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/mq/server/AbstractMQ;

    if-nez v4, :cond_6

    const-string v4, ""

    :cond_6
    if-eqz v1, :cond_7

    .line 402
    invoke-virtual {v1}, Lorg/zbus/mq/server/AbstractMQ;->getAccessToken()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 403
    invoke-virtual {v1, v6}, Lorg/zbus/mq/server/AbstractMQ;->addSlaveMq(Lorg/zbus/mq/server/AbstractMQ;)V

    .line 407
    :cond_7
    invoke-static {}, Lorg/zbus/mq/server/MqAdaptor;->access$300()Lorg/zbus/kit/log/Logger;

    move-result-object v1

    const-string v2, "MQ Created: %s"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v6, v3, v4

    invoke-virtual {v1, v2, v3}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 408
    iget-object v1, p0, Lorg/zbus/mq/server/MqAdaptor$5;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {v1}, Lorg/zbus/mq/server/MqAdaptor;->access$800(Lorg/zbus/mq/server/MqAdaptor;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, v0, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 409
    invoke-static {p1, p2}, Lorg/zbus/mq/server/ReplyKit;->reply200(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    .line 411
    iget-object p1, p0, Lorg/zbus/mq/server/MqAdaptor$5;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {p1}, Lorg/zbus/mq/server/MqAdaptor;->access$500(Lorg/zbus/mq/server/MqAdaptor;)Lorg/zbus/mq/server/MqServer;

    move-result-object p1

    invoke-virtual {p1, v6}, Lorg/zbus/mq/server/MqServer;->pubEntryUpdate(Lorg/zbus/mq/server/AbstractMQ;)V

    .line 412
    monitor-exit v5

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :catch_0
    const-string v0, "mq_mode invalid"

    .line 362
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 363
    invoke-static {p1, p2}, Lorg/zbus/mq/server/ReplyKit;->reply400(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void
.end method
