.class public interface abstract Lorg/zbus/net/Client;
.super Ljava/lang/Object;
.source "Client.java"

# interfaces
.implements Lorg/zbus/net/Invoker;
.implements Lorg/zbus/net/IoAdaptor;
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zbus/net/Client$MsgHandler;,
        Lorg/zbus/net/Client$ErrorHandler;,
        Lorg/zbus/net/Client$DisconnectedHandler;,
        Lorg/zbus/net/Client$ConnectedHandler;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<REQ:",
        "Ljava/lang/Object;",
        "RES:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lorg/zbus/net/Invoker<",
        "TREQ;TRES;>;",
        "Lorg/zbus/net/IoAdaptor;",
        "Ljava/io/Closeable;"
    }
.end annotation


# virtual methods
.method public abstract attr(Ljava/lang/String;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            ")TV;"
        }
    .end annotation
.end method

.method public abstract attr(Ljava/lang/String;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "TV;)V"
        }
    .end annotation
.end method

.method public abstract codec(Lorg/zbus/net/CodecInitializer;)V
.end method

.method public abstract connectAsync()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract connectSync(J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation
.end method

.method public abstract ensureConnected()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation
.end method

.method public abstract ensureConnectedAsync()V
.end method

.method public abstract hasConnected()Z
.end method

.method public abstract heartbeat()V
.end method

.method public abstract onConnected(Lorg/zbus/net/Client$ConnectedHandler;)V
.end method

.method public abstract onDisconnected(Lorg/zbus/net/Client$DisconnectedHandler;)V
.end method

.method public abstract onError(Lorg/zbus/net/Client$ErrorHandler;)V
.end method

.method public abstract onMessage(Lorg/zbus/net/Client$MsgHandler;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zbus/net/Client$MsgHandler<",
            "TRES;>;)V"
        }
    .end annotation
.end method

.method public abstract sendMessage(Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TREQ;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation
.end method

.method public abstract startHeartbeat(I)V
.end method

.method public abstract stopHeartbeat()V
.end method
