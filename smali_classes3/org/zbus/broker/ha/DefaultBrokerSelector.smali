.class public Lorg/zbus/broker/ha/DefaultBrokerSelector;
.super Ljava/lang/Object;
.source "DefaultBrokerSelector.java"

# interfaces
.implements Lorg/zbus/broker/HaBroker$BrokerSelector;


# static fields
.field private static final localIpHashCode:I

.field private static final log:Lorg/zbus/kit/log/Logger;


# instance fields
.field private final allBrokers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zbus/broker/Broker;",
            ">;"
        }
    .end annotation
.end field

.field private config:Lorg/zbus/broker/BrokerConfig;

.field private eventDriver:Lorg/zbus/net/IoDriver;

.field private ownEventDriver:Z

.field private serverEntryTable:Lorg/zbus/broker/ha/ServerEntryTable;

.field private syncFromTracker:Ljava/util/concurrent/CountDownLatch;

.field private syncFromTrackerTimeout:I

.field private trackSub:Lorg/zbus/broker/ha/TrackSub;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 53
    const-class v0, Lorg/zbus/broker/ha/DefaultBrokerSelector;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->log:Lorg/zbus/kit/log/Logger;

    .line 54
    invoke-static {}, Lorg/zbus/kit/NetKit;->getLocalIp()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    sput v0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->localIpHashCode:I

    return-void
.end method

.method public constructor <init>(Lorg/zbus/broker/BrokerConfig;)V
    .locals 2

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    new-instance v0, Lorg/zbus/broker/ha/ServerEntryTable;

    invoke-direct {v0}, Lorg/zbus/broker/ha/ServerEntryTable;-><init>()V

    iput-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->serverEntryTable:Lorg/zbus/broker/ha/ServerEntryTable;

    .line 57
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->allBrokers:Ljava/util/Map;

    const/4 v0, 0x0

    .line 63
    iput-boolean v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->ownEventDriver:Z

    .line 65
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->syncFromTracker:Ljava/util/concurrent/CountDownLatch;

    const/16 v0, 0xbb8

    .line 66
    iput v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->syncFromTrackerTimeout:I

    .line 69
    iput-object p1, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->config:Lorg/zbus/broker/BrokerConfig;

    .line 70
    invoke-virtual {p1}, Lorg/zbus/broker/BrokerConfig;->getEventDriver()Lorg/zbus/net/IoDriver;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->eventDriver:Lorg/zbus/net/IoDriver;

    .line 71
    iget-object p1, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->eventDriver:Lorg/zbus/net/IoDriver;

    if-nez p1, :cond_0

    .line 72
    new-instance p1, Lorg/zbus/net/IoDriver;

    invoke-direct {p1}, Lorg/zbus/net/IoDriver;-><init>()V

    iput-object p1, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->eventDriver:Lorg/zbus/net/IoDriver;

    .line 73
    iput-boolean v1, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->ownEventDriver:Z

    .line 75
    :cond_0
    invoke-direct {p0}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->subscribeNotification()V

    return-void
.end method

.method static synthetic access$000(Lorg/zbus/broker/ha/DefaultBrokerSelector;)Lorg/zbus/broker/ha/ServerEntryTable;
    .locals 0

    .line 52
    iget-object p0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->serverEntryTable:Lorg/zbus/broker/ha/ServerEntryTable;

    return-object p0
.end method

.method static synthetic access$002(Lorg/zbus/broker/ha/DefaultBrokerSelector;Lorg/zbus/broker/ha/ServerEntryTable;)Lorg/zbus/broker/ha/ServerEntryTable;
    .locals 0

    .line 52
    iput-object p1, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->serverEntryTable:Lorg/zbus/broker/ha/ServerEntryTable;

    return-object p1
.end method

.method static synthetic access$100(Lorg/zbus/broker/ha/DefaultBrokerSelector;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    invoke-direct {p0, p1}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->onNewServer(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lorg/zbus/broker/ha/DefaultBrokerSelector;)Ljava/util/Map;
    .locals 0

    .line 52
    iget-object p0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->allBrokers:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$300()Lorg/zbus/kit/log/Logger;
    .locals 1

    .line 52
    sget-object v0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->log:Lorg/zbus/kit/log/Logger;

    return-object v0
.end method

.method static synthetic access$400(Lorg/zbus/broker/ha/DefaultBrokerSelector;Lorg/zbus/broker/ha/ServerEntry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    invoke-direct {p0, p1}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->updateServerEntry(Lorg/zbus/broker/ha/ServerEntry;)V

    return-void
.end method

.method static synthetic access$500(Lorg/zbus/broker/ha/DefaultBrokerSelector;)Ljava/util/concurrent/CountDownLatch;
    .locals 0

    .line 52
    iget-object p0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->syncFromTracker:Ljava/util/concurrent/CountDownLatch;

    return-object p0
.end method

.method private getBroker(Ljava/lang/String;)Lorg/zbus/broker/Broker;
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 80
    :cond_0
    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->allBrokers:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zbus/broker/Broker;

    return-object p1
.end method

.method private getBrokerByIpCluster()Lorg/zbus/broker/Broker;
    .locals 3

    .line 84
    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->allBrokers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 85
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->allBrokers:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 86
    sget v1, Lorg/zbus/broker/ha/DefaultBrokerSelector;->localIpHashCode:I

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    rem-int/2addr v1, v2

    .line 87
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zbus/broker/Broker;

    return-object v0
.end method

.method private onNewServer(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 262
    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->allBrokers:Ljava/util/Map;

    monitor-enter v0

    .line 263
    :try_start_0
    iget-object v1, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->allBrokers:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    .line 264
    :cond_0
    iget-object v1, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->config:Lorg/zbus/broker/BrokerConfig;

    invoke-virtual {v1}, Lorg/zbus/broker/BrokerConfig;->clone()Lorg/zbus/broker/BrokerConfig;

    move-result-object v1

    .line 265
    invoke-virtual {v1, p1}, Lorg/zbus/broker/BrokerConfig;->setBrokerAddress(Ljava/lang/String;)V

    .line 266
    new-instance v2, Lorg/zbus/broker/SingleBroker;

    invoke-direct {v2, v1}, Lorg/zbus/broker/SingleBroker;-><init>(Lorg/zbus/broker/BrokerConfig;)V

    .line 267
    iget-object v1, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->allBrokers:Ljava/util/Map;

    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 268
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private subscribeNotification()V
    .locals 5

    .line 195
    new-instance v0, Lorg/zbus/broker/ha/TrackSub;

    iget-object v1, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->config:Lorg/zbus/broker/BrokerConfig;

    invoke-virtual {v1}, Lorg/zbus/broker/BrokerConfig;->getBrokerAddress()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->eventDriver:Lorg/zbus/net/IoDriver;

    invoke-direct {v0, v1, v2}, Lorg/zbus/broker/ha/TrackSub;-><init>(Ljava/lang/String;Lorg/zbus/net/IoDriver;)V

    iput-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->trackSub:Lorg/zbus/broker/ha/TrackSub;

    .line 197
    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->trackSub:Lorg/zbus/broker/ha/TrackSub;

    new-instance v1, Lorg/zbus/broker/ha/DefaultBrokerSelector$1;

    invoke-direct {v1, p0}, Lorg/zbus/broker/ha/DefaultBrokerSelector$1;-><init>(Lorg/zbus/broker/ha/DefaultBrokerSelector;)V

    invoke-virtual {v0, v1}, Lorg/zbus/broker/ha/TrackSub;->onServerJoinHandler(Lorg/zbus/broker/ha/TrackSub$ServerJoinHandler;)V

    .line 205
    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->trackSub:Lorg/zbus/broker/ha/TrackSub;

    new-instance v1, Lorg/zbus/broker/ha/DefaultBrokerSelector$2;

    invoke-direct {v1, p0}, Lorg/zbus/broker/ha/DefaultBrokerSelector$2;-><init>(Lorg/zbus/broker/ha/DefaultBrokerSelector;)V

    invoke-virtual {v0, v1}, Lorg/zbus/broker/ha/TrackSub;->onServerLeaveHandler(Lorg/zbus/broker/ha/TrackSub$ServerLeaveHandler;)V

    .line 217
    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->trackSub:Lorg/zbus/broker/ha/TrackSub;

    new-instance v1, Lorg/zbus/broker/ha/DefaultBrokerSelector$3;

    invoke-direct {v1, p0}, Lorg/zbus/broker/ha/DefaultBrokerSelector$3;-><init>(Lorg/zbus/broker/ha/DefaultBrokerSelector;)V

    invoke-virtual {v0, v1}, Lorg/zbus/broker/ha/TrackSub;->onEntryUpdateHandler(Lorg/zbus/broker/ha/TrackSub$EntryUpdateHandler;)V

    .line 223
    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->trackSub:Lorg/zbus/broker/ha/TrackSub;

    new-instance v1, Lorg/zbus/broker/ha/DefaultBrokerSelector$4;

    invoke-direct {v1, p0}, Lorg/zbus/broker/ha/DefaultBrokerSelector$4;-><init>(Lorg/zbus/broker/ha/DefaultBrokerSelector;)V

    invoke-virtual {v0, v1}, Lorg/zbus/broker/ha/TrackSub;->onEntryRemoveHandler(Lorg/zbus/broker/ha/TrackSub$EntryRemoveHandler;)V

    .line 229
    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->trackSub:Lorg/zbus/broker/ha/TrackSub;

    new-instance v1, Lorg/zbus/broker/ha/DefaultBrokerSelector$5;

    invoke-direct {v1, p0}, Lorg/zbus/broker/ha/DefaultBrokerSelector$5;-><init>(Lorg/zbus/broker/ha/DefaultBrokerSelector;)V

    invoke-virtual {v0, v1}, Lorg/zbus/broker/ha/TrackSub;->onPubServerEntryList(Lorg/zbus/broker/ha/TrackSub$PubAllHandler;)V

    .line 239
    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->trackSub:Lorg/zbus/broker/ha/TrackSub;

    invoke-virtual {v0}, Lorg/zbus/broker/ha/TrackSub;->start()V

    .line 242
    :try_start_0
    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->syncFromTracker:Ljava/util/concurrent/CountDownLatch;

    iget v1, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->syncFromTrackerTimeout:I

    int-to-long v1, v1

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 246
    :goto_0
    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->syncFromTracker:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->getCount()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 247
    sget-object v0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->log:Lorg/zbus/kit/log/Logger;

    const-string v1, "Synchronize from TrackServer timeout"

    invoke-virtual {v0, v1}, Lorg/zbus/kit/log/Logger;->warn(Ljava/lang/String;)V

    goto :goto_1

    .line 249
    :cond_0
    sget-object v0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->log:Lorg/zbus/kit/log/Logger;

    const-string v1, "Synchronize from TrackServer OK"

    invoke-virtual {v0, v1}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method private updateServerEntry(Lorg/zbus/broker/ha/ServerEntry;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 254
    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->serverEntryTable:Lorg/zbus/broker/ha/ServerEntryTable;

    invoke-virtual {v0, p1}, Lorg/zbus/broker/ha/ServerEntryTable;->isNewServer(Lorg/zbus/broker/ha/ServerEntry;)Z

    move-result v0

    .line 255
    iget-object v1, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->serverEntryTable:Lorg/zbus/broker/ha/ServerEntryTable;

    invoke-virtual {v1, p1}, Lorg/zbus/broker/ha/ServerEntryTable;->updateServerEntry(Lorg/zbus/broker/ha/ServerEntry;)V

    if-eqz v0, :cond_0

    .line 257
    iget-object p1, p1, Lorg/zbus/broker/ha/ServerEntry;->serverAddr:Ljava/lang/String;

    invoke-direct {p0, p1}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->onNewServer(Ljava/lang/String;)V

    :cond_0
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

    .line 182
    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->allBrokers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/broker/Broker;

    .line 183
    invoke-interface {v1}, Lorg/zbus/broker/Broker;->close()V

    goto :goto_0

    .line 185
    :cond_0
    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->allBrokers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 186
    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->trackSub:Lorg/zbus/broker/ha/TrackSub;

    invoke-virtual {v0}, Lorg/zbus/broker/ha/TrackSub;->close()V

    .line 188
    iget-boolean v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->ownEventDriver:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->eventDriver:Lorg/zbus/net/IoDriver;

    if-eqz v0, :cond_1

    .line 189
    invoke-virtual {v0}, Lorg/zbus/net/IoDriver;->close()V

    const/4 v0, 0x0

    .line 190
    iput-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->eventDriver:Lorg/zbus/net/IoDriver;

    :cond_1
    return-void
.end method

.method public getEntry(Lorg/zbus/net/http/Message;)Ljava/lang/String;
    .locals 0

    .line 92
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getMq()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public selectByBrokerHint(Lorg/zbus/broker/Broker$BrokerHint;)Lorg/zbus/broker/Broker;
    .locals 5

    .line 102
    invoke-virtual {p1}, Lorg/zbus/broker/Broker$BrokerHint;->getServer()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->getBroker(Ljava/lang/String;)Lorg/zbus/broker/Broker;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 106
    :cond_0
    invoke-virtual {p1}, Lorg/zbus/broker/Broker$BrokerHint;->getEntry()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 108
    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->serverEntryTable:Lorg/zbus/broker/ha/ServerEntryTable;

    invoke-virtual {v0, p1}, Lorg/zbus/broker/ha/ServerEntryTable;->getServerList(Ljava/lang/String;)Lorg/zbus/broker/ha/ServerEntryTable$ServerList;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 109
    invoke-virtual {p1}, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 110
    invoke-virtual {p1}, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->getServerEntryWithMostMsgs()Lorg/zbus/broker/ha/ServerEntry;

    move-result-object p1

    .line 111
    iget-wide v0, p1, Lorg/zbus/broker/ha/ServerEntry;->unconsumedMsgCount:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    .line 112
    iget-object p1, p1, Lorg/zbus/broker/ha/ServerEntry;->serverAddr:Ljava/lang/String;

    invoke-direct {p0, p1}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->getBroker(Ljava/lang/String;)Lorg/zbus/broker/Broker;

    move-result-object p1

    if-eqz p1, :cond_1

    return-object p1

    .line 119
    :cond_1
    invoke-direct {p0}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->getBrokerByIpCluster()Lorg/zbus/broker/Broker;

    move-result-object p1

    return-object p1
.end method

.method public selectByClient(Lorg/zbus/net/http/MessageClient;)Lorg/zbus/broker/Broker;
    .locals 1

    const-string v0, "server"

    .line 176
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/MessageClient;->attr(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 177
    iget-object v0, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->allBrokers:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zbus/broker/Broker;

    return-object p1
.end method

.method public selectByRequestMsg(Lorg/zbus/net/http/Message;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zbus/net/http/Message;",
            ")",
            "Ljava/util/List<",
            "Lorg/zbus/broker/Broker;",
            ">;"
        }
    .end annotation

    .line 125
    invoke-virtual {p1}, Lorg/zbus/net/http/Message;->getServer()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->getBroker(Ljava/lang/String;)Lorg/zbus/broker/Broker;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    new-array p1, v2, [Lorg/zbus/broker/Broker;

    aput-object v0, p1, v1

    .line 127
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 130
    :cond_0
    invoke-virtual {p0, p1}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->getEntry(Lorg/zbus/net/http/Message;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_2

    .line 132
    invoke-direct {p0}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->getBrokerByIpCluster()Lorg/zbus/broker/Broker;

    move-result-object p1

    if-eqz p1, :cond_1

    new-array v0, v2, [Lorg/zbus/broker/Broker;

    aput-object p1, v0, v1

    .line 133
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_1
    return-object v0

    .line 137
    :cond_2
    iget-object v3, p0, Lorg/zbus/broker/ha/DefaultBrokerSelector;->serverEntryTable:Lorg/zbus/broker/ha/ServerEntryTable;

    invoke-virtual {v3, p1}, Lorg/zbus/broker/ha/ServerEntryTable;->getServerList(Ljava/lang/String;)Lorg/zbus/broker/ha/ServerEntryTable$ServerList;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 138
    invoke-virtual {p1}, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_1

    .line 144
    :cond_3
    invoke-virtual {p1}, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->getMode()I

    move-result v3

    const/4 v4, 0x2

    if-ne v4, v3, :cond_6

    .line 146
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 147
    monitor-enter p1

    .line 148
    :try_start_0
    invoke-virtual {p1}, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/zbus/broker/ha/ServerEntry;

    .line 149
    iget-object v2, v2, Lorg/zbus/broker/ha/ServerEntry;->serverAddr:Ljava/lang/String;

    invoke-direct {p0, v2}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->getBroker(Ljava/lang/String;)Lorg/zbus/broker/Broker;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 151
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 154
    :cond_5
    monitor-exit p1

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 158
    :cond_6
    invoke-virtual {p1}, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->activeServerCountWithConsumerFirst()I

    move-result v3

    if-nez v3, :cond_7

    return-object v0

    .line 163
    :cond_7
    sget v4, Lorg/zbus/broker/ha/DefaultBrokerSelector;->localIpHashCode:I

    rem-int/2addr v4, v3

    .line 164
    invoke-virtual {p1, v4}, Lorg/zbus/broker/ha/ServerEntryTable$ServerList;->getServerEntry(I)Lorg/zbus/broker/ha/ServerEntry;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 166
    iget-object p1, p1, Lorg/zbus/broker/ha/ServerEntry;->serverAddr:Ljava/lang/String;

    invoke-direct {p0, p1}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->getBroker(Ljava/lang/String;)Lorg/zbus/broker/Broker;

    move-result-object p1

    if-eqz p1, :cond_8

    new-array v0, v2, [Lorg/zbus/broker/Broker;

    aput-object p1, v0, v1

    .line 168
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_8
    return-object v0

    .line 139
    :cond_9
    :goto_1
    invoke-direct {p0}, Lorg/zbus/broker/ha/DefaultBrokerSelector;->getBrokerByIpCluster()Lorg/zbus/broker/Broker;

    move-result-object p1

    if-eqz p1, :cond_a

    new-array v0, v2, [Lorg/zbus/broker/Broker;

    aput-object p1, v0, v1

    .line 140
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_a
    return-object v0
.end method
