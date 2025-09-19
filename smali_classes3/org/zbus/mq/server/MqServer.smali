.class public Lorg/zbus/mq/server/MqServer;
.super Ljava/lang/Object;
.source "MqServer.java"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field private static final log:Lorg/zbus/kit/log/Logger;


# instance fields
.field private config:Lorg/zbus/mq/server/MqServerConfig;

.field private eventDriver:Lorg/zbus/net/IoDriver;

.field private httpDmzProxies:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zbus/proxy/HttpDmzProxy;",
            ">;"
        }
    .end annotation
.end field

.field private httpServer:Lorg/zbus/net/http/MessageServer;

.field private mqAdaptor:Lorg/zbus/mq/server/MqAdaptor;

.field private mqFilter:Lorg/zbus/mq/server/filter/MqFilter;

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

.field private ownEventDriver:Z

.field private final scheduledExecutor:Ljava/util/concurrent/ScheduledExecutorService;

.field private serverAddr:Ljava/lang/String;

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

.field private trackPub:Lorg/zbus/broker/ha/TrackPub;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 60
    const-class v0, Lorg/zbus/mq/server/MqServer;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/mq/server/MqServer;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 86
    new-instance v0, Lorg/zbus/mq/server/MqServerConfig;

    invoke-direct {v0}, Lorg/zbus/mq/server/MqServerConfig;-><init>()V

    invoke-direct {p0, v0}, Lorg/zbus/mq/server/MqServer;-><init>(Lorg/zbus/mq/server/MqServerConfig;)V

    return-void
.end method

.method public constructor <init>(Lorg/zbus/mq/server/MqServerConfig;)V
    .locals 8

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/mq/server/MqServer;->sessionTable:Ljava/util/Map;

    .line 63
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/mq/server/MqServer;->mqTable:Ljava/util/Map;

    .line 64
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/mq/server/MqServer;->scheduledExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    const-string v0, ""

    .line 74
    iput-object v0, p0, Lorg/zbus/mq/server/MqServer;->serverAddr:Ljava/lang/String;

    const/4 v0, 0x0

    .line 79
    iput-boolean v0, p0, Lorg/zbus/mq/server/MqServer;->ownEventDriver:Z

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/zbus/mq/server/MqServer;->httpDmzProxies:Ljava/util/List;

    .line 90
    iput-object p1, p0, Lorg/zbus/mq/server/MqServer;->config:Lorg/zbus/mq/server/MqServerConfig;

    .line 91
    invoke-virtual {p1}, Lorg/zbus/mq/server/MqServerConfig;->getEventDriver()Lorg/zbus/net/IoDriver;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/mq/server/MqServer;->eventDriver:Lorg/zbus/net/IoDriver;

    .line 92
    iget-object v0, p0, Lorg/zbus/mq/server/MqServer;->eventDriver:Lorg/zbus/net/IoDriver;

    if-nez v0, :cond_0

    .line 93
    new-instance v0, Lorg/zbus/net/IoDriver;

    invoke-direct {v0}, Lorg/zbus/net/IoDriver;-><init>()V

    iput-object v0, p0, Lorg/zbus/mq/server/MqServer;->eventDriver:Lorg/zbus/net/IoDriver;

    const/4 v0, 0x1

    .line 94
    iput-boolean v0, p0, Lorg/zbus/mq/server/MqServer;->ownEventDriver:Z

    .line 97
    :cond_0
    iget-object v0, p0, Lorg/zbus/mq/server/MqServer;->eventDriver:Lorg/zbus/net/IoDriver;

    invoke-virtual {v0}, Lorg/zbus/net/IoDriver;->getSslContext()Lio/netty/handler/ssl/SslContext;

    move-result-object v0

    if-nez v0, :cond_3

    .line 98
    iget-object v0, p1, Lorg/zbus/mq/server/MqServerConfig;->sslCertificateFile:Ljava/lang/String;

    invoke-static {v0}, Lorg/zbus/kit/ConfigKit;->isBlank(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p1, Lorg/zbus/mq/server/MqServerConfig;->sslPrivateKeyFile:Ljava/lang/String;

    invoke-static {v0}, Lorg/zbus/kit/ConfigKit;->isBlank(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 99
    new-instance v0, Ljava/io/File;

    iget-object v1, p1, Lorg/zbus/mq/server/MqServerConfig;->sslCertificateFile:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 100
    new-instance v1, Ljava/io/File;

    iget-object v2, p1, Lorg/zbus/mq/server/MqServerConfig;->sslPrivateKeyFile:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 101
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    const-string v3, " not exists"

    if-nez v2, :cond_1

    .line 102
    sget-object v2, Lorg/zbus/mq/server/MqServer;->log:Lorg/zbus/kit/log/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Certificate File: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p1, Lorg/zbus/mq/server/MqServerConfig;->sslCertificateFile:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/zbus/kit/log/Logger;->warn(Ljava/lang/String;)V

    .line 104
    :cond_1
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_2

    .line 105
    sget-object v2, Lorg/zbus/mq/server/MqServer;->log:Lorg/zbus/kit/log/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "PrivateKey File: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p1, Lorg/zbus/mq/server/MqServerConfig;->sslCertificateFile:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/zbus/kit/log/Logger;->warn(Ljava/lang/String;)V

    .line 107
    :cond_2
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 108
    iget-object v2, p0, Lorg/zbus/mq/server/MqServer;->eventDriver:Lorg/zbus/net/IoDriver;

    invoke-virtual {v2, v0, v1}, Lorg/zbus/net/IoDriver;->setSslContext(Ljava/io/File;Ljava/io/File;)V

    .line 113
    :cond_3
    iget-object v0, p1, Lorg/zbus/mq/server/MqServerConfig;->serverHost:Ljava/lang/String;

    const-string v1, "0.0.0.0"

    .line 114
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 115
    iget-object v0, p1, Lorg/zbus/mq/server/MqServerConfig;->serverMainIpOrder:Ljava/lang/String;

    invoke-static {v0}, Lorg/zbus/kit/NetKit;->getLocalIp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 117
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p1, Lorg/zbus/mq/server/MqServerConfig;->serverPort:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/mq/server/MqServer;->serverAddr:Ljava/lang/String;

    .line 119
    iget-boolean v0, p1, Lorg/zbus/mq/server/MqServerConfig;->mqFilterPersist:Z

    if-eqz v0, :cond_6

    .line 120
    sget-boolean v0, Lorg/zbus/kit/ClassKit;->bdbAvailable:Z

    if-eqz v0, :cond_5

    .line 121
    new-instance v0, Lorg/zbus/mq/server/filter/PersistMqFilter;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lorg/zbus/mq/server/MqServerConfig;->storePath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "filter"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/zbus/mq/server/filter/PersistMqFilter;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/zbus/mq/server/MqServer;->mqFilter:Lorg/zbus/mq/server/filter/MqFilter;

    goto :goto_0

    .line 123
    :cond_5
    sget-object v0, Lorg/zbus/mq/server/MqServer;->log:Lorg/zbus/kit/log/Logger;

    const-string v1, "MqFilter persist mode enabled, but missing je-5.0.xx jar, default to MemoryMqFilter"

    invoke-virtual {v0, v1}, Lorg/zbus/kit/log/Logger;->warn(Ljava/lang/String;)V

    goto :goto_0

    .line 126
    :cond_6
    new-instance v0, Lorg/zbus/mq/server/filter/MemoryMqFilter;

    invoke-direct {v0}, Lorg/zbus/mq/server/filter/MemoryMqFilter;-><init>()V

    iput-object v0, p0, Lorg/zbus/mq/server/MqServer;->mqFilter:Lorg/zbus/mq/server/filter/MqFilter;

    .line 129
    :goto_0
    iget-object v1, p0, Lorg/zbus/mq/server/MqServer;->scheduledExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lorg/zbus/mq/server/MqServer$1;

    invoke-direct {v2, p0}, Lorg/zbus/mq/server/MqServer$1;-><init>(Lorg/zbus/mq/server/MqServer;)V

    const-wide/16 v3, 0x3e8

    iget-wide v5, p1, Lorg/zbus/mq/server/MqServerConfig;->cleanMqInterval:J

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface/range {v1 .. v7}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 140
    new-instance v0, Lorg/zbus/mq/server/MqAdaptor;

    invoke-direct {v0, p0}, Lorg/zbus/mq/server/MqAdaptor;-><init>(Lorg/zbus/mq/server/MqServer;)V

    iput-object v0, p0, Lorg/zbus/mq/server/MqServer;->mqAdaptor:Lorg/zbus/mq/server/MqAdaptor;

    .line 141
    iget-object v0, p0, Lorg/zbus/mq/server/MqServer;->mqAdaptor:Lorg/zbus/mq/server/MqAdaptor;

    iget-boolean p1, p1, Lorg/zbus/mq/server/MqServerConfig;->verbose:Z

    invoke-virtual {v0, p1}, Lorg/zbus/mq/server/MqAdaptor;->setVerbose(Z)V

    .line 142
    iget-object p1, p0, Lorg/zbus/mq/server/MqServer;->mqAdaptor:Lorg/zbus/mq/server/MqAdaptor;

    invoke-virtual {p1}, Lorg/zbus/mq/server/MqAdaptor;->loadMQ()V

    return-void
.end method

.method static synthetic access$000(Lorg/zbus/mq/server/MqServer;)Ljava/util/Map;
    .locals 0

    .line 59
    iget-object p0, p0, Lorg/zbus/mq/server/MqServer;->mqTable:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$100(Lorg/zbus/mq/server/MqServer;)Ljava/lang/String;
    .locals 0

    .line 59
    iget-object p0, p0, Lorg/zbus/mq/server/MqServer;->serverAddr:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lorg/zbus/mq/server/MqServer;)Lorg/zbus/broker/ha/TrackPub;
    .locals 0

    .line 59
    iget-object p0, p0, Lorg/zbus/mq/server/MqServer;->trackPub:Lorg/zbus/broker/ha/TrackPub;

    return-object p0
.end method

.method static synthetic access$300()Lorg/zbus/kit/log/Logger;
    .locals 1

    .line 59
    sget-object v0, Lorg/zbus/mq/server/MqServer;->log:Lorg/zbus/kit/log/Logger;

    return-object v0
.end method

.method public static main([Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 265
    new-instance v0, Lorg/zbus/mq/server/MqServerConfig;

    invoke-direct {v0}, Lorg/zbus/mq/server/MqServerConfig;-><init>()V

    const-string v1, "-conf"

    const-string v2, "conf/zbus.xml"

    .line 266
    invoke-static {p0, v1, v2}, Lorg/zbus/kit/ConfigKit;->option([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 268
    :try_start_0
    invoke-virtual {v0, p0}, Lorg/zbus/mq/server/MqServerConfig;->loadFromXml(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 276
    new-instance p0, Lorg/zbus/mq/server/MqServer;

    invoke-direct {p0, v0}, Lorg/zbus/mq/server/MqServer;-><init>(Lorg/zbus/mq/server/MqServerConfig;)V

    .line 277
    invoke-virtual {p0}, Lorg/zbus/mq/server/MqServer;->start()V

    .line 278
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    new-instance v1, Lorg/zbus/mq/server/MqServer$4;

    invoke-direct {v1, p0}, Lorg/zbus/mq/server/MqServer$4;-><init>(Lorg/zbus/mq/server/MqServer;)V

    invoke-virtual {v0, v1}, Ljava/lang/Runtime;->addShutdownHook(Ljava/lang/Thread;)V

    return-void

    :catch_0
    move-exception v0

    .line 270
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

    .line 271
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 272
    sget-object v0, Lorg/zbus/mq/server/MqServer;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {v0, p0}, Lorg/zbus/kit/log/Logger;->warn(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 176
    iget-object v0, p0, Lorg/zbus/mq/server/MqServer;->mqFilter:Lorg/zbus/mq/server/filter/MqFilter;

    if-eqz v0, :cond_0

    .line 177
    invoke-interface {v0}, Lorg/zbus/mq/server/filter/MqFilter;->close()V

    .line 179
    :cond_0
    iget-object v0, p0, Lorg/zbus/mq/server/MqServer;->trackPub:Lorg/zbus/broker/ha/TrackPub;

    if-eqz v0, :cond_1

    .line 180
    invoke-virtual {v0}, Lorg/zbus/broker/ha/TrackPub;->close()V

    .line 182
    :cond_1
    iget-object v0, p0, Lorg/zbus/mq/server/MqServer;->scheduledExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    .line 183
    iget-object v0, p0, Lorg/zbus/mq/server/MqServer;->httpDmzProxies:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/proxy/HttpDmzProxy;

    .line 184
    invoke-virtual {v1}, Lorg/zbus/proxy/HttpDmzProxy;->close()V

    goto :goto_0

    .line 186
    :cond_2
    iget-object v0, p0, Lorg/zbus/mq/server/MqServer;->mqAdaptor:Lorg/zbus/mq/server/MqAdaptor;

    invoke-virtual {v0}, Lorg/zbus/mq/server/MqAdaptor;->close()V

    .line 187
    iget-object v0, p0, Lorg/zbus/mq/server/MqServer;->httpServer:Lorg/zbus/net/http/MessageServer;

    if-eqz v0, :cond_3

    .line 188
    invoke-virtual {v0}, Lorg/zbus/net/http/MessageServer;->close()V

    .line 190
    :cond_3
    iget-boolean v0, p0, Lorg/zbus/mq/server/MqServer;->ownEventDriver:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lorg/zbus/mq/server/MqServer;->eventDriver:Lorg/zbus/net/IoDriver;

    if-eqz v0, :cond_4

    .line 191
    invoke-virtual {v0}, Lorg/zbus/net/IoDriver;->close()V

    const/4 v0, 0x0

    .line 192
    iput-object v0, p0, Lorg/zbus/mq/server/MqServer;->eventDriver:Lorg/zbus/net/IoDriver;

    :cond_4
    return-void
.end method

.method public getConfig()Lorg/zbus/mq/server/MqServerConfig;
    .locals 1

    .line 257
    iget-object v0, p0, Lorg/zbus/mq/server/MqServer;->config:Lorg/zbus/mq/server/MqServerConfig;

    return-object v0
.end method

.method public getMqAdaptor()Lorg/zbus/mq/server/MqAdaptor;
    .locals 1

    .line 261
    iget-object v0, p0, Lorg/zbus/mq/server/MqServer;->mqAdaptor:Lorg/zbus/mq/server/MqAdaptor;

    return-object v0
.end method

.method public getMqFilter()Lorg/zbus/mq/server/filter/MqFilter;
    .locals 1

    .line 253
    iget-object v0, p0, Lorg/zbus/mq/server/MqServer;->mqFilter:Lorg/zbus/mq/server/filter/MqFilter;

    return-object v0
.end method

.method public getMqTable()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zbus/mq/server/AbstractMQ;",
            ">;"
        }
    .end annotation

    .line 241
    iget-object v0, p0, Lorg/zbus/mq/server/MqServer;->mqTable:Ljava/util/Map;

    return-object v0
.end method

.method public getServerAddr()Ljava/lang/String;
    .locals 1

    .line 249
    iget-object v0, p0, Lorg/zbus/mq/server/MqServer;->serverAddr:Ljava/lang/String;

    return-object v0
.end method

.method public getSessionTable()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zbus/net/Session;",
            ">;"
        }
    .end annotation

    .line 245
    iget-object v0, p0, Lorg/zbus/mq/server/MqServer;->sessionTable:Ljava/util/Map;

    return-object v0
.end method

.method public pubEntryUpdate(Lorg/zbus/mq/server/AbstractMQ;)V
    .locals 4

    .line 225
    iget-object v0, p0, Lorg/zbus/mq/server/MqServer;->trackPub:Lorg/zbus/broker/ha/TrackPub;

    if-nez v0, :cond_0

    return-void

    .line 227
    :cond_0
    invoke-virtual {p1}, Lorg/zbus/mq/server/AbstractMQ;->getMqInfo()Lorg/zbus/mq/Protocol$MqInfo;

    move-result-object v0

    .line 229
    new-instance v1, Lorg/zbus/broker/ha/ServerEntry;

    invoke-direct {v1}, Lorg/zbus/broker/ha/ServerEntry;-><init>()V

    .line 230
    iget-object v2, v0, Lorg/zbus/mq/Protocol$MqInfo;->name:Ljava/lang/String;

    iput-object v2, v1, Lorg/zbus/broker/ha/ServerEntry;->entryId:Ljava/lang/String;

    .line 231
    iget-object v2, p0, Lorg/zbus/mq/server/MqServer;->serverAddr:Ljava/lang/String;

    iput-object v2, v1, Lorg/zbus/broker/ha/ServerEntry;->serverAddr:Ljava/lang/String;

    .line 232
    iget v2, v0, Lorg/zbus/mq/Protocol$MqInfo;->consumerCount:I

    iput v2, v1, Lorg/zbus/broker/ha/ServerEntry;->consumerCount:I

    .line 233
    iget v2, v0, Lorg/zbus/mq/Protocol$MqInfo;->mode:I

    iput v2, v1, Lorg/zbus/broker/ha/ServerEntry;->mode:I

    .line 234
    iget-wide v2, v0, Lorg/zbus/mq/Protocol$MqInfo;->unconsumedMsgCount:J

    iput-wide v2, v1, Lorg/zbus/broker/ha/ServerEntry;->unconsumedMsgCount:J

    .line 235
    iget-wide v2, p1, Lorg/zbus/mq/server/AbstractMQ;->lastUpdateTime:J

    iput-wide v2, v1, Lorg/zbus/broker/ha/ServerEntry;->lastUpdateTime:J

    .line 237
    iget-object p1, p0, Lorg/zbus/mq/server/MqServer;->trackPub:Lorg/zbus/broker/ha/TrackPub;

    invoke-virtual {p1, v1}, Lorg/zbus/broker/ha/TrackPub;->pubEntryUpdate(Lorg/zbus/broker/ha/ServerEntry;)V

    return-void
.end method

.method public setConfig(Lorg/zbus/mq/server/MqServerConfig;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lorg/zbus/mq/server/MqServer;->config:Lorg/zbus/mq/server/MqServerConfig;

    return-void
.end method

.method public setupTracker(Ljava/lang/String;)V
    .locals 7

    .line 199
    iget-object v0, p0, Lorg/zbus/mq/server/MqServer;->eventDriver:Lorg/zbus/net/IoDriver;

    if-eqz v0, :cond_0

    .line 202
    new-instance v1, Lorg/zbus/broker/ha/TrackPub;

    invoke-direct {v1, p1, v0}, Lorg/zbus/broker/ha/TrackPub;-><init>(Ljava/lang/String;Lorg/zbus/net/IoDriver;)V

    iput-object v1, p0, Lorg/zbus/mq/server/MqServer;->trackPub:Lorg/zbus/broker/ha/TrackPub;

    .line 203
    iget-object p1, p0, Lorg/zbus/mq/server/MqServer;->trackPub:Lorg/zbus/broker/ha/TrackPub;

    new-instance v0, Lorg/zbus/mq/server/MqServer$2;

    invoke-direct {v0, p0}, Lorg/zbus/mq/server/MqServer$2;-><init>(Lorg/zbus/mq/server/MqServer;)V

    invoke-virtual {p1, v0}, Lorg/zbus/broker/ha/TrackPub;->onConnected(Lorg/zbus/net/Client$ConnectedHandler;)V

    .line 212
    iget-object p1, p0, Lorg/zbus/mq/server/MqServer;->trackPub:Lorg/zbus/broker/ha/TrackPub;

    invoke-virtual {p1}, Lorg/zbus/broker/ha/TrackPub;->start()V

    .line 214
    iget-object v0, p0, Lorg/zbus/mq/server/MqServer;->scheduledExecutor:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Lorg/zbus/mq/server/MqServer$3;

    invoke-direct {v1, p0}, Lorg/zbus/mq/server/MqServer$3;-><init>(Lorg/zbus/mq/server/MqServer;)V

    const-wide/16 v2, 0x7d0

    iget-object p1, p0, Lorg/zbus/mq/server/MqServer;->config:Lorg/zbus/mq/server/MqServerConfig;

    iget-wide v4, p1, Lorg/zbus/mq/server/MqServerConfig;->trackReportInterval:J

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface/range {v0 .. v6}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleAtFixedRate(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    return-void

    .line 200
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Missing eventDriver"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public start()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 146
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 147
    new-instance v2, Lorg/zbus/net/http/MessageServer;

    iget-object v3, p0, Lorg/zbus/mq/server/MqServer;->eventDriver:Lorg/zbus/net/IoDriver;

    invoke-direct {v2, v3}, Lorg/zbus/net/http/MessageServer;-><init>(Lorg/zbus/net/IoDriver;)V

    iput-object v2, p0, Lorg/zbus/mq/server/MqServer;->httpServer:Lorg/zbus/net/http/MessageServer;

    .line 148
    iget-object v2, p0, Lorg/zbus/mq/server/MqServer;->httpServer:Lorg/zbus/net/http/MessageServer;

    invoke-virtual {v2}, Lorg/zbus/net/http/MessageServer;->getIoDriver()Lorg/zbus/net/IoDriver;

    move-result-object v2

    iput-object v2, p0, Lorg/zbus/mq/server/MqServer;->eventDriver:Lorg/zbus/net/IoDriver;

    .line 150
    iget-object v2, p0, Lorg/zbus/mq/server/MqServer;->httpServer:Lorg/zbus/net/http/MessageServer;

    iget-object v3, p0, Lorg/zbus/mq/server/MqServer;->config:Lorg/zbus/mq/server/MqServerConfig;

    iget-object v3, v3, Lorg/zbus/mq/server/MqServerConfig;->serverHost:Ljava/lang/String;

    iget-object v4, p0, Lorg/zbus/mq/server/MqServer;->config:Lorg/zbus/mq/server/MqServerConfig;

    iget v4, v4, Lorg/zbus/mq/server/MqServerConfig;->serverPort:I

    iget-object v5, p0, Lorg/zbus/mq/server/MqServer;->mqAdaptor:Lorg/zbus/mq/server/MqAdaptor;

    invoke-virtual {v2, v3, v4, v5}, Lorg/zbus/net/http/MessageServer;->start(Ljava/lang/String;ILorg/zbus/net/IoAdaptor;)V

    .line 152
    iget-object v2, p0, Lorg/zbus/mq/server/MqServer;->config:Lorg/zbus/mq/server/MqServerConfig;

    iget-object v2, v2, Lorg/zbus/mq/server/MqServerConfig;->trackServerList:Ljava/lang/String;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lorg/zbus/mq/server/MqServer;->config:Lorg/zbus/mq/server/MqServerConfig;

    iget-object v2, v2, Lorg/zbus/mq/server/MqServerConfig;->trackServerList:Ljava/lang/String;

    const-string v3, ""

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 153
    sget-object v2, Lorg/zbus/mq/server/MqServer;->log:Lorg/zbus/kit/log/Logger;

    const-string v3, "Zbus run in HA mode"

    invoke-virtual {v2, v3}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;)V

    .line 154
    iget-object v2, p0, Lorg/zbus/mq/server/MqServer;->config:Lorg/zbus/mq/server/MqServerConfig;

    iget-object v2, v2, Lorg/zbus/mq/server/MqServerConfig;->trackServerList:Ljava/lang/String;

    invoke-virtual {p0, v2}, Lorg/zbus/mq/server/MqServer;->setupTracker(Ljava/lang/String;)V

    .line 157
    :cond_0
    iget-object v2, p0, Lorg/zbus/mq/server/MqServer;->config:Lorg/zbus/mq/server/MqServerConfig;

    invoke-virtual {v2}, Lorg/zbus/mq/server/MqServerConfig;->getHttpProxyConfigList()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 158
    iget-object v2, p0, Lorg/zbus/mq/server/MqServer;->config:Lorg/zbus/mq/server/MqServerConfig;

    invoke-virtual {v2}, Lorg/zbus/mq/server/MqServerConfig;->getHttpProxyConfigList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;

    .line 159
    new-instance v4, Lorg/zbus/broker/BrokerConfig;

    invoke-direct {v4}, Lorg/zbus/broker/BrokerConfig;-><init>()V

    const/4 v5, 0x0

    .line 160
    iput-object v5, v4, Lorg/zbus/broker/BrokerConfig;->brokerAddress:Ljava/lang/String;

    .line 161
    iput-object p0, v4, Lorg/zbus/broker/BrokerConfig;->mqServer:Lorg/zbus/mq/server/MqServer;

    .line 162
    iput-object v4, v3, Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;->brokerConfig:Lorg/zbus/broker/BrokerConfig;

    .line 164
    new-instance v4, Lorg/zbus/proxy/HttpDmzProxy;

    invoke-direct {v4, v3}, Lorg/zbus/proxy/HttpDmzProxy;-><init>(Lorg/zbus/proxy/HttpDmzProxy$ProxyConfig;)V

    .line 165
    iget-object v3, p0, Lorg/zbus/mq/server/MqServer;->httpDmzProxies:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 166
    invoke-virtual {v4}, Lorg/zbus/proxy/HttpDmzProxy;->start()V

    goto :goto_0

    .line 169
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 170
    sget-object v4, Lorg/zbus/mq/server/MqServer;->log:Lorg/zbus/kit/log/Logger;

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    sub-long/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v5, v6

    const-string v0, "Zbus started sucessfully in %d ms"

    invoke-virtual {v4, v0, v5}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
