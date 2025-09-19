.class public Lorg/zbus/net/http/MessageClientFactory;
.super Lorg/zbus/net/ClientFactory;
.source "MessageClientFactory.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/zbus/net/ClientFactory<",
        "Lorg/zbus/net/http/Message;",
        "Lorg/zbus/net/http/Message;",
        "Lorg/zbus/net/http/MessageClient;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lorg/zbus/net/ClientFactory;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/zbus/net/IoDriver;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1, p2}, Lorg/zbus/net/ClientFactory;-><init>(Ljava/lang/String;Lorg/zbus/net/IoDriver;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic createObject()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 14
    invoke-virtual {p0}, Lorg/zbus/net/http/MessageClientFactory;->createObject()Lorg/zbus/net/http/MessageClient;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic createObject()Lorg/zbus/net/Client;
    .locals 1

    .line 14
    invoke-virtual {p0}, Lorg/zbus/net/http/MessageClientFactory;->createObject()Lorg/zbus/net/http/MessageClient;

    move-result-object v0

    return-object v0
.end method

.method public createObject()Lorg/zbus/net/http/MessageClient;
    .locals 3

    .line 24
    new-instance v0, Lorg/zbus/net/http/MessageClient;

    iget-object v1, p0, Lorg/zbus/net/http/MessageClientFactory;->serverAddress:Ljava/lang/String;

    iget-object v2, p0, Lorg/zbus/net/http/MessageClientFactory;->eventDriver:Lorg/zbus/net/IoDriver;

    invoke-direct {v0, v1, v2}, Lorg/zbus/net/http/MessageClient;-><init>(Ljava/lang/String;Lorg/zbus/net/IoDriver;)V

    return-object v0
.end method
