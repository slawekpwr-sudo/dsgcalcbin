.class public Lredis/clients/jedis/ShardedJedisPipeline;
.super Lredis/clients/jedis/PipelineBase;
.source "ShardedJedisPipeline.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lredis/clients/jedis/ShardedJedisPipeline$FutureResult;
    }
.end annotation


# instance fields
.field private clients:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lredis/clients/jedis/Client;",
            ">;"
        }
    .end annotation
.end field

.field private jedis:Lredis/clients/jedis/BinaryShardedJedis;

.field private results:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lredis/clients/jedis/ShardedJedisPipeline$FutureResult;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 8
    invoke-direct {p0}, Lredis/clients/jedis/PipelineBase;-><init>()V

    .line 10
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lredis/clients/jedis/ShardedJedisPipeline;->results:Ljava/util/List;

    .line 11
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lredis/clients/jedis/ShardedJedisPipeline;->clients:Ljava/util/Queue;

    return-void
.end method


# virtual methods
.method public execute()V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    return-void
.end method

.method protected getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;
    .locals 2

    .line 72
    iget-object v0, p0, Lredis/clients/jedis/ShardedJedisPipeline;->jedis:Lredis/clients/jedis/BinaryShardedJedis;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/Jedis;

    invoke-virtual {p1}, Lredis/clients/jedis/Jedis;->getClient()Lredis/clients/jedis/Client;

    move-result-object p1

    .line 73
    iget-object v0, p0, Lredis/clients/jedis/ShardedJedisPipeline;->clients:Ljava/util/Queue;

    invoke-interface {v0, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 74
    iget-object v0, p0, Lredis/clients/jedis/ShardedJedisPipeline;->results:Ljava/util/List;

    new-instance v1, Lredis/clients/jedis/ShardedJedisPipeline$FutureResult;

    invoke-direct {v1, p1}, Lredis/clients/jedis/ShardedJedisPipeline$FutureResult;-><init>(Lredis/clients/jedis/Client;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p1
.end method

.method protected getClient([B)Lredis/clients/jedis/Client;
    .locals 2

    .line 80
    iget-object v0, p0, Lredis/clients/jedis/ShardedJedisPipeline;->jedis:Lredis/clients/jedis/BinaryShardedJedis;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryShardedJedis;->getShard([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/Jedis;

    invoke-virtual {p1}, Lredis/clients/jedis/Jedis;->getClient()Lredis/clients/jedis/Client;

    move-result-object p1

    .line 81
    iget-object v0, p0, Lredis/clients/jedis/ShardedJedisPipeline;->clients:Ljava/util/Queue;

    invoke-interface {v0, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 82
    iget-object v0, p0, Lredis/clients/jedis/ShardedJedisPipeline;->results:Ljava/util/List;

    new-instance v1, Lredis/clients/jedis/ShardedJedisPipeline$FutureResult;

    invoke-direct {v1, p1}, Lredis/clients/jedis/ShardedJedisPipeline$FutureResult;-><init>(Lredis/clients/jedis/Client;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p1
.end method

.method public getResults()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 30
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 31
    iget-object v1, p0, Lredis/clients/jedis/ShardedJedisPipeline;->results:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lredis/clients/jedis/ShardedJedisPipeline$FutureResult;

    .line 32
    invoke-virtual {v2}, Lredis/clients/jedis/ShardedJedisPipeline$FutureResult;->get()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public setShardedJedis(Lredis/clients/jedis/BinaryShardedJedis;)V
    .locals 0

    .line 26
    iput-object p1, p0, Lredis/clients/jedis/ShardedJedisPipeline;->jedis:Lredis/clients/jedis/BinaryShardedJedis;

    return-void
.end method

.method public sync()V
    .locals 2

    .line 43
    iget-object v0, p0, Lredis/clients/jedis/ShardedJedisPipeline;->clients:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lredis/clients/jedis/Client;

    .line 44
    invoke-virtual {v1}, Lredis/clients/jedis/Client;->getOne()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v1}, Lredis/clients/jedis/ShardedJedisPipeline;->generateResponse(Ljava/lang/Object;)Lredis/clients/jedis/Response;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public syncAndReturnAll()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 56
    iget-object v1, p0, Lredis/clients/jedis/ShardedJedisPipeline;->clients:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lredis/clients/jedis/Client;

    .line 57
    invoke-virtual {v2}, Lredis/clients/jedis/Client;->getOne()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2}, Lredis/clients/jedis/ShardedJedisPipeline;->generateResponse(Ljava/lang/Object;)Lredis/clients/jedis/Response;

    move-result-object v2

    invoke-virtual {v2}, Lredis/clients/jedis/Response;->get()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method
