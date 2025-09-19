.class public Lredis/clients/jedis/exceptions/JedisNoReachableClusterNodeException;
.super Lredis/clients/jedis/exceptions/JedisConnectionException;
.source "JedisNoReachableClusterNodeException.java"


# static fields
.field private static final serialVersionUID:J = 0x35d1dbeeb7be51c7L


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 7
    invoke-direct {p0, p1}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/Throwable;)V

    return-void
.end method
