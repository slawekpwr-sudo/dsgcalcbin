.class Lredis/clients/jedis/JedisCluster$168;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "JedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/JedisCluster;->hscan(Ljava/lang/String;I)Lredis/clients/jedis/ScanResult;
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

.field final synthetic val$cursor:I

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;I)V
    .locals 0

    .line 1867
    iput-object p1, p0, Lredis/clients/jedis/JedisCluster$168;->this$0:Lredis/clients/jedis/JedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/JedisCluster$168;->val$key:Ljava/lang/String;

    iput p5, p0, Lredis/clients/jedis/JedisCluster$168;->val$cursor:I

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 1867
    invoke-virtual {p0, p1}, Lredis/clients/jedis/JedisCluster$168;->execute(Lredis/clients/jedis/Jedis;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public execute(Lredis/clients/jedis/Jedis;)Lredis/clients/jedis/ScanResult;
    .locals 2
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

    .line 1870
    iget-object v0, p0, Lredis/clients/jedis/JedisCluster$168;->val$key:Ljava/lang/String;

    iget v1, p0, Lredis/clients/jedis/JedisCluster$168;->val$cursor:I

    invoke-virtual {p1, v0, v1}, Lredis/clients/jedis/Jedis;->hscan(Ljava/lang/String;I)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method
