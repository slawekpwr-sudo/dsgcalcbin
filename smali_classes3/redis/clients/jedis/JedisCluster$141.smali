.class Lredis/clients/jedis/JedisCluster$141;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "JedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/JedisCluster;->sort(Ljava/lang/String;Lredis/clients/jedis/SortingParams;Ljava/lang/String;)Ljava/lang/Long;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/jedis/JedisClusterCommand<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lredis/clients/jedis/JedisCluster;

.field final synthetic val$dstkey:Ljava/lang/String;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$sortingParameters:Lredis/clients/jedis/SortingParams;


# direct methods
.method constructor <init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Lredis/clients/jedis/SortingParams;Ljava/lang/String;)V
    .locals 0

    .line 1546
    iput-object p1, p0, Lredis/clients/jedis/JedisCluster$141;->this$0:Lredis/clients/jedis/JedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/JedisCluster$141;->val$key:Ljava/lang/String;

    iput-object p5, p0, Lredis/clients/jedis/JedisCluster$141;->val$sortingParameters:Lredis/clients/jedis/SortingParams;

    iput-object p6, p0, Lredis/clients/jedis/JedisCluster$141;->val$dstkey:Ljava/lang/String;

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Long;
    .locals 3

    .line 1549
    iget-object v0, p0, Lredis/clients/jedis/JedisCluster$141;->val$key:Ljava/lang/String;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster$141;->val$sortingParameters:Lredis/clients/jedis/SortingParams;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster$141;->val$dstkey:Ljava/lang/String;

    invoke-virtual {p1, v0, v1, v2}, Lredis/clients/jedis/Jedis;->sort(Ljava/lang/String;Lredis/clients/jedis/SortingParams;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 1546
    invoke-virtual {p0, p1}, Lredis/clients/jedis/JedisCluster$141;->execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
