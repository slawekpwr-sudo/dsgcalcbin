.class Lredis/clients/jedis/BinaryJedisCluster$13;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "BinaryJedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/BinaryJedisCluster;->setbit([BJZ)Ljava/lang/Boolean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/jedis/JedisClusterCommand<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lredis/clients/jedis/BinaryJedisCluster;

.field final synthetic val$key:[B

.field final synthetic val$offset:J

.field final synthetic val$value:Z


# direct methods
.method constructor <init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJZ)V
    .locals 0

    .line 193
    iput-object p1, p0, Lredis/clients/jedis/BinaryJedisCluster$13;->this$0:Lredis/clients/jedis/BinaryJedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/BinaryJedisCluster$13;->val$key:[B

    iput-wide p5, p0, Lredis/clients/jedis/BinaryJedisCluster$13;->val$offset:J

    iput-boolean p7, p0, Lredis/clients/jedis/BinaryJedisCluster$13;->val$value:Z

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Boolean;
    .locals 4

    .line 196
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisCluster$13;->val$key:[B

    iget-wide v1, p0, Lredis/clients/jedis/BinaryJedisCluster$13;->val$offset:J

    iget-boolean v3, p0, Lredis/clients/jedis/BinaryJedisCluster$13;->val$value:Z

    invoke-virtual {p1, v0, v1, v2, v3}, Lredis/clients/jedis/Jedis;->setbit([BJZ)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 193
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryJedisCluster$13;->execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
