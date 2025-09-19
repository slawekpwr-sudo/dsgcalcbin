.class Lredis/clients/jedis/JedisCluster$95;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "JedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/JedisCluster;->zrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;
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

.field final synthetic val$count:I

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$max:Ljava/lang/String;

.field final synthetic val$min:Ljava/lang/String;

.field final synthetic val$offset:I


# direct methods
.method constructor <init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 0

    .line 1047
    iput-object p1, p0, Lredis/clients/jedis/JedisCluster$95;->this$0:Lredis/clients/jedis/JedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/JedisCluster$95;->val$key:Ljava/lang/String;

    iput-object p5, p0, Lredis/clients/jedis/JedisCluster$95;->val$min:Ljava/lang/String;

    iput-object p6, p0, Lredis/clients/jedis/JedisCluster$95;->val$max:Ljava/lang/String;

    iput p7, p0, Lredis/clients/jedis/JedisCluster$95;->val$offset:I

    iput p8, p0, Lredis/clients/jedis/JedisCluster$95;->val$count:I

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 1047
    invoke-virtual {p0, p1}, Lredis/clients/jedis/JedisCluster$95;->execute(Lredis/clients/jedis/Jedis;)Ljava/util/Set;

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

    .line 1050
    iget-object v1, p0, Lredis/clients/jedis/JedisCluster$95;->val$key:Ljava/lang/String;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster$95;->val$min:Ljava/lang/String;

    iget-object v3, p0, Lredis/clients/jedis/JedisCluster$95;->val$max:Ljava/lang/String;

    iget v4, p0, Lredis/clients/jedis/JedisCluster$95;->val$offset:I

    iget v5, p0, Lredis/clients/jedis/JedisCluster$95;->val$count:I

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Jedis;->zrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method
