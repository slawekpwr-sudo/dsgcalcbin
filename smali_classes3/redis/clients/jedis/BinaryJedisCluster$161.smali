.class Lredis/clients/jedis/BinaryJedisCluster$161;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "BinaryJedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/BinaryJedisCluster;->georadius([BDDDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/jedis/JedisClusterCommand<",
        "Ljava/util/List<",
        "Lredis/clients/jedis/GeoRadiusResponse;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lredis/clients/jedis/BinaryJedisCluster;

.field final synthetic val$key:[B

.field final synthetic val$latitude:D

.field final synthetic val$longitude:D

.field final synthetic val$param:Lredis/clients/jedis/params/geo/GeoRadiusParam;

.field final synthetic val$radius:D

.field final synthetic val$unit:Lredis/clients/jedis/GeoUnit;


# direct methods
.method constructor <init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BDDDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)V
    .locals 0

    .line 1927
    iput-object p1, p0, Lredis/clients/jedis/BinaryJedisCluster$161;->this$0:Lredis/clients/jedis/BinaryJedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/BinaryJedisCluster$161;->val$key:[B

    iput-wide p5, p0, Lredis/clients/jedis/BinaryJedisCluster$161;->val$longitude:D

    iput-wide p7, p0, Lredis/clients/jedis/BinaryJedisCluster$161;->val$latitude:D

    iput-wide p9, p0, Lredis/clients/jedis/BinaryJedisCluster$161;->val$radius:D

    iput-object p11, p0, Lredis/clients/jedis/BinaryJedisCluster$161;->val$unit:Lredis/clients/jedis/GeoUnit;

    iput-object p12, p0, Lredis/clients/jedis/BinaryJedisCluster$161;->val$param:Lredis/clients/jedis/params/geo/GeoRadiusParam;

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 1927
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryJedisCluster$161;->execute(Lredis/clients/jedis/Jedis;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public execute(Lredis/clients/jedis/Jedis;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lredis/clients/jedis/Jedis;",
            ")",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;"
        }
    .end annotation

    .line 1930
    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster$161;->val$key:[B

    iget-wide v2, p0, Lredis/clients/jedis/BinaryJedisCluster$161;->val$longitude:D

    iget-wide v4, p0, Lredis/clients/jedis/BinaryJedisCluster$161;->val$latitude:D

    iget-wide v6, p0, Lredis/clients/jedis/BinaryJedisCluster$161;->val$radius:D

    iget-object v8, p0, Lredis/clients/jedis/BinaryJedisCluster$161;->val$unit:Lredis/clients/jedis/GeoUnit;

    iget-object v9, p0, Lredis/clients/jedis/BinaryJedisCluster$161;->val$param:Lredis/clients/jedis/params/geo/GeoRadiusParam;

    move-object v0, p1

    invoke-virtual/range {v0 .. v9}, Lredis/clients/jedis/Jedis;->georadius([BDDDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
