.class public interface abstract Lorg/zbus/broker/HaBroker$BrokerSelector;
.super Ljava/lang/Object;
.source "HaBroker.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/broker/HaBroker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "BrokerSelector"
.end annotation


# virtual methods
.method public abstract getEntry(Lorg/zbus/net/http/Message;)Ljava/lang/String;
.end method

.method public abstract selectByBrokerHint(Lorg/zbus/broker/Broker$BrokerHint;)Lorg/zbus/broker/Broker;
.end method

.method public abstract selectByClient(Lorg/zbus/net/http/MessageClient;)Lorg/zbus/broker/Broker;
.end method

.method public abstract selectByRequestMsg(Lorg/zbus/net/http/Message;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zbus/net/http/Message;",
            ")",
            "Ljava/util/List<",
            "Lorg/zbus/broker/Broker;",
            ">;"
        }
    .end annotation
.end method
