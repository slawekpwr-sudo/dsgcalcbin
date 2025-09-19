.class Lorg/zbus/rpc/mq/Service$1;
.super Ljava/lang/Object;
.source "Service.java"

# interfaces
.implements Lorg/zbus/mq/Consumer$ConsumerHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/rpc/mq/Service;->start()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zbus/rpc/mq/Service;

.field final synthetic val$processor:Lorg/zbus/net/http/Message$MessageProcessor;


# direct methods
.method constructor <init>(Lorg/zbus/rpc/mq/Service;Lorg/zbus/net/http/Message$MessageProcessor;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lorg/zbus/rpc/mq/Service$1;->this$0:Lorg/zbus/rpc/mq/Service;

    iput-object p2, p0, Lorg/zbus/rpc/mq/Service$1;->val$processor:Lorg/zbus/net/http/Message$MessageProcessor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handle(Lorg/zbus/net/http/Message;Lorg/zbus/mq/Consumer;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    iget-object v0, p0, Lorg/zbus/rpc/mq/Service$1;->this$0:Lorg/zbus/rpc/mq/Service;

    iget-object v0, v0, Lorg/zbus/rpc/mq/Service;->config:Lorg/zbus/rpc/mq/ServiceConfig;

    invoke-virtual {v0}, Lorg/zbus/rpc/mq/ServiceConfig;->isVerbose()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 119
    invoke-static {}, Lorg/zbus/rpc/mq/Service;->access$000()Lorg/zbus/kit/log/Logger;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Request:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;)V

    .line 121
    :cond_0
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getMq()Ljava/lang/String;

    move-result-object v0

    .line 122
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object v1

    .line 123
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getSender()Ljava/lang/String;

    move-result-object v2

    .line 124
    iget-object v3, p0, Lorg/zbus/rpc/mq/Service$1;->val$processor:Lorg/zbus/net/http/Message$MessageProcessor;

    invoke-interface {v3, p1}, Lorg/zbus/net/http/Message$MessageProcessor;->process(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 127
    invoke-virtual {p1, v1}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    .line 128
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setMq(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 129
    invoke-virtual {p1, v2}, Lorg/zbus/net/http/Message;->setRecver(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 130
    iget-object v0, p0, Lorg/zbus/rpc/mq/Service$1;->this$0:Lorg/zbus/rpc/mq/Service;

    iget-object v0, v0, Lorg/zbus/rpc/mq/Service;->config:Lorg/zbus/rpc/mq/ServiceConfig;

    invoke-virtual {v0}, Lorg/zbus/rpc/mq/ServiceConfig;->isVerbose()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 131
    invoke-static {}, Lorg/zbus/rpc/mq/Service;->access$000()Lorg/zbus/kit/log/Logger;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Response:\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;)V

    .line 134
    :cond_1
    invoke-virtual {p2, p1}, Lorg/zbus/mq/Consumer;->routeMessage(Lorg/zbus/net/http/Message;)V

    :cond_2
    return-void
.end method
