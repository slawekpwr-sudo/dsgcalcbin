.class public Lredis/clients/jedis/Pipeline;
.super Lredis/clients/jedis/MultiKeyPipelineBase;
.source "Pipeline.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lredis/clients/jedis/Pipeline$MultiResponseBuilder;
    }
.end annotation


# instance fields
.field private currentMulti:Lredis/clients/jedis/Pipeline$MultiResponseBuilder;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Lredis/clients/jedis/MultiKeyPipelineBase;-><init>()V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 81
    invoke-virtual {p0}, Lredis/clients/jedis/Pipeline;->isInMulti()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 82
    invoke-virtual {p0}, Lredis/clients/jedis/Pipeline;->discard()Lredis/clients/jedis/Response;

    .line 85
    :cond_0
    invoke-virtual {p0}, Lredis/clients/jedis/Pipeline;->sync()V

    return-void
.end method

.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 160
    invoke-virtual {p0}, Lredis/clients/jedis/Pipeline;->clear()V

    return-void
.end method

.method public discard()Lredis/clients/jedis/Response;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 131
    iget-object v0, p0, Lredis/clients/jedis/Pipeline;->currentMulti:Lredis/clients/jedis/Pipeline$MultiResponseBuilder;

    if-eqz v0, :cond_0

    .line 133
    iget-object v0, p0, Lredis/clients/jedis/Pipeline;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->discard()V

    const/4 v0, 0x0

    .line 134
    iput-object v0, p0, Lredis/clients/jedis/Pipeline;->currentMulti:Lredis/clients/jedis/Pipeline$MultiResponseBuilder;

    .line 135
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/Pipeline;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    return-object v0

    .line 131
    :cond_0
    new-instance v0, Lredis/clients/jedis/exceptions/JedisDataException;

    const-string v1, "DISCARD without MULTI"

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisDataException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public exec()Lredis/clients/jedis/Response;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .line 139
    iget-object v0, p0, Lredis/clients/jedis/Pipeline;->currentMulti:Lredis/clients/jedis/Pipeline$MultiResponseBuilder;

    if-eqz v0, :cond_0

    .line 141
    iget-object v0, p0, Lredis/clients/jedis/Pipeline;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->exec()V

    .line 142
    iget-object v0, p0, Lredis/clients/jedis/Pipeline;->currentMulti:Lredis/clients/jedis/Pipeline$MultiResponseBuilder;

    invoke-super {p0, v0}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    .line 143
    iget-object v1, p0, Lredis/clients/jedis/Pipeline;->currentMulti:Lredis/clients/jedis/Pipeline$MultiResponseBuilder;

    invoke-virtual {v1, v0}, Lredis/clients/jedis/Pipeline$MultiResponseBuilder;->setResponseDependency(Lredis/clients/jedis/Response;)V

    const/4 v1, 0x0

    .line 144
    iput-object v1, p0, Lredis/clients/jedis/Pipeline;->currentMulti:Lredis/clients/jedis/Pipeline$MultiResponseBuilder;

    return-object v0

    .line 139
    :cond_0
    new-instance v0, Lredis/clients/jedis/exceptions/JedisDataException;

    const-string v1, "EXEC without MULTI"

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisDataException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;
    .locals 0

    .line 77
    iget-object p1, p0, Lredis/clients/jedis/Pipeline;->client:Lredis/clients/jedis/Client;

    return-object p1
.end method

.method protected getClient([B)Lredis/clients/jedis/Client;
    .locals 0

    .line 72
    iget-object p1, p0, Lredis/clients/jedis/Pipeline;->client:Lredis/clients/jedis/Client;

    return-object p1
.end method

.method protected getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lredis/clients/jedis/Builder<",
            "TT;>;)",
            "Lredis/clients/jedis/Response<",
            "TT;>;"
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lredis/clients/jedis/Pipeline;->currentMulti:Lredis/clients/jedis/Pipeline$MultiResponseBuilder;

    if-eqz v0, :cond_0

    .line 56
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-super {p0, v0}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    .line 58
    new-instance v0, Lredis/clients/jedis/Response;

    invoke-direct {v0, p1}, Lredis/clients/jedis/Response;-><init>(Lredis/clients/jedis/Builder;)V

    .line 59
    iget-object p1, p0, Lredis/clients/jedis/Pipeline;->currentMulti:Lredis/clients/jedis/Pipeline$MultiResponseBuilder;

    invoke-virtual {p1, v0}, Lredis/clients/jedis/Pipeline$MultiResponseBuilder;->addResponse(Lredis/clients/jedis/Response;)V

    return-object v0

    .line 62
    :cond_0
    invoke-super {p0, p1}, Lredis/clients/jedis/MultiKeyPipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public isInMulti()Z
    .locals 1

    .line 89
    iget-object v0, p0, Lredis/clients/jedis/Pipeline;->currentMulti:Lredis/clients/jedis/Pipeline$MultiResponseBuilder;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public multi()Lredis/clients/jedis/Response;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 149
    iget-object v0, p0, Lredis/clients/jedis/Pipeline;->currentMulti:Lredis/clients/jedis/Pipeline$MultiResponseBuilder;

    if-nez v0, :cond_0

    .line 151
    iget-object v0, p0, Lredis/clients/jedis/Pipeline;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->multi()V

    .line 152
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/Pipeline;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    .line 154
    new-instance v1, Lredis/clients/jedis/Pipeline$MultiResponseBuilder;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lredis/clients/jedis/Pipeline$MultiResponseBuilder;-><init>(Lredis/clients/jedis/Pipeline;Lredis/clients/jedis/Pipeline$1;)V

    iput-object v1, p0, Lredis/clients/jedis/Pipeline;->currentMulti:Lredis/clients/jedis/Pipeline$MultiResponseBuilder;

    return-object v0

    .line 149
    :cond_0
    new-instance v0, Lredis/clients/jedis/exceptions/JedisDataException;

    const-string v1, "MULTI calls can not be nested"

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisDataException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setClient(Lredis/clients/jedis/Client;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lredis/clients/jedis/Pipeline;->client:Lredis/clients/jedis/Client;

    return-void
.end method

.method public sync()V
    .locals 2

    .line 98
    invoke-virtual {p0}, Lredis/clients/jedis/Pipeline;->getPipelinedResponseLength()I

    move-result v0

    if-lez v0, :cond_0

    .line 99
    iget-object v0, p0, Lredis/clients/jedis/Pipeline;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getAll()Ljava/util/List;

    move-result-object v0

    .line 100
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 101
    invoke-virtual {p0, v1}, Lredis/clients/jedis/Pipeline;->generateResponse(Ljava/lang/Object;)Lredis/clients/jedis/Response;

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

    .line 113
    invoke-virtual {p0}, Lredis/clients/jedis/Pipeline;->getPipelinedResponseLength()I

    move-result v0

    if-lez v0, :cond_1

    .line 114
    iget-object v0, p0, Lredis/clients/jedis/Pipeline;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getAll()Ljava/util/List;

    move-result-object v0

    .line 115
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 117
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 119
    :try_start_0
    invoke-virtual {p0, v2}, Lredis/clients/jedis/Pipeline;->generateResponse(Ljava/lang/Object;)Lredis/clients/jedis/Response;

    move-result-object v2

    invoke-virtual {v2}, Lredis/clients/jedis/Response;->get()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lredis/clients/jedis/exceptions/JedisDataException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 121
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v1

    .line 126
    :cond_1
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
