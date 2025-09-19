.class public Lorg/zbus/kit/log/impl/Log4jLoggerFactory;
.super Ljava/lang/Object;
.source "Log4jLoggerFactory.java"

# interfaces
.implements Lorg/zbus/kit/log/LoggerFactory$InternalLoggerFactory;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lorg/zbus/kit/log/Logger;"
        }
    .end annotation

    .line 32
    new-instance v0, Lorg/zbus/kit/log/impl/Log4jLogger;

    invoke-direct {v0, p1}, Lorg/zbus/kit/log/impl/Log4jLogger;-><init>(Ljava/lang/Class;)V

    return-object v0
.end method

.method public getLogger(Ljava/lang/String;)Lorg/zbus/kit/log/Logger;
    .locals 1

    .line 36
    new-instance v0, Lorg/zbus/kit/log/impl/Log4jLogger;

    invoke-direct {v0, p1}, Lorg/zbus/kit/log/impl/Log4jLogger;-><init>(Ljava/lang/String;)V

    return-object v0
.end method
