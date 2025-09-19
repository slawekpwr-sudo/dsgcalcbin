.class public Lredis/clients/jedis/Transaction;
.super Lredis/clients/jedis/MultiKeyPipelineBase;
.source "Transaction.java"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field protected inTransaction:Z


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Lredis/clients/jedis/MultiKeyPipelineBase;-><init>()V

    const/4 v0, 0x1

    .line 16
    iput-boolean v0, p0, Lredis/clients/jedis/Transaction;->inTransaction:Z

    return-void
.end method

.method public constructor <init>(Lredis/clients/jedis/Client;)V
    .locals 1

    .line 22
    invoke-direct {p0}, Lredis/clients/jedis/MultiKeyPipelineBase;-><init>()V

    const/4 v0, 0x1

    .line 16
    iput-boolean v0, p0, Lredis/clients/jedis/Transaction;->inTransaction:Z

    .line 23
    iput-object p1, p0, Lredis/clients/jedis/Transaction;->client:Lredis/clients/jedis/Client;

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 37
    iget-boolean v0, p0, Lredis/clients/jedis/Transaction;->inTransaction:Z

    if-eqz v0, :cond_0

    .line 38
    invoke-virtual {p0}, Lredis/clients/jedis/Transaction;->discard()Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    invoke-virtual {p0}, Lredis/clients/jedis/Transaction;->clear()V

    return-void
.end method

.method public discard()Ljava/lang/String;
    .locals 2

    .line 79
    iget-object v0, p0, Lredis/clients/jedis/Transaction;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->discard()V

    .line 80
    iget-object v0, p0, Lredis/clients/jedis/Transaction;->client:Lredis/clients/jedis/Client;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lredis/clients/jedis/Client;->getAll(I)Ljava/util/List;

    const/4 v0, 0x0

    .line 81
    iput-boolean v0, p0, Lredis/clients/jedis/Transaction;->inTransaction:Z

    .line 82
    invoke-virtual {p0}, Lredis/clients/jedis/Transaction;->clean()V

    .line 83
    iget-object v0, p0, Lredis/clients/jedis/Transaction;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public exec()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 43
    iget-object v0, p0, Lredis/clients/jedis/Transaction;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->exec()V

    .line 44
    iget-object v0, p0, Lredis/clients/jedis/Transaction;->client:Lredis/clients/jedis/Client;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lredis/clients/jedis/Client;->getAll(I)Ljava/util/List;

    const/4 v0, 0x0

    .line 45
    iput-boolean v0, p0, Lredis/clients/jedis/Transaction;->inTransaction:Z

    .line 47
    iget-object v0, p0, Lredis/clients/jedis/Transaction;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    .line 49
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 51
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 52
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 54
    :try_start_0
    invoke-virtual {p0, v2}, Lredis/clients/jedis/Transaction;->generateResponse(Ljava/lang/Object;)Lredis/clients/jedis/Response;

    move-result-object v2

    invoke-virtual {v2}, Lredis/clients/jedis/Response;->get()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lredis/clients/jedis/exceptions/JedisDataException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 56
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public execGetResponse()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lredis/clients/jedis/Response<",
            "*>;>;"
        }
    .end annotation

    .line 63
    iget-object v0, p0, Lredis/clients/jedis/Transaction;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->exec()V

    .line 64
    iget-object v0, p0, Lredis/clients/jedis/Transaction;->client:Lredis/clients/jedis/Client;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lredis/clients/jedis/Client;->getAll(I)Ljava/util/List;

    const/4 v0, 0x0

    .line 65
    iput-boolean v0, p0, Lredis/clients/jedis/Transaction;->inTransaction:Z

    .line 67
    iget-object v0, p0, Lredis/clients/jedis/Transaction;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    .line 69
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 71
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 72
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 73
    invoke-virtual {p0, v2}, Lredis/clients/jedis/Transaction;->generateResponse(Ljava/lang/Object;)Lredis/clients/jedis/Response;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method protected getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;
    .locals 0

    .line 28
    iget-object p1, p0, Lredis/clients/jedis/Transaction;->client:Lredis/clients/jedis/Client;

    return-object p1
.end method

.method protected getClient([B)Lredis/clients/jedis/Client;
    .locals 0

    .line 33
    iget-object p1, p0, Lredis/clients/jedis/Transaction;->client:Lredis/clients/jedis/Client;

    return-object p1
.end method
