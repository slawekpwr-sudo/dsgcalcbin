.class public interface abstract Lorg/zbus/net/IoAdaptor;
.super Ljava/lang/Object;
.source "IoAdaptor.java"


# virtual methods
.method public abstract onSessionCreated(Lorg/zbus/net/Session;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract onSessionError(Ljava/lang/Throwable;Lorg/zbus/net/Session;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public abstract onSessionIdle(Lorg/zbus/net/Session;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract onSessionMessage(Ljava/lang/Object;Lorg/zbus/net/Session;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract onSessionToDestroy(Lorg/zbus/net/Session;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
