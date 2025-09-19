.class Lredis/clients/jedis/JedisCluster$70;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "JedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/JedisCluster;->zincrby(Ljava/lang/String;DLjava/lang/String;Lredis/clients/jedis/params/sortedset/ZIncrByParams;)Ljava/lang/Double;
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

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$member:Ljava/lang/String;

.field final synthetic val$params:Lredis/clients/jedis/params/sortedset/ZIncrByParams;

.field final synthetic val$score:D


# direct methods
.method constructor <init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;DLjava/lang/String;Lredis/clients/jedis/params/sortedset/ZIncrByParams;)V
    .locals 0

    .line 791
    iput-object p1, p0, Lredis/clients/jedis/JedisCluster$70;->this$0:Lredis/clients/jedis/JedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/JedisCluster$70;->val$key:Ljava/lang/String;

    iput-wide p5, p0, Lredis/clients/jedis/JedisCluster$70;->val$score:D

    iput-object p7, p0, Lredis/clients/jedis/JedisCluster$70;->val$member:Ljava/lang/String;

    iput-object p8, p0, Lredis/clients/jedis/JedisCluster$70;->val$params:Lredis/clients/jedis/params/sortedset/ZIncrByParams;

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Double;
    .locals 6

    .line 794
    iget-object v1, p0, Lredis/clients/jedis/JedisCluster$70;->val$key:Ljava/lang/String;

    iget-wide v2, p0, Lredis/clients/jedis/JedisCluster$70;->val$score:D

    iget-object v4, p0, Lredis/clients/jedis/JedisCluster$70;->val$member:Ljava/lang/String;

    iget-object v5, p0, Lredis/clients/jedis/JedisCluster$70;->val$params:Lredis/clients/jedis/params/sortedset/ZIncrByParams;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Jedis;->zincrby(Ljava/lang/String;DLjava/lang/String;Lredis/clients/jedis/params/sortedset/ZIncrByParams;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 791
    invoke-virtual {p0, p1}, Lredis/clients/jedis/JedisCluster$70;->execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method
