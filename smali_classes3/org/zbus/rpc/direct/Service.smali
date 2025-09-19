.class public Lorg/zbus/rpc/direct/Service;
.super Ljava/lang/Object;
.source "Service.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zbus/rpc/direct/Service$DirectMessageAdaptor;
    }
.end annotation


# instance fields
.field private final config:Lorg/zbus/rpc/direct/ServiceConfig;

.field private server:Lorg/zbus/net/http/MessageServer;

.field private final serverAdaptor:Lorg/zbus/net/IoAdaptor;

.field private serverAddr:Ljava/lang/String;

.field private trackPub:Lorg/zbus/broker/ha/TrackPub;


# direct methods
.method public constructor <init>(Lorg/zbus/rpc/direct/ServiceConfig;)V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lorg/zbus/rpc/direct/Service;->config:Lorg/zbus/rpc/direct/ServiceConfig;

    .line 48
    new-instance v0, Lorg/zbus/rpc/direct/Service$DirectMessageAdaptor;

    iget-object p1, p1, Lorg/zbus/rpc/direct/ServiceConfig;->messageProcessor:Lorg/zbus/net/http/Message$MessageProcessor;

    invoke-direct {v0, p1}, Lorg/zbus/rpc/direct/Service$DirectMessageAdaptor;-><init>(Lorg/zbus/net/http/Message$MessageProcessor;)V

    iput-object v0, p0, Lorg/zbus/rpc/direct/Service;->serverAdaptor:Lorg/zbus/net/IoAdaptor;

    return-void
.end method

.method static synthetic access$000(Lorg/zbus/rpc/direct/Service;)Ljava/lang/String;
    .locals 0

    .line 40
    iget-object p0, p0, Lorg/zbus/rpc/direct/Service;->serverAddr:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lorg/zbus/rpc/direct/Service;)Lorg/zbus/broker/ha/TrackPub;
    .locals 0

    .line 40
    iget-object p0, p0, Lorg/zbus/rpc/direct/Service;->trackPub:Lorg/zbus/broker/ha/TrackPub;

    return-object p0
.end method

.method static synthetic access$200(Lorg/zbus/rpc/direct/Service;)Lorg/zbus/rpc/direct/ServiceConfig;
    .locals 0

    .line 40
    iget-object p0, p0, Lorg/zbus/rpc/direct/Service;->config:Lorg/zbus/rpc/direct/ServiceConfig;

    return-object p0
.end method

.method private setupTracker()V
    .locals 3

    .line 79
    iget-object v0, p0, Lorg/zbus/rpc/direct/Service;->config:Lorg/zbus/rpc/direct/ServiceConfig;

    iget-object v0, v0, Lorg/zbus/rpc/direct/ServiceConfig;->entryId:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 82
    new-instance v0, Lorg/zbus/broker/ha/TrackPub;

    iget-object v1, p0, Lorg/zbus/rpc/direct/Service;->config:Lorg/zbus/rpc/direct/ServiceConfig;

    iget-object v1, v1, Lorg/zbus/rpc/direct/ServiceConfig;->trackServerList:Ljava/lang/String;

    iget-object v2, p0, Lorg/zbus/rpc/direct/Service;->server:Lorg/zbus/net/http/MessageServer;

    invoke-virtual {v2}, Lorg/zbus/net/http/MessageServer;->getIoDriver()Lorg/zbus/net/IoDriver;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/zbus/broker/ha/TrackPub;-><init>(Ljava/lang/String;Lorg/zbus/net/IoDriver;)V

    iput-object v0, p0, Lorg/zbus/rpc/direct/Service;->trackPub:Lorg/zbus/broker/ha/TrackPub;

    .line 83
    iget-object v0, p0, Lorg/zbus/rpc/direct/Service;->trackPub:Lorg/zbus/broker/ha/TrackPub;

    new-instance v1, Lorg/zbus/rpc/direct/Service$1;

    invoke-direct {v1, p0}, Lorg/zbus/rpc/direct/Service$1;-><init>(Lorg/zbus/rpc/direct/Service;)V

    invoke-virtual {v0, v1}, Lorg/zbus/broker/ha/TrackPub;->onConnected(Lorg/zbus/net/Client$ConnectedHandler;)V

    .line 96
    iget-object v0, p0, Lorg/zbus/rpc/direct/Service;->trackPub:Lorg/zbus/broker/ha/TrackPub;

    invoke-virtual {v0}, Lorg/zbus/broker/ha/TrackPub;->start()V

    return-void

    .line 80
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Missing entryId for HA discovery"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    iget-object v0, p0, Lorg/zbus/rpc/direct/Service;->server:Lorg/zbus/net/http/MessageServer;

    if-eqz v0, :cond_0

    .line 55
    invoke-virtual {v0}, Lorg/zbus/net/http/MessageServer;->close()V

    const/4 v0, 0x0

    .line 56
    iput-object v0, p0, Lorg/zbus/rpc/direct/Service;->server:Lorg/zbus/net/http/MessageServer;

    :cond_0
    return-void
.end method

.method public start()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 61
    new-instance v0, Lorg/zbus/net/http/MessageServer;

    iget-object v1, p0, Lorg/zbus/rpc/direct/Service;->config:Lorg/zbus/rpc/direct/ServiceConfig;

    invoke-virtual {v1}, Lorg/zbus/rpc/direct/ServiceConfig;->getEventDriver()Lorg/zbus/net/IoDriver;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/zbus/net/http/MessageServer;-><init>(Lorg/zbus/net/IoDriver;)V

    iput-object v0, p0, Lorg/zbus/rpc/direct/Service;->server:Lorg/zbus/net/http/MessageServer;

    .line 62
    iget-object v0, p0, Lorg/zbus/rpc/direct/Service;->server:Lorg/zbus/net/http/MessageServer;

    iget-object v1, p0, Lorg/zbus/rpc/direct/Service;->config:Lorg/zbus/rpc/direct/ServiceConfig;

    iget-object v1, v1, Lorg/zbus/rpc/direct/ServiceConfig;->serverHost:Ljava/lang/String;

    iget-object v2, p0, Lorg/zbus/rpc/direct/Service;->config:Lorg/zbus/rpc/direct/ServiceConfig;

    iget v2, v2, Lorg/zbus/rpc/direct/ServiceConfig;->serverPort:I

    iget-object v3, p0, Lorg/zbus/rpc/direct/Service;->serverAdaptor:Lorg/zbus/net/IoAdaptor;

    invoke-virtual {v0, v1, v2, v3}, Lorg/zbus/net/http/MessageServer;->start(Ljava/lang/String;ILorg/zbus/net/IoAdaptor;)V

    .line 64
    iget-object v0, p0, Lorg/zbus/rpc/direct/Service;->config:Lorg/zbus/rpc/direct/ServiceConfig;

    iget-object v0, v0, Lorg/zbus/rpc/direct/ServiceConfig;->serverHost:Ljava/lang/String;

    const-string v1, "0.0.0.0"

    .line 65
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 66
    invoke-static {}, Lorg/zbus/kit/NetKit;->getLocalIp()Ljava/lang/String;

    move-result-object v0

    .line 68
    :cond_0
    iget-object v1, p0, Lorg/zbus/rpc/direct/Service;->server:Lorg/zbus/net/http/MessageServer;

    iget-object v2, p0, Lorg/zbus/rpc/direct/Service;->config:Lorg/zbus/rpc/direct/ServiceConfig;

    iget v2, v2, Lorg/zbus/rpc/direct/ServiceConfig;->serverPort:I

    invoke-virtual {v1, v2}, Lorg/zbus/net/http/MessageServer;->getRealPort(I)I

    move-result v1

    .line 69
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/zbus/rpc/direct/Service;->serverAddr:Ljava/lang/String;

    .line 71
    iget-object v0, p0, Lorg/zbus/rpc/direct/Service;->config:Lorg/zbus/rpc/direct/ServiceConfig;

    iget-object v0, v0, Lorg/zbus/rpc/direct/ServiceConfig;->trackServerList:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 72
    invoke-direct {p0}, Lorg/zbus/rpc/direct/Service;->setupTracker()V

    :cond_1
    return-void
.end method
