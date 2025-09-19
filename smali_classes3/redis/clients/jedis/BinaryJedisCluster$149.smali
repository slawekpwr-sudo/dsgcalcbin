.class Lredis/clients/jedis/BinaryJedisCluster$149;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "BinaryJedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/BinaryJedisCluster;->subscribe(Lredis/clients/jedis/BinaryJedisPubSub;[[B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/jedis/JedisClusterCommand<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lredis/clients/jedis/BinaryJedisCluster;

.field final synthetic val$channels:[[B

.field final synthetic val$jedisPubSub:Lredis/clients/jedis/BinaryJedisPubSub;


# direct methods
.method constructor <init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILredis/clients/jedis/BinaryJedisPubSub;[[B)V
    .locals 0

    .line 1593
    iput-object p1, p0, Lredis/clients/jedis/BinaryJedisCluster$149;->this$0:Lredis/clients/jedis/BinaryJedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/BinaryJedisCluster$149;->val$jedisPubSub:Lredis/clients/jedis/BinaryJedisPubSub;

    iput-object p5, p0, Lredis/clients/jedis/BinaryJedisCluster$149;->val$channels:[[B

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Integer;
    .locals 2

    .line 1596
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisCluster$149;->val$jedisPubSub:Lredis/clients/jedis/BinaryJedisPubSub;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster$149;->val$channels:[[B

    invoke-virtual {p1, v0, v1}, Lredis/clients/jedis/Jedis;->subscribe(Lredis/clients/jedis/BinaryJedisPubSub;[[B)V

    const/4 p1, 0x0

    .line 1597
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 1593
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryJedisCluster$149;->execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
