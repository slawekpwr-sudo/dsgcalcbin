.class public Lredis/clients/jedis/exceptions/JedisClusterMaxRedirectionsException;
.super Lredis/clients/jedis/exceptions/JedisDataException;
.source "JedisClusterMaxRedirectionsException.java"


# static fields
.field private static final serialVersionUID:J = 0x35d1df920a5d634bL


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Lredis/clients/jedis/exceptions/JedisDataException;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/exceptions/JedisDataException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Throwable;)V
    .locals 0

    .line 7
    invoke-direct {p0, p1}, Lredis/clients/jedis/exceptions/JedisDataException;-><init>(Ljava/lang/Throwable;)V

    return-void
.end method
