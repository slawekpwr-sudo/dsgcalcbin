.class public Lorg/zbus/kit/log/impl/JdkLoggerFactory;
.super Ljava/lang/Object;
.source "JdkLoggerFactory.java"

# interfaces
.implements Lorg/zbus/kit/log/LoggerFactory$InternalLoggerFactory;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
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

    .line 33
    new-instance v0, Lorg/zbus/kit/log/impl/JdkLogger;

    invoke-direct {v0, p1}, Lorg/zbus/kit/log/impl/JdkLogger;-><init>(Ljava/lang/Class;)V

    return-object v0
.end method

.method public getLogger(Ljava/lang/String;)Lorg/zbus/kit/log/Logger;
    .locals 1

    .line 37
    new-instance v0, Lorg/zbus/kit/log/impl/JdkLogger;

    invoke-direct {v0, p1}, Lorg/zbus/kit/log/impl/JdkLogger;-><init>(Ljava/lang/String;)V

    return-object v0
.end method
