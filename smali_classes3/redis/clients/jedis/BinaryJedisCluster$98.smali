.class Lredis/clients/jedis/BinaryJedisCluster$98;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "BinaryJedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/BinaryJedisCluster;->linsert([BLredis/clients/jedis/BinaryClient$LIST_POSITION;[B[B)Ljava/lang/Long;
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

.field final synthetic val$key:[B

.field final synthetic val$pivot:[B

.field final synthetic val$value:[B

.field final synthetic val$where:Lredis/clients/jedis/BinaryClient$LIST_POSITION;


# direct methods
.method constructor <init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BLredis/clients/jedis/BinaryClient$LIST_POSITION;[B[B)V
    .locals 0

    .line 1054
    iput-object p1, p0, Lredis/clients/jedis/BinaryJedisCluster$98;->this$0:Lredis/clients/jedis/BinaryJedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/BinaryJedisCluster$98;->val$key:[B

    iput-object p5, p0, Lredis/clients/jedis/BinaryJedisCluster$98;->val$where:Lredis/clients/jedis/BinaryClient$LIST_POSITION;

    iput-object p6, p0, Lredis/clients/jedis/BinaryJedisCluster$98;->val$pivot:[B

    iput-object p7, p0, Lredis/clients/jedis/BinaryJedisCluster$98;->val$value:[B

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Long;
    .locals 4

    .line 1057
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisCluster$98;->val$key:[B

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster$98;->val$where:Lredis/clients/jedis/BinaryClient$LIST_POSITION;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster$98;->val$pivot:[B

    iget-object v3, p0, Lredis/clients/jedis/BinaryJedisCluster$98;->val$value:[B

    invoke-virtual {p1, v0, v1, v2, v3}, Lredis/clients/jedis/Jedis;->linsert([BLredis/clients/jedis/BinaryClient$LIST_POSITION;[B[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 1054
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryJedisCluster$98;->execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
