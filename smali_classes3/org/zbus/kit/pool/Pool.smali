.class public abstract Lorg/zbus/kit/pool/Pool;
.super Ljava/lang/Object;
.source "Pool.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/io/Closeable;"
    }
.end annotation


# static fields
.field private static factory:Lorg/zbus/kit/pool/PoolFactory;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 44
    invoke-static {}, Lorg/zbus/kit/pool/Pool;->initDefaultFactory()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getPool(Lorg/zbus/kit/pool/ObjectFactory;Lorg/zbus/kit/pool/PoolConfig;)Lorg/zbus/kit/pool/Pool;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/zbus/kit/pool/ObjectFactory<",
            "TT;>;",
            "Lorg/zbus/kit/pool/PoolConfig;",
            ")",
            "Lorg/zbus/kit/pool/Pool<",
            "TT;>;"
        }
    .end annotation

    .line 37
    sget-object v0, Lorg/zbus/kit/pool/Pool;->factory:Lorg/zbus/kit/pool/PoolFactory;

    invoke-interface {v0, p0, p1}, Lorg/zbus/kit/pool/PoolFactory;->getPool(Lorg/zbus/kit/pool/ObjectFactory;Lorg/zbus/kit/pool/PoolConfig;)Lorg/zbus/kit/pool/Pool;

    move-result-object p0

    return-object p0
.end method

.method public static initDefaultFactory()V
    .locals 3

    .line 54
    sget-object v0, Lorg/zbus/kit/pool/Pool;->factory:Lorg/zbus/kit/pool/PoolFactory;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 57
    const-class v2, Lorg/zbus/kit/pool/Pool;

    invoke-virtual {v2}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Package;->getName()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "%s.impl.CommonsPool2Factory"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :try_start_0
    const-string v1, "org.apache.commons.pool2.BasePooledObjectFactory"

    .line 60
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 61
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 62
    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zbus/kit/pool/PoolFactory;

    sput-object v0, Lorg/zbus/kit/pool/Pool;->factory:Lorg/zbus/kit/pool/PoolFactory;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 64
    :catch_0
    new-instance v0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory;

    invoke-direct {v0}, Lorg/zbus/kit/pool/impl/DefaultPoolFactory;-><init>()V

    sput-object v0, Lorg/zbus/kit/pool/Pool;->factory:Lorg/zbus/kit/pool/PoolFactory;

    :goto_0
    return-void
.end method

.method public static setPoolFactory(Lorg/zbus/kit/pool/PoolFactory;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 49
    sput-object p0, Lorg/zbus/kit/pool/Pool;->factory:Lorg/zbus/kit/pool/PoolFactory;

    :cond_0
    return-void
.end method


# virtual methods
.method public abstract borrowObject()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public abstract returnObject(Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation
.end method
