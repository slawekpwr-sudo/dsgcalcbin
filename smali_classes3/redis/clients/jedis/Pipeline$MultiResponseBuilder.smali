.class Lredis/clients/jedis/Pipeline$MultiResponseBuilder;
.super Lredis/clients/jedis/Builder;
.source "Pipeline.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lredis/clients/jedis/Pipeline;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MultiResponseBuilder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/jedis/Builder<",
        "Ljava/util/List<",
        "Ljava/lang/Object;",
        ">;>;"
    }
.end annotation


# instance fields
.field private responses:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lredis/clients/jedis/Response<",
            "*>;>;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lredis/clients/jedis/Pipeline;


# direct methods
.method private constructor <init>(Lredis/clients/jedis/Pipeline;)V
    .locals 0

    .line 14
    iput-object p1, p0, Lredis/clients/jedis/Pipeline$MultiResponseBuilder;->this$0:Lredis/clients/jedis/Pipeline;

    invoke-direct {p0}, Lredis/clients/jedis/Builder;-><init>()V

    .line 15
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lredis/clients/jedis/Pipeline$MultiResponseBuilder;->responses:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lredis/clients/jedis/Pipeline;Lredis/clients/jedis/Pipeline$1;)V
    .locals 0

    .line 14
    invoke-direct {p0, p1}, Lredis/clients/jedis/Pipeline$MultiResponseBuilder;-><init>(Lredis/clients/jedis/Pipeline;)V

    return-void
.end method


# virtual methods
.method public addResponse(Lredis/clients/jedis/Response;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lredis/clients/jedis/Response<",
            "*>;)V"
        }
    .end annotation

    .line 49
    iget-object v0, p0, Lredis/clients/jedis/Pipeline$MultiResponseBuilder;->responses:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public bridge synthetic build(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 14
    invoke-virtual {p0, p1}, Lredis/clients/jedis/Pipeline$MultiResponseBuilder;->build(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public build(Ljava/lang/Object;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 20
    check-cast p1, Ljava/util/List;

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 23
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    iget-object v2, p0, Lredis/clients/jedis/Pipeline$MultiResponseBuilder;->responses:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ne v1, v2, :cond_1

    const/4 v1, 0x0

    .line 28
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 29
    iget-object v2, p0, Lredis/clients/jedis/Pipeline$MultiResponseBuilder;->responses:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lredis/clients/jedis/Response;

    .line 30
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Lredis/clients/jedis/Response;->set(Ljava/lang/Object;)V

    .line 33
    :try_start_0
    invoke-virtual {v2}, Lredis/clients/jedis/Response;->get()Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catch Lredis/clients/jedis/exceptions/JedisDataException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 37
    :goto_1
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0

    .line 24
    :cond_1
    new-instance v0, Lredis/clients/jedis/exceptions/JedisDataException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Expected data size "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lredis/clients/jedis/Pipeline$MultiResponseBuilder;->responses:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " but was "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lredis/clients/jedis/exceptions/JedisDataException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setResponseDependency(Lredis/clients/jedis/Response;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lredis/clients/jedis/Response<",
            "*>;)V"
        }
    .end annotation

    .line 43
    iget-object v0, p0, Lredis/clients/jedis/Pipeline$MultiResponseBuilder;->responses:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lredis/clients/jedis/Response;

    .line 44
    invoke-virtual {v1, p1}, Lredis/clients/jedis/Response;->setDependency(Lredis/clients/jedis/Response;)V

    goto :goto_0

    :cond_0
    return-void
.end method
