.class Lredis/clients/jedis/JedisCluster$152;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "JedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/JedisCluster;->psubscribe(Lredis/clients/jedis/JedisPubSub;[Ljava/lang/String;)V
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
.field final synthetic this$0:Lredis/clients/jedis/JedisCluster;

.field final synthetic val$jedisPubSub:Lredis/clients/jedis/JedisPubSub;

.field final synthetic val$patterns:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILredis/clients/jedis/JedisPubSub;[Ljava/lang/String;)V
    .locals 0

    .line 1667
    iput-object p1, p0, Lredis/clients/jedis/JedisCluster$152;->this$0:Lredis/clients/jedis/JedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/JedisCluster$152;->val$jedisPubSub:Lredis/clients/jedis/JedisPubSub;

    iput-object p5, p0, Lredis/clients/jedis/JedisCluster$152;->val$patterns:[Ljava/lang/String;

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Integer;
    .locals 2

    .line 1670
    iget-object v0, p0, Lredis/clients/jedis/JedisCluster$152;->val$jedisPubSub:Lredis/clients/jedis/JedisPubSub;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster$152;->val$patterns:[Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lredis/clients/jedis/Jedis;->psubscribe(Lredis/clients/jedis/JedisPubSub;[Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 1671
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 1667
    invoke-virtual {p0, p1}, Lredis/clients/jedis/JedisCluster$152;->execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method
