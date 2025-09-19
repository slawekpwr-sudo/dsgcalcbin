.class public Lorg/zbus/broker/ha/TrackPub;
.super Ljava/lang/Object;
.source "TrackPub.java"

# interfaces
.implements Ljava/io/Closeable;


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

.field private connectedHandler:Lorg/zbus/net/Client$ConnectedHandler;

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


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 39
    const-class v0, Lorg/zbus/broker/ha/TrackPub;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/broker/ha/TrackPub;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/zbus/net/IoDriver;)V
    .locals 4

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackPub;->allTrackers:Ljava/util/Set;

    .line 42
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/zbus/broker/ha/TrackPub;->healthyTrackers:Ljava/util/Set;

    if-eqz p2, :cond_3

    if-eqz p1, :cond_2

    .line 54
    iput-object p2, p0, Lorg/zbus/broker/ha/TrackPub;->eventDriver:Lorg/zbus/net/IoDriver;

    const-string p2, "[;]"

    .line 55
    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 56
    array-length p2, p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_1

    aget-object v1, p1, v0

    .line 57
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    .line 58
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 60
    :cond_0
    new-instance v2, Lorg/zbus/net/http/MessageClient;

    iget-object v3, p0, Lorg/zbus/broker/ha/TrackPub;->eventDriver:Lorg/zbus/net/IoDriver;

    invoke-direct {v2, v1, v3}, Lorg/zbus/net/http/MessageClient;-><init>(Ljava/lang/String;Lorg/zbus/net/IoDriver;)V

    .line 61
    iget-object v3, p0, Lorg/zbus/broker/ha/TrackPub;->allTrackers:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 63
    new-instance v3, Lorg/zbus/broker/ha/TrackPub$1;

    invoke-direct {v3, p0, v2}, Lorg/zbus/broker/ha/TrackPub$1;-><init>(Lorg/zbus/broker/ha/TrackPub;Lorg/zbus/net/http/MessageClient;)V

    invoke-virtual {v2, v3}, Lorg/zbus/net/http/MessageClient;->onDisconnected(Lorg/zbus/net/Client$DisconnectedHandler;)V

    .line 71
    new-instance v3, Lorg/zbus/broker/ha/TrackPub$2;

    invoke-direct {v3, p0, v1, v2}, Lorg/zbus/broker/ha/TrackPub$2;-><init>(Lorg/zbus/broker/ha/TrackPub;Ljava/lang/String;Lorg/zbus/net/http/MessageClient;)V

    invoke-virtual {v2, v3}, Lorg/zbus/net/http/MessageClient;->onConnected(Lorg/zbus/net/Client$ConnectedHandler;)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void

    .line 52
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "trackServerList can not be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 49
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "EventDriver can not be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lorg/zbus/broker/ha/TrackPub;)Ljava/util/Set;
    .locals 0

    .line 38
    iget-object p0, p0, Lorg/zbus/broker/ha/TrackPub;->healthyTrackers:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$100()Lorg/zbus/kit/log/Logger;
    .locals 1

    .line 38
    sget-object v0, Lorg/zbus/broker/ha/TrackPub;->log:Lorg/zbus/kit/log/Logger;

    return-object v0
.end method

.method static synthetic access$200(Lorg/zbus/broker/ha/TrackPub;)Lorg/zbus/net/Client$ConnectedHandler;
    .locals 0

    .line 38
    iget-object p0, p0, Lorg/zbus/broker/ha/TrackPub;->connectedHandler:Lorg/zbus/net/Client$ConnectedHandler;

    return-object p0
.end method


# virtual methods
.method public close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 139
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackPub;->allTrackers:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/net/http/MessageClient;

    .line 140
    invoke-virtual {v1}, Lorg/zbus/net/http/MessageClient;->close()V

    goto :goto_0

    .line 142
    :cond_0
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackPub;->allTrackers:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 143
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackPub;->healthyTrackers:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method public onConnected(Lorg/zbus/net/Client$ConnectedHandler;)V
    .locals 0

    .line 134
    iput-object p1, p0, Lorg/zbus/broker/ha/TrackPub;->connectedHandler:Lorg/zbus/net/Client$ConnectedHandler;

    return-void
.end method

.method public pubEntryRemove(Ljava/lang/String;)V
    .locals 1

    .line 127
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    .line 128
    invoke-virtual {v0, p1}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    const-string p1, "entry_remove"

    .line 129
    invoke-virtual {v0, p1}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 130
    invoke-virtual {p0, v0}, Lorg/zbus/broker/ha/TrackPub;->sendToAllTrackers(Lorg/zbus/net/http/Message;)V

    return-void
.end method

.method public pubEntryUpdate(Lorg/zbus/broker/ha/ServerEntry;)V
    .locals 1

    .line 120
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    .line 121
    invoke-virtual {p1}, Lorg/zbus/broker/ha/ServerEntry;->pack()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    const-string p1, "entry_update"

    .line 122
    invoke-virtual {v0, p1}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 123
    invoke-virtual {p0, v0}, Lorg/zbus/broker/ha/TrackPub;->sendToAllTrackers(Lorg/zbus/net/http/Message;)V

    return-void
.end method

.method public pubServerJoin(Ljava/lang/String;)V
    .locals 2

    .line 106
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    const-string v1, "server_join"

    .line 107
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 108
    invoke-virtual {v0, p1}, Lorg/zbus/net/http/Message;->setServer(Ljava/lang/String;)V

    .line 109
    invoke-virtual {p0, v0}, Lorg/zbus/broker/ha/TrackPub;->sendToAllTrackers(Lorg/zbus/net/http/Message;)V

    return-void
.end method

.method public pubServerLeave(Ljava/lang/String;)V
    .locals 2

    .line 113
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    const-string v1, "server_leave"

    .line 114
    invoke-virtual {v0, v1}, Lorg/zbus/net/http/Message;->setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    .line 115
    invoke-virtual {v0, p1}, Lorg/zbus/net/http/Message;->setServer(Ljava/lang/String;)V

    .line 116
    invoke-virtual {p0, v0}, Lorg/zbus/broker/ha/TrackPub;->sendToAllTrackers(Lorg/zbus/net/http/Message;)V

    return-void
.end method

.method public sendToAllTrackers(Lorg/zbus/net/http/Message;)V
    .locals 4

    const-string v0, "id"

    .line 91
    invoke-virtual {p1, v0}, Lorg/zbus/net/http/Message;->removeHead(Ljava/lang/String;)Ljava/lang/String;

    .line 92
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackPub;->healthyTrackers:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/net/http/MessageClient;

    .line 94
    :try_start_0
    invoke-virtual {v1}, Lorg/zbus/net/http/MessageClient;->hasConnected()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 95
    invoke-virtual {v1, p1}, Lorg/zbus/net/http/MessageClient;->sendMessage(Lorg/zbus/net/Sync$Id;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    :catch_0
    move-exception v1

    .line 98
    sget-object v2, Lorg/zbus/broker/ha/TrackPub;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_1
    :cond_1
    return-void
.end method

.method public start()V
    .locals 2

    .line 85
    iget-object v0, p0, Lorg/zbus/broker/ha/TrackPub;->allTrackers:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/net/http/MessageClient;

    .line 86
    invoke-virtual {v1}, Lorg/zbus/net/http/MessageClient;->ensureConnectedAsync()V

    goto :goto_0

    :cond_0
    return-void
.end method
