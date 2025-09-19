.class public Lorg/zbus/net/http/MessageAdaptor;
.super Ljava/lang/Object;
.source "MessageAdaptor.java"

# interfaces
.implements Lorg/zbus/net/IoAdaptor;


# instance fields
.field protected cmdHandlerMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zbus/net/http/Message$MessageHandler;",
            ">;"
        }
    .end annotation
.end field

.field protected filterHandler:Lorg/zbus/net/http/Message$MessageHandler;

.field protected urlHandlerMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zbus/net/http/Message$MessageProcessor;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/net/http/MessageAdaptor;->cmdHandlerMap:Ljava/util/Map;

    .line 37
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/net/http/MessageAdaptor;->urlHandlerMap:Ljava/util/Map;

    .line 40
    new-instance v0, Lorg/zbus/net/http/MessageAdaptor$1;

    invoke-direct {v0, p0}, Lorg/zbus/net/http/MessageAdaptor$1;-><init>(Lorg/zbus/net/http/MessageAdaptor;)V

    const-string v1, "heartbeat"

    invoke-virtual {p0, v1, v0}, Lorg/zbus/net/http/MessageAdaptor;->cmd(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    return-void
.end method


# virtual methods
.method public cmd(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V
    .locals 1

    .line 48
    iget-object v0, p0, Lorg/zbus/net/http/MessageAdaptor;->cmdHandlerMap:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onSessionCreated(Lorg/zbus/net/Session;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public onSessionError(Ljava/lang/Throwable;Lorg/zbus/net/Session;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    return-void
.end method

.method public onSessionIdle(Lorg/zbus/net/Session;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public onSessionMessage(Ljava/lang/Object;Lorg/zbus/net/Session;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 79
    check-cast p1, Lorg/zbus/net/http/Message;

    .line 80
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object v0

    .line 82
    iget-object v1, p0, Lorg/zbus/net/http/MessageAdaptor;->filterHandler:Lorg/zbus/net/http/Message$MessageHandler;

    if-eqz v1, :cond_0

    .line 83
    invoke-interface {v1, p1, p2}, Lorg/zbus/net/http/Message$MessageHandler;->handle(Ljava/lang/Object;Lorg/zbus/net/Session;)V

    .line 86
    :cond_0
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getCmd()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 88
    iget-object v2, p0, Lorg/zbus/net/http/MessageAdaptor;->cmdHandlerMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/net/http/Message$MessageHandler;

    if-eqz v1, :cond_1

    .line 90
    invoke-interface {v1, p1, p2}, Lorg/zbus/net/http/Message$MessageHandler;->handle(Ljava/lang/Object;Lorg/zbus/net/Session;)V

    return-void

    .line 95
    :cond_1
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getRequestPath()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    .line 97
    new-instance p1, Lorg/zbus/net/http/Message;

    invoke-direct {p1}, Lorg/zbus/net/http/Message;-><init>()V

    .line 98
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    const/16 v0, 0x190

    .line 99
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;

    const-string v0, "Bad Format(400): Missing Command and RequestPath"

    .line 100
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 101
    invoke-interface {p2, p1}, Lorg/zbus/net/Session;->write(Ljava/lang/Object;)V

    return-void

    .line 105
    :cond_2
    iget-object v2, p0, Lorg/zbus/net/http/MessageAdaptor;->urlHandlerMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/zbus/net/http/Message$MessageProcessor;

    if-eqz v2, :cond_5

    .line 109
    :try_start_0
    invoke-interface {v2, p1}, Lorg/zbus/net/http/Message$MessageProcessor;->process(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 111
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    .line 112
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getStatus()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3

    const/16 v0, 0xc8

    .line 113
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;

    .line 115
    :cond_3
    invoke-interface {p2, p1}, Lorg/zbus/net/Session;->write(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 118
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    const/16 v1, 0x1f4

    .line 119
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;

    .line 120
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Internal Error(500): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 121
    invoke-interface {p2, v0}, Lorg/zbus/net/Session;->write(Ljava/lang/Object;)V

    :cond_4
    :goto_0
    return-void

    .line 127
    :cond_5
    new-instance p1, Lorg/zbus/net/http/Message;

    invoke-direct {p1}, Lorg/zbus/net/http/Message;-><init>()V

    .line 128
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    const/16 v0, 0x194

    .line 129
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "Not Found(404): %s"

    .line 130
    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 131
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 132
    invoke-interface {p2, p1}, Lorg/zbus/net/Session;->write(Ljava/lang/Object;)V

    return-void
.end method

.method public onSessionToDestroy(Lorg/zbus/net/Session;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public registerFilterHandler(Lorg/zbus/net/http/Message$MessageHandler;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lorg/zbus/net/http/MessageAdaptor;->filterHandler:Lorg/zbus/net/http/Message$MessageHandler;

    return-void
.end method

.method public url(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageProcessor;)V
    .locals 2

    const-string v0, "/"

    .line 52
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 53
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 56
    :cond_0
    iget-object v1, p0, Lorg/zbus/net/http/MessageAdaptor;->urlHandlerMap:Ljava/util/Map;

    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    .line 59
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 61
    :cond_1
    new-instance v0, Lorg/zbus/net/http/MessageAdaptor$2;

    invoke-direct {v0, p0, p2}, Lorg/zbus/net/http/MessageAdaptor$2;-><init>(Lorg/zbus/net/http/MessageAdaptor;Lorg/zbus/net/http/Message$MessageProcessor;)V

    invoke-virtual {p0, p1, v0}, Lorg/zbus/net/http/MessageAdaptor;->cmd(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    return-void
.end method
