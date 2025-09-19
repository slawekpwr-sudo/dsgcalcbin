.class Lredis/clients/jedis/BinaryJedisCluster$156;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "BinaryJedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/BinaryJedisCluster;->geodist([B[B[B)Ljava/lang/Double;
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

.field final synthetic val$member1:[B

.field final synthetic val$member2:[B


# direct methods
.method constructor <init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[B)V
    .locals 0

    .line 1874
    iput-object p1, p0, Lredis/clients/jedis/BinaryJedisCluster$156;->this$0:Lredis/clients/jedis/BinaryJedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/BinaryJedisCluster$156;->val$key:[B

    iput-object p5, p0, Lredis/clients/jedis/BinaryJedisCluster$156;->val$member1:[B

    iput-object p6, p0, Lredis/clients/jedis/BinaryJedisCluster$156;->val$member2:[B

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Double;
    .locals 3

    .line 1877
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisCluster$156;->val$key:[B

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster$156;->val$member1:[B

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster$156;->val$member2:[B

    invoke-virtual {p1, v0, v1, v2}, Lredis/clients/jedis/Jedis;->geodist([B[B[B)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 1874
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryJedisCluster$156;->execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method
