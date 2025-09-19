.class Lredis/clients/jedis/JedisCluster$128;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "JedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/JedisCluster;->blpop(I[Ljava/lang/String;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/jedis/JedisClusterCommand<",
        "Ljava/util/List<",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lredis/clients/jedis/JedisCluster;

.field final synthetic val$keys:[Ljava/lang/String;

.field final synthetic val$timeout:I


# direct methods
.method constructor <init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;II[Ljava/lang/String;)V
    .locals 0

    .line 1399
    iput-object p1, p0, Lredis/clients/jedis/JedisCluster$128;->this$0:Lredis/clients/jedis/JedisCluster;

    iput p4, p0, Lredis/clients/jedis/JedisCluster$128;->val$timeout:I

    iput-object p5, p0, Lredis/clients/jedis/JedisCluster$128;->val$keys:[Ljava/lang/String;

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 1399
    invoke-virtual {p0, p1}, Lredis/clients/jedis/JedisCluster$128;->execute(Lredis/clients/jedis/Jedis;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public execute(Lredis/clients/jedis/Jedis;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lredis/clients/jedis/Jedis;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1402
    iget v0, p0, Lredis/clients/jedis/JedisCluster$128;->val$timeout:I

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster$128;->val$keys:[Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Lredis/clients/jedis/Jedis;->blpop(I[Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
