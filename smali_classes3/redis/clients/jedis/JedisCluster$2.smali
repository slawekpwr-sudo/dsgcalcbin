.class Lredis/clients/jedis/JedisCluster$2;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "JedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/JedisCluster;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/jedis/JedisClusterCommand<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lredis/clients/jedis/JedisCluster;

.field final synthetic val$expx:Ljava/lang/String;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$nxxx:Ljava/lang/String;

.field final synthetic val$time:J

.field final synthetic val$value:Ljava/lang/String;


# direct methods
.method constructor <init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 0

    .line 109
    iput-object p1, p0, Lredis/clients/jedis/JedisCluster$2;->this$0:Lredis/clients/jedis/JedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/JedisCluster$2;->val$key:Ljava/lang/String;

    iput-object p5, p0, Lredis/clients/jedis/JedisCluster$2;->val$value:Ljava/lang/String;

    iput-object p6, p0, Lredis/clients/jedis/JedisCluster$2;->val$nxxx:Ljava/lang/String;

    iput-object p7, p0, Lredis/clients/jedis/JedisCluster$2;->val$expx:Ljava/lang/String;

    iput-wide p8, p0, Lredis/clients/jedis/JedisCluster$2;->val$time:J

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 109
    invoke-virtual {p0, p1}, Lredis/clients/jedis/JedisCluster$2;->execute(Lredis/clients/jedis/Jedis;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public execute(Lredis/clients/jedis/Jedis;)Ljava/lang/String;
    .locals 7

    .line 112
    iget-object v1, p0, Lredis/clients/jedis/JedisCluster$2;->val$key:Ljava/lang/String;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster$2;->val$value:Ljava/lang/String;

    iget-object v3, p0, Lredis/clients/jedis/JedisCluster$2;->val$nxxx:Ljava/lang/String;

    iget-object v4, p0, Lredis/clients/jedis/JedisCluster$2;->val$expx:Ljava/lang/String;

    iget-wide v5, p0, Lredis/clients/jedis/JedisCluster$2;->val$time:J

    move-object v0, p1

    invoke-virtual/range {v0 .. v6}, Lredis/clients/jedis/Jedis;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
