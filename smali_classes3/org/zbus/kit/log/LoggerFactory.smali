.class public Lorg/zbus/kit/log/LoggerFactory;
.super Ljava/lang/Object;
.source "LoggerFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zbus/kit/log/LoggerFactory$InternalLoggerFactory;
    }
.end annotation


# static fields
.field private static factory:Lorg/zbus/kit/log/LoggerFactory$InternalLoggerFactory;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 35
    invoke-static {}, Lorg/zbus/kit/log/LoggerFactory;->initDefaultFactory()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)",
            "Lorg/zbus/kit/log/Logger;"
        }
    .end annotation

    .line 45
    sget-object v0, Lorg/zbus/kit/log/LoggerFactory;->factory:Lorg/zbus/kit/log/LoggerFactory$InternalLoggerFactory;

    invoke-interface {v0, p0}, Lorg/zbus/kit/log/LoggerFactory$InternalLoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object p0

    return-object p0
.end method

.method public static getLogger(Ljava/lang/String;)Lorg/zbus/kit/log/Logger;
    .locals 1

    .line 49
    sget-object v0, Lorg/zbus/kit/log/LoggerFactory;->factory:Lorg/zbus/kit/log/LoggerFactory$InternalLoggerFactory;

    invoke-interface {v0, p0}, Lorg/zbus/kit/log/LoggerFactory$InternalLoggerFactory;->getLogger(Ljava/lang/String;)Lorg/zbus/kit/log/Logger;

    move-result-object p0

    return-object p0
.end method

.method public static initDefaultFactory()V
    .locals 5

    .line 54
    sget-object v0, Lorg/zbus/kit/log/LoggerFactory;->factory:Lorg/zbus/kit/log/LoggerFactory$InternalLoggerFactory;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_0
    const-string v2, "org.apache.log4j.Logger"

    .line 60
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    const-string v2, "%s.impl.Log4jLoggerFactory"

    new-array v3, v1, [Ljava/lang/Object;

    .line 61
    const-class v4, Lorg/zbus/kit/log/Logger;

    invoke-virtual {v4}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Package;->getName()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v0

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 62
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    .line 63
    invoke-virtual {v2}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/zbus/kit/log/LoggerFactory$InternalLoggerFactory;

    sput-object v2, Lorg/zbus/kit/log/LoggerFactory;->factory:Lorg/zbus/kit/log/LoggerFactory$InternalLoggerFactory;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    :try_start_1
    const-string v2, "org.slf4j.Logger"

    .line 70
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    const-string v2, "%s.impl.Sl4jLoggerFactory"

    new-array v1, v1, [Ljava/lang/Object;

    .line 71
    const-class v3, Lorg/zbus/kit/log/Logger;

    invoke-virtual {v3}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Package;->getName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v0

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 72
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 73
    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zbus/kit/log/LoggerFactory$InternalLoggerFactory;

    sput-object v0, Lorg/zbus/kit/log/LoggerFactory;->factory:Lorg/zbus/kit/log/LoggerFactory$InternalLoggerFactory;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    :catch_1
    nop

    .line 78
    sget-object v0, Lorg/zbus/kit/log/LoggerFactory;->factory:Lorg/zbus/kit/log/LoggerFactory$InternalLoggerFactory;

    if-nez v0, :cond_1

    .line 79
    new-instance v0, Lorg/zbus/kit/log/impl/JdkLoggerFactory;

    invoke-direct {v0}, Lorg/zbus/kit/log/impl/JdkLoggerFactory;-><init>()V

    sput-object v0, Lorg/zbus/kit/log/LoggerFactory;->factory:Lorg/zbus/kit/log/LoggerFactory$InternalLoggerFactory;

    :cond_1
    return-void
.end method

.method public static setLoggerFactory(Lorg/zbus/kit/log/LoggerFactory$InternalLoggerFactory;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 40
    sput-object p0, Lorg/zbus/kit/log/LoggerFactory;->factory:Lorg/zbus/kit/log/LoggerFactory$InternalLoggerFactory;

    :cond_0
    return-void
.end method
