.class public interface abstract Lnet/Client;
.super Ljava/lang/Object;
.source "Client.java"

# interfaces
.implements Lnet/Invoker;
.implements Lnet/IoAdaptor;
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/Client$ConnectedHandler;,
        Lnet/Client$DisconnectedHandler;,
        Lnet/Client$ErrorHandler;,
        Lnet/Client$MsgHandler;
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
        "Lnet/Invoker<",
        "TREQ;TRES;>;",
        "Lnet/IoAdaptor;",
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

.method public abstract codec(Lnet/CodecInitializer;)V
.end method

.method public abstract connectAsync()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract connectSync(J)Z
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

.method public abstract onError(Lnet/Client$ErrorHandler;)V
.end method

.method public abstract onMessage(Lnet/Client$MsgHandler;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lnet/Client$MsgHandler<",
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
