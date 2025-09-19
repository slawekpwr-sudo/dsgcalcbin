.class public interface abstract Lorg/zbus/net/Server;
.super Ljava/lang/Object;
.source "Server.java"

# interfaces
.implements Ljava/io/Closeable;


# virtual methods
.method public abstract codec(Lorg/zbus/net/CodecInitializer;)V
.end method

.method public abstract getIoDriver()Lorg/zbus/net/IoDriver;
.end method

.method public abstract join()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation
.end method

.method public abstract start(ILorg/zbus/net/IoAdaptor;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public abstract start(Ljava/lang/String;ILorg/zbus/net/IoAdaptor;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method
