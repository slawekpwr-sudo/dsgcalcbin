.class Lredis/clients/jedis/JedisCluster$153;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "JedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/JedisCluster;->bitop(Lredis/clients/jedis/BitOP;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/jedis/JedisClusterCommand<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lredis/clients/jedis/JedisCluster;

.field final synthetic val$destKey:Ljava/lang/String;

.field final synthetic val$op:Lredis/clients/jedis/BitOP;

.field final synthetic val$srcKeys:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILredis/clients/jedis/BitOP;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 1680
    iput-object p1, p0, Lredis/clients/jedis/JedisCluster$153;->this$0:Lredis/clients/jedis/JedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/JedisCluster$153;->val$op:Lredis/clients/jedis/BitOP;

    iput-object p5, p0, Lredis/clients/jedis/JedisCluster$153;->val$destKey:Ljava/lang/String;

    iput-object p6, p0, Lredis/clients/jedis/JedisCluster$153;->val$srcKeys:[Ljava/lang/String;

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Long;
    .locals 3

    .line 1683
    iget-object v0, p0, Lredis/clients/jedis/JedisCluster$153;->val$op:Lredis/clients/jedis/BitOP;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster$153;->val$destKey:Ljava/lang/String;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster$153;->val$srcKeys:[Ljava/lang/String;

    invoke-virtual {p1, v0, v1, v2}, Lredis/clients/jedis/Jedis;->bitop(Lredis/clients/jedis/BitOP;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 1680
    invoke-virtual {p0, p1}, Lredis/clients/jedis/JedisCluster$153;->execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
