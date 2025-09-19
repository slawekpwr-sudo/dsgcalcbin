.class Lredis/clients/jedis/BinaryJedisCluster$122;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "BinaryJedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/BinaryJedisCluster;->scriptLoad([B[B)[B
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/jedis/JedisClusterCommand<",
        "[B>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lredis/clients/jedis/BinaryJedisCluster;

.field final synthetic val$script:[B


# direct methods
.method constructor <init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V
    .locals 0

    .line 1297
    iput-object p1, p0, Lredis/clients/jedis/BinaryJedisCluster$122;->this$0:Lredis/clients/jedis/BinaryJedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/BinaryJedisCluster$122;->val$script:[B

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 1297
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryJedisCluster$122;->execute(Lredis/clients/jedis/Jedis;)[B

    move-result-object p1

    return-object p1
.end method

.method public execute(Lredis/clients/jedis/Jedis;)[B
    .locals 1

    .line 1300
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisCluster$122;->val$script:[B

    invoke-virtual {p1, v0}, Lredis/clients/jedis/Jedis;->scriptLoad([B)[B

    move-result-object p1

    return-object p1
.end method
