.class Lredis/clients/jedis/BinaryJedisCluster$1;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "BinaryJedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/BinaryJedisCluster;->set([B[B)Ljava/lang/String;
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

.field final synthetic val$key:[B

.field final synthetic val$value:[B


# direct methods
.method constructor <init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B)V
    .locals 0

    .line 72
    iput-object p1, p0, Lredis/clients/jedis/BinaryJedisCluster$1;->this$0:Lredis/clients/jedis/BinaryJedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/BinaryJedisCluster$1;->val$key:[B

    iput-object p5, p0, Lredis/clients/jedis/BinaryJedisCluster$1;->val$value:[B

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 72
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryJedisCluster$1;->execute(Lredis/clients/jedis/Jedis;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public execute(Lredis/clients/jedis/Jedis;)Ljava/lang/String;
    .locals 2

    .line 75
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisCluster$1;->val$key:[B

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster$1;->val$value:[B

    invoke-virtual {p1, v0, v1}, Lredis/clients/jedis/Jedis;->set([B[B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
