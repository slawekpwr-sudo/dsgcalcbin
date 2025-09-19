.class Lorg/zbus/mq/server/MqAdaptor$1;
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

    .line 177
    iput-object p1, p0, Lorg/zbus/mq/server/MqAdaptor$1;->this$0:Lorg/zbus/mq/server/MqAdaptor;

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

    .line 177
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/mq/server/MqAdaptor$1;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 180
    iget-object v0, p0, Lorg/zbus/mq/server/MqAdaptor$1;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {v0, p1, p2}, Lorg/zbus/mq/server/MqAdaptor;->access$000(Lorg/zbus/mq/server/MqAdaptor;Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)Lorg/zbus/mq/server/AbstractMQ;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 182
    :cond_0
    iget-object v1, p0, Lorg/zbus/mq/server/MqAdaptor$1;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {v1, v0, p1}, Lorg/zbus/mq/server/MqAdaptor;->access$100(Lorg/zbus/mq/server/MqAdaptor;Lorg/zbus/mq/server/AbstractMQ;Lorg/zbus/net/http/Message;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 183
    invoke-static {p1, p2}, Lorg/zbus/mq/server/ReplyKit;->reply403(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void

    .line 187
    :cond_1
    invoke-virtual {v0}, Lorg/zbus/mq/server/AbstractMQ;->getMode()I

    move-result v1

    sget-object v2, Lorg/zbus/mq/Protocol$MqMode;->RPC:Lorg/zbus/mq/Protocol$MqMode;

    invoke-static {v1, v2}, Lorg/zbus/mq/Protocol$MqMode;->isEnabled(ILorg/zbus/mq/Protocol$MqMode;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 188
    move-object v1, v0

    check-cast v1, Lorg/zbus/mq/server/MQ;

    .line 189
    invoke-virtual {v1}, Lorg/zbus/mq/server/MQ;->consumerOnlineCount()I

    move-result v1

    if-nez v1, :cond_2

    .line 190
    invoke-static {p1, p2}, Lorg/zbus/mq/server/ReplyKit;->reply502(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void

    .line 196
    :cond_2
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->isAck()Z

    move-result v1

    .line 198
    iget-object v2, p0, Lorg/zbus/mq/server/MqAdaptor$1;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {v2}, Lorg/zbus/mq/server/MqAdaptor;->access$200(Lorg/zbus/mq/server/MqAdaptor;)Lorg/zbus/mq/server/filter/MqFilter;

    move-result-object v2

    invoke-interface {v2, p1}, Lorg/zbus/mq/server/filter/MqFilter;->permit(Lorg/zbus/net/http/Message;)Z

    move-result v2

    if-nez v2, :cond_4

    if-eqz v1, :cond_3

    .line 200
    invoke-static {p1, p2}, Lorg/zbus/mq/server/ReplyKit;->reply406(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    :cond_3
    return-void

    :cond_4
    const-string v2, "cmd"

    .line 205
    invoke-virtual {p1, v2}, Lorg/zbus/net/http/Message;->removeHead(Ljava/lang/String;)Ljava/lang/String;

    const-string v2, "ack"

    .line 206
    invoke-virtual {p1, v2}, Lorg/zbus/net/http/Message;->removeHead(Ljava/lang/String;)Ljava/lang/String;

    .line 207
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getTtl()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 210
    :try_start_0
    invoke-static {v2}, Lorg/zbus/kit/TimeKit;->parseTimeWithUnit(Ljava/lang/String;)J

    move-result-wide v2

    const-string v4, "expire"

    .line 211
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    add-long/2addr v5, v2

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {p1, v4, v2}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    :cond_5
    :goto_0
    const-string v2, "delay"

    .line 217
    invoke-virtual {p1, v2}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_7

    .line 219
    invoke-static {v2}, Lorg/zbus/kit/TimeKit;->parseDelayTime(Ljava/lang/String;)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-lez v6, :cond_7

    .line 221
    iget-object v4, p0, Lorg/zbus/mq/server/MqAdaptor$1;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {v4}, Lorg/zbus/mq/server/MqAdaptor;->access$400(Lorg/zbus/mq/server/MqAdaptor;)Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v4

    new-instance v5, Lorg/zbus/mq/server/MqAdaptor$1$1;

    invoke-direct {v5, p0, v0, p1, p2}, Lorg/zbus/mq/server/MqAdaptor$1$1;-><init>(Lorg/zbus/mq/server/MqAdaptor$1;Lorg/zbus/mq/server/AbstractMQ;Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v4, v5, v2, v3, v0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    if-eqz v1, :cond_6

    .line 234
    invoke-static {p1, p2}, Lorg/zbus/mq/server/ReplyKit;->reply200(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    :cond_6
    return-void

    .line 240
    :cond_7
    invoke-virtual {v0, p1, p2}, Lorg/zbus/mq/server/AbstractMQ;->produce(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    .line 241
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v0, Lorg/zbus/mq/server/AbstractMQ;->lastUpdateTime:J

    if-eqz v1, :cond_8

    .line 244
    invoke-static {p1, p2}, Lorg/zbus/mq/server/ReplyKit;->reply200(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    :cond_8
    return-void
.end method
