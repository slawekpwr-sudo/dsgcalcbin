.class public Lredis/clients/jedis/BinaryShardedJedis;
.super Lredis/clients/util/Sharded;
.source "BinaryShardedJedis.java"

# interfaces
.implements Lredis/clients/jedis/BinaryJedisCommands;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/util/Sharded<",
        "Lredis/clients/jedis/Jedis;",
        "Lredis/clients/jedis/JedisShardInfo;",
        ">;",
        "Lredis/clients/jedis/BinaryJedisCommands;"
    }
.end annotation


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

    .line 20
    invoke-direct {p0, p1}, Lredis/clients/util/Sharded;-><init>(Ljava/util/List;)V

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

    .line 28
    invoke-direct {p0, p1, p2}, Lredis/clients/util/Sharded;-><init>(Ljava/util/List;Ljava/util/regex/Pattern;)V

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

    .line 24
    invoke-direct {p0, p1, p2}, Lredis/clients/util/Sharded;-><init>(Ljava/util/List;Lredis/clients/util/Hashing;)V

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

    .line 32
    invoke-direct {p0, p1, p2, p3}, Lredis/clients/util/Sharded;-><init>(Ljava/util/List;Lredis/clients/util/Hashing;Ljava/util/regex/Pattern;)V

    return-void
.end method


# virtual methods
.method public append([B[B)Ljava/lang/Long;
    .locals 1

    .line 162
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 163
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->append([B[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bitcount([B)Ljava/lang/Long;
    .locals 1

    .line 674
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 675
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->bitcount([B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bitcount([BJJ)Ljava/lang/Long;
    .locals 7

    .line 679
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 680
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->bitcount([BJJ)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs bitfield([B[[B)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 797
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 798
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->bitfield([B[[B)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public blpop([B)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 669
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 670
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->blpop([B)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public brpop([B)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 664
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 665
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->brpop([B)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method protected create(Lredis/clients/jedis/JedisShardInfo;)Lredis/clients/jedis/Jedis;
    .locals 1

    .line 51
    new-instance v0, Lredis/clients/jedis/Jedis;

    invoke-direct {v0, p1}, Lredis/clients/jedis/Jedis;-><init>(Lredis/clients/jedis/JedisShardInfo;)V

    return-object v0
.end method

.method public decr([B)Ljava/lang/Long;
    .locals 1

    .line 137
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 138
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->decr([B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public decrBy([BJ)Ljava/lang/Long;
    .locals 1

    .line 132
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 133
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->decrBy([BJ)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public del([B)Ljava/lang/Long;
    .locals 1

    .line 142
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 143
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->del([B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public disconnect()V
    .locals 2

    .line 36
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryShardedJedis;->getAllShards()Ljava/util/Collection;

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

    .line 38
    :try_start_0
    invoke-virtual {v1}, Lredis/clients/jedis/Jedis;->quit()Ljava/lang/String;
    :try_end_0
    .catch Lredis/clients/jedis/exceptions/JedisConnectionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    :catch_0
    :try_start_1
    invoke-virtual {v1}, Lredis/clients/jedis/Jedis;->disconnect()V
    :try_end_1
    .catch Lredis/clients/jedis/exceptions/JedisConnectionException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    nop

    goto :goto_0

    :cond_0
    return-void
.end method

.method public echo([B)[B
    .locals 1

    .line 659
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 660
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->echo([B)[B

    move-result-object p1

    return-object p1
.end method

.method public exists([B)Ljava/lang/Boolean;
    .locals 1

    .line 76
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 77
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->exists([B)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public expire([BI)Ljava/lang/Long;
    .locals 1

    .line 86
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 87
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->expire([BI)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public expireAt([BJ)Ljava/lang/Long;
    .locals 1

    .line 102
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 103
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->expireAt([BJ)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public geoadd([BDD[B)Ljava/lang/Long;
    .locals 8

    .line 697
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move-object v7, p6

    .line 698
    invoke-virtual/range {v1 .. v7}, Lredis/clients/jedis/Jedis;->geoadd([BDD[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public geoadd([BLjava/util/Map;)Ljava/lang/Long;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "[B",
            "Lredis/clients/jedis/GeoCoordinate;",
            ">;)",
            "Ljava/lang/Long;"
        }
    .end annotation

    .line 703
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 704
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->geoadd([BLjava/util/Map;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public geodist([B[B[B)Ljava/lang/Double;
    .locals 1

    .line 709
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 710
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->geodist([B[B[B)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public geodist([B[B[BLredis/clients/jedis/GeoUnit;)Ljava/lang/Double;
    .locals 1

    .line 715
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 716
    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Jedis;->geodist([B[B[BLredis/clients/jedis/GeoUnit;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public varargs geohash([B[[B)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 721
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 722
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->geohash([B[[B)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public varargs geopos([B[[B)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoCoordinate;",
            ">;"
        }
    .end annotation

    .line 727
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 728
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->geopos([B[[B)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public georadius([BDDDLredis/clients/jedis/GeoUnit;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDD",
            "Lredis/clients/jedis/GeoUnit;",
            ")",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;"
        }
    .end annotation

    .line 734
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move-wide/from16 v7, p6

    move-object/from16 v9, p8

    .line 735
    invoke-virtual/range {v1 .. v9}, Lredis/clients/jedis/Jedis;->georadius([BDDDLredis/clients/jedis/GeoUnit;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public georadius([BDDDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDD",
            "Lredis/clients/jedis/GeoUnit;",
            "Lredis/clients/jedis/params/geo/GeoRadiusParam;",
            ")",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;"
        }
    .end annotation

    .line 741
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move-wide/from16 v7, p6

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    .line 742
    invoke-virtual/range {v1 .. v10}, Lredis/clients/jedis/Jedis;->georadius([BDDDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public georadiusByMember([B[BDLredis/clients/jedis/GeoUnit;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[BD",
            "Lredis/clients/jedis/GeoUnit;",
            ")",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;"
        }
    .end annotation

    .line 748
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    move-object v6, p5

    .line 749
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->georadiusByMember([B[BDLredis/clients/jedis/GeoUnit;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public georadiusByMember([B[BDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[BD",
            "Lredis/clients/jedis/GeoUnit;",
            "Lredis/clients/jedis/params/geo/GeoRadiusParam;",
            ")",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;"
        }
    .end annotation

    .line 755
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    move-object v6, p5

    move-object v7, p6

    .line 756
    invoke-virtual/range {v1 .. v7}, Lredis/clients/jedis/Jedis;->georadiusByMember([B[BDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public get([B)[B
    .locals 1

    .line 71
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 72
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->get([B)[B

    move-result-object p1

    return-object p1
.end method

.method public getSet([B[B)[B
    .locals 1

    .line 117
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 118
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->getSet([B[B)[B

    move-result-object p1

    return-object p1
.end method

.method public getbit([BJ)Ljava/lang/Boolean;
    .locals 1

    .line 639
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 640
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->getbit([BJ)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public getrange([BJJ)[B
    .locals 7

    .line 649
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 650
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->getrange([BJJ)[B

    move-result-object p1

    return-object p1
.end method

.method public varargs hdel([B[[B)Ljava/lang/Long;
    .locals 1

    .line 212
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 213
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->hdel([B[[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public hexists([B[B)Ljava/lang/Boolean;
    .locals 1

    .line 207
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 208
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->hexists([B[B)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public hget([B[B)[B
    .locals 1

    .line 177
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 178
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->hget([B[B)[B

    move-result-object p1

    return-object p1
.end method

.method public hgetAll([B)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/Map<",
            "[B[B>;"
        }
    .end annotation

    .line 232
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 233
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->hgetAll([B)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method public hincrBy([B[BJ)Ljava/lang/Long;
    .locals 1

    .line 197
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 198
    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Jedis;->hincrBy([B[BJ)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public hincrByFloat([B[BD)Ljava/lang/Double;
    .locals 1

    .line 202
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 203
    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Jedis;->hincrByFloat([B[BD)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public hkeys([B)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 222
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 223
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->hkeys([B)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public hlen([B)Ljava/lang/Long;
    .locals 1

    .line 217
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 218
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->hlen([B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs hmget([B[[B)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 192
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 193
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->hmget([B[[B)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public hmset([BLjava/util/Map;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "[B[B>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 187
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 188
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->hmset([BLjava/util/Map;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public hscan([B[B)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/util/Map$Entry<",
            "[B[B>;>;"
        }
    .end annotation

    .line 761
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 762
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->hscan([B[B)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public hscan([B[BLredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B",
            "Lredis/clients/jedis/ScanParams;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/util/Map$Entry<",
            "[B[B>;>;"
        }
    .end annotation

    .line 767
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 768
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->hscan([B[BLredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public hset([B[B[B)Ljava/lang/Long;
    .locals 1

    .line 172
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 173
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->hset([B[B[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public hsetnx([B[B[B)Ljava/lang/Long;
    .locals 1

    .line 182
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 183
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->hsetnx([B[B[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public hvals([B)Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/Collection<",
            "[B>;"
        }
    .end annotation

    .line 227
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 228
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->hvals([B)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public incr([B)Ljava/lang/Long;
    .locals 1

    .line 157
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 158
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->incr([B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public incrBy([BJ)Ljava/lang/Long;
    .locals 1

    .line 147
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 148
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->incrBy([BJ)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public incrByFloat([BD)Ljava/lang/Double;
    .locals 1

    .line 152
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 153
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->incrByFloat([BD)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public lindex([BJ)[B
    .locals 1

    .line 282
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 283
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->lindex([BJ)[B

    move-result-object p1

    return-object p1
.end method

.method public linsert([BLredis/clients/jedis/BinaryClient$LIST_POSITION;[B[B)Ljava/lang/Long;
    .locals 1

    .line 590
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 591
    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Jedis;->linsert([BLredis/clients/jedis/BinaryClient$LIST_POSITION;[B[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public llen([B)Ljava/lang/Long;
    .locals 1

    .line 267
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 268
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->llen([B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public lpop([B)[B
    .locals 1

    .line 297
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 298
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->lpop([B)[B

    move-result-object p1

    return-object p1
.end method

.method public varargs lpush([B[[B)Ljava/lang/Long;
    .locals 1

    .line 242
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 243
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->lpush([B[[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs lpushx([B[[B)Ljava/lang/Long;
    .locals 1

    .line 252
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 253
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->lpushx([B[[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public lrange([BJJ)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 272
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 273
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->lrange([BJJ)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public lrem([BJ[B)Ljava/lang/Long;
    .locals 1

    .line 292
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 293
    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Jedis;->lrem([BJ[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public lset([BJ[B)Ljava/lang/String;
    .locals 1

    .line 287
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 288
    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Jedis;->lset([BJ[B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public ltrim([BJJ)Ljava/lang/String;
    .locals 7

    .line 277
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 278
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->ltrim([BJJ)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public move([BI)Ljava/lang/Long;
    .locals 1

    .line 654
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 655
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->move([BI)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public objectEncoding([B)[B
    .locals 1

    .line 619
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 620
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->objectEncoding([B)[B

    move-result-object p1

    return-object p1
.end method

.method public objectIdletime([B)Ljava/lang/Long;
    .locals 1

    .line 624
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 625
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->objectIdletime([B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public objectRefcount([B)Ljava/lang/Long;
    .locals 1

    .line 614
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 615
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->objectRefcount([B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public persist([B)Ljava/lang/Long;
    .locals 1

    .line 257
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 258
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->persist([B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public pexpire(Ljava/lang/String;J)Ljava/lang/Long;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 97
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 98
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->pexpire(Ljava/lang/String;J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public pexpire([BJ)Ljava/lang/Long;
    .locals 1

    .line 91
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 92
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->pexpire([BJ)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public pexpireAt([BJ)Ljava/lang/Long;
    .locals 1

    .line 107
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 108
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->pexpireAt([BJ)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs pfadd([B[[B)Ljava/lang/Long;
    .locals 1

    .line 685
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 686
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->pfadd([B[[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public pfcount([B)J
    .locals 2

    .line 691
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 692
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->pfcount([B)J

    move-result-wide v0

    return-wide v0
.end method

.method public pipelined(Lredis/clients/jedis/ShardedJedisPipeline;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lredis/clients/jedis/ShardedJedisPipeline;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 602
    invoke-virtual {p1, p0}, Lredis/clients/jedis/ShardedJedisPipeline;->setShardedJedis(Lredis/clients/jedis/BinaryShardedJedis;)V

    .line 603
    invoke-virtual {p1}, Lredis/clients/jedis/ShardedJedisPipeline;->execute()V

    .line 604
    invoke-virtual {p1}, Lredis/clients/jedis/ShardedJedisPipeline;->getResults()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public pipelined()Lredis/clients/jedis/ShardedJedisPipeline;
    .locals 1

    .line 608
    new-instance v0, Lredis/clients/jedis/ShardedJedisPipeline;

    invoke-direct {v0}, Lredis/clients/jedis/ShardedJedisPipeline;-><init>()V

    .line 609
    invoke-virtual {v0, p0}, Lredis/clients/jedis/ShardedJedisPipeline;->setShardedJedis(Lredis/clients/jedis/BinaryShardedJedis;)V

    return-object v0
.end method

.method public rpop([B)[B
    .locals 1

    .line 302
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 303
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->rpop([B)[B

    move-result-object p1

    return-object p1
.end method

.method public varargs rpush([B[[B)Ljava/lang/Long;
    .locals 1

    .line 237
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 238
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->rpush([B[[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs rpushx([B[[B)Ljava/lang/Long;
    .locals 1

    .line 262
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 263
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->rpushx([B[[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs sadd([B[[B)Ljava/lang/Long;
    .locals 1

    .line 307
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 308
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->sadd([B[[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public scard([B)Ljava/lang/Long;
    .locals 1

    .line 332
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 333
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->scard([B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public set([B[B)Ljava/lang/String;
    .locals 1

    .line 55
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 56
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->set([B[B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public set([B[B[B)Ljava/lang/String;
    .locals 1

    .line 61
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 62
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->set([B[B[B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public set([B[B[B[BJ)Ljava/lang/String;
    .locals 8

    .line 66
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-wide v6, p5

    .line 67
    invoke-virtual/range {v1 .. v7}, Lredis/clients/jedis/Jedis;->set([B[B[B[BJ)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setbit([BJZ)Ljava/lang/Boolean;
    .locals 1

    .line 629
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 630
    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Jedis;->setbit([BJZ)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public setbit([BJ[B)Ljava/lang/Boolean;
    .locals 1

    .line 634
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 635
    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Jedis;->setbit([BJ[B)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public setex([BI[B)Ljava/lang/String;
    .locals 1

    .line 127
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 128
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->setex([BI[B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setnx([B[B)Ljava/lang/Long;
    .locals 1

    .line 122
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 123
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->setnx([B[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public setrange([BJ[B)Ljava/lang/Long;
    .locals 1

    .line 644
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 645
    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Jedis;->setrange([BJ[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public sismember([B[B)Ljava/lang/Boolean;
    .locals 1

    .line 337
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 338
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->sismember([B[B)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public smembers([B)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 312
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 313
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->smembers([B)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public sort([B)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 434
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 435
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->sort([B)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public sort([BLredis/clients/jedis/SortingParams;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Lredis/clients/jedis/SortingParams;",
            ")",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 439
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 440
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->sort([BLredis/clients/jedis/SortingParams;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public spop([BJ)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJ)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 327
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 328
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->spop([BJ)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public spop([B)[B
    .locals 1

    .line 322
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 323
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->spop([B)[B

    move-result-object p1

    return-object p1
.end method

.method public srandmember([BI)Ljava/util/List;
    .locals 1

    .line 348
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 349
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->srandmember([BI)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public srandmember([B)[B
    .locals 1

    .line 342
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 343
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->srandmember([B)[B

    move-result-object p1

    return-object p1
.end method

.method public varargs srem([B[[B)Ljava/lang/Long;
    .locals 1

    .line 317
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 318
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->srem([B[[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public sscan([B[B)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/ScanResult<",
            "[B>;"
        }
    .end annotation

    .line 773
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 774
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->sscan([B[B)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public sscan([B[BLredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B",
            "Lredis/clients/jedis/ScanParams;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "[B>;"
        }
    .end annotation

    .line 779
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 780
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->sscan([B[BLredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public strlen([B)Ljava/lang/Long;
    .locals 1

    .line 247
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 248
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->strlen([B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public substr([BII)[B
    .locals 1

    .line 167
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 168
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->substr([BII)[B

    move-result-object p1

    return-object p1
.end method

.method public ttl([B)Ljava/lang/Long;
    .locals 1

    .line 112
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 113
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->ttl([B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public type([B)Ljava/lang/String;
    .locals 1

    .line 81
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 82
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->type([B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public zadd([BD[B)Ljava/lang/Long;
    .locals 1

    .line 353
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 354
    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Jedis;->zadd([BD[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zadd([BD[BLredis/clients/jedis/params/sortedset/ZAddParams;)Ljava/lang/Long;
    .locals 7

    .line 359
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-object v5, p4

    move-object v6, p5

    .line 360
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zadd([BD[BLredis/clients/jedis/params/sortedset/ZAddParams;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zadd([BLjava/util/Map;)Ljava/lang/Long;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "[B",
            "Ljava/lang/Double;",
            ">;)",
            "Ljava/lang/Long;"
        }
    .end annotation

    .line 365
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 366
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->zadd([BLjava/util/Map;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zadd([BLjava/util/Map;Lredis/clients/jedis/params/sortedset/ZAddParams;)Ljava/lang/Long;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "[B",
            "Ljava/lang/Double;",
            ">;",
            "Lredis/clients/jedis/params/sortedset/ZAddParams;",
            ")",
            "Ljava/lang/Long;"
        }
    .end annotation

    .line 371
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 372
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zadd([BLjava/util/Map;Lredis/clients/jedis/params/sortedset/ZAddParams;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zcard([B)Ljava/lang/Long;
    .locals 1

    .line 424
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 425
    invoke-virtual {v0, p1}, Lredis/clients/jedis/Jedis;->zcard([B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zcount([BDD)Ljava/lang/Long;
    .locals 7

    .line 444
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 445
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zcount([BDD)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zcount([B[B[B)Ljava/lang/Long;
    .locals 1

    .line 449
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 450
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zcount([B[B[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zincrby([BD[B)Ljava/lang/Double;
    .locals 1

    .line 387
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 388
    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Jedis;->zincrby([BD[B)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public zincrby([BD[BLredis/clients/jedis/params/sortedset/ZIncrByParams;)Ljava/lang/Double;
    .locals 7

    .line 393
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-object v5, p4

    move-object v6, p5

    .line 394
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zincrby([BD[BLredis/clients/jedis/params/sortedset/ZIncrByParams;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public zlexcount([B[B[B)Ljava/lang/Long;
    .locals 1

    .line 554
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 555
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zlexcount([B[B[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zrange([BJJ)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 377
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 378
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrange([BJJ)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByLex([B[B[B)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 560
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 561
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zrangeByLex([B[B[B)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByLex([B[B[BII)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 567
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    .line 568
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrangeByLex([B[B[BII)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScore([BDD)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDD)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 454
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 455
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrangeByScore([BDD)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScore([BDDII)Ljava/util/Set;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDII)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 459
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move v7, p6

    move/from16 v8, p7

    .line 460
    invoke-virtual/range {v1 .. v8}, Lredis/clients/jedis/Jedis;->zrangeByScore([BDDII)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public zrangeByScore([B[B[B)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 475
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 476
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zrangeByScore([B[B[B)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScore([B[B[BII)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 491
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    .line 492
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrangeByScore([B[B[BII)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScoreWithScores([BDD)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDD)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 464
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 465
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrangeByScoreWithScores([BDD)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScoreWithScores([BDDII)Ljava/util/Set;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDII)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 470
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move v7, p6

    move/from16 v8, p7

    .line 471
    invoke-virtual/range {v1 .. v8}, Lredis/clients/jedis/Jedis;->zrangeByScoreWithScores([BDDII)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public zrangeByScoreWithScores([B[B[B)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 480
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 481
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zrangeByScoreWithScores([B[B[B)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScoreWithScores([B[B[BII)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 486
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    .line 487
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrangeByScoreWithScores([B[B[BII)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeWithScores([BJJ)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 414
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 415
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrangeWithScores([BJJ)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrank([B[B)Ljava/lang/Long;
    .locals 1

    .line 399
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 400
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->zrank([B[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs zrem([B[[B)Ljava/lang/Long;
    .locals 1

    .line 382
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 383
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->zrem([B[[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByLex([B[B[B)Ljava/lang/Long;
    .locals 1

    .line 585
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 586
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zremrangeByLex([B[B[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByRank([BJJ)Ljava/lang/Long;
    .locals 7

    .line 538
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 539
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zremrangeByRank([BJJ)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByScore([BDD)Ljava/lang/Long;
    .locals 7

    .line 543
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 544
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zremrangeByScore([BDD)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByScore([B[B[B)Ljava/lang/Long;
    .locals 1

    .line 548
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 549
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zremrangeByScore([B[B[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zrevrange([BJJ)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 409
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 410
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrevrange([BJJ)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByLex([B[B[B)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 573
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 574
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zrevrangeByLex([B[B[B)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByLex([B[B[BII)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 579
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    .line 580
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrevrangeByLex([B[B[BII)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScore([BDD)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDD)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 496
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 497
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrevrangeByScore([BDD)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScore([BDDII)Ljava/util/Set;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDII)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 501
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move v7, p6

    move/from16 v8, p7

    .line 502
    invoke-virtual/range {v1 .. v8}, Lredis/clients/jedis/Jedis;->zrevrangeByScore([BDDII)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public zrevrangeByScore([B[B[B)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 517
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 518
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zrevrangeByScore([B[B[B)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScore([B[B[BII)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 522
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    .line 523
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrevrangeByScore([B[B[BII)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScoreWithScores([BDD)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDD)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 506
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 507
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrevrangeByScoreWithScores([BDD)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScoreWithScores([BDDII)Ljava/util/Set;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDII)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 512
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move v7, p6

    move/from16 v8, p7

    .line 513
    invoke-virtual/range {v1 .. v8}, Lredis/clients/jedis/Jedis;->zrevrangeByScoreWithScores([BDDII)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public zrevrangeByScoreWithScores([B[B[B)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 527
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 528
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zrevrangeByScoreWithScores([B[B[B)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScoreWithScores([B[B[BII)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 533
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    .line 534
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrevrangeByScoreWithScores([B[B[BII)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeWithScores([BJJ)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 419
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lredis/clients/jedis/Jedis;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    .line 420
    invoke-virtual/range {v1 .. v6}, Lredis/clients/jedis/Jedis;->zrevrangeWithScores([BJJ)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrank([B[B)Ljava/lang/Long;
    .locals 1

    .line 404
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 405
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->zrevrank([B[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zscan([B[B)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/ScanResult<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 785
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 786
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->zscan([B[B)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public zscan([B[BLredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B",
            "Lredis/clients/jedis/ScanParams;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 791
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 792
    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Jedis;->zscan([B[BLredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public zscore([B[B)Ljava/lang/Double;
    .locals 1

    .line 429
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/Jedis;

    .line 430
    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Jedis;->zscore([B[B)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method
