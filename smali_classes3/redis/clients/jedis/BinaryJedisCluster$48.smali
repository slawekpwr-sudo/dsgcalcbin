.class Lredis/clients/jedis/BinaryJedisCluster$48;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "BinaryJedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/BinaryJedisCluster;->lrem([BJ[B)Ljava/lang/Long;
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
.field final synthetic this$0:Lredis/clients/jedis/BinaryJedisCluster;

.field final synthetic val$count:J

.field final synthetic val$key:[B

.field final synthetic val$value:[B


# direct methods
.method constructor <init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJ[B)V
    .locals 0

    .line 543
    iput-object p1, p0, Lredis/clients/jedis/BinaryJedisCluster$48;->this$0:Lredis/clients/jedis/BinaryJedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/BinaryJedisCluster$48;->val$key:[B

    iput-wide p5, p0, Lredis/clients/jedis/BinaryJedisCluster$48;->val$count:J

    iput-object p7, p0, Lredis/clients/jedis/BinaryJedisCluster$48;->val$value:[B

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Long;
    .locals 4

    .line 546
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisCluster$48;->val$key:[B

    iget-wide v1, p0, Lredis/clients/jedis/BinaryJedisCluster$48;->val$count:J

    iget-object v3, p0, Lredis/clients/jedis/BinaryJedisCluster$48;->val$value:[B

    invoke-virtual {p1, v0, v1, v2, v3}, Lredis/clients/jedis/Jedis;->lrem([BJ[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 543
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryJedisCluster$48;->execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
