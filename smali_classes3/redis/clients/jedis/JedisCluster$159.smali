.class Lredis/clients/jedis/JedisCluster$159;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "JedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/JedisCluster;->evalsha(Ljava/lang/String;I[Ljava/lang/String;)Ljava/lang/Object;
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

.field final synthetic val$keyCount:I

.field final synthetic val$params:[Ljava/lang/String;

.field final synthetic val$sha1:Ljava/lang/String;


# direct methods
.method constructor <init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;I[Ljava/lang/String;)V
    .locals 0

    .line 1742
    iput-object p1, p0, Lredis/clients/jedis/JedisCluster$159;->this$0:Lredis/clients/jedis/JedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/JedisCluster$159;->val$sha1:Ljava/lang/String;

    iput p5, p0, Lredis/clients/jedis/JedisCluster$159;->val$keyCount:I

    iput-object p6, p0, Lredis/clients/jedis/JedisCluster$159;->val$params:[Ljava/lang/String;

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 3

    .line 1745
    iget-object v0, p0, Lredis/clients/jedis/JedisCluster$159;->val$sha1:Ljava/lang/String;

    iget v1, p0, Lredis/clients/jedis/JedisCluster$159;->val$keyCount:I

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster$159;->val$params:[Ljava/lang/String;

    invoke-virtual {p1, v0, v1, v2}, Lredis/clients/jedis/Jedis;->evalsha(Ljava/lang/String;I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
