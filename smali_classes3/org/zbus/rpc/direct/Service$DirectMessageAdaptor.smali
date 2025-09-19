.class Lorg/zbus/rpc/direct/Service$DirectMessageAdaptor;
.super Lorg/zbus/net/http/MessageAdaptor;
.source "Service.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/rpc/direct/Service;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "DirectMessageAdaptor"
.end annotation


# instance fields
.field private final processor:Lorg/zbus/net/http/Message$MessageProcessor;


# direct methods
.method public constructor <init>(Lorg/zbus/net/http/Message$MessageProcessor;)V
    .locals 0

    .line 101
    invoke-direct {p0}, Lorg/zbus/net/http/MessageAdaptor;-><init>()V

    .line 102
    iput-object p1, p0, Lorg/zbus/rpc/direct/Service$DirectMessageAdaptor;->processor:Lorg/zbus/net/http/Message$MessageProcessor;

    return-void
.end method

.method private handleUrlMessage(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)Lorg/zbus/net/http/Message;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getBody()[B

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getBody()[B

    move-result-object p2

    array-length p2, p2

    if-nez p2, :cond_4

    .line 107
    :cond_0
    new-instance p2, Lorg/zbus/mq/server/UrlInfo;

    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getUrl()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p2, v0, v1}, Lorg/zbus/mq/server/UrlInfo;-><init>(Ljava/lang/String;Z)V

    .line 109
    iget-object v0, p2, Lorg/zbus/mq/server/UrlInfo;->module:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_1

    move-object v0, v1

    goto :goto_0

    :cond_1
    iget-object v0, p2, Lorg/zbus/mq/server/UrlInfo;->module:Ljava/lang/String;

    .line 110
    :goto_0
    iget-object v2, p2, Lorg/zbus/mq/server/UrlInfo;->method:Ljava/lang/String;

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    iget-object v1, p2, Lorg/zbus/mq/server/UrlInfo;->method:Ljava/lang/String;

    .line 112
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "{"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\"module\": \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\""

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 113
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", \"method\": \""

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 114
    iget-object v1, p2, Lorg/zbus/mq/server/UrlInfo;->params:Ljava/lang/String;

    if-eqz v1, :cond_3

    .line 115
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", \"params\": ["

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p2, Lorg/zbus/mq/server/UrlInfo;->params:Ljava/lang/String;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "]"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 117
    :cond_3
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "}"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 118
    invoke-virtual {p1, p2}, Lorg/zbus/net/http/Message;->setJsonBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    :cond_4
    return-object p1
.end method


# virtual methods
.method public onSessionMessage(Ljava/lang/Object;Lorg/zbus/net/Session;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 124
    check-cast p1, Lorg/zbus/net/http/Message;

    .line 125
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getCmd()Ljava/lang/String;

    move-result-object v0

    const-string v1, "heartbeat"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 129
    :cond_0
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object v0

    .line 130
    invoke-direct {p0, p1, p2}, Lorg/zbus/rpc/direct/Service$DirectMessageAdaptor;->handleUrlMessage(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)Lorg/zbus/net/http/Message;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 133
    :cond_1
    iget-object v1, p0, Lorg/zbus/rpc/direct/Service$DirectMessageAdaptor;->processor:Lorg/zbus/net/http/Message$MessageProcessor;

    invoke-interface {v1, p1}, Lorg/zbus/net/http/Message$MessageProcessor;->process(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 135
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    .line 136
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getStatus()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    const/16 v0, 0xc8

    .line 137
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;

    .line 139
    :cond_2
    invoke-interface {p2, p1}, Lorg/zbus/net/Session;->write(Ljava/lang/Object;)V

    :cond_3
    return-void
.end method
