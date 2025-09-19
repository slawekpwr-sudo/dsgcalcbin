.class Lredis/clients/jedis/JedisCluster$160;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "JedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/JedisCluster;->evalsha(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Ljava/lang/Object;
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
.field final synthetic this$0:Lredis/clients/jedis/JedisCluster;

.field final synthetic val$args:Ljava/util/List;

.field final synthetic val$keys:Ljava/util/List;

.field final synthetic val$sha1:Ljava/lang/String;


# direct methods
.method constructor <init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/util/List;Ljava/util/List;)V
    .locals 0

    .line 1752
    iput-object p1, p0, Lredis/clients/jedis/JedisCluster$160;->this$0:Lredis/clients/jedis/JedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/JedisCluster$160;->val$sha1:Ljava/lang/String;

    iput-object p5, p0, Lredis/clients/jedis/JedisCluster$160;->val$keys:Ljava/util/List;

    iput-object p6, p0, Lredis/clients/jedis/JedisCluster$160;->val$args:Ljava/util/List;

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 3

    .line 1755
    iget-object v0, p0, Lredis/clients/jedis/JedisCluster$160;->val$sha1:Ljava/lang/String;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster$160;->val$keys:Ljava/util/List;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster$160;->val$args:Ljava/util/List;

    invoke-virtual {p1, v0, v1, v2}, Lredis/clients/jedis/Jedis;->evalsha(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
