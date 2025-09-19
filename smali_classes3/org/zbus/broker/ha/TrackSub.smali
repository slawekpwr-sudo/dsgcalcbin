.class public Lorg/zbus/broker/ha/TrackSub;
.super Ljava/lang/Object;
.source "TrackSub.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zbus/broker/ha/TrackSub$EntryRemoveHandler;,
        Lorg/zbus/broker/ha/TrackSub$EntryUpdateHandler;,
        Lorg/zbus/broker/ha/TrackSub$ServerLeaveHandler;,
        Lorg/zbus/broker/ha/TrackSub$ServerJoinHandler;,
        Lorg/zbus/broker/ha/TrackSub$PubAllHandler;
    }
.end annotation


# static fields
.field private static final log:Lorg/zbus/kit/log/Logger;


# instance fields
.field private allTrackers:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/zbus/net/http/MessageClient;",
            ">;"
        }
    .end annotation
.end field

.field private cmdHandlers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zbus/net/http/Message$MessageHandler;",
            ">;"
        }
    .end annotation
.end field

.field private entryRemoveHandler:Lorg/zbus/broker/ha/TrackSub$EntryRemoveHandler;

.field private entryUpdateHandler:Lorg/zbus/broker/ha/TrackSub$EntryUpdateHandler;

.field private eventDriver:Lorg/zbus/net/IoDriver;

.field private healthyTrackers:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lorg/zbus/net/http/MessageClient;",
            ">;"
        }
    .end annotation
.end field

.field private pubAllHandler:Lorg/zbus/broker/ha/TrackSub$PubAllHandler;

.field private serverJoinHandler:Lorg/zbus/broker/ha/TrackSub$ServerJoinHandler;

.field private serverLeaveHandler:Lorg/zbus/broker/ha/TrackSub$ServerLeaveHandler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    const-class v0, Lorg/zbus/broker/ha/TrackSub;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/broker/ha/TrackSub;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/zbus/net/IoDriver;)V
    .locals 4

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackSub;->allTrackers:Ljava/util/Set;

    .line 46
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackSub;->healthyTrackers:Ljava/util/Set;

    .line 48
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackSub;->cmdHandlers:Ljava/util/Map;

    if-eqz p2, :cond_3

    if-eqz p1, :cond_2

    .line 60
    iput-object p2, p0, Lorg/zbus/broker/ha/TrackSub;->eventDriver:Lorg/zbus/net/IoDriver;

    const-string p2, "[;, ]"

    .line 61
    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 62
    array-length p2, p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_1

    aget-object v1, p1, v0

    .line 63
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    .line 64
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 66
    :cond_0
    new-instance v2, Lorg/zbus/net/http/MessageClient;

    iget-object v3, p0, Lorg/zbus/broker/ha/TrackSub;->eventDriver:Lorg/zbus/net/IoDriver;

    invoke-direct {v2, v1, v3}, Lorg/zbus/net/http/MessageClient;-><init>(Ljava/lang/String;Lorg/zbus/net/IoDriver;)V

    .line 67
    iget-object v3, p0, Lorg/zbus/broker/ha/TrackSub;->allTrackers:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 69
    new-instance v3, Lorg/zbus/broker/ha/TrackSub$1;

    invoke-direct {v3, p0, v2}, Lorg/zbus/broker/ha/TrackSub$1;-><init>(Lorg/zbus/broker/ha/TrackSub;Lorg/zbus/net/http/MessageClient;)V

    invoke-virtual {v2, v3}, Lorg/zbus/net/http/MessageClient;->onDisconnected(Lorg/zbus/net/Client$DisconnectedHandler;)V

    .line 77
    new-instance v3, Lorg/zbus/broker/ha/TrackSub$2;

    invoke-direct {v3, p0, v1, v2}, Lorg/zbus/broker/ha/TrackSub$2;-><init>(Lorg/zbus/broker/ha/TrackSub;Ljava/lang/String;Lorg/zbus/net/http/MessageClient;)V

    invoke-virtual {v2, v3}, Lorg/zbus/net/http/MessageClient;->onConnected(Lorg/zbus/net/Client$ConnectedHandler;)V

    .line 87
    new-instance v1, Lorg/zbus/broker/ha/TrackSub$3;

    invoke-direct {v1, p0}, Lorg/zbus/broker/ha/TrackSub$3;-><init>(Lorg/zbus/broker/ha/TrackSub;)V

    invoke-virtual {v2, v1}, Lorg/zbus/net/http/MessageClient;->onMessage(Lorg/zbus/net/Client$MsgHandler;)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 105
    :cond_1
    invoke-direct {p0}, Lorg/zbus/broker/ha/TrackSub;->initDefaultHandlers()V

    return-void

    .line 57
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "trackServerList can not be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 54
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "EventDriver can not be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lorg/zbus/broker/ha/TrackSub;)Ljava/util/Set;
    .locals 0

    .line 42
    iget-object p0, p0, Lorg/zbus/broker/ha/TrackSub;->healthyTrackers:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$100()Lorg/zbus/kit/log/Logger;
    .locals 1

    .line 42
    sget-object v0, Lorg/zbus/broker/ha/TrackSub;->log:Lorg/zbus/kit/log/Logger;

    return-object v0
.end method

.method static synthetic access$200(Lorg/zbus/broker/ha/TrackSub;Lorg/zbus/net/http/MessageClient;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Lorg/zbus/broker/ha/TrackSub;->clientSubAll(Lorg/zbus/net/http/MessageClient;)V

    return-void
.end method

.method static synthetic access$300(Lorg/zbus/broker/ha/TrackSub;)Ljava/util/Map;
    .locals 0

    .line 42
    iget-object p0, p0, Lorg/zbus/broker/ha/TrackSub;->cmdHandlers:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$400(Lorg/zbus/broker/ha/TrackSub;)Lorg/zbus/broker/ha/TrackSub$ServerJoinHandler;
    .locals 0

    .line 42
    iget-object p0, p0, Lorg/zbus/broker/ha/TrackSub;->serverJoinHandler:Lorg/zbus/broker/ha/TrackSub$ServerJoinHandler;

    return-object p0
.end method

.method static synthetic access$500(Lorg/zbus/broker/ha/TrackSub;)Lorg/zbus/broker/ha/TrackSub$ServerLeaveHandler;
    .locals 0

    .line 42
    iget-object p0, p0, Lorg/zbus/broker/ha/TrackSub;->serverLeaveHandler:Lorg/zbus/broker/ha/TrackSub$ServerLeaveHandler;

    return-object p0
.end method

.method static synthetic access$600(Lorg/zbus/broker/ha/TrackSub;)Lorg/zbus/broker/ha/TrackSub$EntryUpdateHandler;
    .locals 0

    .line 42
    iget-object p0, p0, Lorg/zbus/broker/ha/TrackSub;->entryUpdateHandler:Lorg/zbus/broker/ha/TrackSub$EntryUpdateHandler;

    return-object p0
.end method

.method static synthetic access$700(Lorg/zbus/broker/ha/TrackSub;)Lorg/zbus/broker/ha/TrackSub$EntryRemoveHandler;
    .locals 0

    .line 42
    iget-object p0, p0, Lorg/zbus/broker/ha/TrackSub;->entryRemoveHandler:Lorg/zbus/broker/ha/TrackSub$EntryRemoveHandler;

    return-object p0
.end method

.method static synthetic access$800(Lorg/zbus/broker/ha/TrackSub;)Lorg/zbus/broker/ha/TrackSub$PubAllHandler;
    .locals 0

    .line 42
    iget-object p0, p0, Lorg/zbus/broker/ha/TrackSub;->pubAllHandler:Lorg/zbus/broker/ha/TrackSub$PubAllHandler;

    return-object p0
.end method

.method private clientSubAll(Lorg/zbus/net/http/MessageClient;)V
    .locals 2

    .line 186
    :try_start_0
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    const-string v1, "sub_all"

    .line 187
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 188
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/MessageClient;->sendMessage(Lorg/zbus/net/Sync$Id;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 190
    sget-object v0, Lorg/zbus/broker/ha/TrackSub;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :catch_1
    :goto_0
    return-void
.end method

.method private initDefaultHandlers()V
    .locals 2

    .line 109
    new-instance v0, Lorg/zbus/broker/ha/TrackSub$4;

    invoke-direct {v0, p0}, Lorg/zbus/broker/ha/TrackSub$4;-><init>(Lorg/zbus/broker/ha/TrackSub;)V

    const-string v1, "server_join"

    invoke-virtual {p0, v1, v0}, Lorg/zbus/broker/ha/TrackSub;->cmd(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    .line 119
    new-instance v0, Lorg/zbus/broker/ha/TrackSub$5;

    invoke-direct {v0, p0}, Lorg/zbus/broker/ha/TrackSub$5;-><init>(Lorg/zbus/broker/ha/TrackSub;)V

    const-string v1, "server_leave"

    invoke-virtual {p0, v1, v0}, Lorg/zbus/broker/ha/TrackSub;->cmd(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    .line 129
    new-instance v0, Lorg/zbus/broker/ha/TrackSub$6;

    invoke-direct {v0, p0}, Lorg/zbus/broker/ha/TrackSub$6;-><init>(Lorg/zbus/broker/ha/TrackSub;)V

    const-string v1, "entry_update"

    invoke-virtual {p0, v1, v0}, Lorg/zbus/broker/ha/TrackSub;->cmd(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    .line 145
    new-instance v0, Lorg/zbus/broker/ha/TrackSub$7;

    invoke-direct {v0, p0}, Lorg/zbus/broker/ha/TrackSub$7;-><init>(Lorg/zbus/broker/ha/TrackSub;)V

    const-string v1, "entry_remove"

    invoke-virtual {p0, v1, v0}, Lorg/zbus/broker/ha/TrackSub;->cmd(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

    .line 156
    new-instance v0, Lorg/zbus/broker/ha/TrackSub$8;

    invoke-direct {v0, p0}, Lorg/zbus/broker/ha/TrackSub$8;-><init>(Lorg/zbus/broker/ha/TrackSub;)V

    const-string v1, "pub_all"

    invoke-virtual {p0, v1, v0}, Lorg/zbus/broker/ha/TrackSub;->cmd(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V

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

    .line 198
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackSub;->allTrackers:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/net/http/MessageClient;

    .line 199
    invoke-virtual {v1}, Lorg/zbus/net/http/MessageClient;->close()V

    goto :goto_0

    .line 201
    :cond_0
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackSub;->allTrackers:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 202
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackSub;->healthyTrackers:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method public cmd(Ljava/lang/String;Lorg/zbus/net/http/Message$MessageHandler;)V
    .locals 1

    .line 169
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackSub;->cmdHandlers:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onEntryRemoveHandler(Lorg/zbus/broker/ha/TrackSub$EntryRemoveHandler;)V
    .locals 0

    .line 222
    iput-object p1, p0, Lorg/zbus/broker/ha/TrackSub;->entryRemoveHandler:Lorg/zbus/broker/ha/TrackSub$EntryRemoveHandler;

    return-void
.end method

.method public onEntryUpdateHandler(Lorg/zbus/broker/ha/TrackSub$EntryUpdateHandler;)V
    .locals 0

    .line 218
    iput-object p1, p0, Lorg/zbus/broker/ha/TrackSub;->entryUpdateHandler:Lorg/zbus/broker/ha/TrackSub$EntryUpdateHandler;

    return-void
.end method

.method public onPubServerEntryList(Lorg/zbus/broker/ha/TrackSub$PubAllHandler;)V
    .locals 0

    .line 206
    iput-object p1, p0, Lorg/zbus/broker/ha/TrackSub;->pubAllHandler:Lorg/zbus/broker/ha/TrackSub$PubAllHandler;

    return-void
.end method

.method public onServerJoinHandler(Lorg/zbus/broker/ha/TrackSub$ServerJoinHandler;)V
    .locals 0

    .line 210
    iput-object p1, p0, Lorg/zbus/broker/ha/TrackSub;->serverJoinHandler:Lorg/zbus/broker/ha/TrackSub$ServerJoinHandler;

    return-void
.end method

.method public onServerLeaveHandler(Lorg/zbus/broker/ha/TrackSub$ServerLeaveHandler;)V
    .locals 0

    .line 214
    iput-object p1, p0, Lorg/zbus/broker/ha/TrackSub;->serverLeaveHandler:Lorg/zbus/broker/ha/TrackSub$ServerLeaveHandler;

    return-void
.end method

.method public sendSubAll()V
    .locals 2

    .line 179
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackSub;->allTrackers:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/net/http/MessageClient;

    .line 180
    invoke-direct {p0, v1}, Lorg/zbus/broker/ha/TrackSub;->clientSubAll(Lorg/zbus/net/http/MessageClient;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public start()V
    .locals 2

    .line 173
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackSub;->allTrackers:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/net/http/MessageClient;

    .line 174
    invoke-virtual {v1}, Lorg/zbus/net/http/MessageClient;->ensureConnectedAsync()V

    goto :goto_0

    :cond_0
    return-void
.end method
