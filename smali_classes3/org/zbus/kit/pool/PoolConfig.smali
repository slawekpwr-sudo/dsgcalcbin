.class public Lorg/zbus/kit/pool/PoolConfig;
.super Ljava/lang/Object;
.source "PoolConfig.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field private maxIdle:I

.field private maxTotal:I

.field private minEvictableIdleTimeMillis:J

.field private minIdle:I

.field private support:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x40

    .line 26
    iput v0, p0, Lorg/zbus/kit/pool/PoolConfig;->maxTotal:I

    .line 27
    iput v0, p0, Lorg/zbus/kit/pool/PoolConfig;->maxIdle:I

    .line 28
    iput v0, p0, Lorg/zbus/kit/pool/PoolConfig;->minIdle:I

    const-wide/32 v0, 0x1b7740

    .line 29
    iput-wide v0, p0, Lorg/zbus/kit/pool/PoolConfig;->minEvictableIdleTimeMillis:J

    return-void
.end method


# virtual methods
.method public getMaxIdle()I
    .locals 1

    .line 39
    iget v0, p0, Lorg/zbus/kit/pool/PoolConfig;->maxIdle:I

    return v0
.end method

.method public getMaxTotal()I
    .locals 1

    .line 33
    iget v0, p0, Lorg/zbus/kit/pool/PoolConfig;->maxTotal:I

    return v0
.end method

.method public getMinEvictableIdleTimeMillis()J
    .locals 2

    .line 51
    iget-wide v0, p0, Lorg/zbus/kit/pool/PoolConfig;->minEvictableIdleTimeMillis:J

    return-wide v0
.end method

.method public getMinIdle()I
    .locals 1

    .line 45
    iget v0, p0, Lorg/zbus/kit/pool/PoolConfig;->minIdle:I

    return v0
.end method

.method public getSupport()Ljava/lang/Object;
    .locals 1

    .line 57
    iget-object v0, p0, Lorg/zbus/kit/pool/PoolConfig;->support:Ljava/lang/Object;

    return-object v0
.end method

.method public setMaxIdle(I)V
    .locals 0

    .line 42
    iput p1, p0, Lorg/zbus/kit/pool/PoolConfig;->maxIdle:I

    return-void
.end method

.method public setMaxTotal(I)V
    .locals 0

    .line 36
    iput p1, p0, Lorg/zbus/kit/pool/PoolConfig;->maxTotal:I

    return-void
.end method

.method public setMinEvictableIdleTimeMillis(J)V
    .locals 0

    .line 54
    iput-wide p1, p0, Lorg/zbus/kit/pool/PoolConfig;->minEvictableIdleTimeMillis:J

    return-void
.end method

.method public setMinIdle(I)V
    .locals 0

    .line 48
    iput p1, p0, Lorg/zbus/kit/pool/PoolConfig;->minIdle:I

    return-void
.end method

.method public setSupport(Ljava/lang/Object;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lorg/zbus/kit/pool/PoolConfig;->support:Ljava/lang/Object;

    return-void
.end method
