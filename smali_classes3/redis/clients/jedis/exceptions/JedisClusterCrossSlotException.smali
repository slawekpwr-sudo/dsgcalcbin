.class public Lredis/clients/jedis/exceptions/JedisClusterCrossSlotException;
.super Lredis/clients/jedis/exceptions/JedisClusterException;
.source "JedisClusterCrossSlotException.java"


# static fields
.field private static final serialVersionUID:J = -0x583356da565d1d83L


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;)V
    .locals 0

    .line 7
    invoke-direct {p0, p1}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/Throwable;)V

    return-void
.end method
