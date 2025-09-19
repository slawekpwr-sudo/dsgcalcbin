.class Lredis/clients/jedis/BinaryJedisCluster$67;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "BinaryJedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/BinaryJedisCluster;->zincrby([BD[BLredis/clients/jedis/params/sortedset/ZIncrByParams;)Ljava/lang/Double;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/jedis/JedisClusterCommand<",
        "Ljava/lang/Double;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lredis/clients/jedis/BinaryJedisCluster;

.field final synthetic val$key:[B

.field final synthetic val$member:[B

.field final synthetic val$params:Lredis/clients/jedis/params/sortedset/ZIncrByParams;

.field final synthetic val$score:D


# direct methods
.method constructor <init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BD[BLredis/clients/jedis/params/sortedset/ZIncrByParams;)V
    .locals 0

    .line 735
    iput-object p1, p0, Lredis/clients/jedis/BinaryJedisCluster$67;->this$0:Lredis/clients/jedis/BinaryJedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/BinaryJedisCluster$67;->val$key:[B

    iput-wide p5, p0, Lredis/clients/jedis/BinaryJedisCluster$67;->val$score:D

    iput-object p7, p0, Lredis/clients/jedis/BinaryJedisCluster$67;->val$member:[B

    iput-object p8, p0, Lredis/clients/jedis/BinaryJedisCluster$67;->val$params:Lredis/clients/jedis/params/sortedset/ZIncrByParams;

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Double;
    .locals 6

    .line 738
    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster$67;->val$key:[B

    iget-wide v2, p0, Lredis/clients/jedis/BinaryJedisCluster$67;->val$score:D

    iget-object v4, p0, Lredis/clients/jedis/BinaryJedisCluster$67;->val$member:[B

    iget-object v5, p0, Lredis/clients/jedis/BinaryJedisCluster$67;->val$params:Lredis/clients/jedis/params/sortedset/ZIncrByParams;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Jedis;->zincrby([BD[BLredis/clients/jedis/params/sortedset/ZIncrByParams;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 735
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryJedisCluster$67;->execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method
