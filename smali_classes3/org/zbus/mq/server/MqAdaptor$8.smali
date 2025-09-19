.class Lorg/zbus/mq/server/MqAdaptor$8;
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

    .line 442
    iput-object p1, p0, Lorg/zbus/mq/server/MqAdaptor$8;->this$0:Lorg/zbus/mq/server/MqAdaptor;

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

    .line 442
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/mq/server/MqAdaptor$8;->handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public handle(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 444
    new-instance p1, Lorg/zbus/net/http/Message;

    invoke-direct {p1}, Lorg/zbus/net/http/Message;-><init>()V

    const-string v0, "200"

    .line 445
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setStatus(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    const-string v0, "content-type"

    const-string v1, "application/javascript"

    .line 446
    invoke-virtual {p1, v0, v1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "jquery.js"

    .line 447
    invoke-static {v0}, Lorg/zbus/kit/FileKit;->loadFileContent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 448
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 449
    invoke-interface {p2, p1}, Lorg/zbus/net/Session;->write(Ljava/lang/Object;)V

    return-void
.end method
