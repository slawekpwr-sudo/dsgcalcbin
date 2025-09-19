.class Lredis/clients/jedis/BinaryJedisCluster$165;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "BinaryJedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/BinaryJedisCluster;->hscan([B[B)Lredis/clients/jedis/ScanResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/jedis/JedisClusterCommand<",
        "Lredis/clients/jedis/ScanResult<",
        "Ljava/util/Map$Entry<",
        "[B[B>;>;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lredis/clients/jedis/BinaryJedisCluster;

.field final synthetic val$cursor:[B

.field final synthetic val$key:[B


# direct methods
.method constructor <init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B)V
    .locals 0

    .line 1983
    iput-object p1, p0, Lredis/clients/jedis/BinaryJedisCluster$165;->this$0:Lredis/clients/jedis/BinaryJedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/BinaryJedisCluster$165;->val$key:[B

    iput-object p5, p0, Lredis/clients/jedis/BinaryJedisCluster$165;->val$cursor:[B

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 1983
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryJedisCluster$165;->execute(Lredis/clients/jedis/Jedis;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public execute(Lredis/clients/jedis/Jedis;)Lredis/clients/jedis/ScanResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lredis/clients/jedis/Jedis;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/util/Map$Entry<",
            "[B[B>;>;"
        }
    .end annotation

    .line 1986
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisCluster$165;->val$key:[B

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster$165;->val$cursor:[B

    invoke-virtual {p1, v0, v1}, Lredis/clients/jedis/Jedis;->hscan([B[B)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method
