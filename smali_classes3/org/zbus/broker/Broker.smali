.class public interface abstract Lorg/zbus/broker/Broker;
.super Ljava/lang/Object;
.source "Broker.java"

# interfaces
.implements Lorg/zbus/net/http/Message$MessageInvoker;
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zbus/broker/Broker$BrokerHint;
    }
.end annotation


# virtual methods
.method public abstract closeInvoker(Lorg/zbus/net/http/Message$MessageInvoker;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getInvoker(Lorg/zbus/broker/Broker$BrokerHint;)Lorg/zbus/net/http/Message$MessageInvoker;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
