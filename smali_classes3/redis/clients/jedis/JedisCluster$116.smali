.class Lredis/clients/jedis/JedisCluster$116;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "JedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/JedisCluster;->bitpos(Ljava/lang/String;ZLredis/clients/jedis/BitPosParams;)Ljava/lang/Long;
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

.field final synthetic val$params:Lredis/clients/jedis/BitPosParams;

.field final synthetic val$value:Z


# direct methods
.method constructor <init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;ZLredis/clients/jedis/BitPosParams;)V
    .locals 0

    .line 1276
    iput-object p1, p0, Lredis/clients/jedis/JedisCluster$116;->this$0:Lredis/clients/jedis/JedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/JedisCluster$116;->val$key:Ljava/lang/String;

    iput-boolean p5, p0, Lredis/clients/jedis/JedisCluster$116;->val$value:Z

    iput-object p6, p0, Lredis/clients/jedis/JedisCluster$116;->val$params:Lredis/clients/jedis/BitPosParams;

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Long;
    .locals 3

    .line 1279
    iget-object v0, p0, Lredis/clients/jedis/JedisCluster$116;->val$key:Ljava/lang/String;

    iget-boolean v1, p0, Lredis/clients/jedis/JedisCluster$116;->val$value:Z

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster$116;->val$params:Lredis/clients/jedis/BitPosParams;

    invoke-virtual {p1, v0, v1, v2}, Lredis/clients/jedis/Jedis;->bitpos(Ljava/lang/String;ZLredis/clients/jedis/BitPosParams;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 1276
    invoke-virtual {p0, p1}, Lredis/clients/jedis/JedisCluster$116;->execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
