.class Lredis/clients/jedis/JedisCluster$29;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "JedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/JedisCluster;->substr(Ljava/lang/String;II)Ljava/lang/String;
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

.field final synthetic val$end:I

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$start:I


# direct methods
.method constructor <init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;II)V
    .locals 0

    .line 379
    iput-object p1, p0, Lredis/clients/jedis/JedisCluster$29;->this$0:Lredis/clients/jedis/JedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/JedisCluster$29;->val$key:Ljava/lang/String;

    iput p5, p0, Lredis/clients/jedis/JedisCluster$29;->val$start:I

    iput p6, p0, Lredis/clients/jedis/JedisCluster$29;->val$end:I

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 379
    invoke-virtual {p0, p1}, Lredis/clients/jedis/JedisCluster$29;->execute(Lredis/clients/jedis/Jedis;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public execute(Lredis/clients/jedis/Jedis;)Ljava/lang/String;
    .locals 3

    .line 382
    iget-object v0, p0, Lredis/clients/jedis/JedisCluster$29;->val$key:Ljava/lang/String;

    iget v1, p0, Lredis/clients/jedis/JedisCluster$29;->val$start:I

    iget v2, p0, Lredis/clients/jedis/JedisCluster$29;->val$end:I

    invoke-virtual {p1, v0, v1, v2}, Lredis/clients/jedis/Jedis;->substr(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
