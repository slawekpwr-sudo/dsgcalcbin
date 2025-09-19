.class public interface abstract Lorg/zbus/net/Session;
.super Ljava/lang/Object;
.source "Session.java"

# interfaces
.implements Ljava/io/Closeable;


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

.method public abstract flush()V
.end method

.method public abstract getLocalAddress()Ljava/lang/String;
.end method

.method public abstract getRemoteAddress()Ljava/lang/String;
.end method

.method public abstract id()Ljava/lang/String;
.end method

.method public abstract isActive()Z
.end method

.method public abstract write(Ljava/lang/Object;)V
.end method

.method public abstract writeAndFlush(Ljava/lang/Object;)V
.end method
