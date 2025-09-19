.class public interface abstract Lorg/zbus/kit/log/LoggerFactory$InternalLoggerFactory;
.super Ljava/lang/Object;
.source "LoggerFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/kit/log/LoggerFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "InternalLoggerFactory"
.end annotation


# virtual methods
.method public abstract getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lorg/zbus/kit/log/Logger;"
        }
    .end annotation
.end method

.method public abstract getLogger(Ljava/lang/String;)Lorg/zbus/kit/log/Logger;
.end method
