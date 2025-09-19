.class Lredis/clients/jedis/JedisCluster$85;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "JedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/JedisCluster;->zrangeByScore(Ljava/lang/String;DDII)Ljava/util/Set;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/jedis/JedisClusterCommand<",
        "Ljava/util/Set<",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lredis/clients/jedis/JedisCluster;

.field final synthetic val$count:I

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$max:D

.field final synthetic val$min:D

.field final synthetic val$offset:I


# direct methods
.method constructor <init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;DDII)V
    .locals 0

    .line 942
    iput-object p1, p0, Lredis/clients/jedis/JedisCluster$85;->this$0:Lredis/clients/jedis/JedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/JedisCluster$85;->val$key:Ljava/lang/String;

    iput-wide p5, p0, Lredis/clients/jedis/JedisCluster$85;->val$min:D

    iput-wide p7, p0, Lredis/clients/jedis/JedisCluster$85;->val$max:D

    iput p9, p0, Lredis/clients/jedis/JedisCluster$85;->val$offset:I

    iput p10, p0, Lredis/clients/jedis/JedisCluster$85;->val$count:I

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 942
    invoke-virtual {p0, p1}, Lredis/clients/jedis/JedisCluster$85;->execute(Lredis/clients/jedis/Jedis;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public execute(Lredis/clients/jedis/Jedis;)Ljava/util/Set;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lredis/clients/jedis/Jedis;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 945
    iget-object v1, p0, Lredis/clients/jedis/JedisCluster$85;->val$key:Ljava/lang/String;

    iget-wide v2, p0, Lredis/clients/jedis/JedisCluster$85;->val$min:D

    iget-wide v4, p0, Lredis/clients/jedis/JedisCluster$85;->val$max:D

    iget v6, p0, Lredis/clients/jedis/JedisCluster$85;->val$offset:I

    iget v7, p0, Lredis/clients/jedis/JedisCluster$85;->val$count:I

    move-object v0, p1

    invoke-virtual/range {v0 .. v7}, Lredis/clients/jedis/Jedis;->zrangeByScore(Ljava/lang/String;DDII)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method
