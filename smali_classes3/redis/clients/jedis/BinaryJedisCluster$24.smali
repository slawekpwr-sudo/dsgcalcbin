.class Lredis/clients/jedis/BinaryJedisCluster$24;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "BinaryJedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/BinaryJedisCluster;->incrByFloat([BD)Ljava/lang/Double;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/jedis/JedisClusterCommand<",
        "Ljava/lang/Double;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lredis/clients/jedis/BinaryJedisCluster;

.field final synthetic val$key:[B

.field final synthetic val$value:D


# direct methods
.method constructor <init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BD)V
    .locals 0

    .line 303
    iput-object p1, p0, Lredis/clients/jedis/BinaryJedisCluster$24;->this$0:Lredis/clients/jedis/BinaryJedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/BinaryJedisCluster$24;->val$key:[B

    iput-wide p5, p0, Lredis/clients/jedis/BinaryJedisCluster$24;->val$value:D

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Double;
    .locals 3

    .line 306
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisCluster$24;->val$key:[B

    iget-wide v1, p0, Lredis/clients/jedis/BinaryJedisCluster$24;->val$value:D

    invoke-virtual {p1, v0, v1, v2}, Lredis/clients/jedis/Jedis;->incrByFloat([BD)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 303
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryJedisCluster$24;->execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method
