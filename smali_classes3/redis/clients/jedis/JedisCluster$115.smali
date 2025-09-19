.class Lredis/clients/jedis/JedisCluster$115;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "JedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/JedisCluster;->bitpos(Ljava/lang/String;Z)Ljava/lang/Long;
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

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$value:Z


# direct methods
.method constructor <init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Z)V
    .locals 0

    .line 1266
    iput-object p1, p0, Lredis/clients/jedis/JedisCluster$115;->this$0:Lredis/clients/jedis/JedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/JedisCluster$115;->val$key:Ljava/lang/String;

    iput-boolean p5, p0, Lredis/clients/jedis/JedisCluster$115;->val$value:Z

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Long;
    .locals 2

    .line 1269
    iget-object v0, p0, Lredis/clients/jedis/JedisCluster$115;->val$key:Ljava/lang/String;

    iget-boolean v1, p0, Lredis/clients/jedis/JedisCluster$115;->val$value:Z

    invoke-virtual {p1, v0, v1}, Lredis/clients/jedis/Jedis;->bitpos(Ljava/lang/String;Z)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 1266
    invoke-virtual {p0, p1}, Lredis/clients/jedis/JedisCluster$115;->execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
