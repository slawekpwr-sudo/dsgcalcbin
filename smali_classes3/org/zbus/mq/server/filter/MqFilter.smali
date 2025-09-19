.class public interface abstract Lorg/zbus/mq/server/filter/MqFilter;
.super Ljava/lang/Object;
.source "MqFilter.java"

# interfaces
.implements Ljava/io/Closeable;


# virtual methods
.method public abstract addKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
.end method

.method public abstract permit(Lorg/zbus/net/http/Message;)Z
.end method

.method public abstract removeKey(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
.end method
