.class Lredis/clients/jedis/BinaryJedisCluster$114;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "BinaryJedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/BinaryJedisCluster;->eval([B[B[[B)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/jedis/JedisClusterCommand<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lredis/clients/jedis/BinaryJedisCluster;

.field final synthetic val$keyCount:[B

.field final synthetic val$params:[[B

.field final synthetic val$script:[B


# direct methods
.method constructor <init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[[B)V
    .locals 0

    .line 1217
    iput-object p1, p0, Lredis/clients/jedis/BinaryJedisCluster$114;->this$0:Lredis/clients/jedis/BinaryJedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/BinaryJedisCluster$114;->val$script:[B

    iput-object p5, p0, Lredis/clients/jedis/BinaryJedisCluster$114;->val$keyCount:[B

    iput-object p6, p0, Lredis/clients/jedis/BinaryJedisCluster$114;->val$params:[[B

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 3

    .line 1220
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisCluster$114;->val$script:[B

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster$114;->val$keyCount:[B

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster$114;->val$params:[[B

    invoke-virtual {p1, v0, v1, v2}, Lredis/clients/jedis/Jedis;->eval([B[B[[B)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
