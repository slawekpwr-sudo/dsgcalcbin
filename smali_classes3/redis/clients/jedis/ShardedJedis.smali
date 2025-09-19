.class public Lredis/clients/jedis/ShardedJedis;
.super Lredis/clients/jedis/BinaryShardedJedis;
.source "ShardedJedis.java"

# interfaces
.implements Lredis/clients/jedis/JedisCommands;
.implements Ljava/io/Closeable;


# instance fields
.field protected dataSource:Lredis/clients/util/Pool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/util/Pool<",
            "Lredis/clients/jedis/ShardedJedis;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lredis/clients/jedis/JedisShardInfo;",
            ">;)V"
        }
    .end annotation

    .line 26
    invoke-direct {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;-><init>(Ljava/util/List;)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lredis/clients/jedis/ShardedJedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Ljava/util/regex/Pattern;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lredis/clients/jedis/JedisShardInfo;",
            ">;",
            "Ljava/util/regex/Pattern;",
            ")V"
        }
    .end annotation

    .line 34
    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/BinaryShardedJedis;-><init>(Ljava/util/List;Ljava/util/regex/Pattern;)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lredis/clients/jedis/ShardedJedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Lredis/clients/util/Hashing;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lredis/clients/jedis/JedisShardInfo;",
            ">;",
            "Lredis/clients/util/Hashing;",
            ")V"
        }
    .end annotation

    .line 30
    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/BinaryShardedJedis;-><init>(Ljava/util/List;Lredis/clients/util/Hashing;)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lredis/clients/jedis/ShardedJedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Lredis/clients/util/Hashing;Ljava/util/regex/Pattern;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lredis/clients/jedis/JedisShardInfo;",
            ">;",
            "Lredis/clients/util/Hashing;",
            "Ljava/util/regex/Pattern;",
            ")V"
        }
    .end annotation

    .line 38
    invoke-direct {p0, p1, p2, p3}, Lredis/clients/jedis/BinaryShardedJedis;-><init>(Ljava/util/List;Lredis/clients/util/Hashing;Ljava/util/regex/Pattern;)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lredis/clients/jedis/ShardedJedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method


# virtual methods
.method public append(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 201
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 202
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->append(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bitcount(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 638
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 639
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->bitcount(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bitcount(Ljava/lang/String;JJ)Ljava/lang/Long;
    .locals 7

    .line 643
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 644
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->bitcount(Ljava/lang/String;JJ)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs bitfield(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 835
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 836
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->bitfield(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public bitpos(Ljava/lang/String;Z)Ljava/lang/Long;
    .locals 1

    .line 649
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 650
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->bitpos(Ljava/lang/String;Z)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bitpos(Ljava/lang/String;ZLredis/clients/jedis/BitPosParams;)Ljava/lang/Long;
    .locals 1

    .line 655
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 656
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->bitpos(Ljava/lang/String;ZLredis/clients/jedis/BitPosParams;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public blpop(ILjava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 161
    invoke-virtual {p0, p2}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 162
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->blpop(ILjava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public blpop(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 156
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 157
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->blpop(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public brpop(ILjava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 171
    invoke-virtual {p0, p2}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 172
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->brpop(ILjava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public brpop(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 166
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 167
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->brpop(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public close()V
    .locals 3

    .line 727
    iget-object v0, p0, Lredis/clients/jedis/ShardedJedis;->dataSource:Lredis/clients/util/Pool;

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    .line 730
    invoke-virtual {p0}, Lredis/clients/jedis/ShardedJedis;->getAllShards()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lredis/clients/jedis/Jedis;

    .line 731
    invoke-virtual {v2}, Lredis/clients/jedis/Jedis;->getClient()Lredis/clients/jedis/Client;

    move-result-object v2

    invoke-virtual {v2}, Lredis/clients/jedis/Client;->isBroken()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v0, 0x1

    :cond_1
    if-eqz v0, :cond_2

    .line 738
    iget-object v0, p0, Lredis/clients/jedis/ShardedJedis;->dataSource:Lredis/clients/util/Pool;

    invoke-virtual {v0, p0}, Lredis/clients/util/Pool;->returnBrokenResource(Ljava/lang/Object;)V

    goto :goto_0

    .line 740
    :cond_2
    iget-object v0, p0, Lredis/clients/jedis/ShardedJedis;->dataSource:Lredis/clients/util/Pool;

    invoke-virtual {v0, p0}, Lredis/clients/util/Pool;->returnResource(Ljava/lang/Object;)V

    goto :goto_0

    .line 744
    :cond_3
    invoke-virtual {p0}, Lredis/clients/jedis/ShardedJedis;->disconnect()V

    :goto_0
    return-void
.end method

.method public decr(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 181
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 182
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->decr(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public decrBy(Ljava/lang/String;J)Ljava/lang/Long;
    .locals 1

    .line 176
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 177
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->decrBy(Ljava/lang/String;J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public del(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 251
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 252
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->del(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public echo(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 64
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 65
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->echo(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public exists(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1

    .line 69
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 70
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->exists(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public expire(Ljava/lang/String;I)Ljava/lang/Long;
    .locals 1

    .line 79
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 80
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->expire(Ljava/lang/String;I)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public expireAt(Ljava/lang/String;J)Ljava/lang/Long;
    .locals 1

    .line 89
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 90
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->expireAt(Ljava/lang/String;J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public geoadd(Ljava/lang/String;DDLjava/lang/String;)Ljava/lang/Long;
    .locals 8

    .line 771
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move-object v7, p6

    .line 772
    invoke-virtual/range {v1 .. v7}, Lredis/clients/jedis/Jedis;->geoadd(Ljava/lang/String;DDLjava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public geoadd(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Long;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/GeoCoordinate;",
            ">;)",
            "Ljava/lang/Long;"
        }
    .end annotation

    .line 777
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 778
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->geoadd(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public geodist(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Double;
    .locals 1

    .line 783
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 784
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->geodist(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public geodist(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/GeoUnit;)Ljava/lang/Double;
    .locals 1

    .line 789
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 790
    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Jedis;->geodist(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/GeoUnit;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public varargs geohash(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 795
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 796
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->geohash(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public varargs geopos(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoCoordinate;",
            ">;"
        }
    .end annotation

    .line 801
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 802
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->geopos(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public georadius(Ljava/lang/String;DDDLredis/clients/jedis/GeoUnit;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DDD",
            "Lredis/clients/jedis/GeoUnit;",
            ")",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;"
        }
    .end annotation

    .line 808
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move-wide/from16 v7, p6

    move-object/from16 v9, p8

    .line 809
    invoke-virtual/range {v1 .. v9}, Lredis/clients/jedis/Jedis;->georadius(Ljava/lang/String;DDDLredis/clients/jedis/GeoUnit;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public georadius(Ljava/lang/String;DDDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DDD",
            "Lredis/clients/jedis/GeoUnit;",
            "Lredis/clients/jedis/params/geo/GeoRadiusParam;",
            ")",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;"
        }
    .end annotation

    .line 815
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move-wide/from16 v7, p6

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    .line 816
    invoke-virtual/range {v1 .. v10}, Lredis/clients/jedis/Jedis;->georadius(Ljava/lang/String;DDDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public georadiusByMember(Ljava/lang/String;Ljava/lang/String;DLredis/clients/jedis/GeoUnit;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "D",
            "Lredis/clients/jedis/GeoUnit;",
            ")",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;"
        }
    .end annotation

    .line 822
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    move-object v6, p5

    .line 823
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->georadiusByMember(Ljava/lang/String;Ljava/lang/String;DLredis/clients/jedis/GeoUnit;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public georadiusByMember(Ljava/lang/String;Ljava/lang/String;DLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "D",
            "Lredis/clients/jedis/GeoUnit;",
            "Lredis/clients/jedis/params/geo/GeoRadiusParam;",
            ")",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;"
        }
    .end annotation

    .line 829
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    move-object v6, p5

    move-object v7, p6

    .line 830
    invoke-virtual/range {v1 .. v7}, Lredis/clients/jedis/Jedis;->georadiusByMember(Ljava/lang/String;Ljava/lang/String;DLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public get(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 59
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 60
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getSet(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 135
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 136
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->getSet(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getbit(Ljava/lang/String;J)Ljava/lang/Boolean;
    .locals 1

    .line 120
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 121
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->getbit(Ljava/lang/String;J)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public getrange(Ljava/lang/String;JJ)Ljava/lang/String;
    .locals 7

    .line 130
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 131
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->getrange(Ljava/lang/String;JJ)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public varargs hdel(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 256
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 257
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->hdel(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public hexists(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1

    .line 246
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 247
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->hexists(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public hget(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 216
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 217
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->hget(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public hgetAll(Ljava/lang/String;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 276
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 277
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->hgetAll(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method public hincrBy(Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/Long;
    .locals 1

    .line 236
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 237
    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Jedis;->hincrBy(Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public hincrByFloat(Ljava/lang/String;Ljava/lang/String;D)Ljava/lang/Double;
    .locals 1

    .line 241
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 242
    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Jedis;->hincrByFloat(Ljava/lang/String;Ljava/lang/String;D)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public hkeys(Ljava/lang/String;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 266
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 267
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->hkeys(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public hlen(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 261
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 262
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->hlen(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs hmget(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 231
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 232
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->hmget(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public hmset(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 226
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 227
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->hmset(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public hscan(Ljava/lang/String;I)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 666
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 667
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->hscan(Ljava/lang/String;I)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public hscan(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 693
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 694
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->hscan(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public hscan(Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/ScanParams;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 699
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 700
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->hscan(Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public hset(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 211
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 212
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->hset(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public hsetnx(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 221
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 222
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->hsetnx(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public hvals(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 271
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 272
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->hvals(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public incr(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 196
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 197
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->incr(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public incrBy(Ljava/lang/String;J)Ljava/lang/Long;
    .locals 1

    .line 186
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 187
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->incrBy(Ljava/lang/String;J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public incrByFloat(Ljava/lang/String;D)Ljava/lang/Double;
    .locals 1

    .line 191
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 192
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->incrByFloat(Ljava/lang/String;D)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public lindex(Ljava/lang/String;J)Ljava/lang/String;
    .locals 1

    .line 331
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 332
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->lindex(Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public linsert(Ljava/lang/String;Lredis/clients/jedis/BinaryClient$LIST_POSITION;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 633
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 634
    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Jedis;->linsert(Ljava/lang/String;Lredis/clients/jedis/BinaryClient$LIST_POSITION;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public llen(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 316
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 317
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->llen(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public lpop(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 346
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 347
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->lpop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public varargs lpush(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 286
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 287
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->lpush(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs lpushx(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 291
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 292
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->lpushx(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public lrange(Ljava/lang/String;JJ)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JJ)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 321
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 322
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->lrange(Ljava/lang/String;JJ)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public lrem(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 341
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 342
    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Jedis;->lrem(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public lset(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 336
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 337
    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Jedis;->lset(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public ltrim(Ljava/lang/String;JJ)Ljava/lang/String;
    .locals 7

    .line 326
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 327
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->ltrim(Ljava/lang/String;JJ)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public move(Ljava/lang/String;I)Ljava/lang/Long;
    .locals 1

    .line 301
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 302
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->move(Ljava/lang/String;I)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public persist(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 311
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 312
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->persist(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public pexpire(Ljava/lang/String;J)Ljava/lang/Long;
    .locals 1

    .line 84
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 85
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->pexpire(Ljava/lang/String;J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public pexpireAt(Ljava/lang/String;J)Ljava/lang/Long;
    .locals 1

    .line 94
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 95
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->pexpireAt(Ljava/lang/String;J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs pfadd(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 759
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 760
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->pfadd(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public pfcount(Ljava/lang/String;)J
    .locals 2

    .line 765
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 766
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->pfcount(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public psetex(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 151
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 152
    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Jedis;->psetex(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public pttl(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 105
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 106
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->pttl(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public resetState()V
    .locals 2

    .line 753
    invoke-virtual {p0}, Lredis/clients/jedis/ShardedJedis;->getAllShards()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lredis/clients/jedis/Jedis;

    .line 754
    invoke-virtual {v1}, Lredis/clients/jedis/Jedis;->resetState()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public rpop(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 351
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 352
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->rpop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public varargs rpush(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 281
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 282
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->rpush(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs rpushx(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 306
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 307
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->rpushx(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs sadd(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 356
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 357
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->sadd(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public scard(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 381
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 382
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->scard(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 42
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 43
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->set(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 54
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 55
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;
    .locals 8

    .line 48
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-wide v6, p5

    .line 49
    invoke-virtual/range {v1 .. v7}, Lredis/clients/jedis/Jedis;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setDataSource(Lredis/clients/util/Pool;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lredis/clients/util/Pool<",
            "Lredis/clients/jedis/ShardedJedis;",
            ">;)V"
        }
    .end annotation

    .line 749
    iput-object p1, p0, Lredis/clients/jedis/ShardedJedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method

.method public setbit(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/Boolean;
    .locals 1

    .line 115
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 116
    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Jedis;->setbit(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public setbit(Ljava/lang/String;JZ)Ljava/lang/Boolean;
    .locals 1

    .line 110
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 111
    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Jedis;->setbit(Ljava/lang/String;JZ)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public setex(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 145
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 146
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->setex(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setnx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 140
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 141
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->setnx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public setrange(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 125
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 126
    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Jedis;->setrange(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public sismember(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1

    .line 386
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 387
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->sismember(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public smembers(Ljava/lang/String;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 361
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 362
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->smembers(Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public sort(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 483
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 484
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->sort(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public sort(Ljava/lang/String;Lredis/clients/jedis/SortingParams;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/SortingParams;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 488
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 489
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->sort(Ljava/lang/String;Lredis/clients/jedis/SortingParams;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public spop(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 371
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 372
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->spop(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public spop(Ljava/lang/String;J)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 376
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 377
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->spop(Ljava/lang/String;J)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public srandmember(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 391
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 392
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->srandmember(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public srandmember(Ljava/lang/String;I)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 397
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 398
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->srandmember(Ljava/lang/String;I)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public varargs srem(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 366
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 367
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->srem(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public sscan(Ljava/lang/String;I)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 677
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 678
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->sscan(Ljava/lang/String;I)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public sscan(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 704
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 705
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->sscan(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public sscan(Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/ScanParams;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 710
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 711
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->sscan(Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public strlen(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 296
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 297
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->strlen(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public substr(Ljava/lang/String;II)Ljava/lang/String;
    .locals 1

    .line 206
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 207
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->substr(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public ttl(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 99
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 100
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->ttl(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public type(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 74
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 75
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->type(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public zadd(Ljava/lang/String;DLjava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 402
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 403
    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Jedis;->zadd(Ljava/lang/String;DLjava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zadd(Ljava/lang/String;DLjava/lang/String;Lredis/clients/jedis/params/sortedset/ZAddParams;)Ljava/lang/Long;
    .locals 7

    .line 408
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-object v5, p4

    move-object v6, p5

    .line 409
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zadd(Ljava/lang/String;DLjava/lang/String;Lredis/clients/jedis/params/sortedset/ZAddParams;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zadd(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Long;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)",
            "Ljava/lang/Long;"
        }
    .end annotation

    .line 414
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 415
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->zadd(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zadd(Ljava/lang/String;Ljava/util/Map;Lredis/clients/jedis/params/sortedset/ZAddParams;)Ljava/lang/Long;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;",
            "Lredis/clients/jedis/params/sortedset/ZAddParams;",
            ")",
            "Ljava/lang/Long;"
        }
    .end annotation

    .line 420
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 421
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zadd(Ljava/lang/String;Ljava/util/Map;Lredis/clients/jedis/params/sortedset/ZAddParams;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zcard(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 473
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 474
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->zcard(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zcount(Ljava/lang/String;DD)Ljava/lang/Long;
    .locals 7

    .line 493
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 494
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zcount(Ljava/lang/String;DD)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zcount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 498
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 499
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zcount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zincrby(Ljava/lang/String;DLjava/lang/String;)Ljava/lang/Double;
    .locals 1

    .line 436
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 437
    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Jedis;->zincrby(Ljava/lang/String;DLjava/lang/String;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public zincrby(Ljava/lang/String;DLjava/lang/String;Lredis/clients/jedis/params/sortedset/ZIncrByParams;)Ljava/lang/Double;
    .locals 7

    .line 442
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-object v5, p4

    move-object v6, p5

    .line 443
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zincrby(Ljava/lang/String;DLjava/lang/String;Lredis/clients/jedis/params/sortedset/ZIncrByParams;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public zlexcount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 603
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zlexcount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zrange(Ljava/lang/String;JJ)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JJ)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 426
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 427
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrange(Ljava/lang/String;JJ)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 608
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 614
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScore(Ljava/lang/String;DD)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DD)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 503
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 504
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrangeByScore(Ljava/lang/String;DD)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScore(Ljava/lang/String;DDII)Ljava/util/Set;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DDII)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 513
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move v7, p6

    move/from16 v8, p7

    .line 514
    invoke-virtual/range {v1 .. v8}, Lredis/clients/jedis/Jedis;->zrangeByScore(Ljava/lang/String;DDII)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public zrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 545
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 546
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 555
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    .line 556
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScoreWithScores(Ljava/lang/String;DD)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DD)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 523
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 524
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrangeByScoreWithScores(Ljava/lang/String;DD)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScoreWithScores(Ljava/lang/String;DDII)Ljava/util/Set;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DDII)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 534
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move v7, p6

    move/from16 v8, p7

    .line 535
    invoke-virtual/range {v1 .. v8}, Lredis/clients/jedis/Jedis;->zrangeByScoreWithScores(Ljava/lang/String;DDII)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public zrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 565
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 566
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 576
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    .line 577
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeWithScores(Ljava/lang/String;JJ)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JJ)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 463
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 464
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrangeWithScores(Ljava/lang/String;JJ)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrank(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 448
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 449
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->zrank(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs zrem(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 431
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 432
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->zrem(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 629
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zremrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByRank(Ljava/lang/String;JJ)Ljava/lang/Long;
    .locals 7

    .line 587
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 588
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zremrangeByRank(Ljava/lang/String;JJ)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByScore(Ljava/lang/String;DD)Ljava/lang/Long;
    .locals 7

    .line 592
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 593
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zremrangeByScore(Ljava/lang/String;DD)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 597
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 598
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zremrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zrevrange(Ljava/lang/String;JJ)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JJ)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 458
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 459
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrevrange(Ljava/lang/String;JJ)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 619
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zrevrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 624
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrevrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScore(Ljava/lang/String;DD)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DD)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 508
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 509
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrevrangeByScore(Ljava/lang/String;DD)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScore(Ljava/lang/String;DDII)Ljava/util/Set;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DDII)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 518
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move v7, p6

    move/from16 v8, p7

    .line 519
    invoke-virtual/range {v1 .. v8}, Lredis/clients/jedis/Jedis;->zrevrangeByScore(Ljava/lang/String;DDII)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public zrevrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 550
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 551
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zrevrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 560
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    .line 561
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrevrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScoreWithScores(Ljava/lang/String;DD)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DD)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 528
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 529
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrevrangeByScoreWithScores(Ljava/lang/String;DD)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScoreWithScores(Ljava/lang/String;DDII)Ljava/util/Set;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DDII)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 540
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move v7, p6

    move/from16 v8, p7

    .line 541
    invoke-virtual/range {v1 .. v8}, Lredis/clients/jedis/Jedis;->zrevrangeByScoreWithScores(Ljava/lang/String;DDII)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public zrevrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 570
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 571
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zrevrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 582
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    .line 583
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrevrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeWithScores(Ljava/lang/String;JJ)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JJ)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 468
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 469
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrevrangeWithScores(Ljava/lang/String;JJ)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrank(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 453
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 454
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->zrevrank(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zscan(Ljava/lang/String;I)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Lredis/clients/jedis/ScanResult<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 688
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 689
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->zscan(Ljava/lang/String;I)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public zscan(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 715
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 716
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->zscan(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public zscan(Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/ScanParams;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 721
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 722
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zscan(Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public zscore(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Double;
    .locals 1

    .line 478
    invoke-virtual {p0, p1}, Lredis/clients/jedis/ShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 479
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->zscore(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method
