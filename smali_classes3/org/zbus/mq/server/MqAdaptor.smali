.class public Lorg/zbus/mq/server/MqAdaptor;
.super Lorg/zbus/net/http/MessageAdaptor;
.source "MqAdaptor.java"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field private static final log:Lorg/zbus/kit/log/Logger;


# instance fields
.field private addKeyHandler:Lorg/zbus/net/http/Message$MessageHandler;

.field private final config:Lorg/zbus/mq/server/MqServerConfig;

.field private consumeHandler:Lorg/zbus/net/http/Message$MessageHandler;

.field private createMqHandler:Lorg/zbus/net/http/Message$MessageHandler;

.field private dataHandler:Lorg/zbus/net/http/Message$MessageHandler;

.field private diskQueuePool:Lorg/zbus/mq/disk/DiskQueuePool;

.field private final handlerMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zbus/net/http/Message$MessageHandler;",
            ">;"
        }
    .end annotation
.end field

.field private heartbeatHandler:Lorg/zbus/net/http/Message$MessageHandler;

.field private homeHandler:Lorg/zbus/net/http/Message$MessageHandler;

.field private jqueryHandler:Lorg/zbus/net/http/Message$MessageHandler;

.field private mqFilter:Lorg/zbus/mq/server/filter/MqFilter;

.field private final mqServer:Lorg/zbus/mq/server/MqServer;

.field private final mqTable:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zbus/mq/server/AbstractMQ;",
            ">;"
        }
    .end annotation
.end field

.field private produceHandler:Lorg/zbus/net/http/Message$MessageHandler;

.field private queryMqHandler:Lorg/zbus/net/http/Message$MessageHandler;

.field private removeKeyHandler:Lorg/zbus/net/http/Message$MessageHandler;

.field private removeMqHandler:Lorg/zbus/net/http/Message$MessageHandler;

.field private routeHandler:Lorg/zbus/net/http/Message$MessageHandler;

.field private final sessionTable:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zbus/net/Session;",
            ">;"
        }
    .end annotation
.end field

.field private testHandler:Lorg/zbus/net/http/Message$MessageHandler;

.field private timer:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

.field private verbose:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    const-class v0, Lorg/zbus/mq/server/MqAdaptor;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/mq/server/MqAdaptor;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public constructor <init>(Lorg/zbus/mq/server/MqServer;)V
    .locals 2

    .line 48
    invoke-direct {p0}, Lorg/zbus/net/http/MessageAdaptor;-><init>()V

    .line 37
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->handlerMap:Ljava/util/Map;

    const/4 v0, 0x0

    .line 39
    iput-boolean v0, p0, Lorg/zbus/mq/server/MqAdaptor;->verbose:Z

    .line 45
    new-instance v0, Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;-><init>(I)V

    iput-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->timer:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 177
    new-instance v0, Lorg/zbus/mq/server/MqAdaptor$1;

    invoke-direct {v0, p0}, Lorg/zbus/mq/server/MqAdaptor$1;-><init>(Lorg/zbus/mq/server/MqAdaptor;)V

    iput-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->produceHandler:Lorg/zbus/net/http/Message$MessageHandler;

    .line 249
    new-instance v0, Lorg/zbus/mq/server/MqAdaptor$2;

    invoke-direct {v0, p0}, Lorg/zbus/mq/server/MqAdaptor$2;-><init>(Lorg/zbus/mq/server/MqAdaptor;)V

    iput-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->consumeHandler:Lorg/zbus/net/http/Message$MessageHandler;

    .line 269
    new-instance v0, Lorg/zbus/mq/server/MqAdaptor$3;

    invoke-direct {v0, p0}, Lorg/zbus/mq/server/MqAdaptor$3;-><init>(Lorg/zbus/mq/server/MqAdaptor;)V

    iput-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->routeHandler:Lorg/zbus/net/http/Message$MessageHandler;

    .line 301
    new-instance v0, Lorg/zbus/mq/server/MqAdaptor$4;

    invoke-direct {v0, p0}, Lorg/zbus/mq/server/MqAdaptor$4;-><init>(Lorg/zbus/mq/server/MqAdaptor;)V

    iput-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->removeMqHandler:Lorg/zbus/net/http/Message$MessageHandler;

    .line 339
    new-instance v0, Lorg/zbus/mq/server/MqAdaptor$5;

    invoke-direct {v0, p0}, Lorg/zbus/mq/server/MqAdaptor$5;-><init>(Lorg/zbus/mq/server/MqAdaptor;)V

    iput-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->createMqHandler:Lorg/zbus/net/http/Message$MessageHandler;

    .line 416
    new-instance v0, Lorg/zbus/mq/server/MqAdaptor$6;

    invoke-direct {v0, p0}, Lorg/zbus/mq/server/MqAdaptor$6;-><init>(Lorg/zbus/mq/server/MqAdaptor;)V

    iput-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->testHandler:Lorg/zbus/net/http/Message$MessageHandler;

    .line 426
    new-instance v0, Lorg/zbus/mq/server/MqAdaptor$7;

    invoke-direct {v0, p0}, Lorg/zbus/mq/server/MqAdaptor$7;-><init>(Lorg/zbus/mq/server/MqAdaptor;)V

    iput-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->homeHandler:Lorg/zbus/net/http/Message$MessageHandler;

    .line 442
    new-instance v0, Lorg/zbus/mq/server/MqAdaptor$8;

    invoke-direct {v0, p0}, Lorg/zbus/mq/server/MqAdaptor$8;-><init>(Lorg/zbus/mq/server/MqAdaptor;)V

    iput-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->jqueryHandler:Lorg/zbus/net/http/Message$MessageHandler;

    .line 453
    new-instance v0, Lorg/zbus/mq/server/MqAdaptor$9;

    invoke-direct {v0, p0}, Lorg/zbus/mq/server/MqAdaptor$9;-><init>(Lorg/zbus/mq/server/MqAdaptor;)V

    iput-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->dataHandler:Lorg/zbus/net/http/Message$MessageHandler;

    .line 466
    new-instance v0, Lorg/zbus/mq/server/MqAdaptor$10;

    invoke-direct {v0, p0}, Lorg/zbus/mq/server/MqAdaptor$10;-><init>(Lorg/zbus/mq/server/MqAdaptor;)V

    iput-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->queryMqHandler:Lorg/zbus/net/http/Message$MessageHandler;

    .line 490
    new-instance v0, Lorg/zbus/mq/server/MqAdaptor$11;

    invoke-direct {v0, p0}, Lorg/zbus/mq/server/MqAdaptor$11;-><init>(Lorg/zbus/mq/server/MqAdaptor;)V

    iput-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->addKeyHandler:Lorg/zbus/net/http/Message$MessageHandler;

    .line 511
    new-instance v0, Lorg/zbus/mq/server/MqAdaptor$12;

    invoke-direct {v0, p0}, Lorg/zbus/mq/server/MqAdaptor$12;-><init>(Lorg/zbus/mq/server/MqAdaptor;)V

    iput-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->removeKeyHandler:Lorg/zbus/net/http/Message$MessageHandler;

    .line 533
    new-instance v0, Lorg/zbus/mq/server/MqAdaptor$13;

    invoke-direct {v0, p0}, Lorg/zbus/mq/server/MqAdaptor$13;-><init>(Lorg/zbus/mq/server/MqAdaptor;)V

    iput-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->heartbeatHandler:Lorg/zbus/net/http/Message$MessageHandler;

    .line 49
    invoke-virtual {p1}, Lorg/zbus/mq/server/MqServer;->getConfig()Lorg/zbus/mq/server/MqServerConfig;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->config:Lorg/zbus/mq/server/MqServerConfig;

    .line 51
    iput-object p1, p0, Lorg/zbus/mq/server/MqAdaptor;->mqServer:Lorg/zbus/mq/server/MqServer;

    .line 52
    invoke-virtual {p1}, Lorg/zbus/mq/server/MqServer;->getMqTable()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->mqTable:Ljava/util/Map;

    .line 53
    invoke-virtual {p1}, Lorg/zbus/mq/server/MqServer;->getSessionTable()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->sessionTable:Ljava/util/Map;

    .line 54
    invoke-virtual {p1}, Lorg/zbus/mq/server/MqServer;->getMqFilter()Lorg/zbus/mq/server/filter/MqFilter;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/mq/server/MqAdaptor;->mqFilter:Lorg/zbus/mq/server/filter/MqFilter;

    .line 56
    iget-object p1, p0, Lorg/zbus/mq/server/MqAdaptor;->produceHandler:Lorg/zbus/net/http/Message$MessageHandler;

    const-string v0, "produce"

    invoke-virtual {p0, v0, p1}, Lorg/zbus/mq/server/MqAdaptor;->registerHandler(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    .line 57
    iget-object p1, p0, Lorg/zbus/mq/server/MqAdaptor;->consumeHandler:Lorg/zbus/net/http/Message$MessageHandler;

    const-string v0, "consume"

    invoke-virtual {p0, v0, p1}, Lorg/zbus/mq/server/MqAdaptor;->registerHandler(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    .line 58
    iget-object p1, p0, Lorg/zbus/mq/server/MqAdaptor;->routeHandler:Lorg/zbus/net/http/Message$MessageHandler;

    const-string v0, "route"

    invoke-virtual {p0, v0, p1}, Lorg/zbus/mq/server/MqAdaptor;->registerHandler(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    .line 60
    iget-object p1, p0, Lorg/zbus/mq/server/MqAdaptor;->createMqHandler:Lorg/zbus/net/http/Message$MessageHandler;

    const-string v0, "create_mq"

    invoke-virtual {p0, v0, p1}, Lorg/zbus/mq/server/MqAdaptor;->registerHandler(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    .line 61
    iget-object p1, p0, Lorg/zbus/mq/server/MqAdaptor;->queryMqHandler:Lorg/zbus/net/http/Message$MessageHandler;

    const-string v0, "query_mq"

    invoke-virtual {p0, v0, p1}, Lorg/zbus/mq/server/MqAdaptor;->registerHandler(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    .line 62
    iget-object p1, p0, Lorg/zbus/mq/server/MqAdaptor;->removeMqHandler:Lorg/zbus/net/http/Message$MessageHandler;

    const-string v0, "remove_mq"

    invoke-virtual {p0, v0, p1}, Lorg/zbus/mq/server/MqAdaptor;->registerHandler(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    .line 64
    iget-object p1, p0, Lorg/zbus/mq/server/MqAdaptor;->addKeyHandler:Lorg/zbus/net/http/Message$MessageHandler;

    const-string v0, "add_key"

    invoke-virtual {p0, v0, p1}, Lorg/zbus/mq/server/MqAdaptor;->registerHandler(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    .line 65
    iget-object p1, p0, Lorg/zbus/mq/server/MqAdaptor;->removeKeyHandler:Lorg/zbus/net/http/Message$MessageHandler;

    const-string v0, "remove_key"

    invoke-virtual {p0, v0, p1}, Lorg/zbus/mq/server/MqAdaptor;->registerHandler(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    .line 67
    iget-object p1, p0, Lorg/zbus/mq/server/MqAdaptor;->homeHandler:Lorg/zbus/net/http/Message$MessageHandler;

    const-string v0, ""

    invoke-virtual {p0, v0, p1}, Lorg/zbus/mq/server/MqAdaptor;->registerHandler(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    .line 68
    iget-object p1, p0, Lorg/zbus/mq/server/MqAdaptor;->dataHandler:Lorg/zbus/net/http/Message$MessageHandler;

    const-string v0, "data"

    invoke-virtual {p0, v0, p1}, Lorg/zbus/mq/server/MqAdaptor;->registerHandler(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    .line 69
    iget-object p1, p0, Lorg/zbus/mq/server/MqAdaptor;->jqueryHandler:Lorg/zbus/net/http/Message$MessageHandler;

    const-string v0, "jquery"

    invoke-virtual {p0, v0, p1}, Lorg/zbus/mq/server/MqAdaptor;->registerHandler(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    .line 70
    iget-object p1, p0, Lorg/zbus/mq/server/MqAdaptor;->testHandler:Lorg/zbus/net/http/Message$MessageHandler;

    const-string v0, "test"

    invoke-virtual {p0, v0, p1}, Lorg/zbus/mq/server/MqAdaptor;->registerHandler(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    .line 72
    iget-object p1, p0, Lorg/zbus/mq/server/MqAdaptor;->heartbeatHandler:Lorg/zbus/net/http/Message$MessageHandler;

    const-string v0, "heartbeat"

    invoke-virtual {p0, v0, p1}, Lorg/zbus/mq/server/MqAdaptor;->registerHandler(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    return-void
.end method

.method static synthetic access$000(Lorg/zbus/mq/server/MqAdaptor;Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)Lorg/zbus/mq/server/AbstractMQ;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    invoke-direct {p0, p1, p2}, Lorg/zbus/mq/server/MqAdaptor;->findMQ(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)Lorg/zbus/mq/server/AbstractMQ;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lorg/zbus/mq/server/MqAdaptor;Lorg/zbus/mq/server/AbstractMQ;Lorg/zbus/net/http/Message;)Z
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2}, Lorg/zbus/mq/server/MqAdaptor;->auth(Lorg/zbus/mq/server/AbstractMQ;Lorg/zbus/net/http/Message;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lorg/zbus/mq/server/MqAdaptor;)Lorg/zbus/mq/server/filter/MqFilter;
    .locals 0

    .line 32
    iget-object p0, p0, Lorg/zbus/mq/server/MqAdaptor;->mqFilter:Lorg/zbus/mq/server/filter/MqFilter;

    return-object p0
.end method

.method static synthetic access$300()Lorg/zbus/kit/log/Logger;
    .locals 1

    .line 32
    sget-object v0, Lorg/zbus/mq/server/MqAdaptor;->log:Lorg/zbus/kit/log/Logger;

    return-object v0
.end method

.method static synthetic access$400(Lorg/zbus/mq/server/MqAdaptor;)Ljava/util/concurrent/ScheduledThreadPoolExecutor;
    .locals 0

    .line 32
    iget-object p0, p0, Lorg/zbus/mq/server/MqAdaptor;->timer:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    return-object p0
.end method

.method static synthetic access$500(Lorg/zbus/mq/server/MqAdaptor;)Lorg/zbus/mq/server/MqServer;
    .locals 0

    .line 32
    iget-object p0, p0, Lorg/zbus/mq/server/MqAdaptor;->mqServer:Lorg/zbus/mq/server/MqServer;

    return-object p0
.end method

.method static synthetic access$600(Lorg/zbus/mq/server/MqAdaptor;)Ljava/util/Map;
    .locals 0

    .line 32
    iget-object p0, p0, Lorg/zbus/mq/server/MqAdaptor;->sessionTable:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$700(Lorg/zbus/mq/server/MqAdaptor;)Lorg/zbus/mq/server/MqServerConfig;
    .locals 0

    .line 32
    iget-object p0, p0, Lorg/zbus/mq/server/MqAdaptor;->config:Lorg/zbus/mq/server/MqServerConfig;

    return-object p0
.end method

.method static synthetic access$800(Lorg/zbus/mq/server/MqAdaptor;)Ljava/util/Map;
    .locals 0

    .line 32
    iget-object p0, p0, Lorg/zbus/mq/server/MqAdaptor;->mqTable:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$900(Lorg/zbus/mq/server/MqAdaptor;)Lorg/zbus/mq/disk/DiskQueuePool;
    .locals 0

    .line 32
    iget-object p0, p0, Lorg/zbus/mq/server/MqAdaptor;->diskQueuePool:Lorg/zbus/mq/disk/DiskQueuePool;

    return-object p0
.end method

.method private auth(Lorg/zbus/mq/server/AbstractMQ;Lorg/zbus/net/http/Message;)Z
    .locals 3

    const-string v0, ""

    const-string v1, "appid"

    .line 576
    invoke-virtual {p2, v1, v0}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    .line 577
    invoke-virtual {p2, v2, v0}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 578
    invoke-virtual {p1, v1, p2}, Lorg/zbus/mq/server/AbstractMQ;->auth(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method private cleanSession(Lorg/zbus/net/Session;)V
    .locals 3

    .line 541
    sget-object v0, Lorg/zbus/mq/server/MqAdaptor;->log:Lorg/zbus/kit/log/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Clean: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;)V

    .line 542
    iget-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->sessionTable:Ljava/util/Map;

    invoke-interface {p1}, Lorg/zbus/net/Session;->id()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "mq"

    .line 543
    invoke-interface {p1, v0}, Lorg/zbus/net/Session;->attr(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_0

    return-void

    .line 546
    :cond_0
    iget-object v1, p0, Lorg/zbus/mq/server/MqAdaptor;->mqTable:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zbus/mq/server/AbstractMQ;

    if-nez v0, :cond_1

    return-void

    .line 548
    :cond_1
    invoke-virtual {v0, p1}, Lorg/zbus/mq/server/AbstractMQ;->cleanSession(Lorg/zbus/net/Session;)V

    .line 550
    iget-object p1, p0, Lorg/zbus/mq/server/MqAdaptor;->mqServer:Lorg/zbus/mq/server/MqServer;

    invoke-virtual {p1, v0}, Lorg/zbus/mq/server/MqServer;->pubEntryUpdate(Lorg/zbus/mq/server/AbstractMQ;)V

    return-void
.end method

.method private findMQ(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)Lorg/zbus/mq/server/AbstractMQ;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 164
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getMq()Ljava/lang/String;

    move-result-object v0

    .line 165
    iget-object v1, p0, Lorg/zbus/mq/server/MqAdaptor;->mqTable:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zbus/mq/server/AbstractMQ;

    if-nez v0, :cond_0

    .line 167
    invoke-static {p1, p2}, Lorg/zbus/mq/server/ReplyKit;->reply404(Lorg/zbus/net/http/Message;Lorg/zbus/net/Session;)V

    const/4 p1, 0x0

    return-object p1

    :cond_0
    return-object v0
.end method

.method private handleUrlMessage(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;
    .locals 6

    .line 77
    new-instance v0, Lorg/zbus/mq/server/UrlInfo;

    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/zbus/mq/server/UrlInfo;-><init>(Ljava/lang/String;)V

    .line 78
    iget-boolean v1, v0, Lorg/zbus/mq/server/UrlInfo;->empty:Z

    const-string v2, ""

    if-eqz v1, :cond_0

    .line 79
    invoke-virtual {p1, v2}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    return-object p1

    .line 83
    :cond_0
    iget-object v1, v0, Lorg/zbus/mq/server/UrlInfo;->mq:Ljava/lang/String;

    if-eqz v1, :cond_8

    .line 84
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getMq()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    .line 85
    iget-object v1, v0, Lorg/zbus/mq/server/UrlInfo;->mq:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lorg/zbus/net/http/Message;->setMq(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 87
    :cond_1
    iget-object v1, v0, Lorg/zbus/mq/server/UrlInfo;->method:Ljava/lang/String;

    if-nez v1, :cond_2

    move-object v1, v2

    .line 91
    :cond_2
    iget-object v3, p0, Lorg/zbus/mq/server/MqAdaptor;->mqTable:Ljava/util/Map;

    iget-object v4, v0, Lorg/zbus/mq/server/UrlInfo;->mq:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/zbus/mq/server/AbstractMQ;

    if-eqz v3, :cond_8

    .line 93
    invoke-virtual {v3}, Lorg/zbus/mq/server/AbstractMQ;->getMode()I

    move-result v3

    sget-object v4, Lorg/zbus/mq/Protocol$MqMode;->RPC:Lorg/zbus/mq/Protocol$MqMode;

    invoke-static {v3, v4}, Lorg/zbus/mq/Protocol$MqMode;->isEnabled(ILorg/zbus/mq/Protocol$MqMode;)Z

    move-result v3

    const-string v4, "produce"

    const/4 v5, 0x0

    if-eqz v3, :cond_7

    .line 94
    iget-object v3, v0, Lorg/zbus/mq/server/UrlInfo;->method:Ljava/lang/String;

    if-nez v3, :cond_3

    iget-object v3, v0, Lorg/zbus/mq/server/UrlInfo;->cmd:Ljava/lang/String;

    if-nez v3, :cond_8

    .line 95
    :cond_3
    iget-object v3, v0, Lorg/zbus/mq/server/UrlInfo;->mq:Ljava/lang/String;

    invoke-virtual {p1, v3}, Lorg/zbus/net/http/Message;->setMq(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 96
    invoke-virtual {p1, v5}, Lorg/zbus/net/http/Message;->setAck(Z)V

    .line 97
    invoke-virtual {p1, v4}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 98
    iget-object v3, v0, Lorg/zbus/mq/server/UrlInfo;->module:Ljava/lang/String;

    if-nez v3, :cond_4

    goto :goto_0

    :cond_4
    iget-object v2, v0, Lorg/zbus/mq/server/UrlInfo;->module:Ljava/lang/String;

    .line 100
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "{"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\"module\": \""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\""

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 101
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", \"method\": \""

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 102
    iget-object v2, v0, Lorg/zbus/mq/server/UrlInfo;->params:Ljava/lang/String;

    if-eqz v2, :cond_6

    .line 103
    iget-object v2, v0, Lorg/zbus/mq/server/UrlInfo;->params:Ljava/lang/String;

    const-string v3, "["

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "]"

    if-eqz v2, :cond_5

    iget-object v2, v0, Lorg/zbus/mq/server/UrlInfo;->params:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 104
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", \"params\": "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lorg/zbus/mq/server/UrlInfo;->params:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 106
    :cond_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", \"params\": ["

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v0, Lorg/zbus/mq/server/UrlInfo;->params:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 109
    :cond_6
    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 110
    invoke-virtual {p1, v1}, Lorg/zbus/net/http/Message;->setJsonBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    goto :goto_2

    .line 113
    :cond_7
    iget-object v1, v0, Lorg/zbus/mq/server/UrlInfo;->cmd:Ljava/lang/String;

    if-nez v1, :cond_8

    .line 114
    iget-object v1, v0, Lorg/zbus/mq/server/UrlInfo;->mq:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lorg/zbus/net/http/Message;->setMq(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 115
    invoke-virtual {p1, v5}, Lorg/zbus/net/http/Message;->setAck(Z)V

    .line 116
    invoke-virtual {p1, v4}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 122
    :cond_8
    :goto_2
    iget-object v1, v0, Lorg/zbus/mq/server/UrlInfo;->cmd:Ljava/lang/String;

    if-eqz v1, :cond_9

    .line 123
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getCmd()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_9

    .line 124
    iget-object v0, v0, Lorg/zbus/mq/server/UrlInfo;->cmd:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    :cond_9
    return-object p1
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 635
    iget-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->diskQueuePool:Lorg/zbus/mq/disk/DiskQueuePool;

    if-eqz v0, :cond_0

    .line 636
    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueuePool;->close()V

    .line 638
    :cond_0
    iget-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->timer:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    if-eqz v0, :cond_1

    .line 639
    invoke-virtual {v0}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->shutdown()V

    :cond_1
    return-void
.end method

.method public getStatInfo()Lorg/zbus/mq/Protocol$BrokerInfo;
    .locals 5

    .line 586
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 587
    iget-object v1, p0, Lorg/zbus/mq/server/MqAdaptor;->mqTable:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 588
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/zbus/mq/server/AbstractMQ;

    invoke-virtual {v3}, Lorg/zbus/mq/server/AbstractMQ;->getMqInfo()Lorg/zbus/mq/Protocol$MqInfo;

    move-result-object v3

    .line 589
    iget-object v4, v3, Lorg/zbus/mq/Protocol$MqInfo;->consumerInfoList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->clear()V

    .line 590
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 592
    :cond_0
    new-instance v1, Lorg/zbus/mq/Protocol$BrokerInfo;

    invoke-direct {v1}, Lorg/zbus/mq/Protocol$BrokerInfo;-><init>()V

    .line 593
    iget-object v2, p0, Lorg/zbus/mq/server/MqAdaptor;->mqServer:Lorg/zbus/mq/server/MqServer;

    invoke-virtual {v2}, Lorg/zbus/mq/server/MqServer;->getServerAddr()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lorg/zbus/mq/Protocol$BrokerInfo;->broker:Ljava/lang/String;

    .line 594
    iput-object v0, v1, Lorg/zbus/mq/Protocol$BrokerInfo;->mqTable:Ljava/util/Map;

    return-object v1
.end method

.method public loadMQ()V
    .locals 5

    .line 599
    sget-object v0, Lorg/zbus/mq/server/MqAdaptor;->log:Lorg/zbus/kit/log/Logger;

    const-string v1, "Loading DiskQueues..."

    invoke-virtual {v0, v1}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;)V

    .line 600
    iget-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->mqTable:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 601
    iget-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->diskQueuePool:Lorg/zbus/mq/disk/DiskQueuePool;

    if-nez v0, :cond_0

    .line 602
    new-instance v0, Lorg/zbus/mq/disk/DiskQueuePool;

    iget-object v1, p0, Lorg/zbus/mq/server/MqAdaptor;->config:Lorg/zbus/mq/server/MqServerConfig;

    iget-object v1, v1, Lorg/zbus/mq/server/MqServerConfig;->storePath:Ljava/lang/String;

    invoke-direct {v0, v1}, Lorg/zbus/mq/disk/DiskQueuePool;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->diskQueuePool:Lorg/zbus/mq/disk/DiskQueuePool;

    .line 605
    :cond_0
    iget-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->diskQueuePool:Lorg/zbus/mq/disk/DiskQueuePool;

    invoke-virtual {v0}, Lorg/zbus/mq/disk/DiskQueuePool;->getQueryMap()Ljava/util/Map;

    move-result-object v0

    .line 606
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 608
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 609
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/mq/disk/DiskQueue;

    .line 610
    invoke-virtual {v1}, Lorg/zbus/mq/disk/DiskQueue;->getFlag()I

    move-result v3

    .line 611
    new-instance v4, Lorg/zbus/mq/disk/MessageDiskQueue;

    invoke-direct {v4, v2, v1}, Lorg/zbus/mq/disk/MessageDiskQueue;-><init>(Ljava/lang/String;Lorg/zbus/mq/disk/DiskQueue;)V

    .line 612
    sget-object v1, Lorg/zbus/mq/Protocol$MqMode;->PubSub:Lorg/zbus/mq/Protocol$MqMode;

    invoke-static {v3, v1}, Lorg/zbus/mq/Protocol$MqMode;->isEnabled(ILorg/zbus/mq/Protocol$MqMode;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 613
    new-instance v1, Lorg/zbus/mq/server/PubSub;

    invoke-direct {v1, v2, v4}, Lorg/zbus/mq/server/PubSub;-><init>(Ljava/lang/String;Lorg/zbus/mq/disk/MessageQueue;)V

    goto :goto_1

    .line 615
    :cond_1
    new-instance v1, Lorg/zbus/mq/server/MQ;

    invoke-direct {v1, v2, v4}, Lorg/zbus/mq/server/MQ;-><init>(Ljava/lang/String;Lorg/zbus/mq/disk/MessageQueue;)V

    .line 617
    :goto_1
    invoke-virtual {v1, v3}, Lorg/zbus/mq/server/AbstractMQ;->setMode(I)V

    .line 618
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, v1, Lorg/zbus/mq/server/AbstractMQ;->lastUpdateTime:J

    .line 619
    iget-object v3, p0, Lorg/zbus/mq/server/MqAdaptor;->mqTable:Ljava/util/Map;

    invoke-interface {v3, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 622
    iget-object v2, p0, Lorg/zbus/mq/server/MqAdaptor;->mqServer:Lorg/zbus/mq/server/MqServer;

    invoke-virtual {v2, v1}, Lorg/zbus/mq/server/MqServer;->pubEntryUpdate(Lorg/zbus/mq/server/AbstractMQ;)V

    goto :goto_0

    .line 625
    :cond_2
    iget-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->mqTable:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/mq/server/AbstractMQ;

    .line 626
    invoke-virtual {v1}, Lorg/zbus/mq/server/AbstractMQ;->getMasterMqName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3

    goto :goto_2

    .line 628
    :cond_3
    iget-object v3, p0, Lorg/zbus/mq/server/MqAdaptor;->mqTable:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/zbus/mq/server/AbstractMQ;

    if-nez v2, :cond_4

    goto :goto_2

    .line 630
    :cond_4
    invoke-virtual {v1, v2}, Lorg/zbus/mq/server/AbstractMQ;->setMasterMq(Lorg/zbus/mq/server/AbstractMQ;)V

    goto :goto_2

    :cond_5
    return-void
.end method

.method public onSessionCreated(Lorg/zbus/net/Session;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 554
    iget-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->sessionTable:Ljava/util/Map;

    invoke-interface {p1}, Lorg/zbus/net/Session;->id()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 555
    invoke-super {p0, p1}, Lorg/zbus/net/http/MessageAdaptor;->onSessionCreated(Lorg/zbus/net/Session;)V

    return-void
.end method

.method public onSessionError(Ljava/lang/Throwable;Lorg/zbus/net/Session;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 560
    invoke-direct {p0, p2}, Lorg/zbus/mq/server/MqAdaptor;->cleanSession(Lorg/zbus/net/Session;)V

    .line 561
    invoke-super {p0, p1, p2}, Lorg/zbus/net/http/MessageAdaptor;->onSessionError(Ljava/lang/Throwable;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public onSessionIdle(Lorg/zbus/net/Session;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 572
    invoke-direct {p0, p1}, Lorg/zbus/mq/server/MqAdaptor;->cleanSession(Lorg/zbus/net/Session;)V

    return-void
.end method

.method public onSessionMessage(Ljava/lang/Object;Lorg/zbus/net/Session;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 132
    check-cast p1, Lorg/zbus/net/http/Message;

    .line 133
    invoke-interface {p2}, Lorg/zbus/net/Session;->id()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setSender(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 134
    iget-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->mqServer:Lorg/zbus/mq/server/MqServer;

    invoke-virtual {v0}, Lorg/zbus/mq/server/MqServer;->getServerAddr()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setServer(Ljava/lang/String;)V

    .line 135
    invoke-interface {p2}, Lorg/zbus/net/Session;->getRemoteAddress()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->setRemoteAddr(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 137
    iget-boolean v0, p0, Lorg/zbus/mq/server/MqAdaptor;->verbose:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 138
    sget-object v0, Lorg/zbus/mq/server/MqAdaptor;->log:Lorg/zbus/kit/log/Logger;

    new-array v3, v2, [Ljava/lang/Object;

    aput-object p1, v3, v1

    const-string v4, "\n%s"

    invoke-virtual {v0, v4, v3}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 141
    :cond_0
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getCmd()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 144
    invoke-direct {p0, p1}, Lorg/zbus/mq/server/MqAdaptor;->handleUrlMessage(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;

    move-result-object p1

    .line 145
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getCmd()Ljava/lang/String;

    move-result-object v0

    :cond_1
    if-eqz v0, :cond_2

    .line 148
    iget-object v3, p0, Lorg/zbus/mq/server/MqAdaptor;->handlerMap:Ljava/util/Map;

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/zbus/net/http/Message$MessageHandler;

    if-eqz v3, :cond_2

    .line 150
    invoke-interface {v3, p1, p2}, Lorg/zbus/net/http/Message$MessageHandler;->handle(Ljava/lang/Object;Lorg/zbus/net/Session;)V

    return-void

    .line 155
    :cond_2
    new-instance v3, Lorg/zbus/net/http/Message;

    invoke-direct {v3}, Lorg/zbus/net/http/Message;-><init>()V

    .line 156
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    const/16 p1, 0x190

    .line 157
    invoke-virtual {v3, p1}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;

    new-array p1, v2, [Ljava/lang/Object;

    aput-object v0, p1, v1

    const-string v0, "Bad format: command(%s) not support"

    .line 158
    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 159
    invoke-virtual {v3, p1}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 160
    invoke-interface {p2, v3}, Lorg/zbus/net/Session;->write(Ljava/lang/Object;)V

    return-void
.end method

.method public onSessionToDestroy(Lorg/zbus/net/Session;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 566
    invoke-direct {p0, p1}, Lorg/zbus/mq/server/MqAdaptor;->cleanSession(Lorg/zbus/net/Session;)V

    .line 567
    invoke-super {p0, p1}, Lorg/zbus/net/http/MessageAdaptor;->onSessionToDestroy(Lorg/zbus/net/Session;)V

    return-void
.end method

.method public registerHandler(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V
    .locals 1

    .line 174
    iget-object v0, p0, Lorg/zbus/mq/server/MqAdaptor;->handlerMap:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setVerbose(Z)V
    .locals 0

    .line 582
    iput-boolean p1, p0, Lorg/zbus/mq/server/MqAdaptor;->verbose:Z

    return-void
.end method
