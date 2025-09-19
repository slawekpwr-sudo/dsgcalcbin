.class Lredis/clients/jedis/JedisCluster$118;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "JedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/JedisCluster;->hscan(Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/jedis/JedisClusterCommand<",
        "Lredis/clients/jedis/ScanResult<",
        "Ljava/util/Map$Entry<",
        "Ljava/lang/String;",
        "Ljava/lang/String;",
        ">;>;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lredis/clients/jedis/JedisCluster;

.field final synthetic val$cursor:Ljava/lang/String;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$params:Lredis/clients/jedis/ScanParams;


# direct methods
.method constructor <init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)V
    .locals 0

    .line 1299
    iput-object p1, p0, Lredis/clients/jedis/JedisCluster$118;->this$0:Lredis/clients/jedis/JedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/JedisCluster$118;->val$key:Ljava/lang/String;

    iput-object p5, p0, Lredis/clients/jedis/JedisCluster$118;->val$cursor:Ljava/lang/String;

    iput-object p6, p0, Lredis/clients/jedis/JedisCluster$118;->val$params:Lredis/clients/jedis/ScanParams;

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 1299
    invoke-virtual {p0, p1}, Lredis/clients/jedis/JedisCluster$118;->execute(Lredis/clients/jedis/Jedis;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public execute(Lredis/clients/jedis/Jedis;)Lredis/clients/jedis/ScanResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lredis/clients/jedis/Jedis;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 1302
    iget-object v0, p0, Lredis/clients/jedis/JedisCluster$118;->val$key:Ljava/lang/String;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster$118;->val$cursor:Ljava/lang/String;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster$118;->val$params:Lredis/clients/jedis/ScanParams;

    invoke-virtual {p1, v0, v1, v2}, Lredis/clients/jedis/Jedis;->hscan(Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method
