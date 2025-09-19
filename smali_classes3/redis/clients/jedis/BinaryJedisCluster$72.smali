.class Lredis/clients/jedis/BinaryJedisCluster$72;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "BinaryJedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/BinaryJedisCluster;->zrevrangeWithScores([BJJ)Ljava/util/Set;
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

.field final synthetic val$end:J

.field final synthetic val$key:[B

.field final synthetic val$start:J


# direct methods
.method constructor <init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJJ)V
    .locals 0

    .line 785
    iput-object p1, p0, Lredis/clients/jedis/BinaryJedisCluster$72;->this$0:Lredis/clients/jedis/BinaryJedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/BinaryJedisCluster$72;->val$key:[B

    iput-wide p5, p0, Lredis/clients/jedis/BinaryJedisCluster$72;->val$start:J

    iput-wide p7, p0, Lredis/clients/jedis/BinaryJedisCluster$72;->val$end:J

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 785
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryJedisCluster$72;->execute(Lredis/clients/jedis/Jedis;)Ljava/util/Set;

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

    .line 788
    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster$72;->val$key:[B

    iget-wide v2, p0, Lredis/clients/jedis/BinaryJedisCluster$72;->val$start:J

    iget-wide v4, p0, Lredis/clients/jedis/BinaryJedisCluster$72;->val$end:J

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Jedis;->zrevrangeWithScores([BJJ)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method
