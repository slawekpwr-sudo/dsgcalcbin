.class public interface abstract Lorg/zbus/mq/Consumer$ConsumerHandler;
.super Ljava/lang/Object;
.source "Consumer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/mq/Consumer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ConsumerHandler"
.end annotation


# virtual methods
.method public abstract handle(Lorg/zbus/net/http/Message;Lorg/zbus/mq/Consumer;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
