.class public interface abstract Lnet/IoAdaptor;
.super Ljava/lang/Object;
.source "IoAdaptor.java"


# virtual methods
.method public abstract onSessionCreated(Lnet/Session;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract onSessionError(Ljava/lang/Throwable;Lnet/Session;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public abstract onSessionIdle(Lnet/Session;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract onSessionMessage(Ljava/lang/Object;Lnet/Session;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract onSessionToDestroy(Lnet/Session;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
