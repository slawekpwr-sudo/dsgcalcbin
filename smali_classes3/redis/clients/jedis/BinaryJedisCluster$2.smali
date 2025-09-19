.class Lredis/clients/jedis/BinaryJedisCluster$2;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "BinaryJedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/BinaryJedisCluster;->set([B[B[B[BJ)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/jedis/JedisClusterCommand<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lredis/clients/jedis/BinaryJedisCluster;

.field final synthetic val$expx:[B

.field final synthetic val$key:[B

.field final synthetic val$nxxx:[B

.field final synthetic val$time:J

.field final synthetic val$value:[B


# direct methods
.method constructor <init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[B[BJ)V
    .locals 0

    .line 83
    iput-object p1, p0, Lredis/clients/jedis/BinaryJedisCluster$2;->this$0:Lredis/clients/jedis/BinaryJedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/BinaryJedisCluster$2;->val$key:[B

    iput-object p5, p0, Lredis/clients/jedis/BinaryJedisCluster$2;->val$value:[B

    iput-object p6, p0, Lredis/clients/jedis/BinaryJedisCluster$2;->val$nxxx:[B

    iput-object p7, p0, Lredis/clients/jedis/BinaryJedisCluster$2;->val$expx:[B

    iput-wide p8, p0, Lredis/clients/jedis/BinaryJedisCluster$2;->val$time:J

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 83
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryJedisCluster$2;->execute(Lredis/clients/jedis/Jedis;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public execute(Lredis/clients/jedis/Jedis;)Ljava/lang/String;
    .locals 7

    .line 86
    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster$2;->val$key:[B

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster$2;->val$value:[B

    iget-object v3, p0, Lredis/clients/jedis/BinaryJedisCluster$2;->val$nxxx:[B

    iget-object v4, p0, Lredis/clients/jedis/BinaryJedisCluster$2;->val$expx:[B

    iget-wide v5, p0, Lredis/clients/jedis/BinaryJedisCluster$2;->val$time:J

    move-object v0, p1

    invoke-virtual/range {v0 .. v6}, Lredis/clients/jedis/Jedis;->set([B[B[B[BJ)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
