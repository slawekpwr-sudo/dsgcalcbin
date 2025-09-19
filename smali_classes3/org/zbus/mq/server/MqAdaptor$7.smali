.class Lorg/zbus/mq/server/MqAdaptor$7;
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

    .line 426
    iput-object p1, p0, Lorg/zbus/mq/server/MqAdaptor$7;->this$0:Lorg/zbus/mq/server/MqAdaptor;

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

    .line 426
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/mq/server/MqAdaptor$7;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 428
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object p1

    .line 429
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    const-string v1, "200"

    .line 430
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setStatus(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 431
    invoke-virtual {v0, p1}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    const-string p1, "content-type"

    const-string v1, "text/html"

    .line 432
    invoke-virtual {v0, p1, v1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "zbus.htm"

    .line 433
    invoke-static {p1}, Lorg/zbus/kit/FileKit;->loadFileContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, ""

    .line 434
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p1, "<strong>zbus.htm file missing</strong>"

    .line 437
    :cond_0
    invoke-virtual {v0, p1}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 438
    invoke-interface {p2, v0}, Lorg/zbus/net/Session;->write(Ljava/lang/Object;)V

    return-void
.end method
