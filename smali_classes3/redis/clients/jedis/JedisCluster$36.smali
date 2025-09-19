.class Lredis/clients/jedis/JedisCluster$36;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "JedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/JedisCluster;->hincrByFloat(Ljava/lang/String;Ljava/lang/String;D)Ljava/lang/Double;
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
.field final synthetic this$0:Lredis/clients/jedis/JedisCluster;

.field final synthetic val$field:Ljava/lang/String;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$value:D


# direct methods
.method constructor <init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;D)V
    .locals 0

    .line 449
    iput-object p1, p0, Lredis/clients/jedis/JedisCluster$36;->this$0:Lredis/clients/jedis/JedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/JedisCluster$36;->val$key:Ljava/lang/String;

    iput-object p5, p0, Lredis/clients/jedis/JedisCluster$36;->val$field:Ljava/lang/String;

    iput-wide p6, p0, Lredis/clients/jedis/JedisCluster$36;->val$value:D

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Double;
    .locals 4

    .line 452
    iget-object v0, p0, Lredis/clients/jedis/JedisCluster$36;->val$key:Ljava/lang/String;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster$36;->val$field:Ljava/lang/String;

    iget-wide v2, p0, Lredis/clients/jedis/JedisCluster$36;->val$value:D

    invoke-virtual {p1, v0, v1, v2, v3}, Lredis/clients/jedis/Jedis;->hincrByFloat(Ljava/lang/String;Ljava/lang/String;D)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 449
    invoke-virtual {p0, p1}, Lredis/clients/jedis/JedisCluster$36;->execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method
