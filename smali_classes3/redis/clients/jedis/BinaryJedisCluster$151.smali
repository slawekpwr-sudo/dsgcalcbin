.class Lredis/clients/jedis/BinaryJedisCluster$151;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "BinaryJedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/BinaryJedisCluster;->bitop(Lredis/clients/jedis/BitOP;[B[[B)Ljava/lang/Long;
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

.field final synthetic val$destKey:[B

.field final synthetic val$op:Lredis/clients/jedis/BitOP;

.field final synthetic val$srcKeys:[[B


# direct methods
.method constructor <init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILredis/clients/jedis/BitOP;[B[[B)V
    .locals 0

    .line 1617
    iput-object p1, p0, Lredis/clients/jedis/BinaryJedisCluster$151;->this$0:Lredis/clients/jedis/BinaryJedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/BinaryJedisCluster$151;->val$op:Lredis/clients/jedis/BitOP;

    iput-object p5, p0, Lredis/clients/jedis/BinaryJedisCluster$151;->val$destKey:[B

    iput-object p6, p0, Lredis/clients/jedis/BinaryJedisCluster$151;->val$srcKeys:[[B

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Long;
    .locals 3

    .line 1620
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisCluster$151;->val$op:Lredis/clients/jedis/BitOP;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster$151;->val$destKey:[B

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster$151;->val$srcKeys:[[B

    invoke-virtual {p1, v0, v1, v2}, Lredis/clients/jedis/Jedis;->bitop(Lredis/clients/jedis/BitOP;[B[[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 1617
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryJedisCluster$151;->execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
