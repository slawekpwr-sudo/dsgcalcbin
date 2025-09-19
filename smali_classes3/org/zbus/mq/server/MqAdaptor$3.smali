.class Lorg/zbus/mq/server/MqAdaptor$3;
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

    .line 269
    iput-object p1, p0, Lorg/zbus/mq/server/MqAdaptor$3;->this$0:Lorg/zbus/mq/server/MqAdaptor;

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

    .line 269
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/mq/server/MqAdaptor$3;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 272
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getRecver()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_0

    return-void

    .line 276
    :cond_0
    iget-object v0, p0, Lorg/zbus/mq/server/MqAdaptor$3;->this$0:Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {v0}, Lorg/zbus/mq/server/MqAdaptor;->access$600(Lorg/zbus/mq/server/MqAdaptor;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zbus/net/Session;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    .line 278
    invoke-static {}, Lorg/zbus/mq/server/MqAdaptor;->access$300()Lorg/zbus/kit/log/Logger;

    move-result-object p1

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p2, v0, v1

    const-string p2, "Missing target %s"

    invoke-virtual {p1, p2, v0}, Lorg/zbus/kit/log/Logger;->warn(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_1
    const-string v3, "ack"

    .line 281
    invoke-virtual {p1, v3}, Lorg/zbus/net/http/Message;->removeHead(Ljava/lang/String;)Ljava/lang/String;

    const-string v3, "recver"

    .line 282
    invoke-virtual {p1, v3}, Lorg/zbus/net/http/Message;->removeHead(Ljava/lang/String;)Ljava/lang/String;

    const-string v3, "cmd"

    .line 283
    invoke-virtual {p1, v3}, Lorg/zbus/net/http/Message;->removeHead(Ljava/lang/String;)Ljava/lang/String;

    .line 286
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getOriginStatus()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 287
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getOriginStatus()Ljava/lang/String;

    move-result-object v3

    const-string v4, "reply_code"

    .line 288
    invoke-virtual {p1, v4}, Lorg/zbus/net/http/Message;->removeHead(Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    :cond_2
    const-string v3, "200"

    .line 290
    :goto_0
    invoke-virtual {p1, v3}, Lorg/zbus/net/http/Message;->asResponse(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 293
    :try_start_0
    invoke-interface {v0, p1}, Lorg/zbus/net/Session;->write(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 295
    :catch_0
    invoke-static {}, Lorg/zbus/mq/server/MqAdaptor;->access$300()Lorg/zbus/kit/log/Logger;

    move-result-object p1

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p2, v0, v1

    const-string p2, "Target(%s) write failed, Ignore"

    invoke-virtual {p1, p2, v0}, Lorg/zbus/kit/log/Logger;->warn(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
