.class public Lorg/zbus/rpc/direct/ServiceConfig;
.super Ljava/lang/Object;
.source "ServiceConfig.java"


# instance fields
.field public entryId:Ljava/lang/String;

.field public eventDriver:Lorg/zbus/net/IoDriver;

.field public messageProcessor:Lorg/zbus/net/http/Message$MessageProcessor;

.field public serverHost:Ljava/lang/String;

.field public serverPort:I

.field public trackServerList:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "0.0.0.0"

    .line 29
    iput-object v0, p0, Lorg/zbus/rpc/direct/ServiceConfig;->serverHost:Ljava/lang/String;

    const/4 v0, 0x0

    .line 30
    iput v0, p0, Lorg/zbus/rpc/direct/ServiceConfig;->serverPort:I

    return-void
.end method


# virtual methods
.method public getEntryId()Ljava/lang/String;
    .locals 1

    .line 66
    iget-object v0, p0, Lorg/zbus/rpc/direct/ServiceConfig;->entryId:Ljava/lang/String;

    return-object v0
.end method

.method public getEventDriver()Lorg/zbus/net/IoDriver;
    .locals 1

    .line 73
    iget-object v0, p0, Lorg/zbus/rpc/direct/ServiceConfig;->eventDriver:Lorg/zbus/net/IoDriver;

    return-object v0
.end method

.method public getMessageProcessor()Lorg/zbus/net/http/Message$MessageProcessor;
    .locals 1

    .line 53
    iget-object v0, p0, Lorg/zbus/rpc/direct/ServiceConfig;->messageProcessor:Lorg/zbus/net/http/Message$MessageProcessor;

    return-object v0
.end method

.method public getServerHost()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lorg/zbus/rpc/direct/ServiceConfig;->serverHost:Ljava/lang/String;

    return-object v0
.end method

.method public getServerPort()I
    .locals 1

    .line 45
    iget v0, p0, Lorg/zbus/rpc/direct/ServiceConfig;->serverPort:I

    return v0
.end method

.method public getTrackServerList()Ljava/lang/String;
    .locals 1

    .line 60
    iget-object v0, p0, Lorg/zbus/rpc/direct/ServiceConfig;->trackServerList:Ljava/lang/String;

    return-object v0
.end method

.method public setEntryId(Ljava/lang/String;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lorg/zbus/rpc/direct/ServiceConfig;->entryId:Ljava/lang/String;

    return-void
.end method

.method public setEventDriver(Lorg/zbus/net/IoDriver;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lorg/zbus/rpc/direct/ServiceConfig;->eventDriver:Lorg/zbus/net/IoDriver;

    return-void
.end method

.method public setMessageProcessor(Lorg/zbus/net/http/Message$MessageProcessor;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lorg/zbus/rpc/direct/ServiceConfig;->messageProcessor:Lorg/zbus/net/http/Message$MessageProcessor;

    return-void
.end method

.method public setServerHost(Ljava/lang/String;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lorg/zbus/rpc/direct/ServiceConfig;->serverHost:Ljava/lang/String;

    return-void
.end method

.method public setServerPort(I)V
    .locals 0

    .line 48
    iput p1, p0, Lorg/zbus/rpc/direct/ServiceConfig;->serverPort:I

    return-void
.end method

.method public setTrackServerList(Ljava/lang/String;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lorg/zbus/rpc/direct/ServiceConfig;->trackServerList:Ljava/lang/String;

    return-void
.end method
