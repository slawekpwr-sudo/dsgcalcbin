.class Lredis/clients/jedis/JedisCluster$89;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "JedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/JedisCluster;->zrangeByScoreWithScores(Ljava/lang/String;DD)Ljava/util/Set;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/jedis/JedisClusterCommand<",
        "Ljava/util/Set<",
        "Lredis/clients/jedis/Tuple;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lredis/clients/jedis/JedisCluster;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$max:D

.field final synthetic val$min:D


# direct methods
.method constructor <init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;DD)V
    .locals 0

    .line 984
    iput-object p1, p0, Lredis/clients/jedis/JedisCluster$89;->this$0:Lredis/clients/jedis/JedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/JedisCluster$89;->val$key:Ljava/lang/String;

    iput-wide p5, p0, Lredis/clients/jedis/JedisCluster$89;->val$min:D

    iput-wide p7, p0, Lredis/clients/jedis/JedisCluster$89;->val$max:D

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 984
    invoke-virtual {p0, p1}, Lredis/clients/jedis/JedisCluster$89;->execute(Lredis/clients/jedis/Jedis;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public execute(Lredis/clients/jedis/Jedis;)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lredis/clients/jedis/Jedis;",
            ")",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 987
    iget-object v1, p0, Lredis/clients/jedis/JedisCluster$89;->val$key:Ljava/lang/String;

    iget-wide v2, p0, Lredis/clients/jedis/JedisCluster$89;->val$min:D

    iget-wide v4, p0, Lredis/clients/jedis/JedisCluster$89;->val$max:D

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Jedis;->zrangeByScoreWithScores(Ljava/lang/String;DD)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method
