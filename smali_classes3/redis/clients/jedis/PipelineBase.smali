.class public abstract Lredis/clients/jedis/PipelineBase;
.super Lredis/clients/jedis/Queable;
.source "PipelineBase.java"

# interfaces
.implements Lredis/clients/jedis/BinaryRedisPipeline;
.implements Lredis/clients/jedis/RedisPipeline;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Lredis/clients/jedis/Queable;-><init>()V

    return-void
.end method


# virtual methods
.method public append(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 21
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->append(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public append([B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 26
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->append([B[B)V

    .line 27
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public bitcount(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1138
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->bitcount(Ljava/lang/String;)V

    .line 1139
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public bitcount(Ljava/lang/String;JJ)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1143
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->bitcount(Ljava/lang/String;JJ)V

    .line 1144
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public bitcount([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1148
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->bitcount([B)V

    .line 1149
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public bitcount([BJJ)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1153
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->bitcount([BJJ)V

    .line 1154
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs bitfield(Ljava/lang/String;[Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation

    .line 1499
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->bitfield(Ljava/lang/String;[Ljava/lang/String;)V

    .line 1500
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs bitfield([B[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation

    .line 1505
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->bitfield([B[[B)V

    .line 1506
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public bitpos(Ljava/lang/String;Z)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 149
    new-instance v0, Lredis/clients/jedis/BitPosParams;

    invoke-direct {v0}, Lredis/clients/jedis/BitPosParams;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lredis/clients/jedis/PipelineBase;->bitpos(Ljava/lang/String;ZLredis/clients/jedis/BitPosParams;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public bitpos(Ljava/lang/String;ZLredis/clients/jedis/BitPosParams;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Lredis/clients/jedis/BitPosParams;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 153
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->bitpos(Ljava/lang/String;ZLredis/clients/jedis/BitPosParams;)V

    .line 154
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public bitpos([BZ)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BZ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 158
    new-instance v0, Lredis/clients/jedis/BitPosParams;

    invoke-direct {v0}, Lredis/clients/jedis/BitPosParams;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lredis/clients/jedis/PipelineBase;->bitpos([BZLredis/clients/jedis/BitPosParams;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public bitpos([BZLredis/clients/jedis/BitPosParams;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BZ",
            "Lredis/clients/jedis/BitPosParams;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 162
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->bitpos([BZLredis/clients/jedis/BitPosParams;)V

    .line 163
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public blpop(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 2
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

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 33
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object p1

    invoke-virtual {p1, v0}, Lredis/clients/jedis/Client;->blpop([Ljava/lang/String;)V

    .line 34
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public blpop([B)Lredis/clients/jedis/Response;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "[B>;>;"
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 47
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object p1

    invoke-virtual {p1, v0}, Lredis/clients/jedis/Client;->blpop([[B)V

    .line 48
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public brpop(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 2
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

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 40
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object p1

    invoke-virtual {p1, v0}, Lredis/clients/jedis/Client;->brpop([Ljava/lang/String;)V

    .line 41
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public brpop([B)Lredis/clients/jedis/Response;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "[B>;>;"
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 54
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object p1

    invoke-virtual {p1, v0}, Lredis/clients/jedis/Client;->brpop([[B)V

    .line 55
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public decr(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 59
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->decr(Ljava/lang/String;)V

    .line 60
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public decr([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 64
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->decr([B)V

    .line 65
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public decrBy(Ljava/lang/String;J)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 69
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->decrBy(Ljava/lang/String;J)V

    .line 70
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public decrBy([BJ)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 74
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->decrBy([BJ)V

    .line 75
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public del(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 79
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Lredis/clients/jedis/Client;->del([Ljava/lang/String;)V

    .line 80
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public del([B)Lredis/clients/jedis/Response;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 84
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Lredis/clients/jedis/Client;->del([[B)V

    .line 85
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public dump(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "[B>;"
        }
    .end annotation

    .line 1158
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->dump(Ljava/lang/String;)V

    .line 1159
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public dump([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "[B>;"
        }
    .end annotation

    .line 1163
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->dump([B)V

    .line 1164
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public echo(Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 89
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->echo(Ljava/lang/String;)V

    .line 90
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public echo([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "[B>;"
        }
    .end annotation

    .line 94
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->echo([B)V

    .line 95
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public eval(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 2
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

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    .line 1318
    invoke-virtual {p0, p1, v0, v1}, Lredis/clients/jedis/PipelineBase;->eval(Ljava/lang/String;I[Ljava/lang/String;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs eval(Ljava/lang/String;I[Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I[",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1327
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->eval(Ljava/lang/String;I[Ljava/lang/String;)V

    .line 1328
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public eval(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Lredis/clients/jedis/Response;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1322
    invoke-static {p2, p3}, Lredis/clients/jedis/Jedis;->getParams(Ljava/util/List;Ljava/util/List;)[Ljava/lang/String;

    move-result-object p3

    .line 1323
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/PipelineBase;->eval(Ljava/lang/String;I[Ljava/lang/String;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public evalsha(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 2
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

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    .line 1332
    invoke-virtual {p0, p1, v0, v1}, Lredis/clients/jedis/PipelineBase;->evalsha(Ljava/lang/String;I[Ljava/lang/String;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs evalsha(Ljava/lang/String;I[Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I[",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1341
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->evalsha(Ljava/lang/String;I[Ljava/lang/String;)V

    .line 1342
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public evalsha(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Lredis/clients/jedis/Response;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1336
    invoke-static {p2, p3}, Lredis/clients/jedis/Jedis;->getParams(Ljava/util/List;Ljava/util/List;)[Ljava/lang/String;

    move-result-object p3

    .line 1337
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/PipelineBase;->evalsha(Ljava/lang/String;I[Ljava/lang/String;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public exists(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 99
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->exists(Ljava/lang/String;)V

    .line 100
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BOOLEAN:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public exists([B)Lredis/clients/jedis/Response;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 104
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Lredis/clients/jedis/Client;->exists([[B)V

    .line 105
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BOOLEAN:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public expire(Ljava/lang/String;I)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 109
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->expire(Ljava/lang/String;I)V

    .line 110
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public expire([BI)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 114
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->expire([BI)V

    .line 115
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public expireAt(Ljava/lang/String;J)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 119
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->expireAt(Ljava/lang/String;J)V

    .line 120
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public expireAt([BJ)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 124
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->expireAt([BJ)V

    .line 125
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public geoadd(Ljava/lang/String;DDLjava/lang/String;)Lredis/clients/jedis/Response;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DD",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1383
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lredis/clients/jedis/Client;->geoadd(Ljava/lang/String;DDLjava/lang/String;)V

    .line 1384
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public geoadd(Ljava/lang/String;Ljava/util/Map;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/GeoCoordinate;",
            ">;)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1389
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->geoadd(Ljava/lang/String;Ljava/util/Map;)V

    .line 1390
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public geoadd([BDD[B)Lredis/clients/jedis/Response;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDD[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1371
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lredis/clients/jedis/Client;->geoadd([BDD[B)V

    .line 1372
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public geoadd([BLjava/util/Map;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "[B",
            "Lredis/clients/jedis/GeoCoordinate;",
            ">;)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1377
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->geoadd([BLjava/util/Map;)V

    .line 1378
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public geodist(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 1407
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->geodist(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1408
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->DOUBLE:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public geodist(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/GeoUnit;)Lredis/clients/jedis/Response;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/GeoUnit;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 1413
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object p4

    invoke-virtual {p4, p1, p2, p3}, Lredis/clients/jedis/Client;->geodist(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1414
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->DOUBLE:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public geodist([B[B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 1395
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->geodist([B[B[B)V

    .line 1396
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->DOUBLE:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public geodist([B[B[BLredis/clients/jedis/GeoUnit;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B",
            "Lredis/clients/jedis/GeoUnit;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 1401
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->geodist([B[B[BLredis/clients/jedis/GeoUnit;)V

    .line 1402
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->DOUBLE:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs geohash(Ljava/lang/String;[Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 1425
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->geohash(Ljava/lang/String;[Ljava/lang/String;)V

    .line 1426
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs geohash([B[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "[B>;>;"
        }
    .end annotation

    .line 1419
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->geohash([B[[B)V

    .line 1420
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs geopos(Ljava/lang/String;[Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoCoordinate;",
            ">;>;"
        }
    .end annotation

    .line 1437
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->geopos(Ljava/lang/String;[Ljava/lang/String;)V

    .line 1438
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->GEO_COORDINATE_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs geopos([B[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoCoordinate;",
            ">;>;"
        }
    .end annotation

    .line 1431
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->geopos([B[[B)V

    .line 1432
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->GEO_COORDINATE_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public georadius(Ljava/lang/String;DDDLredis/clients/jedis/GeoUnit;)Lredis/clients/jedis/Response;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DDD",
            "Lredis/clients/jedis/GeoUnit;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;>;"
        }
    .end annotation

    .line 1458
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move-wide v6, p6

    move-object/from16 v8, p8

    invoke-virtual/range {v0 .. v8}, Lredis/clients/jedis/Client;->georadius(Ljava/lang/String;DDDLredis/clients/jedis/GeoUnit;)V

    .line 1459
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->GEORADIUS_WITH_PARAMS_RESULT:Lredis/clients/jedis/Builder;

    move-object v1, p0

    invoke-virtual {p0, v0}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    return-object v0
.end method

.method public georadius(Ljava/lang/String;DDDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)Lredis/clients/jedis/Response;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DDD",
            "Lredis/clients/jedis/GeoUnit;",
            "Lredis/clients/jedis/params/geo/GeoRadiusParam;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;>;"
        }
    .end annotation

    .line 1465
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move-wide/from16 v6, p6

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    invoke-virtual/range {v0 .. v9}, Lredis/clients/jedis/Client;->georadius(Ljava/lang/String;DDDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)V

    .line 1466
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->GEORADIUS_WITH_PARAMS_RESULT:Lredis/clients/jedis/Builder;

    move-object v1, p0

    invoke-virtual {p0, v0}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    return-object v0
.end method

.method public georadius([BDDDLredis/clients/jedis/GeoUnit;)Lredis/clients/jedis/Response;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDD",
            "Lredis/clients/jedis/GeoUnit;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;>;"
        }
    .end annotation

    .line 1444
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move-wide v6, p6

    move-object/from16 v8, p8

    invoke-virtual/range {v0 .. v8}, Lredis/clients/jedis/Client;->georadius([BDDDLredis/clients/jedis/GeoUnit;)V

    .line 1445
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->GEORADIUS_WITH_PARAMS_RESULT:Lredis/clients/jedis/Builder;

    move-object v1, p0

    invoke-virtual {p0, v0}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    return-object v0
.end method

.method public georadius([BDDDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)Lredis/clients/jedis/Response;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDD",
            "Lredis/clients/jedis/GeoUnit;",
            "Lredis/clients/jedis/params/geo/GeoRadiusParam;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;>;"
        }
    .end annotation

    .line 1451
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move-wide/from16 v6, p6

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    invoke-virtual/range {v0 .. v9}, Lredis/clients/jedis/Client;->georadius([BDDDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)V

    .line 1452
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->GEORADIUS_WITH_PARAMS_RESULT:Lredis/clients/jedis/Builder;

    move-object v1, p0

    invoke-virtual {p0, v0}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object v0

    return-object v0
.end method

.method public georadiusByMember(Ljava/lang/String;Ljava/lang/String;DLredis/clients/jedis/GeoUnit;)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "D",
            "Lredis/clients/jedis/GeoUnit;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;>;"
        }
    .end annotation

    .line 1486
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->georadiusByMember(Ljava/lang/String;Ljava/lang/String;DLredis/clients/jedis/GeoUnit;)V

    .line 1487
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->GEORADIUS_WITH_PARAMS_RESULT:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public georadiusByMember(Ljava/lang/String;Ljava/lang/String;DLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)Lredis/clients/jedis/Response;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "D",
            "Lredis/clients/jedis/GeoUnit;",
            "Lredis/clients/jedis/params/geo/GeoRadiusParam;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;>;"
        }
    .end annotation

    .line 1493
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lredis/clients/jedis/Client;->georadiusByMember(Ljava/lang/String;Ljava/lang/String;DLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)V

    .line 1494
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->GEORADIUS_WITH_PARAMS_RESULT:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public georadiusByMember([B[BDLredis/clients/jedis/GeoUnit;)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[BD",
            "Lredis/clients/jedis/GeoUnit;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;>;"
        }
    .end annotation

    .line 1472
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->georadiusByMember([B[BDLredis/clients/jedis/GeoUnit;)V

    .line 1473
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->GEORADIUS_WITH_PARAMS_RESULT:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public georadiusByMember([B[BDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)Lredis/clients/jedis/Response;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[BD",
            "Lredis/clients/jedis/GeoUnit;",
            "Lredis/clients/jedis/params/geo/GeoRadiusParam;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;>;"
        }
    .end annotation

    .line 1479
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lredis/clients/jedis/Client;->georadiusByMember([B[BDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)V

    .line 1480
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->GEORADIUS_WITH_PARAMS_RESULT:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public get(Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 129
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->get(Ljava/lang/String;)V

    .line 130
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public get([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "[B>;"
        }
    .end annotation

    .line 134
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->get([B)V

    .line 135
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method protected abstract getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;
.end method

.method protected abstract getClient([B)Lredis/clients/jedis/Client;
.end method

.method public getSet(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 172
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->getSet(Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public getSet([B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/Response<",
            "[B>;"
        }
    .end annotation

    .line 177
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->getSet([B[B)V

    .line 178
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public getbit(Ljava/lang/String;J)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 139
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->getbit(Ljava/lang/String;J)V

    .line 140
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BOOLEAN:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public getbit([BJ)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 144
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->getbit([BJ)V

    .line 145
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BOOLEAN:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public getrange(Ljava/lang/String;JJ)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 167
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->getrange(Ljava/lang/String;JJ)V

    .line 168
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public getrange([BJJ)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 182
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->getrange([BJJ)V

    .line 183
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs hdel(Ljava/lang/String;[Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 187
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->hdel(Ljava/lang/String;[Ljava/lang/String;)V

    .line 188
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs hdel([B[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 192
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->hdel([B[[B)V

    .line 193
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public hexists(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 197
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->hexists(Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BOOLEAN:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public hexists([B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 202
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->hexists([B[B)V

    .line 203
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BOOLEAN:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public hget(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 207
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->hget(Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public hget([B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/Response<",
            "[B>;"
        }
    .end annotation

    .line 212
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->hget([B[B)V

    .line 213
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public hgetAll(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 217
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->hgetAll(Ljava/lang/String;)V

    .line 218
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_MAP:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public hgetAll([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Map<",
            "[B[B>;>;"
        }
    .end annotation

    .line 222
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->hgetAll([B)V

    .line 223
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_MAP:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public hincrBy(Ljava/lang/String;Ljava/lang/String;J)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 227
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->hincrBy(Ljava/lang/String;Ljava/lang/String;J)V

    .line 228
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public hincrBy([B[BJ)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[BJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 232
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->hincrBy([B[BJ)V

    .line 233
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public hincrByFloat(Ljava/lang/String;Ljava/lang/String;D)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "D)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 1308
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->hincrByFloat(Ljava/lang/String;Ljava/lang/String;D)V

    .line 1309
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->DOUBLE:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public hincrByFloat([B[BD)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[BD)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 1313
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->hincrByFloat([B[BD)V

    .line 1314
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->DOUBLE:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public hkeys(Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 237
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->hkeys(Ljava/lang/String;)V

    .line 238
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_SET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public hkeys([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "[B>;>;"
        }
    .end annotation

    .line 242
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->hkeys([B)V

    .line 243
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public hlen(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 247
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->hlen(Ljava/lang/String;)V

    .line 248
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public hlen([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 252
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->hlen([B)V

    .line 253
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs hmget(Ljava/lang/String;[Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 257
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->hmget(Ljava/lang/String;[Ljava/lang/String;)V

    .line 258
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs hmget([B[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "[B>;>;"
        }
    .end annotation

    .line 262
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->hmget([B[[B)V

    .line 263
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public hmset(Ljava/lang/String;Ljava/util/Map;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 267
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->hmset(Ljava/lang/String;Ljava/util/Map;)V

    .line 268
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public hmset([BLjava/util/Map;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "[B[B>;)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 272
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->hmset([BLjava/util/Map;)V

    .line 273
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public hset(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 277
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->hset(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 278
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public hset([B[B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 282
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->hset([B[B[B)V

    .line 283
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public hsetnx(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 287
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->hsetnx(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 288
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public hsetnx([B[B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 292
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->hsetnx([B[B[B)V

    .line 293
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public hvals(Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 297
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->hvals(Ljava/lang/String;)V

    .line 298
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public hvals([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "[B>;>;"
        }
    .end annotation

    .line 302
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->hvals([B)V

    .line 303
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public incr(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 307
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->incr(Ljava/lang/String;)V

    .line 308
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public incr([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 312
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->incr([B)V

    .line 313
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public incrBy(Ljava/lang/String;J)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 317
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->incrBy(Ljava/lang/String;J)V

    .line 318
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public incrBy([BJ)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 322
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->incrBy([BJ)V

    .line 323
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public incrByFloat(Ljava/lang/String;D)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "D)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 1258
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->incrByFloat(Ljava/lang/String;D)V

    .line 1259
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->DOUBLE:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public incrByFloat([BD)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BD)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 1263
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->incrByFloat([BD)V

    .line 1264
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->DOUBLE:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public lindex(Ljava/lang/String;J)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 327
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->lindex(Ljava/lang/String;J)V

    .line 328
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public lindex([BJ)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJ)",
            "Lredis/clients/jedis/Response<",
            "[B>;"
        }
    .end annotation

    .line 332
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->lindex([BJ)V

    .line 333
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public linsert(Ljava/lang/String;Lredis/clients/jedis/BinaryClient$LIST_POSITION;Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/BinaryClient$LIST_POSITION;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 337
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->linsert(Ljava/lang/String;Lredis/clients/jedis/BinaryClient$LIST_POSITION;Ljava/lang/String;Ljava/lang/String;)V

    .line 338
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public linsert([BLredis/clients/jedis/BinaryClient$LIST_POSITION;[B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Lredis/clients/jedis/BinaryClient$LIST_POSITION;",
            "[B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 342
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->linsert([BLredis/clients/jedis/BinaryClient$LIST_POSITION;[B[B)V

    .line 343
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public llen(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 347
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->llen(Ljava/lang/String;)V

    .line 348
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public llen([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 352
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->llen([B)V

    .line 353
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public lpop(Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 357
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->lpop(Ljava/lang/String;)V

    .line 358
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public lpop([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "[B>;"
        }
    .end annotation

    .line 362
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->lpop([B)V

    .line 363
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs lpush(Ljava/lang/String;[Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 367
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->lpush(Ljava/lang/String;[Ljava/lang/String;)V

    .line 368
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs lpush([B[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 372
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->lpush([B[[B)V

    .line 373
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs lpushx(Ljava/lang/String;[Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 377
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->lpushx(Ljava/lang/String;[Ljava/lang/String;)V

    .line 378
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs lpushx([B[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 382
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->lpushx([B[[B)V

    .line 383
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public lrange(Ljava/lang/String;JJ)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 387
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->lrange(Ljava/lang/String;JJ)V

    .line 388
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public lrange([BJJ)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "[B>;>;"
        }
    .end annotation

    .line 392
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->lrange([BJJ)V

    .line 393
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public lrem(Ljava/lang/String;JLjava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 397
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->lrem(Ljava/lang/String;JLjava/lang/String;)V

    .line 398
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public lrem([BJ[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJ[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 402
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->lrem([BJ[B)V

    .line 403
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public lset(Ljava/lang/String;JLjava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 407
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->lset(Ljava/lang/String;JLjava/lang/String;)V

    .line 408
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public lset([BJ[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJ[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 412
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->lset([BJ[B)V

    .line 413
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public ltrim(Ljava/lang/String;JJ)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 417
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->ltrim(Ljava/lang/String;JJ)V

    .line 418
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public ltrim([BJJ)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 422
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->ltrim([BJJ)V

    .line 423
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public migrate(Ljava/lang/String;ILjava/lang/String;II)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "II)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1168
    invoke-virtual {p0, p3}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->migrate(Ljava/lang/String;ILjava/lang/String;II)V

    .line 1169
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public migrate([BI[BII)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI[BII)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1173
    invoke-virtual {p0, p3}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->migrate([BI[BII)V

    .line 1174
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public move(Ljava/lang/String;I)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 427
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->move(Ljava/lang/String;I)V

    .line 428
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public move([BI)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 432
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->move([BI)V

    .line 433
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public objectEncoding(Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 1188
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->objectEncoding(Ljava/lang/String;)V

    .line 1189
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public objectEncoding([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "[B>;"
        }
    .end annotation

    .line 1193
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->objectEncoding([B)V

    .line 1194
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public objectIdletime(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1198
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->objectIdletime(Ljava/lang/String;)V

    .line 1199
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public objectIdletime([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1203
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->objectIdletime([B)V

    .line 1204
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public objectRefcount(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1178
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->objectRefcount(Ljava/lang/String;)V

    .line 1179
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public objectRefcount([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1183
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->objectRefcount([B)V

    .line 1184
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public persist(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 437
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->persist(Ljava/lang/String;)V

    .line 438
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public persist([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 442
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->persist([B)V

    .line 443
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public pexpire(Ljava/lang/String;I)Lredis/clients/jedis/Response;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    int-to-long v0, p2

    .line 1209
    invoke-virtual {p0, p1, v0, v1}, Lredis/clients/jedis/PipelineBase;->pexpire(Ljava/lang/String;J)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public pexpire(Ljava/lang/String;J)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1218
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->pexpire(Ljava/lang/String;J)V

    .line 1219
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public pexpire([BI)Lredis/clients/jedis/Response;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    int-to-long v0, p2

    .line 1214
    invoke-virtual {p0, p1, v0, v1}, Lredis/clients/jedis/PipelineBase;->pexpire([BJ)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public pexpire([BJ)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1223
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->pexpire([BJ)V

    .line 1224
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public pexpireAt(Ljava/lang/String;J)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1228
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->pexpireAt(Ljava/lang/String;J)V

    .line 1229
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public pexpireAt([BJ)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1233
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->pexpireAt([BJ)V

    .line 1234
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs pfadd(Ljava/lang/String;[Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 1359
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->pfadd(Ljava/lang/String;[Ljava/lang/String;)V

    .line 1360
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs pfadd([B[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1347
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->pfadd([B[[B)V

    .line 1348
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public pfcount(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1365
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->pfcount(Ljava/lang/String;)V

    .line 1366
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public pfcount([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1353
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->pfcount([B)V

    .line 1354
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public psetex(Ljava/lang/String;ILjava/lang/String;)Lredis/clients/jedis/Response;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    int-to-long v0, p2

    .line 1269
    invoke-virtual {p0, p1, v0, v1, p3}, Lredis/clients/jedis/PipelineBase;->psetex(Ljava/lang/String;JLjava/lang/String;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public psetex(Ljava/lang/String;JLjava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1278
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->psetex(Ljava/lang/String;JLjava/lang/String;)V

    .line 1279
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public psetex([BI[B)Lredis/clients/jedis/Response;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    int-to-long v0, p2

    .line 1274
    invoke-virtual {p0, p1, v0, v1, p3}, Lredis/clients/jedis/PipelineBase;->psetex([BJ[B)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public psetex([BJ[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJ[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1283
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->psetex([BJ[B)V

    .line 1284
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public pttl(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1238
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->pttl(Ljava/lang/String;)V

    .line 1239
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public pttl([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1243
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->pttl([B)V

    .line 1244
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public restore(Ljava/lang/String;I[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1248
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->restore(Ljava/lang/String;I[B)V

    .line 1249
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public restore([BI[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1253
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->restore([BI[B)V

    .line 1254
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public rpop(Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 447
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->rpop(Ljava/lang/String;)V

    .line 448
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public rpop([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "[B>;"
        }
    .end annotation

    .line 452
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->rpop([B)V

    .line 453
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs rpush(Ljava/lang/String;[Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 457
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->rpush(Ljava/lang/String;[Ljava/lang/String;)V

    .line 458
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs rpush([B[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 462
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->rpush([B[[B)V

    .line 463
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs rpushx(Ljava/lang/String;[Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 467
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->rpushx(Ljava/lang/String;[Ljava/lang/String;)V

    .line 468
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs rpushx([B[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 472
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->rpushx([B[[B)V

    .line 473
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs sadd(Ljava/lang/String;[Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 477
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sadd(Ljava/lang/String;[Ljava/lang/String;)V

    .line 478
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs sadd([B[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 482
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sadd([B[[B)V

    .line 483
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public scard(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 487
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->scard(Ljava/lang/String;)V

    .line 488
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public scard([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 492
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->scard([B)V

    .line 493
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 497
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 498
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1288
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1289
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1298
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1299
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public set([B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 502
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->set([B[B)V

    .line 503
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public set([B[B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1293
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->set([B[B[B)V

    .line 1294
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public set([B[B[B[BI)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B[BI)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1303
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->set([B[B[B[BI)V

    .line 1304
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public setbit(Ljava/lang/String;JZ)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JZ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 507
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->setbit(Ljava/lang/String;JZ)V

    .line 508
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BOOLEAN:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public setbit([BJ[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJ[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 512
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->setbit([BJ[B)V

    .line 513
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BOOLEAN:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public setex(Ljava/lang/String;ILjava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 517
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->setex(Ljava/lang/String;ILjava/lang/String;)V

    .line 518
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public setex([BI[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 522
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->setex([BI[B)V

    .line 523
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public setnx(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 527
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->setnx(Ljava/lang/String;Ljava/lang/String;)V

    .line 528
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public setnx([B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 532
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->setnx([B[B)V

    .line 533
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public setrange(Ljava/lang/String;JLjava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 537
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->setrange(Ljava/lang/String;JLjava/lang/String;)V

    .line 538
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public setrange([BJ[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJ[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 542
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->setrange([BJ[B)V

    .line 543
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public sismember(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 547
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sismember(Ljava/lang/String;Ljava/lang/String;)V

    .line 548
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BOOLEAN:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public sismember([B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 552
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sismember([B[B)V

    .line 553
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BOOLEAN:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public smembers(Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 557
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->smembers(Ljava/lang/String;)V

    .line 558
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_SET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public smembers([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "[B>;>;"
        }
    .end annotation

    .line 562
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->smembers([B)V

    .line 563
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public sort(Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 567
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->sort(Ljava/lang/String;)V

    .line 568
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public sort(Ljava/lang/String;Lredis/clients/jedis/SortingParams;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/SortingParams;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 577
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sort(Ljava/lang/String;Lredis/clients/jedis/SortingParams;)V

    .line 578
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public sort([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "[B>;>;"
        }
    .end annotation

    .line 572
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->sort([B)V

    .line 573
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public sort([BLredis/clients/jedis/SortingParams;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Lredis/clients/jedis/SortingParams;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "[B>;>;"
        }
    .end annotation

    .line 582
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sort([BLredis/clients/jedis/SortingParams;)V

    .line 583
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public spop(Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 587
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->spop(Ljava/lang/String;)V

    .line 588
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public spop(Ljava/lang/String;J)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 592
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->spop(Ljava/lang/String;J)V

    .line 593
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_SET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public spop([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "[B>;"
        }
    .end annotation

    .line 597
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->spop([B)V

    .line 598
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public spop([BJ)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "[B>;>;"
        }
    .end annotation

    .line 602
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->spop([BJ)V

    .line 603
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public srandmember(Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 607
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->srandmember(Ljava/lang/String;)V

    .line 608
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public srandmember(Ljava/lang/String;I)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 612
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->srandmember(Ljava/lang/String;I)V

    .line 613
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public srandmember([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "[B>;"
        }
    .end annotation

    .line 617
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->srandmember([B)V

    .line 618
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public srandmember([BI)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/List<",
            "[B>;>;"
        }
    .end annotation

    .line 622
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->srandmember([BI)V

    .line 623
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs srem(Ljava/lang/String;[Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 627
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->srem(Ljava/lang/String;[Ljava/lang/String;)V

    .line 628
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs srem([B[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 632
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->srem([B[[B)V

    .line 633
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public strlen(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 637
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->strlen(Ljava/lang/String;)V

    .line 638
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public strlen([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 642
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->strlen([B)V

    .line 643
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public substr(Ljava/lang/String;II)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 647
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->substr(Ljava/lang/String;II)V

    .line 648
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public substr([BII)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 652
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->substr([BII)V

    .line 653
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public ttl(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 657
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->ttl(Ljava/lang/String;)V

    .line 658
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public ttl([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 662
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->ttl([B)V

    .line 663
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public type(Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 667
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->type(Ljava/lang/String;)V

    .line 668
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public type([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 672
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->type([B)V

    .line 673
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zadd(Ljava/lang/String;DLjava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "D",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 677
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->zadd(Ljava/lang/String;DLjava/lang/String;)V

    .line 678
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zadd(Ljava/lang/String;DLjava/lang/String;Lredis/clients/jedis/params/sortedset/ZAddParams;)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "D",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/params/sortedset/ZAddParams;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 683
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zadd(Ljava/lang/String;DLjava/lang/String;Lredis/clients/jedis/params/sortedset/ZAddParams;)V

    .line 684
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zadd(Ljava/lang/String;Ljava/util/Map;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 688
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zadd(Ljava/lang/String;Ljava/util/Map;)V

    .line 689
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zadd(Ljava/lang/String;Ljava/util/Map;Lredis/clients/jedis/params/sortedset/ZAddParams;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;",
            "Lredis/clients/jedis/params/sortedset/ZAddParams;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 694
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zadd(Ljava/lang/String;Ljava/util/Map;Lredis/clients/jedis/params/sortedset/ZAddParams;)V

    .line 695
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zadd([BD[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BD[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 700
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->zadd([BD[B)V

    .line 701
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zadd([BD[BLredis/clients/jedis/params/sortedset/ZAddParams;)Lredis/clients/jedis/Response;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BD[B",
            "Lredis/clients/jedis/params/sortedset/ZAddParams;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 706
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object p5

    invoke-virtual {p5, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->zadd([BD[B)V

    .line 707
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zadd([BLjava/util/Map;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "[B",
            "Ljava/lang/Double;",
            ">;)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 712
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zaddBinary([BLjava/util/Map;)V

    .line 713
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zadd([BLjava/util/Map;Lredis/clients/jedis/params/sortedset/ZAddParams;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "[B",
            "Ljava/lang/Double;",
            ">;",
            "Lredis/clients/jedis/params/sortedset/ZAddParams;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 718
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zaddBinary([BLjava/util/Map;Lredis/clients/jedis/params/sortedset/ZAddParams;)V

    .line 719
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zcard(Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 724
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->zcard(Ljava/lang/String;)V

    .line 725
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zcard([B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 729
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->zcard([B)V

    .line 730
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zcount(Ljava/lang/String;DD)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DD)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 734
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zcount(Ljava/lang/String;DD)V

    .line 735
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zcount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 739
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zcount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 740
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zcount([BDD)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDD)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 744
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p3

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zcount([B[B[B)V

    .line 745
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zcount([B[B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 749
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zcount([B[B[B)V

    .line 750
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zincrby(Ljava/lang/String;DLjava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "D",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 754
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->zincrby(Ljava/lang/String;DLjava/lang/String;)V

    .line 755
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->DOUBLE:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zincrby(Ljava/lang/String;DLjava/lang/String;Lredis/clients/jedis/params/sortedset/ZIncrByParams;)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "D",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/params/sortedset/ZIncrByParams;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 760
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zincrby(Ljava/lang/String;DLjava/lang/String;Lredis/clients/jedis/params/sortedset/ZIncrByParams;)V

    .line 761
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->DOUBLE:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zincrby([BD[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BD[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 766
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->zincrby([BD[B)V

    .line 767
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->DOUBLE:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zincrby([BD[BLredis/clients/jedis/params/sortedset/ZIncrByParams;)Lredis/clients/jedis/Response;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BD[B",
            "Lredis/clients/jedis/params/sortedset/ZIncrByParams;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 772
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object p5

    invoke-virtual {p5, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->zincrby([BD[B)V

    .line 773
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->DOUBLE:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zlexcount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 1069
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zlexcount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1070
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zlexcount([B[B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1063
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zlexcount([B[B[B)V

    .line 1064
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrange(Ljava/lang/String;JJ)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 778
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrange(Ljava/lang/String;JJ)V

    .line 779
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrange([BJJ)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "[B>;>;"
        }
    .end annotation

    .line 783
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrange([BJJ)V

    .line 784
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 1081
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1082
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 1095
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 1096
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByLex([B[B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "[B>;>;"
        }
    .end annotation

    .line 1075
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrangeByLex([B[B[B)V

    .line 1076
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByLex([B[B[BII)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "[B>;>;"
        }
    .end annotation

    .line 1088
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeByLex([B[B[BII)V

    .line 1089
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScore(Ljava/lang/String;DD)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DD)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 788
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeByScore(Ljava/lang/String;DD)V

    .line 789
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScore(Ljava/lang/String;DDII)Lredis/clients/jedis/Response;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DDII)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 808
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lredis/clients/jedis/Client;->zrangeByScore(Ljava/lang/String;DDII)V

    .line 809
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 797
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 798
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 814
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 815
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScore([BDD)Lredis/clients/jedis/Response;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDD)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "[B>;>;"
        }
    .end annotation

    .line 793
    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/PipelineBase;->zrangeByScore([B[B[B)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScore([BDDII)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDII)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "[B>;>;"
        }
    .end annotation

    .line 820
    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v3

    move-object v0, p0

    move-object v1, p1

    move v4, p6

    move v5, p7

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/PipelineBase;->zrangeByScore([B[B[BII)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScore([B[B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "[B>;>;"
        }
    .end annotation

    .line 802
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrangeByScore([B[B[B)V

    .line 803
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScore([B[B[BII)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "[B>;>;"
        }
    .end annotation

    .line 825
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeByScore([B[B[BII)V

    .line 826
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScoreWithScores(Ljava/lang/String;DD)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DD)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;>;"
        }
    .end annotation

    .line 830
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeByScoreWithScores(Ljava/lang/String;DD)V

    .line 831
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->TUPLE_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScoreWithScores(Ljava/lang/String;DDII)Lredis/clients/jedis/Response;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DDII)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;>;"
        }
    .end annotation

    .line 850
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lredis/clients/jedis/Client;->zrangeByScoreWithScores(Ljava/lang/String;DDII)V

    .line 851
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->TUPLE_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;>;"
        }
    .end annotation

    .line 835
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 836
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->TUPLE_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;>;"
        }
    .end annotation

    .line 856
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 857
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->TUPLE_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScoreWithScores([BDD)Lredis/clients/jedis/Response;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDD)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;>;"
        }
    .end annotation

    .line 840
    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/PipelineBase;->zrangeByScoreWithScores([B[B[B)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScoreWithScores([BDDII)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDII)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;>;"
        }
    .end annotation

    .line 862
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v3

    move-object v1, p1

    move v4, p6

    move v5, p7

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeByScoreWithScores([B[B[BII)V

    .line 863
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->TUPLE_ZSET_BINARY:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScoreWithScores([B[B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;>;"
        }
    .end annotation

    .line 844
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrangeByScoreWithScores([B[B[B)V

    .line 845
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->TUPLE_ZSET_BINARY:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScoreWithScores([B[B[BII)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;>;"
        }
    .end annotation

    .line 868
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeByScoreWithScores([B[B[BII)V

    .line 869
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->TUPLE_ZSET_BINARY:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrangeWithScores(Ljava/lang/String;JJ)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;>;"
        }
    .end annotation

    .line 962
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeWithScores(Ljava/lang/String;JJ)V

    .line 963
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->TUPLE_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrangeWithScores([BJJ)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;>;"
        }
    .end annotation

    .line 967
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeWithScores([BJJ)V

    .line 968
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->TUPLE_ZSET_BINARY:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrank(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 972
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zrank(Ljava/lang/String;Ljava/lang/String;)V

    .line 973
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrank([B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 977
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zrank([B[B)V

    .line 978
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs zrem(Ljava/lang/String;[Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 982
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zrem(Ljava/lang/String;[Ljava/lang/String;)V

    .line 983
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public varargs zrem([B[[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 987
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zrem([B[[B)V

    .line 988
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 1133
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zremrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1134
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByLex([B[B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1127
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zremrangeByLex([B[B[B)V

    .line 1128
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByRank(Ljava/lang/String;JJ)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 992
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zremrangeByRank(Ljava/lang/String;JJ)V

    .line 993
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByRank([BJJ)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 997
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zremrangeByRank([BJJ)V

    .line 998
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByScore(Ljava/lang/String;DD)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DD)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1002
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zremrangeByScore(Ljava/lang/String;DD)V

    .line 1003
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 1007
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zremrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1008
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByScore([BDD)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDD)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1012
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p3

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zremrangeByScore([B[B[B)V

    .line 1013
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByScore([B[B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1017
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zremrangeByScore([B[B[B)V

    .line 1018
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrange(Ljava/lang/String;JJ)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 1022
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrange(Ljava/lang/String;JJ)V

    .line 1023
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrange([BJJ)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "[B>;>;"
        }
    .end annotation

    .line 1027
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrange([BJJ)V

    .line 1028
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 1107
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrevrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1108
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 1121
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 1122
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByLex([B[B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "[B>;>;"
        }
    .end annotation

    .line 1101
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrevrangeByLex([B[B[B)V

    .line 1102
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByLex([B[B[BII)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "[B>;>;"
        }
    .end annotation

    .line 1114
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeByLex([B[B[BII)V

    .line 1115
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScore(Ljava/lang/String;DD)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DD)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 873
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeByScore(Ljava/lang/String;DD)V

    .line 874
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScore(Ljava/lang/String;DDII)Lredis/clients/jedis/Response;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DDII)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 894
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lredis/clients/jedis/Client;->zrevrangeByScore(Ljava/lang/String;DDII)V

    .line 895
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 883
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrevrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 884
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 900
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 901
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScore([BDD)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDD)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "[B>;>;"
        }
    .end annotation

    .line 878
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p3

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrevrangeByScore([B[B[B)V

    .line 879
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScore([BDDII)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDII)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "[B>;>;"
        }
    .end annotation

    .line 906
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v3

    move-object v1, p1

    move v4, p6

    move v5, p7

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeByScore([B[B[BII)V

    .line 907
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScore([B[B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "[B>;>;"
        }
    .end annotation

    .line 888
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrevrangeByScore([B[B[B)V

    .line 889
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScore([B[B[BII)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "[B>;>;"
        }
    .end annotation

    .line 912
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeByScore([B[B[BII)V

    .line 913
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->BYTE_ARRAY_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScoreWithScores(Ljava/lang/String;DD)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DD)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;>;"
        }
    .end annotation

    .line 917
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeByScoreWithScores(Ljava/lang/String;DD)V

    .line 918
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->TUPLE_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScoreWithScores(Ljava/lang/String;DDII)Lredis/clients/jedis/Response;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DDII)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;>;"
        }
    .end annotation

    .line 938
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lredis/clients/jedis/Client;->zrevrangeByScoreWithScores(Ljava/lang/String;DDII)V

    .line 939
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->TUPLE_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;>;"
        }
    .end annotation

    .line 922
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrevrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 923
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->TUPLE_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;>;"
        }
    .end annotation

    .line 944
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 945
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->TUPLE_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScoreWithScores([BDD)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDD)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;>;"
        }
    .end annotation

    .line 927
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p3

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrevrangeByScoreWithScores([B[B[B)V

    .line 928
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->TUPLE_ZSET_BINARY:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScoreWithScores([BDDII)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDII)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;>;"
        }
    .end annotation

    .line 950
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v3

    move-object v1, p1

    move v4, p6

    move v5, p7

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeByScoreWithScores([B[B[BII)V

    .line 952
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->TUPLE_ZSET_BINARY:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScoreWithScores([B[B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;>;"
        }
    .end annotation

    .line 932
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrevrangeByScoreWithScores([B[B[B)V

    .line 933
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->TUPLE_ZSET_BINARY:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScoreWithScores([B[B[BII)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;>;"
        }
    .end annotation

    .line 957
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeByScoreWithScores([B[B[BII)V

    .line 958
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->TUPLE_ZSET_BINARY:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeWithScores(Ljava/lang/String;JJ)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;>;"
        }
    .end annotation

    .line 1032
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeWithScores(Ljava/lang/String;JJ)V

    .line 1033
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->TUPLE_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeWithScores([BJJ)Lredis/clients/jedis/Response;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Lredis/clients/jedis/Response<",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;>;"
        }
    .end annotation

    .line 1037
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeWithScores([BJJ)V

    .line 1038
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->TUPLE_ZSET:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrank(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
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

    .line 1042
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zrevrank(Ljava/lang/String;Ljava/lang/String;)V

    .line 1043
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zrevrank([B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1047
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zrevrank([B[B)V

    .line 1048
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->LONG:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zscore(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 1052
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient(Ljava/lang/String;)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zscore(Ljava/lang/String;Ljava/lang/String;)V

    .line 1053
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->DOUBLE:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method

.method public zscore([B[B)Lredis/clients/jedis/Response;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/Response<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 1057
    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getClient([B)Lredis/clients/jedis/Client;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zscore([B[B)V

    .line 1058
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->DOUBLE:Lredis/clients/jedis/Builder;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/PipelineBase;->getResponse(Lredis/clients/jedis/Builder;)Lredis/clients/jedis/Response;

    move-result-object p1

    return-object p1
.end method
