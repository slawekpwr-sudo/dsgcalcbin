.class Lredis/clients/jedis/BinaryJedisCluster$55;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "BinaryJedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/BinaryJedisCluster;->spop([BJ)Ljava/util/Set;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/jedis/JedisClusterCommand<",
        "Ljava/util/Set<",
        "[B>;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lredis/clients/jedis/BinaryJedisCluster;

.field final synthetic val$count:J

.field final synthetic val$key:[B


# direct methods
.method constructor <init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJ)V
    .locals 0

    .line 613
    iput-object p1, p0, Lredis/clients/jedis/BinaryJedisCluster$55;->this$0:Lredis/clients/jedis/BinaryJedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/BinaryJedisCluster$55;->val$key:[B

    iput-wide p5, p0, Lredis/clients/jedis/BinaryJedisCluster$55;->val$count:J

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 613
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryJedisCluster$55;->execute(Lredis/clients/jedis/Jedis;)Ljava/util/Set;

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
            "[B>;"
        }
    .end annotation

    .line 616
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisCluster$55;->val$key:[B

    iget-wide v1, p0, Lredis/clients/jedis/BinaryJedisCluster$55;->val$count:J

    invoke-virtual {p1, v0, v1, v2}, Lredis/clients/jedis/Jedis;->spop([BJ)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method
