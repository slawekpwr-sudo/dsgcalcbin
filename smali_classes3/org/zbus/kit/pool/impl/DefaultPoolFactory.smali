.class public Lorg/zbus/kit/pool/impl/DefaultPoolFactory;
.super Ljava/lang/Object;
.source "DefaultPoolFactory.java"

# interfaces
.implements Lorg/zbus/kit/pool/PoolFactory;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;
    }
.end annotation


# static fields
.field private static final log:Lorg/zbus/kit/log/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 38
    const-class v0, Lorg/zbus/kit/pool/Pool;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getPool(Lorg/zbus/kit/pool/ObjectFactory;Lorg/zbus/kit/pool/PoolConfig;)Lorg/zbus/kit/pool/Pool;
    .locals 2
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

    .line 41
    sget-object v0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory;->log:Lorg/zbus/kit/log/Logger;

    const-string v1, "Using Zbus DefaultPool"

    invoke-virtual {v0, v1}, Lorg/zbus/kit/log/Logger;->debug(Ljava/lang/String;)V

    .line 42
    new-instance v0, Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;

    invoke-direct {v0, p1, p2}, Lorg/zbus/kit/pool/impl/DefaultPoolFactory$DefaultPool;-><init>(Lorg/zbus/kit/pool/ObjectFactory;Lorg/zbus/kit/pool/PoolConfig;)V

    return-object v0
.end method
