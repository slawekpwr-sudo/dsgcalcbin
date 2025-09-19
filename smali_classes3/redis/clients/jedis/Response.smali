.class public Lredis/clients/jedis/Response;
.super Ljava/lang/Object;
.source "Response.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private builder:Lredis/clients/jedis/Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/jedis/Builder<",
            "TT;>;"
        }
    .end annotation
.end field

.field private building:Z

.field private built:Z

.field private data:Ljava/lang/Object;

.field private dependency:Lredis/clients/jedis/Response;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/jedis/Response<",
            "*>;"
        }
    .end annotation
.end field

.field protected exception:Lredis/clients/jedis/exceptions/JedisDataException;

.field protected response:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field private set:Z


# direct methods
.method public constructor <init>(Lredis/clients/jedis/Builder;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lredis/clients/jedis/Builder<",
            "TT;>;)V"
        }
    .end annotation

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 6
    iput-object v0, p0, Lredis/clients/jedis/Response;->response:Ljava/lang/Object;

    .line 7
    iput-object v0, p0, Lredis/clients/jedis/Response;->exception:Lredis/clients/jedis/exceptions/JedisDataException;

    const/4 v1, 0x0

    .line 9
    iput-boolean v1, p0, Lredis/clients/jedis/Response;->building:Z

    .line 10
    iput-boolean v1, p0, Lredis/clients/jedis/Response;->built:Z

    .line 11
    iput-boolean v1, p0, Lredis/clients/jedis/Response;->set:Z

    .line 15
    iput-object v0, p0, Lredis/clients/jedis/Response;->dependency:Lredis/clients/jedis/Response;

    .line 18
    iput-object p1, p0, Lredis/clients/jedis/Response;->builder:Lredis/clients/jedis/Builder;

    return-void
.end method

.method private build()V
    .locals 4

    .line 51
    iget-boolean v0, p0, Lredis/clients/jedis/Response;->building:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 55
    iput-boolean v0, p0, Lredis/clients/jedis/Response;->building:Z

    const/4 v1, 0x0

    .line 57
    :try_start_0
    iget-object v2, p0, Lredis/clients/jedis/Response;->data:Ljava/lang/Object;

    if-eqz v2, :cond_2

    .line 58
    iget-object v2, p0, Lredis/clients/jedis/Response;->data:Ljava/lang/Object;

    instance-of v2, v2, Lredis/clients/jedis/exceptions/JedisDataException;

    if-eqz v2, :cond_1

    .line 59
    iget-object v2, p0, Lredis/clients/jedis/Response;->data:Ljava/lang/Object;

    check-cast v2, Lredis/clients/jedis/exceptions/JedisDataException;

    iput-object v2, p0, Lredis/clients/jedis/Response;->exception:Lredis/clients/jedis/exceptions/JedisDataException;

    goto :goto_0

    .line 61
    :cond_1
    iget-object v2, p0, Lredis/clients/jedis/Response;->builder:Lredis/clients/jedis/Builder;

    iget-object v3, p0, Lredis/clients/jedis/Response;->data:Ljava/lang/Object;

    invoke-virtual {v2, v3}, Lredis/clients/jedis/Builder;->build(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, p0, Lredis/clients/jedis/Response;->response:Ljava/lang/Object;

    :cond_2
    :goto_0
    const/4 v2, 0x0

    .line 65
    iput-object v2, p0, Lredis/clients/jedis/Response;->data:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 67
    iput-boolean v1, p0, Lredis/clients/jedis/Response;->building:Z

    .line 68
    iput-boolean v0, p0, Lredis/clients/jedis/Response;->built:Z

    return-void

    :catchall_0
    move-exception v2

    .line 67
    iput-boolean v1, p0, Lredis/clients/jedis/Response;->building:Z

    .line 68
    iput-boolean v0, p0, Lredis/clients/jedis/Response;->built:Z

    throw v2
.end method


# virtual methods
.method public get()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 29
    iget-object v0, p0, Lredis/clients/jedis/Response;->dependency:Lredis/clients/jedis/Response;

    if-eqz v0, :cond_0

    iget-boolean v1, v0, Lredis/clients/jedis/Response;->set:Z

    if-eqz v1, :cond_0

    iget-boolean v1, v0, Lredis/clients/jedis/Response;->built:Z

    if-nez v1, :cond_0

    .line 30
    invoke-direct {v0}, Lredis/clients/jedis/Response;->build()V

    .line 32
    :cond_0
    iget-boolean v0, p0, Lredis/clients/jedis/Response;->set:Z

    if-eqz v0, :cond_3

    .line 36
    iget-boolean v0, p0, Lredis/clients/jedis/Response;->built:Z

    if-nez v0, :cond_1

    .line 37
    invoke-direct {p0}, Lredis/clients/jedis/Response;->build()V

    .line 39
    :cond_1
    iget-object v0, p0, Lredis/clients/jedis/Response;->exception:Lredis/clients/jedis/exceptions/JedisDataException;

    if-nez v0, :cond_2

    .line 42
    iget-object v0, p0, Lredis/clients/jedis/Response;->response:Ljava/lang/Object;

    return-object v0

    .line 40
    :cond_2
    throw v0

    .line 33
    :cond_3
    new-instance v0, Lredis/clients/jedis/exceptions/JedisDataException;

    const-string v1, "Please close pipeline or multi block before calling this method."

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisDataException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public set(Ljava/lang/Object;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lredis/clients/jedis/Response;->data:Ljava/lang/Object;

    const/4 p1, 0x1

    .line 23
    iput-boolean p1, p0, Lredis/clients/jedis/Response;->set:Z

    return-void
.end method

.method public setDependency(Lredis/clients/jedis/Response;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lredis/clients/jedis/Response<",
            "*>;)V"
        }
    .end annotation

    .line 46
    iput-object p1, p0, Lredis/clients/jedis/Response;->dependency:Lredis/clients/jedis/Response;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Response "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lredis/clients/jedis/Response;->builder:Lredis/clients/jedis/Builder;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
