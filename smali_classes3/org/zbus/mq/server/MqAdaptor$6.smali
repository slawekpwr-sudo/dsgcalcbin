.class Lorg/zbus/mq/server/MqAdaptor$6;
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

    .line 416
    iput-object p1, p0, Lorg/zbus/mq/server/MqAdaptor$6;->this$0:Lorg/zbus/mq/server/MqAdaptor;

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

    .line 416
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/mq/server/MqAdaptor$6;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 418
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    const/16 v1, 0xc8

    .line 419
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;

    .line 420
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    const-string p1, "OK"

    .line 421
    invoke-virtual {v0, p1}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 422
    invoke-interface {p2, v0}, Lorg/zbus/net/Session;->write(Ljava/lang/Object;)V

    return-void
.end method
