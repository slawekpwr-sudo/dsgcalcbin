.class Lredis/clients/jedis/BinaryJedisCluster$76;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "BinaryJedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/BinaryJedisCluster;->sort([BLredis/clients/jedis/SortingParams;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/jedis/JedisClusterCommand<",
        "Ljava/util/List<",
        "[B>;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lredis/clients/jedis/BinaryJedisCluster;

.field final synthetic val$key:[B

.field final synthetic val$sortingParameters:Lredis/clients/jedis/SortingParams;


# direct methods
.method constructor <init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BLredis/clients/jedis/SortingParams;)V
    .locals 0

    .line 825
    iput-object p1, p0, Lredis/clients/jedis/BinaryJedisCluster$76;->this$0:Lredis/clients/jedis/BinaryJedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/BinaryJedisCluster$76;->val$key:[B

    iput-object p5, p0, Lredis/clients/jedis/BinaryJedisCluster$76;->val$sortingParameters:Lredis/clients/jedis/SortingParams;

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 825
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryJedisCluster$76;->execute(Lredis/clients/jedis/Jedis;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public execute(Lredis/clients/jedis/Jedis;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lredis/clients/jedis/Jedis;",
            ")",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 828
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisCluster$76;->val$key:[B

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster$76;->val$sortingParameters:Lredis/clients/jedis/SortingParams;

    invoke-virtual {p1, v0, v1}, Lredis/clients/jedis/Jedis;->sort([BLredis/clients/jedis/SortingParams;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
