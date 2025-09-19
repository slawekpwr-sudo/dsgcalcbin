.class public Lorg/zbus/broker/ha/TrackServer;
.super Lorg/zbus/net/http/MessageAdaptor;
.source "TrackServer.java"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field private static final log:Lorg/zbus/kit/log/Logger;


# instance fields
.field private dumpExecutor:Ljava/util/concurrent/ScheduledExecutorService;

.field private dumpInterval:I

.field private entryRemoveHandler:Lorg/zbus/net/http/Message$MessageHandler;

.field private entryUpdateHandler:Lorg/zbus/net/http/Message$MessageHandler;

.field private eventDriver:Lorg/zbus/net/IoDriver;

.field private joinedServers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zbus/net/http/MessageClient;",
            ">;"
        }
    .end annotation
.end field

.field private server:Lorg/zbus/net/http/MessageServer;

.field private final serverEntryTable:Lorg/zbus/broker/ha/ServerEntryTable;

.field private serverHost:Ljava/lang/String;

.field private serverJoinHandler:Lorg/zbus/net/http/Message$MessageHandler;

.field private serverLeaveHandler:Lorg/zbus/net/http/Message$MessageHandler;

.field private serverPort:I

.field private subAllHandler:Lorg/zbus/net/http/Message$MessageHandler;

.field private trackSubs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zbus/net/Session;",
            ">;"
        }
    .end annotation
.end field

.field private verbose:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 49
    const-class v0, Lorg/zbus/broker/ha/TrackServer;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/broker/ha/TrackServer;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    .line 66
    invoke-direct {p0}, Lorg/zbus/net/http/MessageAdaptor;-><init>()V

    .line 51
    new-instance v0, Lorg/zbus/broker/ha/ServerEntryTable;

    invoke-direct {v0}, Lorg/zbus/broker/ha/ServerEntryTable;-><init>()V

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->serverEntryTable:Lorg/zbus/broker/ha/ServerEntryTable;

    .line 54
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->trackSubs:Ljava/util/Map;

    .line 55
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->joinedServers:Ljava/util/Map;

    const-string v0, "0.0.0.0"

    .line 59
    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->serverHost:Ljava/lang/String;

    const/16 v0, 0x411a

    .line 60
    iput v0, p0, Lorg/zbus/broker/ha/TrackServer;->serverPort:I

    .line 62
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->dumpExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    const/16 v0, 0xbb8

    .line 63
    iput v0, p0, Lorg/zbus/broker/ha/TrackServer;->dumpInterval:I

    const/4 v0, 0x1

    .line 64
    iput-boolean v0, p0, Lorg/zbus/broker/ha/TrackServer;->verbose:Z

    .line 121
    new-instance v0, Lorg/zbus/broker/ha/TrackServer$2;

    invoke-direct {v0, p0}, Lorg/zbus/broker/ha/TrackServer$2;-><init>(Lorg/zbus/broker/ha/TrackServer;)V

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->serverJoinHandler:Lorg/zbus/net/http/Message$MessageHandler;

    .line 133
    new-instance v0, Lorg/zbus/broker/ha/TrackServer$3;

    invoke-direct {v0, p0}, Lorg/zbus/broker/ha/TrackServer$3;-><init>(Lorg/zbus/broker/ha/TrackServer;)V

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->serverLeaveHandler:Lorg/zbus/net/http/Message$MessageHandler;

    .line 149
    new-instance v0, Lorg/zbus/broker/ha/TrackServer$4;

    invoke-direct {v0, p0}, Lorg/zbus/broker/ha/TrackServer$4;-><init>(Lorg/zbus/broker/ha/TrackServer;)V

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->entryUpdateHandler:Lorg/zbus/net/http/Message$MessageHandler;

    .line 174
    new-instance v0, Lorg/zbus/broker/ha/TrackServer$5;

    invoke-direct {v0, p0}, Lorg/zbus/broker/ha/TrackServer$5;-><init>(Lorg/zbus/broker/ha/TrackServer;)V

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->entryRemoveHandler:Lorg/zbus/net/http/Message$MessageHandler;

    .line 186
    new-instance v0, Lorg/zbus/broker/ha/TrackServer$6;

    invoke-direct {v0, p0}, Lorg/zbus/broker/ha/TrackServer$6;-><init>(Lorg/zbus/broker/ha/TrackServer;)V

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->subAllHandler:Lorg/zbus/net/http/Message$MessageHandler;

    .line 67
    iput p1, p0, Lorg/zbus/broker/ha/TrackServer;->serverPort:I

    .line 68
    invoke-direct {p0}, Lorg/zbus/broker/ha/TrackServer;->initCommand()V

    return-void
.end method

.method public constructor <init>(Lorg/zbus/broker/ha/TrackServerConfig;)V
    .locals 1

    .line 71
    invoke-direct {p0}, Lorg/zbus/net/http/MessageAdaptor;-><init>()V

    .line 51
    new-instance v0, Lorg/zbus/broker/ha/ServerEntryTable;

    invoke-direct {v0}, Lorg/zbus/broker/ha/ServerEntryTable;-><init>()V

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->serverEntryTable:Lorg/zbus/broker/ha/ServerEntryTable;

    .line 54
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->trackSubs:Ljava/util/Map;

    .line 55
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->joinedServers:Ljava/util/Map;

    const-string v0, "0.0.0.0"

    .line 59
    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->serverHost:Ljava/lang/String;

    const/16 v0, 0x411a

    .line 60
    iput v0, p0, Lorg/zbus/broker/ha/TrackServer;->serverPort:I

    .line 62
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->dumpExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    const/16 v0, 0xbb8

    .line 63
    iput v0, p0, Lorg/zbus/broker/ha/TrackServer;->dumpInterval:I

    const/4 v0, 0x1

    .line 64
    iput-boolean v0, p0, Lorg/zbus/broker/ha/TrackServer;->verbose:Z

    .line 121
    new-instance v0, Lorg/zbus/broker/ha/TrackServer$2;

    invoke-direct {v0, p0}, Lorg/zbus/broker/ha/TrackServer$2;-><init>(Lorg/zbus/broker/ha/TrackServer;)V

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->serverJoinHandler:Lorg/zbus/net/http/Message$MessageHandler;

    .line 133
    new-instance v0, Lorg/zbus/broker/ha/TrackServer$3;

    invoke-direct {v0, p0}, Lorg/zbus/broker/ha/TrackServer$3;-><init>(Lorg/zbus/broker/ha/TrackServer;)V

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->serverLeaveHandler:Lorg/zbus/net/http/Message$MessageHandler;

    .line 149
    new-instance v0, Lorg/zbus/broker/ha/TrackServer$4;

    invoke-direct {v0, p0}, Lorg/zbus/broker/ha/TrackServer$4;-><init>(Lorg/zbus/broker/ha/TrackServer;)V

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->entryUpdateHandler:Lorg/zbus/net/http/Message$MessageHandler;

    .line 174
    new-instance v0, Lorg/zbus/broker/ha/TrackServer$5;

    invoke-direct {v0, p0}, Lorg/zbus/broker/ha/TrackServer$5;-><init>(Lorg/zbus/broker/ha/TrackServer;)V

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->entryRemoveHandler:Lorg/zbus/net/http/Message$MessageHandler;

    .line 186
    new-instance v0, Lorg/zbus/broker/ha/TrackServer$6;

    invoke-direct {v0, p0}, Lorg/zbus/broker/ha/TrackServer$6;-><init>(Lorg/zbus/broker/ha/TrackServer;)V

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->subAllHandler:Lorg/zbus/net/http/Message$MessageHandler;

    .line 72
    invoke-virtual {p1}, Lorg/zbus/broker/ha/TrackServerConfig;->getServerHost()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->serverHost:Ljava/lang/String;

    .line 73
    invoke-virtual {p1}, Lorg/zbus/broker/ha/TrackServerConfig;->getServerPort()I

    move-result v0

    iput v0, p0, Lorg/zbus/broker/ha/TrackServer;->serverPort:I

    .line 74
    invoke-virtual {p1}, Lorg/zbus/broker/ha/TrackServerConfig;->getEventDriver()Lorg/zbus/net/IoDriver;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->eventDriver:Lorg/zbus/net/IoDriver;

    .line 75
    invoke-virtual {p1}, Lorg/zbus/broker/ha/TrackServerConfig;->isVerbose()Z

    move-result p1

    iput-boolean p1, p0, Lorg/zbus/broker/ha/TrackServer;->verbose:Z

    .line 77
    invoke-direct {p0}, Lorg/zbus/broker/ha/TrackServer;->initCommand()V

    return-void
.end method

.method static synthetic access$000(Lorg/zbus/broker/ha/TrackServer;)Z
    .locals 0

    .line 48
    iget-boolean p0, p0, Lorg/zbus/broker/ha/TrackServer;->verbose:Z

    return p0
.end method

.method static synthetic access$100(Lorg/zbus/broker/ha/TrackServer;)Lorg/zbus/broker/ha/ServerEntryTable;
    .locals 0

    .line 48
    iget-object p0, p0, Lorg/zbus/broker/ha/TrackServer;->serverEntryTable:Lorg/zbus/broker/ha/ServerEntryTable;

    return-object p0
.end method

.method static synthetic access$200()Lorg/zbus/kit/log/Logger;
    .locals 1

    .line 48
    sget-object v0, Lorg/zbus/broker/ha/TrackServer;->log:Lorg/zbus/kit/log/Logger;

    return-object v0
.end method

.method static synthetic access$300(Lorg/zbus/broker/ha/TrackServer;Ljava/lang/String;Lorg/zbus/net/Session;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    invoke-direct {p0, p1, p2}, Lorg/zbus/broker/ha/TrackServer;->onNewServer(Ljava/lang/String;Lorg/zbus/net/Session;)V

    return-void
.end method

.method static synthetic access$400(Lorg/zbus/broker/ha/TrackServer;Lorg/zbus/net/http/Message;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Lorg/zbus/broker/ha/TrackServer;->pubMessage(Lorg/zbus/net/http/Message;)V

    return-void
.end method

.method static synthetic access$500(Lorg/zbus/broker/ha/TrackServer;)Ljava/util/Map;
    .locals 0

    .line 48
    iget-object p0, p0, Lorg/zbus/broker/ha/TrackServer;->trackSubs:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$600(Lorg/zbus/broker/ha/TrackServer;)Ljava/util/Map;
    .locals 0

    .line 48
    iget-object p0, p0, Lorg/zbus/broker/ha/TrackServer;->joinedServers:Ljava/util/Map;

    return-object p0
.end method

.method private initCommand()V
    .locals 2

    .line 81
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->entryUpdateHandler:Lorg/zbus/net/http/Message$MessageHandler;

    const-string v1, "entry_update"

    invoke-virtual {p0, v1, v0}, Lorg/zbus/broker/ha/TrackServer;->cmd(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    .line 82
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->entryRemoveHandler:Lorg/zbus/net/http/Message$MessageHandler;

    const-string v1, "entry_remove"

    invoke-virtual {p0, v1, v0}, Lorg/zbus/broker/ha/TrackServer;->cmd(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    .line 84
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->serverJoinHandler:Lorg/zbus/net/http/Message$MessageHandler;

    const-string v1, "server_join"

    invoke-virtual {p0, v1, v0}, Lorg/zbus/broker/ha/TrackServer;->cmd(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    .line 85
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->serverLeaveHandler:Lorg/zbus/net/http/Message$MessageHandler;

    const-string v1, "server_leave"

    invoke-virtual {p0, v1, v0}, Lorg/zbus/broker/ha/TrackServer;->cmd(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    .line 87
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->subAllHandler:Lorg/zbus/net/http/Message$MessageHandler;

    const-string v1, "sub_all"

    invoke-virtual {p0, v1, v0}, Lorg/zbus/broker/ha/TrackServer;->cmd(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    return-void
.end method

.method public static main([Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 272
    new-instance v0, Lorg/zbus/broker/ha/TrackServerConfig;

    invoke-direct {v0}, Lorg/zbus/broker/ha/TrackServerConfig;-><init>()V

    const-string v1, "-conf"

    const-string v2, "conf/ha/tracker1.xml"

    .line 273
    invoke-static {p0, v1, v2}, Lorg/zbus/kit/ConfigKit;->option([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 275
    :try_start_0
    invoke-virtual {v0, p0}, Lorg/zbus/broker/ha/TrackServerConfig;->loadFromXml(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 283
    new-instance p0, Lorg/zbus/broker/ha/TrackServer;

    invoke-direct {p0, v0}, Lorg/zbus/broker/ha/TrackServer;-><init>(Lorg/zbus/broker/ha/TrackServerConfig;)V

    .line 284
    invoke-virtual {p0}, Lorg/zbus/broker/ha/TrackServer;->start()V

    .line 286
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    new-instance v1, Lorg/zbus/broker/ha/TrackServer$9;

    invoke-direct {v1, p0}, Lorg/zbus/broker/ha/TrackServer$9;-><init>(Lorg/zbus/broker/ha/TrackServer;)V

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->addShutdownHook(Ljava/lang/Thread;)V

    return-void

    :catch_0
    move-exception v0

    .line 277
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " config error encountered\n"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 278
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 279
    sget-object v0, Lorg/zbus/broker/ha/TrackServer;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {v0, p0}, Lorg/zbus/kit/log/Logger;->warn(Ljava/lang/String;)V

    return-void
.end method

.method private onNewServer(Ljava/lang/String;Lorg/zbus/net/Session;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 204
    iget-object p2, p0, Lorg/zbus/broker/ha/TrackServer;->joinedServers:Ljava/util/Map;

    monitor-enter p2

    .line 205
    :try_start_0
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->joinedServers:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    monitor-exit p2

    return-void

    .line 207
    :cond_0
    sget-object v0, Lorg/zbus/broker/ha/TrackServer;->log:Lorg/zbus/kit/log/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ">>New Server: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;)V

    .line 209
    new-instance v0, Lorg/zbus/net/http/MessageClient;

    iget-object v1, p0, Lorg/zbus/broker/ha/TrackServer;->eventDriver:Lorg/zbus/net/IoDriver;

    invoke-direct {v0, p1, v1}, Lorg/zbus/net/http/MessageClient;-><init>(Ljava/lang/String;Lorg/zbus/net/IoDriver;)V

    .line 210
    iget-object v1, p0, Lorg/zbus/broker/ha/TrackServer;->joinedServers:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    new-instance v1, Lorg/zbus/broker/ha/TrackServer$7;

    invoke-direct {v1, p0, p1, v0}, Lorg/zbus/broker/ha/TrackServer$7;-><init>(Lorg/zbus/broker/ha/TrackServer;Ljava/lang/String;Lorg/zbus/net/http/MessageClient;)V

    invoke-virtual {v0, v1}, Lorg/zbus/net/http/MessageClient;->onConnected(Lorg/zbus/net/Client$ConnectedHandler;)V

    .line 226
    new-instance v1, Lorg/zbus/broker/ha/TrackServer$8;

    invoke-direct {v1, p0, p1, v0}, Lorg/zbus/broker/ha/TrackServer$8;-><init>(Lorg/zbus/broker/ha/TrackServer;Ljava/lang/String;Lorg/zbus/net/http/MessageClient;)V

    invoke-virtual {v0, v1}, Lorg/zbus/net/http/MessageClient;->onDisconnected(Lorg/zbus/net/Client$DisconnectedHandler;)V

    .line 243
    invoke-virtual {v0}, Lorg/zbus/net/http/MessageClient;->ensureConnectedAsync()V

    .line 244
    monitor-exit p2

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private pubMessage(Lorg/zbus/net/http/Message;)V
    .locals 4

    .line 106
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->trackSubs:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 107
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 108
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 109
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/net/Session;

    :try_start_0
    const-string v2, "id"

    .line 111
    invoke-virtual {p1, v2}, Lorg/zbus/net/http/Message;->removeHead(Ljava/lang/String;)Ljava/lang/String;

    const/16 v2, 0xc8

    .line 112
    invoke-virtual {p1, v2}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;

    .line 113
    invoke-interface {v1, p1}, Lorg/zbus/net/Session;->writeAndFlush(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 115
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 116
    sget-object v2, Lorg/zbus/broker/ha/TrackServer;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 260
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->server:Lorg/zbus/net/http/MessageServer;

    if-eqz v0, :cond_0

    .line 261
    invoke-virtual {v0}, Lorg/zbus/net/http/MessageServer;->close()V

    const/4 v0, 0x0

    .line 262
    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->server:Lorg/zbus/net/http/MessageServer;

    :cond_0
    return-void
.end method

.method public onSessionError(Ljava/lang/Throwable;Lorg/zbus/net/Session;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 254
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->trackSubs:Ljava/util/Map;

    invoke-interface {p2}, Lorg/zbus/net/Session;->id()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    invoke-super {p0, p1, p2}, Lorg/zbus/net/http/MessageAdaptor;->onSessionError(Ljava/lang/Throwable;Lorg/zbus/net/Session;)V

    return-void
.end method

.method public onSessionToDestroy(Lorg/zbus/net/Session;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 248
    sget-object v0, Lorg/zbus/broker/ha/TrackServer;->log:Lorg/zbus/kit/log/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Remove "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;)V

    .line 249
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->trackSubs:Ljava/util/Map;

    invoke-interface {p1}, Lorg/zbus/net/Session;->id()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setVerbose(Z)V
    .locals 0

    .line 267
    iput-boolean p1, p0, Lorg/zbus/broker/ha/TrackServer;->verbose:Z

    return-void
.end method

.method public start()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 91
    new-instance v0, Lorg/zbus/net/http/MessageServer;

    iget-object v1, p0, Lorg/zbus/broker/ha/TrackServer;->eventDriver:Lorg/zbus/net/IoDriver;

    invoke-direct {v0, v1}, Lorg/zbus/net/http/MessageServer;-><init>(Lorg/zbus/net/IoDriver;)V

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->server:Lorg/zbus/net/http/MessageServer;

    .line 92
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->server:Lorg/zbus/net/http/MessageServer;

    iget-object v1, p0, Lorg/zbus/broker/ha/TrackServer;->serverHost:Ljava/lang/String;

    iget v2, p0, Lorg/zbus/broker/ha/TrackServer;->serverPort:I

    invoke-virtual {v0, v1, v2, p0}, Lorg/zbus/net/http/MessageServer;->start(Ljava/lang/String;ILorg/zbus/net/IoAdaptor;)V

    .line 93
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->server:Lorg/zbus/net/http/MessageServer;

    invoke-virtual {v0}, Lorg/zbus/net/http/MessageServer;->getIoDriver()Lorg/zbus/net/IoDriver;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackServer;->eventDriver:Lorg/zbus/net/IoDriver;

    .line 95
    iget-object v1, p0, Lorg/zbus/broker/ha/TrackServer;->dumpExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lorg/zbus/broker/ha/TrackServer$1;

    invoke-direct {v2, p0}, Lorg/zbus/broker/ha/TrackServer$1;-><init>(Lorg/zbus/broker/ha/TrackServer;)V

    iget v0, p0, Lorg/zbus/broker/ha/TrackServer;->dumpInterval:I

    int-to-long v5, v0

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x3e8

    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    return-void
.end method
