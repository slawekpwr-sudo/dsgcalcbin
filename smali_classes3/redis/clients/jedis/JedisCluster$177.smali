.class Lredis/clients/jedis/JedisCluster$177;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "JedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/JedisCluster;->georadius(Ljava/lang/String;DDDLredis/clients/jedis/GeoUnit;)Ljava/util/List;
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
.field final synthetic this$0:Lredis/clients/jedis/JedisCluster;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$latitude:D

.field final synthetic val$longitude:D

.field final synthetic val$radius:D

.field final synthetic val$unit:Lredis/clients/jedis/GeoUnit;


# direct methods
.method constructor <init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;DDDLredis/clients/jedis/GeoUnit;)V
    .locals 0

    .line 1972
    iput-object p1, p0, Lredis/clients/jedis/JedisCluster$177;->this$0:Lredis/clients/jedis/JedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/JedisCluster$177;->val$key:Ljava/lang/String;

    iput-wide p5, p0, Lredis/clients/jedis/JedisCluster$177;->val$longitude:D

    iput-wide p7, p0, Lredis/clients/jedis/JedisCluster$177;->val$latitude:D

    iput-wide p9, p0, Lredis/clients/jedis/JedisCluster$177;->val$radius:D

    iput-object p11, p0, Lredis/clients/jedis/JedisCluster$177;->val$unit:Lredis/clients/jedis/GeoUnit;

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 1972
    invoke-virtual {p0, p1}, Lredis/clients/jedis/JedisCluster$177;->execute(Lredis/clients/jedis/Jedis;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public execute(Lredis/clients/jedis/Jedis;)Ljava/util/List;
    .locals 9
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

    .line 1975
    iget-object v1, p0, Lredis/clients/jedis/JedisCluster$177;->val$key:Ljava/lang/String;

    iget-wide v2, p0, Lredis/clients/jedis/JedisCluster$177;->val$longitude:D

    iget-wide v4, p0, Lredis/clients/jedis/JedisCluster$177;->val$latitude:D

    iget-wide v6, p0, Lredis/clients/jedis/JedisCluster$177;->val$radius:D

    iget-object v8, p0, Lredis/clients/jedis/JedisCluster$177;->val$unit:Lredis/clients/jedis/GeoUnit;

    move-object v0, p1

    invoke-virtual/range {v0 .. v8}, Lredis/clients/jedis/Jedis;->georadius(Ljava/lang/String;DDDLredis/clients/jedis/GeoUnit;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
