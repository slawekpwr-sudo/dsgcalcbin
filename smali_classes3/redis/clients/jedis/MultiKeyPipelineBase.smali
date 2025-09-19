.class public abstract Lredis/clients/jedis/MultiKeyPipelineBase;
.super Lredis/clients/jedis/PipelineBase;
.source "MultiKeyPipelineBase.java"

# interfaces
.implements Lredis/clients/jedis/BasicRedisPipeline;
.implements Lredis/clients/jedis/MultiKeyBinaryRedisPipeline;
.implements Lredis/clients/jedis/MultiKeyCommandsPipeline;
.implements Lredis/clients/jedis/ClusterPipeline;
.implements Lredis/clients/jedis/BinaryScriptingCommandsPipeline;


# instance fields
.field protected client:Lredis/clients/jedis/Client;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 7
    invoke-direct {p0}, Lredis/clients/jedis/PipelineBase;-><init>()V

    const/4 v0, 0x0

    .line 11
    iput-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    return-void
.end method


# virtual methods
.method public bgrewriteaof()Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 294
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->bgrewriteaof()V

    .line 295
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    return-object v0
.end method

.method public bgsave()Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 299
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->bgsave()V

    .line 300
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    return-object v0
.end method

.method public varargs bitop(Lredis/clients/jedis/BitOP;Ljava/lang/String;[Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lredis/clients/jedis/BitOP;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 412
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->bitop(Lredis/clients/jedis/BitOP;Ljava/lang/String;[Ljava/lang/String;)V

    .line 413
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs bitop(Lredis/clients/jedis/BitOP;[B[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lredis/clients/jedis/BitOP;",
            "[B[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 407
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->bitop(Lredis/clients/jedis/BitOP;[B[[B)V

    .line 408
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs blpop(I[Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 29
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->blpop(I[Ljava/lang/String;)V

    .line 30
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs blpop(I[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 59
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->blpop(I[[B)V

    .line 60
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs blpop([Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 24
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->blpop([Ljava/lang/String;)V

    .line 25
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs blpop([[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "[B>;>;"
        }
    .end annotation

    .line 54
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->blpop([[B)V

    .line 55
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs blpopMap(I[Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 34
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->blpop(I[Ljava/lang/String;)V

    .line 35
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_MAP:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs brpop(I[Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 19
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->brpop(I[Ljava/lang/String;)V

    .line 20
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs brpop(I[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 44
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->brpop(I[[B)V

    .line 45
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs brpop([Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 14
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->brpop([Ljava/lang/String;)V

    .line 15
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs brpop([[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "[B>;>;"
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->brpop([[B)V

    .line 40
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs brpopMap(I[Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 49
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->blpop(I[Ljava/lang/String;)V

    .line 50
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_MAP:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public brpoplpush(Ljava/lang/String;Ljava/lang/String;I)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 314
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->brpoplpush(Ljava/lang/String;Ljava/lang/String;I)V

    .line 315
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public brpoplpush([B[BI)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[BI)",
            "Lredis/clients/jedis/Response<",
            "[B>;"
        }
    .end annotation

    .line 319
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->brpoplpush([B[BI)V

    .line 320
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs clusterAddSlots([I)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 427
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->clusterAddSlots([I)V

    .line 428
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs clusterDelSlots([I)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 432
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->clusterDelSlots([I)V

    .line 433
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public clusterGetKeysInSlot(II)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 442
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->clusterGetKeysInSlot(II)V

    .line 443
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public clusterInfo()Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 437
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->clusterInfo()V

    .line 438
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    return-object v0
.end method

.method public clusterMeet(Ljava/lang/String;I)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 422
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->clusterMeet(Ljava/lang/String;I)V

    .line 423
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public clusterNodes()Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 417
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->clusterNodes()V

    .line 418
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    return-object v0
.end method

.method public clusterSetSlotImporting(ILjava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 457
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->clusterSetSlotImporting(ILjava/lang/String;)V

    .line 458
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public clusterSetSlotMigrating(ILjava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 452
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->clusterSetSlotMigrating(ILjava/lang/String;)V

    .line 453
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public clusterSetSlotNode(ILjava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 447
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->clusterSetSlotNode(ILjava/lang/String;)V

    .line 448
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public configGet(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 304
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->configGet(Ljava/lang/String;)V

    .line 305
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public configResetStat()Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 324
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->configResetStat()V

    .line 325
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    return-object v0
.end method

.method public configSet(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 309
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->configSet(Ljava/lang/String;Ljava/lang/String;)V

    .line 310
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public dbSize()Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 384
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->dbSize()V

    .line 385
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    return-object v0
.end method

.method public varargs del([Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->del([Ljava/lang/String;)V

    .line 65
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs del([[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->del([[B)V

    .line 70
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public eval([B)Lredis/clients/jedis/Response;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [[B

    .line 462
    invoke-virtual {p0, p1, v0, v1}, Lredis/clients/jedis/MultiKeyPipelineBase;->eval([BI[[B)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs eval([BI[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 476
    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->eval([BI[[B)V

    .line 477
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->EVAL_BINARY_RESULT:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public eval([BLjava/util/List;Ljava/util/List;)Lredis/clients/jedis/Response;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/List<",
            "[B>;",
            "Ljava/util/List<",
            "[B>;)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 471
    invoke-static {p2, p3}, Lredis/clients/jedis/BinaryJedis;->getParamsWithBinary(Ljava/util/List;Ljava/util/List;)[[B

    move-result-object p3

    .line 472
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/MultiKeyPipelineBase;->eval([BI[[B)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs eval([B[B[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 466
    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->eval([B[B[[B)V

    .line 467
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->EVAL_BINARY_RESULT:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public evalsha([B)Lredis/clients/jedis/Response;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [[B

    .line 481
    invoke-virtual {p0, p1, v0, v1}, Lredis/clients/jedis/MultiKeyPipelineBase;->evalsha([BI[[B)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs evalsha([BI[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 490
    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->evalsha([BI[[B)V

    .line 491
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->EVAL_BINARY_RESULT:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public evalsha([BLjava/util/List;Ljava/util/List;)Lredis/clients/jedis/Response;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/List<",
            "[B>;",
            "Ljava/util/List<",
            "[B>;)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 485
    invoke-static {p2, p3}, Lredis/clients/jedis/BinaryJedis;->getParamsWithBinary(Ljava/util/List;Ljava/util/List;)[[B

    move-result-object p3

    .line 486
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/MultiKeyPipelineBase;->evalsha([BI[[B)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs exists([Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->exists([Ljava/lang/String;)V

    .line 75
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs exists([[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->exists([[B)V

    .line 80
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public flushAll()Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 364
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->flushAll()V

    .line 365
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    return-object v0
.end method

.method public flushDB()Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 359
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->flushDB()V

    .line 360
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    return-object v0
.end method

.method public info()Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 369
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->info()V

    .line 370
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    return-object v0
.end method

.method public info(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 374
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->info(Ljava/lang/String;)V

    .line 375
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public keys(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 84
    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->keys(Ljava/lang/String;)V

    .line 85
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_SET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public keys([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "[B>;>;"
        }
    .end annotation

    .line 89
    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->keys([B)V

    .line 90
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public lastsave()Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 334
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->lastsave()V

    .line 335
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    return-object v0
.end method

.method public varargs mget([Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 94
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->mget([Ljava/lang/String;)V

    .line 95
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs mget([[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "[B>;>;"
        }
    .end annotation

    .line 99
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->mget([[B)V

    .line 100
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs mset([Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 104
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->mset([Ljava/lang/String;)V

    .line 105
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs mset([[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 109
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->mset([[B)V

    .line 110
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs msetnx([Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 114
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->msetnx([Ljava/lang/String;)V

    .line 115
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs msetnx([[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 119
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->msetnx([[B)V

    .line 120
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs pfcount([Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 508
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->pfcount([Ljava/lang/String;)V

    .line 509
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs pfcount([[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 514
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->pfcount([[B)V

    .line 515
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs pfmerge(Ljava/lang/String;[Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 502
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->pfmerge(Ljava/lang/String;[Ljava/lang/String;)V

    .line 503
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs pfmerge([B[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 496
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->pfmerge([B[[B)V

    .line 497
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public ping()Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 394
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->ping()V

    .line 395
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    return-object v0
.end method

.method public publish(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 339
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->publish(Ljava/lang/String;Ljava/lang/String;)V

    .line 340
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public publish([B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 344
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->publish([B[B)V

    .line 345
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public randomKey()Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 349
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->randomKey()V

    .line 350
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    return-object v0
.end method

.method public randomKeyBinary()Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lredis/clients/jedis/Response<",
            "[B>;"
        }
    .end annotation

    .line 354
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->randomKey()V

    .line 355
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    return-object v0
.end method

.method public rename(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 124
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->rename(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public rename([B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 129
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->rename([B[B)V

    .line 130
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public renamenx(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 134
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->renamenx(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public renamenx([B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 139
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->renamenx([B[B)V

    .line 140
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public rpoplpush(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 144
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->rpoplpush(Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public rpoplpush([B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/Response<",
            "[B>;"
        }
    .end annotation

    .line 149
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->rpoplpush([B[B)V

    .line 150
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public save()Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 329
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->save()V

    .line 330
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    return-object v0
.end method

.method public varargs sdiff([Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 154
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->sdiff([Ljava/lang/String;)V

    .line 155
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_SET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs sdiff([[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "[B>;>;"
        }
    .end annotation

    .line 159
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->sdiff([[B)V

    .line 160
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs sdiffstore(Ljava/lang/String;[Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 164
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sdiffstore(Ljava/lang/String;[Ljava/lang/String;)V

    .line 165
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs sdiffstore([B[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 169
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sdiffstore([B[[B)V

    .line 170
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public select(I)Lredis/clients/jedis/Response;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 399
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->select(I)V

    .line 400
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    .line 401
    iget-object v1, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    int-to-long v2, p1

    invoke-virtual {v1, v2, v3}, Lredis/clients/jedis/Client;->setDb(J)V

    return-object v0
.end method

.method public shutdown()Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 389
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->shutdown()V

    .line 390
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    return-object v0
.end method

.method public varargs sinter([Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 174
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->sinter([Ljava/lang/String;)V

    .line 175
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_SET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs sinter([[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "[B>;>;"
        }
    .end annotation

    .line 179
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->sinter([[B)V

    .line 180
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs sinterstore(Ljava/lang/String;[Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 184
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sinterstore(Ljava/lang/String;[Ljava/lang/String;)V

    .line 185
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs sinterstore([B[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 189
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sinterstore([B[[B)V

    .line 190
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public smove(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 194
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->smove(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public smove([B[B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 199
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->smove([B[B[B)V

    .line 200
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public sort(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 214
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sort(Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public sort(Ljava/lang/String;Lredis/clients/jedis/SortingParams;Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/SortingParams;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 204
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->sort(Ljava/lang/String;Lredis/clients/jedis/SortingParams;Ljava/lang/String;)V

    .line 205
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public sort([BLredis/clients/jedis/SortingParams;[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Lredis/clients/jedis/SortingParams;",
            "[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 209
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->sort([BLredis/clients/jedis/SortingParams;[B)V

    .line 210
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public sort([B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 219
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sort([B[B)V

    .line 220
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs sunion([Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 224
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->sunion([Ljava/lang/String;)V

    .line 225
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_SET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs sunion([[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "[B>;>;"
        }
    .end annotation

    .line 229
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->sunion([[B)V

    .line 230
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs sunionstore(Ljava/lang/String;[Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 234
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sunionstore(Ljava/lang/String;[Ljava/lang/String;)V

    .line 235
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs sunionstore([B[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 239
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sunionstore([B[[B)V

    .line 240
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public time()Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 379
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->time()V

    .line 380
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->STRING_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    return-object v0
.end method

.method public varargs watch([Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 244
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->watch([Ljava/lang/String;)V

    .line 245
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs watch([[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 249
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->watch([[B)V

    .line 250
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs zinterstore(Ljava/lang/String;Lredis/clients/jedis/ZParams;[Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/ZParams;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 264
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zinterstore(Ljava/lang/String;Lredis/clients/jedis/ZParams;[Ljava/lang/String;)V

    .line 265
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs zinterstore(Ljava/lang/String;[Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 254
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zinterstore(Ljava/lang/String;[Ljava/lang/String;)V

    .line 255
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs zinterstore([BLredis/clients/jedis/ZParams;[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Lredis/clients/jedis/ZParams;",
            "[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 269
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zinterstore([BLredis/clients/jedis/ZParams;[[B)V

    .line 270
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs zinterstore([B[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 259
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zinterstore([B[[B)V

    .line 260
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs zunionstore(Ljava/lang/String;Lredis/clients/jedis/ZParams;[Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/ZParams;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 284
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zunionstore(Ljava/lang/String;Lredis/clients/jedis/ZParams;[Ljava/lang/String;)V

    .line 285
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs zunionstore(Ljava/lang/String;[Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 274
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zunionstore(Ljava/lang/String;[Ljava/lang/String;)V

    .line 275
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs zunionstore([BLredis/clients/jedis/ZParams;[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Lredis/clients/jedis/ZParams;",
            "[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 289
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zunionstore([BLredis/clients/jedis/ZParams;[[B)V

    .line 290
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs zunionstore([B[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 279
    iget-object v0, p0, Lredis/clients/jedis/MultiKeyPipelineBase;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zunionstore([B[[B)V

    .line 280
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method
