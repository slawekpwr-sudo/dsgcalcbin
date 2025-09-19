.class Lredis/clients/jedis/JedisCluster$15;
.super Lredis/clients/jedis/JedisClusterCommand;
.source "JedisCluster.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lredis/clients/jedis/JedisCluster;->setbit(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/Boolean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/jedis/JedisClusterCommand<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lredis/clients/jedis/JedisCluster;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$offset:J

.field final synthetic val$value:Ljava/lang/String;


# direct methods
.method constructor <init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;JLjava/lang/String;)V
    .locals 0

    .line 239
    iput-object p1, p0, Lredis/clients/jedis/JedisCluster$15;->this$0:Lredis/clients/jedis/JedisCluster;

    iput-object p4, p0, Lredis/clients/jedis/JedisCluster$15;->val$key:Ljava/lang/String;

    iput-wide p5, p0, Lredis/clients/jedis/JedisCluster$15;->val$offset:J

    iput-object p7, p0, Lredis/clients/jedis/JedisCluster$15;->val$value:Ljava/lang/String;

    invoke-direct {p0, p2, p3}, Lredis/clients/jedis/JedisClusterCommand;-><init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    return-void
.end method


# virtual methods
.method public execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Boolean;
    .locals 4

    .line 242
    iget-object v0, p0, Lredis/clients/jedis/JedisCluster$15;->val$key:Ljava/lang/String;

    iget-wide v1, p0, Lredis/clients/jedis/JedisCluster$15;->val$offset:J

    iget-object v3, p0, Lredis/clients/jedis/JedisCluster$15;->val$value:Ljava/lang/String;

    invoke-virtual {p1, v0, v1, v2, v3}, Lredis/clients/jedis/Jedis;->setbit(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .locals 0

    .line 239
    invoke-virtual {p0, p1}, Lredis/clients/jedis/JedisCluster$15;->execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
