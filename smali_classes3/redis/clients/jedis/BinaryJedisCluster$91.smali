.class Lredis/clients/jedis/BinaryJedisCluster$91;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "BinaryJedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/BinaryJedisCluster;->zrevrangeByScoreWithScores([B[B[B)Ljava/util/Set;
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
.field final synthetic this$0:Lredis/clients/jedis/BinaryJedisCluster;

.field final synthetic val$key:[B

.field final synthetic val$max:[B

.field final synthetic val$min:[B


# direct methods
.method constructor <init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[B)V
    .locals 0

    .line 980
    iput-object p1, p0, Lredis/clients/jedis/BinaryJedisCluster$91;->this$0:Lredis/clients/jedis/BinaryJedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/BinaryJedisCluster$91;->val$key:[B

    iput-object p5, p0, Lredis/clients/jedis/BinaryJedisCluster$91;->val$max:[B

    iput-object p6, p0, Lredis/clients/jedis/BinaryJedisCluster$91;->val$min:[B

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 980
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryJedisCluster$91;->execute(Lredis/clients/jedis/Jedis;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public execute(Lredis/clients/jedis/Jedis;)Ljava/util/Set;
    .locals 3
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

    .line 983
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisCluster$91;->val$key:[B

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster$91;->val$max:[B

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster$91;->val$min:[B

    invoke-virtual {p1, v0, v1, v2}, Lredis/clients/jedis/Jedis;->zrevrangeByScoreWithScores([B[B[B)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method
