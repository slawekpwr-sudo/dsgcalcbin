.class public Lredis/clients/jedis/JedisPoolConfig;
.super Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;
.source "JedisPoolConfig.java"


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 6
    invoke-direct {p0}, Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;-><init>()V

    const/4 v0, 0x1

    .line 8
    invoke-virtual {p0, v0}, Lredis/clients/jedis/JedisPoolConfig;->setTestWhileIdle(Z)V

    const-wide/32 v0, 0xea60

    .line 9
    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/JedisPoolConfig;->setMinEvictableIdleTimeMillis(J)V

    const-wide/16 v0, 0x7530

    .line 10
    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/JedisPoolConfig;->setTimeBetweenEvictionRunsMillis(J)V

    const/4 v0, -0x1

    .line 11
    invoke-virtual {p0, v0}, Lredis/clients/jedis/JedisPoolConfig;->setNumTestsPerEvictionRun(I)V

    return-void
.end method
