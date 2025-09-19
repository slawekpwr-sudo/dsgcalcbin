.class public Lredis/clients/jedis/Jedis;
.super Lredis/clients/jedis/BinaryJedis;
.source "Jedis.java"

# interfaces
.implements Lredis/clients/jedis/JedisCommands;
.implements Lredis/clients/jedis/MultiKeyCommands;
.implements Lredis/clients/jedis/AdvancedJedisCommands;
.implements Lredis/clients/jedis/ScriptingCommands;
.implements Lredis/clients/jedis/BasicCommands;
.implements Lredis/clients/jedis/ClusterCommands;
.implements Lredis/clients/jedis/SentinelCommands;


# instance fields
.field protected dataSource:Lredis/clients/util/Pool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lredis/clients/util/Pool<",
            "Lredis/clients/jedis/Jedis;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Lredis/clients/jedis/BinaryJedis;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput-object v0, p0, Lredis/clients/jedis/Jedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lredis/clients/jedis/BinaryJedis;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lredis/clients/jedis/Jedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/BinaryJedis;-><init>(Ljava/lang/String;I)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lredis/clients/jedis/Jedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 48
    invoke-direct {p0, p1, p2, p3}, Lredis/clients/jedis/BinaryJedis;-><init>(Ljava/lang/String;II)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lredis/clients/jedis/Jedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;III)V
    .locals 0

    .line 62
    invoke-direct {p0, p1, p2, p3, p4}, Lredis/clients/jedis/BinaryJedis;-><init>(Ljava/lang/String;III)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lredis/clients/jedis/Jedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIIZ)V
    .locals 0

    .line 67
    invoke-direct/range {p0 .. p5}, Lredis/clients/jedis/BinaryJedis;-><init>(Ljava/lang/String;IIIZ)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lredis/clients/jedis/Jedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIIZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 0

    .line 73
    invoke-direct/range {p0 .. p8}, Lredis/clients/jedis/BinaryJedis;-><init>(Ljava/lang/String;IIIZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lredis/clients/jedis/Jedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIZ)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2, p3, p4}, Lredis/clients/jedis/BinaryJedis;-><init>(Ljava/lang/String;IIZ)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lredis/clients/jedis/Jedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 0

    .line 58
    invoke-direct/range {p0 .. p7}, Lredis/clients/jedis/BinaryJedis;-><init>(Ljava/lang/String;IIZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lredis/clients/jedis/Jedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZ)V
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2, p3}, Lredis/clients/jedis/BinaryJedis;-><init>(Ljava/lang/String;IZ)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lredis/clients/jedis/Jedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 0

    .line 44
    invoke-direct/range {p0 .. p6}, Lredis/clients/jedis/BinaryJedis;-><init>(Ljava/lang/String;IZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lredis/clients/jedis/Jedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method

.method public constructor <init>(Ljava/net/URI;)V
    .locals 0

    .line 82
    invoke-direct {p0, p1}, Lredis/clients/jedis/BinaryJedis;-><init>(Ljava/net/URI;)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lredis/clients/jedis/Jedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method

.method public constructor <init>(Ljava/net/URI;I)V
    .locals 0

    .line 91
    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/BinaryJedis;-><init>(Ljava/net/URI;I)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lredis/clients/jedis/Jedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method

.method public constructor <init>(Ljava/net/URI;II)V
    .locals 0

    .line 100
    invoke-direct {p0, p1, p2, p3}, Lredis/clients/jedis/BinaryJedis;-><init>(Ljava/net/URI;II)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lredis/clients/jedis/Jedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method

.method public constructor <init>(Ljava/net/URI;IILjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 0

    .line 106
    invoke-direct/range {p0 .. p6}, Lredis/clients/jedis/BinaryJedis;-><init>(Ljava/net/URI;IILjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lredis/clients/jedis/Jedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method

.method public constructor <init>(Ljava/net/URI;ILjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 0

    .line 96
    invoke-direct/range {p0 .. p5}, Lredis/clients/jedis/BinaryJedis;-><init>(Ljava/net/URI;ILjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lredis/clients/jedis/Jedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method

.method public constructor <init>(Ljava/net/URI;Ljavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 0

    .line 87
    invoke-direct {p0, p1, p2, p3, p4}, Lredis/clients/jedis/BinaryJedis;-><init>(Ljava/net/URI;Ljavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lredis/clients/jedis/Jedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method

.method public constructor <init>(Lredis/clients/jedis/JedisShardInfo;)V
    .locals 0

    .line 78
    invoke-direct {p0, p1}, Lredis/clients/jedis/BinaryJedis;-><init>(Lredis/clients/jedis/JedisShardInfo;)V

    const/4 p1, 0x0

    .line 23
    iput-object p1, p0, Lredis/clients/jedis/Jedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method

.method private evalResult(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 2735
    instance-of v0, p1, [B

    if-eqz v0, :cond_0

    check-cast p1, [B

    check-cast p1, [B

    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2737
    :cond_0
    instance-of v0, p1, Ljava/util/List;

    if-eqz v0, :cond_2

    .line 2738
    check-cast p1, Ljava/util/List;

    .line 2739
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 2740
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 2741
    invoke-direct {p0, v1}, Lredis/clients/jedis/Jedis;->evalResult(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0

    :cond_2
    return-object p1
.end method

.method private getArgsAddTimeout(I[Ljava/lang/String;)[Ljava/lang/String;
    .locals 4

    .line 1742
    array-length v0, p2

    add-int/lit8 v1, v0, 0x1

    .line 1743
    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    :goto_0
    if-eq v2, v0, :cond_0

    .line 1745
    aget-object v3, p2, v2

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1748
    :cond_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v0

    return-object v1
.end method

.method private getEvalResult()Ljava/lang/Object;
    .locals 1

    .line 2731
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getOne()Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p0, v0}, Lredis/clients/jedis/Jedis;->evalResult(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method protected static getParams(Ljava/util/List;Ljava/util/List;)[Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)[",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 2704
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    .line 2705
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    .line 2707
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v2, v0

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v0, :cond_0

    .line 2710
    invoke-interface {p0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    aput-object v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-ge v3, v1, :cond_1

    add-int p0, v0, v3

    .line 2713
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    aput-object v4, v2, p0

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    return-object v2
.end method

.method private getTupledSet()Ljava/util/Set;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 2161
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2162
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    .line 2164
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    return-object v0

    .line 2166
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2167
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    return-object v0

    .line 2169
    :cond_1
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3}, Ljava/util/LinkedHashSet;-><init>(IF)V

    .line 2170
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 2171
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2172
    new-instance v2, Lredis/clients/jedis/Tuple;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lredis/clients/jedis/Tuple;-><init>(Ljava/lang/String;Ljava/lang/Double;)V

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v1
.end method


# virtual methods
.method public append(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 616
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 617
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->append(Ljava/lang/String;Ljava/lang/String;)V

    .line 618
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public asking()Ljava/lang/String;
    .locals 1

    .line 3380
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3381
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->asking()V

    .line 3382
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bitcount(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 2808
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->bitcount(Ljava/lang/String;)V

    .line 2809
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bitcount(Ljava/lang/String;JJ)Ljava/lang/Long;
    .locals 6

    .line 2813
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->bitcount(Ljava/lang/String;JJ)V

    .line 2814
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs bitfield(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 3533
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3534
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->bitfield(Ljava/lang/String;[Ljava/lang/String;)V

    .line 3535
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public varargs bitop(Lredis/clients/jedis/BitOP;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 2818
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->bitop(Lredis/clients/jedis/BitOP;Ljava/lang/String;[Ljava/lang/String;)V

    .line 2819
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bitpos(Ljava/lang/String;Z)Ljava/lang/Long;
    .locals 1

    .line 2586
    new-instance v0, Lredis/clients/jedis/BitPosParams;

    invoke-direct {v0}, Lredis/clients/jedis/BitPosParams;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lredis/clients/jedis/Jedis;->bitpos(Ljava/lang/String;ZLredis/clients/jedis/BitPosParams;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bitpos(Ljava/lang/String;ZLredis/clients/jedis/BitPosParams;)Ljava/lang/Long;
    .locals 1

    .line 2590
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->bitpos(Ljava/lang/String;ZLredis/clients/jedis/BitPosParams;)V

    .line 2591
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public blpop(ILjava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    .line 3447
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v0, p2

    invoke-virtual {p0, v0}, Lredis/clients/jedis/Jedis;->blpop([Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public varargs blpop(I[Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1738
    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/Jedis;->getArgsAddTimeout(I[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Jedis;->blpop([Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public blpop(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 1779
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Jedis;->blpop([Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public varargs blpop([Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1753
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1754
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->blpop([Ljava/lang/String;)V

    .line 1755
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->setTimeoutInfinite()V

    .line 1757
    :try_start_0
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1759
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    return-object p1

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    throw p1
.end method

.method public brpop(ILjava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    .line 3452
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v0, p2

    invoke-virtual {p0, v0}, Lredis/clients/jedis/Jedis;->brpop([Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public varargs brpop(I[Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1888
    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/Jedis;->getArgsAddTimeout(I[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Jedis;->brpop([Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public brpop(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 1787
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Jedis;->brpop([Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public varargs brpop([Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1764
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1765
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->brpop([Ljava/lang/String;)V

    .line 1766
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->setTimeoutInfinite()V

    .line 1768
    :try_start_0
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1770
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    return-object p1

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    throw p1
.end method

.method public brpoplpush(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 2538
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->brpoplpush(Ljava/lang/String;Ljava/lang/String;I)V

    .line 2539
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->setTimeoutInfinite()V

    .line 2541
    :try_start_0
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2543
    iget-object p2, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p2}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    return-object p1

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p2}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    throw p1
.end method

.method public clientKill(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 3040
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3041
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->clientKill(Ljava/lang/String;)V

    .line 3042
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public clientSetname(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 3046
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3047
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->clientSetname(Ljava/lang/String;)V

    .line 3048
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public close()V
    .locals 1

    .line 3405
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->dataSource:Lredis/clients/util/Pool;

    if-eqz v0, :cond_1

    .line 3406
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->isBroken()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3407
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->dataSource:Lredis/clients/util/Pool;

    invoke-virtual {v0, p0}, Lredis/clients/util/Pool;->returnBrokenResource(Ljava/lang/Object;)V

    goto :goto_0

    .line 3409
    :cond_0
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->dataSource:Lredis/clients/util/Pool;

    invoke-virtual {v0, p0}, Lredis/clients/util/Pool;->returnResource(Ljava/lang/Object;)V

    goto :goto_0

    .line 3412
    :cond_1
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->close()V

    :goto_0
    return-void
.end method

.method public varargs clusterAddSlots([I)Ljava/lang/String;
    .locals 1

    .line 3277
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3278
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->clusterAddSlots([I)V

    .line 3279
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public clusterCountKeysInSlot(I)Ljava/lang/Long;
    .locals 1

    .line 3343
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3344
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->clusterCountKeysInSlot(I)V

    .line 3345
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs clusterDelSlots([I)Ljava/lang/String;
    .locals 1

    .line 3283
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3284
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->clusterDelSlots([I)V

    .line 3285
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public clusterFailover()Ljava/lang/String;
    .locals 1

    .line 3367
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3368
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->clusterFailover()V

    .line 3369
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public clusterFlushSlots()Ljava/lang/String;
    .locals 1

    .line 3331
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3332
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->clusterFlushSlots()V

    .line 3333
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public clusterForget(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 3325
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3326
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->clusterForget(Ljava/lang/String;)V

    .line 3327
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public clusterGetKeysInSlot(II)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 3295
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3296
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->clusterGetKeysInSlot(II)V

    .line 3297
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public clusterInfo()Ljava/lang/String;
    .locals 1

    .line 3289
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3290
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->clusterInfo()V

    .line 3291
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public clusterKeySlot(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 3337
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3338
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->clusterKeySlot(Ljava/lang/String;)V

    .line 3339
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public clusterMeet(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 3265
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3266
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->clusterMeet(Ljava/lang/String;I)V

    .line 3267
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public clusterNodes()Ljava/lang/String;
    .locals 1

    .line 3253
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3254
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->clusterNodes()V

    .line 3255
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public clusterReplicate(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 3355
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3356
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->clusterReplicate(Ljava/lang/String;)V

    .line 3357
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public clusterReset(Lredis/clients/jedis/JedisCluster$Reset;)Ljava/lang/String;
    .locals 1

    .line 3271
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3272
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->clusterReset(Lredis/clients/jedis/JedisCluster$Reset;)V

    .line 3273
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public clusterSaveConfig()Ljava/lang/String;
    .locals 1

    .line 3349
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3350
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->clusterSaveConfig()V

    .line 3351
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public clusterSetSlotImporting(ILjava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 3313
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3314
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->clusterSetSlotImporting(ILjava/lang/String;)V

    .line 3315
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public clusterSetSlotMigrating(ILjava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 3307
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3308
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->clusterSetSlotMigrating(ILjava/lang/String;)V

    .line 3309
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public clusterSetSlotNode(ILjava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 3301
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3302
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->clusterSetSlotNode(ILjava/lang/String;)V

    .line 3303
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public clusterSetSlotStable(I)Ljava/lang/String;
    .locals 1

    .line 3319
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3320
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->clusterSetSlotStable(I)V

    .line 3321
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public clusterSlaves(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 3361
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3362
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->clusterSlaves(Ljava/lang/String;)V

    .line 3363
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public clusterSlots()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 3374
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3375
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->clusterSlots()V

    .line 3376
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public configGet(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2629
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->configGet(Ljava/lang/String;)V

    .line 2630
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public configSet(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 2663
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->configSet(Ljava/lang/String;Ljava/lang/String;)V

    .line 2664
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public decr(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 529
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 530
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->decr(Ljava/lang/String;)V

    .line 531
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public decrBy(Ljava/lang/String;J)Ljava/lang/Long;
    .locals 1

    .line 506
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 507
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->decrBy(Ljava/lang/String;J)V

    .line 508
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public del(Ljava/lang/String;)Ljava/lang/Long;
    .locals 3

    .line 196
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Lredis/clients/jedis/Client;->del([Ljava/lang/String;)V

    .line 197
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs del([Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 190
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 191
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->del([Ljava/lang/String;)V

    .line 192
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public dump(Ljava/lang/String;)[B
    .locals 1

    .line 2973
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2974
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->dump(Ljava/lang/String;)V

    .line 2975
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryBulkReply()[B

    move-result-object p1

    return-object p1
.end method

.method public echo(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 2520
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->echo(Ljava/lang/String;)V

    .line 2521
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public eval(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    .line 2723
    invoke-virtual {p0, p1, v0, v1}, Lredis/clients/jedis/Jedis;->eval(Ljava/lang/String;I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public varargs eval(Ljava/lang/String;I[Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 2668
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->setTimeoutInfinite()V

    .line 2670
    :try_start_0
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->eval(Ljava/lang/String;I[Ljava/lang/String;)V

    .line 2671
    invoke-direct {p0}, Lredis/clients/jedis/Jedis;->getEvalResult()Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2673
    iget-object p2, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p2}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    return-object p1

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p2}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    throw p1
.end method

.method public eval(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Ljava/lang/Object;
    .locals 1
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
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2719
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {p2, p3}, Lredis/clients/jedis/Jedis;->getParams(Ljava/util/List;Ljava/util/List;)[Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, v0, p2}, Lredis/clients/jedis/Jedis;->eval(Ljava/lang/String;I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public evalsha(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    .line 2727
    invoke-virtual {p0, p1, v0, v1}, Lredis/clients/jedis/Jedis;->evalsha(Ljava/lang/String;I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public varargs evalsha(Ljava/lang/String;I[Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 2755
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2756
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->evalsha(Ljava/lang/String;I[Ljava/lang/String;)V

    .line 2757
    invoke-direct {p0}, Lredis/clients/jedis/Jedis;->getEvalResult()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public evalsha(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Ljava/lang/Object;
    .locals 1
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
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2751
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {p2, p3}, Lredis/clients/jedis/Jedis;->getParams(Ljava/util/List;Ljava/util/List;)[Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, v0, p2}, Lredis/clients/jedis/Jedis;->evalsha(Ljava/lang/String;I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public exists(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 4

    .line 177
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 178
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->exists(Ljava/lang/String;)V

    .line 179
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x1

    cmp-long p1, v0, v2

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public varargs exists([Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 164
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 165
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->exists([Ljava/lang/String;)V

    .line 166
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public expire(Ljava/lang/String;I)Ljava/lang/Long;
    .locals 1

    .line 313
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 314
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->expire(Ljava/lang/String;I)V

    .line 315
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public expireAt(Ljava/lang/String;J)Ljava/lang/Long;
    .locals 1

    .line 342
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 343
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->expireAt(Ljava/lang/String;J)V

    .line 344
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public geoadd(Ljava/lang/String;DDLjava/lang/String;)Ljava/lang/Long;
    .locals 7

    .line 3457
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3458
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lredis/clients/jedis/Client;->geoadd(Ljava/lang/String;DDLjava/lang/String;)V

    .line 3459
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public geoadd(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Long;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/GeoCoordinate;",
            ">;)",
            "Ljava/lang/Long;"
        }
    .end annotation

    .line 3464
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3465
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->geoadd(Ljava/lang/String;Ljava/util/Map;)V

    .line 3466
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public geodist(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Double;
    .locals 1

    .line 3471
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3472
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->geodist(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3473
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 3474
    new-instance p2, Ljava/lang/Double;

    invoke-direct {p2, p1}, Ljava/lang/Double;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    return-object p2
.end method

.method public geodist(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/GeoUnit;)Ljava/lang/Double;
    .locals 1

    .line 3479
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3480
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->geodist(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/GeoUnit;)V

    .line 3481
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 3482
    new-instance p2, Ljava/lang/Double;

    invoke-direct {p2, p1}, Ljava/lang/Double;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    return-object p2
.end method

.method public varargs geohash(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 3487
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3488
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->geohash(Ljava/lang/String;[Ljava/lang/String;)V

    .line 3489
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public varargs geopos(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoCoordinate;",
            ">;"
        }
    .end annotation

    .line 3494
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3495
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->geopos(Ljava/lang/String;[Ljava/lang/String;)V

    .line 3496
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->GEO_COORDINATE_LIST:Lredis/clients/jedis/Builder;

    iget-object p2, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p2}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Lredis/clients/jedis/Builder;->build(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public georadius(Ljava/lang/String;DDDLredis/clients/jedis/GeoUnit;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DDD",
            "Lredis/clients/jedis/GeoUnit;",
            ")",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;"
        }
    .end annotation

    move-object v0, p0

    .line 3502
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3503
    iget-object v1, v0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move-wide/from16 v7, p6

    move-object/from16 v9, p8

    invoke-virtual/range {v1 .. v9}, Lredis/clients/jedis/Client;->georadius(Ljava/lang/String;DDDLredis/clients/jedis/GeoUnit;)V

    .line 3504
    sget-object v1, Lredis/clients/jedis/BuilderFactory;->GEORADIUS_WITH_PARAMS_RESULT:Lredis/clients/jedis/Builder;

    iget-object v2, v0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v2}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Lredis/clients/jedis/Builder;->build(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method public georadius(Ljava/lang/String;DDDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DDD",
            "Lredis/clients/jedis/GeoUnit;",
            "Lredis/clients/jedis/params/geo/GeoRadiusParam;",
            ")",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;"
        }
    .end annotation

    move-object v0, p0

    .line 3510
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3511
    iget-object v1, v0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move-wide/from16 v7, p6

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    invoke-virtual/range {v1 .. v10}, Lredis/clients/jedis/Client;->georadius(Ljava/lang/String;DDDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)V

    .line 3512
    sget-object v1, Lredis/clients/jedis/BuilderFactory;->GEORADIUS_WITH_PARAMS_RESULT:Lredis/clients/jedis/Builder;

    iget-object v2, v0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v2}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Lredis/clients/jedis/Builder;->build(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method public georadiusByMember(Ljava/lang/String;Ljava/lang/String;DLredis/clients/jedis/GeoUnit;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "D",
            "Lredis/clients/jedis/GeoUnit;",
            ")",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;"
        }
    .end annotation

    .line 3518
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3519
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->georadiusByMember(Ljava/lang/String;Ljava/lang/String;DLredis/clients/jedis/GeoUnit;)V

    .line 3520
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->GEORADIUS_WITH_PARAMS_RESULT:Lredis/clients/jedis/Builder;

    iget-object p2, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p2}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Lredis/clients/jedis/Builder;->build(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public georadiusByMember(Ljava/lang/String;Ljava/lang/String;DLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)Ljava/util/List;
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
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;"
        }
    .end annotation

    .line 3526
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3527
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lredis/clients/jedis/Client;->georadiusByMember(Ljava/lang/String;Ljava/lang/String;DLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)V

    .line 3528
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->GEORADIUS_WITH_PARAMS_RESULT:Lredis/clients/jedis/Builder;

    iget-object p2, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p2}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Lredis/clients/jedis/Builder;->build(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public get(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 151
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 152
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    sget-object v1, Lredis/clients/jedis/Protocol$Command;->GET:Lredis/clients/jedis/Protocol$Command;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-virtual {v0, v1, v2}, Lredis/clients/jedis/Client;->sendCommand(Lredis/clients/jedis/Protocol$Command;[Ljava/lang/String;)Lredis/clients/jedis/Connection;

    .line 153
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getSet(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 390
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 391
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->getSet(Ljava/lang/String;Ljava/lang/String;)V

    .line 392
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getbit(Ljava/lang/String;J)Ljava/lang/Boolean;
    .locals 2

    .line 2571
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->getbit(Ljava/lang/String;J)V

    .line 2572
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    const-wide/16 v0, 0x1

    cmp-long p3, p1, v0

    if-nez p3, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public getrange(Ljava/lang/String;JJ)Ljava/lang/String;
    .locals 6

    .line 2581
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->getrange(Ljava/lang/String;JJ)V

    .line 2582
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public varargs hdel(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 792
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 793
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->hdel(Ljava/lang/String;[Ljava/lang/String;)V

    .line 794
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public hexists(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 3

    .line 777
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 778
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->hexists(Ljava/lang/String;Ljava/lang/String;)V

    .line 779
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    const-wide/16 v0, 0x1

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public hget(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 672
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 673
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->hget(Ljava/lang/String;Ljava/lang/String;)V

    .line 674
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public hgetAll(Ljava/lang/String;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 846
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 847
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->hgetAll(Ljava/lang/String;)V

    .line 848
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_MAP:Lredis/clients/jedis/Builder;

    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lredis/clients/jedis/Builder;->build(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    return-object p1
.end method

.method public hincrBy(Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/Long;
    .locals 1

    .line 741
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 742
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->hincrBy(Ljava/lang/String;Ljava/lang/String;J)V

    .line 743
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public hincrByFloat(Ljava/lang/String;Ljava/lang/String;D)Ljava/lang/Double;
    .locals 1

    .line 763
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 764
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->hincrByFloat(Ljava/lang/String;Ljava/lang/String;D)V

    .line 765
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 766
    new-instance p2, Ljava/lang/Double;

    invoke-direct {p2, p1}, Ljava/lang/Double;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    return-object p2
.end method

.method public hkeys(Ljava/lang/String;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 819
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 820
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->hkeys(Ljava/lang/String;)V

    .line 821
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_SET:Lredis/clients/jedis/Builder;

    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lredis/clients/jedis/Builder;->build(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public hlen(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 806
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 807
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->hlen(Ljava/lang/String;)V

    .line 808
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs hmget(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 721
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 722
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->hmget(Ljava/lang/String;[Ljava/lang/String;)V

    .line 723
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public hmset(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 703
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 704
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->hmset(Ljava/lang/String;Ljava/util/Map;)V

    .line 705
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public hscan(Ljava/lang/String;I)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3094
    new-instance v0, Lredis/clients/jedis/ScanParams;

    invoke-direct {v0}, Lredis/clients/jedis/ScanParams;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lredis/clients/jedis/Jedis;->hscan(Ljava/lang/String;ILredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public hscan(Ljava/lang/String;ILredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Lredis/clients/jedis/ScanParams;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3105
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3106
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->hscan(Ljava/lang/String;ILredis/clients/jedis/ScanParams;)V

    .line 3107
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object p1

    .line 3108
    new-instance p2, Ljava/lang/String;

    const/4 p3, 0x0

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [B

    check-cast p3, [B

    invoke-direct {p2, p3}, Ljava/lang/String;-><init>([B)V

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    .line 3109
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x1

    .line 3110
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 3111
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 3112
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3113
    new-instance v0, Ljava/util/AbstractMap$SimpleEntry;

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-static {v1}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v1

    .line 3114
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/util/AbstractMap$SimpleEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 3113
    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3116
    :cond_0
    new-instance p1, Lredis/clients/jedis/ScanResult;

    invoke-direct {p1, p2, p3}, Lredis/clients/jedis/ScanResult;-><init>(ILjava/util/List;)V

    return-object p1
.end method

.method public hscan(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 3197
    new-instance v0, Lredis/clients/jedis/ScanParams;

    invoke-direct {v0}, Lredis/clients/jedis/ScanParams;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lredis/clients/jedis/Jedis;->hscan(Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public hscan(Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/ScanParams;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 3202
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3203
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->hscan(Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)V

    .line 3204
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object p1

    .line 3205
    new-instance p2, Ljava/lang/String;

    const/4 p3, 0x0

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [B

    check-cast p3, [B

    invoke-direct {p2, p3}, Ljava/lang/String;-><init>([B)V

    .line 3206
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x1

    .line 3207
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 3208
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 3209
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3210
    new-instance v0, Ljava/util/AbstractMap$SimpleEntry;

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-static {v1}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v1

    .line 3211
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/util/AbstractMap$SimpleEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 3210
    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3213
    :cond_0
    new-instance p1, Lredis/clients/jedis/ScanResult;

    invoke-direct {p1, p2, p3}, Lredis/clients/jedis/ScanResult;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object p1
.end method

.method public hset(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 656
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 657
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->hset(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 658
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public hsetnx(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 687
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 688
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->hsetnx(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 689
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public hvals(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 832
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 833
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->hvals(Ljava/lang/String;)V

    .line 834
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public incr(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 598
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 599
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->incr(Ljava/lang/String;)V

    .line 600
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public incrBy(Ljava/lang/String;J)Ljava/lang/Long;
    .locals 1

    .line 553
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 554
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->incrBy(Ljava/lang/String;J)V

    .line 555
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public incrByFloat(Ljava/lang/String;D)Ljava/lang/Double;
    .locals 1

    .line 574
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 575
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->incrByFloat(Ljava/lang/String;D)V

    .line 576
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 577
    new-instance p2, Ljava/lang/Double;

    invoke-direct {p2, p1}, Ljava/lang/Double;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    return-object p2
.end method

.method public keys(Ljava/lang/String;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 244
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 245
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->keys(Ljava/lang/String;)V

    .line 246
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_SET:Lredis/clients/jedis/Builder;

    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lredis/clients/jedis/Builder;->build(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public lindex(Ljava/lang/String;J)Ljava/lang/String;
    .locals 1

    .line 991
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 992
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->lindex(Ljava/lang/String;J)V

    .line 993
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public linsert(Ljava/lang/String;Lredis/clients/jedis/BinaryClient$LIST_POSITION;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 2526
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->linsert(Ljava/lang/String;Lredis/clients/jedis/BinaryClient$LIST_POSITION;Ljava/lang/String;Ljava/lang/String;)V

    .line 2527
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public llen(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 895
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 896
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->llen(Ljava/lang/String;)V

    .line 897
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public lpop(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1053
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1054
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->lpop(Ljava/lang/String;)V

    .line 1055
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public varargs lpush(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 880
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 881
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->lpush(Ljava/lang/String;[Ljava/lang/String;)V

    .line 882
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs lpushx(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 2497
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->lpushx(Ljava/lang/String;[Ljava/lang/String;)V

    .line 2498
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public lrange(Ljava/lang/String;JJ)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JJ)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 933
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 934
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->lrange(Ljava/lang/String;JJ)V

    .line 935
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public lrem(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 1037
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1038
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->lrem(Ljava/lang/String;JLjava/lang/String;)V

    .line 1039
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public lset(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1016
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1017
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->lset(Ljava/lang/String;JLjava/lang/String;)V

    .line 1018
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public ltrim(Ljava/lang/String;JJ)Ljava/lang/String;
    .locals 6

    .line 969
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 970
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->ltrim(Ljava/lang/String;JJ)V

    .line 971
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public varargs mget([Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 405
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 406
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->mget([Ljava/lang/String;)V

    .line 407
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public migrate(Ljava/lang/String;ILjava/lang/String;II)Ljava/lang/String;
    .locals 6

    .line 3053
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3054
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->migrate(Ljava/lang/String;ILjava/lang/String;II)V

    .line 3055
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public move(Ljava/lang/String;I)Ljava/lang/Long;
    .locals 1

    .line 374
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 375
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->move(Ljava/lang/String;I)V

    .line 376
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs mset([Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 459
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 460
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->mset([Ljava/lang/String;)V

    .line 461
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public varargs msetnx([Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 482
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 483
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->msetnx([Ljava/lang/String;)V

    .line 484
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public objectEncoding(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 2798
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->objectEncoding(Ljava/lang/String;)V

    .line 2799
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public objectIdletime(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 2803
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->objectIdletime(Ljava/lang/String;)V

    .line 2804
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public objectRefcount(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 2793
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->objectRefcount(Ljava/lang/String;)V

    .line 2794
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public persist(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 2510
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->persist(Ljava/lang/String;)V

    .line 2511
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public pexpire(Ljava/lang/String;I)Ljava/lang/Long;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    int-to-long v0, p2

    .line 2986
    invoke-virtual {p0, p1, v0, v1}, Lredis/clients/jedis/Jedis;->pexpire(Ljava/lang/String;J)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public pexpire(Ljava/lang/String;J)Ljava/lang/Long;
    .locals 1

    .line 2990
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2991
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->pexpire(Ljava/lang/String;J)V

    .line 2992
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public pexpireAt(Ljava/lang/String;J)Ljava/lang/Long;
    .locals 1

    .line 2996
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2997
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->pexpireAt(Ljava/lang/String;J)V

    .line 2998
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs pfadd(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 3421
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3422
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->pfadd(Ljava/lang/String;[Ljava/lang/String;)V

    .line 3423
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public pfcount(Ljava/lang/String;)J
    .locals 2

    .line 3427
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3428
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->pfcount(Ljava/lang/String;)V

    .line 3429
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public varargs pfcount([Ljava/lang/String;)J
    .locals 2

    .line 3434
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3435
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->pfcount([Ljava/lang/String;)V

    .line 3436
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public varargs pfmerge(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 3440
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3441
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->pfmerge(Ljava/lang/String;[Ljava/lang/String;)V

    .line 3442
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public psetex(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    int-to-long v0, p2

    .line 3009
    invoke-virtual {p0, p1, v0, v1, p3}, Lredis/clients/jedis/Jedis;->psetex(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public psetex(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 3021
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3022
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->psetex(Ljava/lang/String;JLjava/lang/String;)V

    .line 3023
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public varargs psubscribe(Lredis/clients/jedis/JedisPubSub;[Ljava/lang/String;)V
    .locals 1

    .line 2694
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2695
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->setTimeoutInfinite()V

    .line 2697
    :try_start_0
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, v0, p2}, Lredis/clients/jedis/JedisPubSub;->proceedWithPatterns(Lredis/clients/jedis/Client;[Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2699
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p2}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    throw p1
.end method

.method public pttl(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 3002
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3003
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->pttl(Ljava/lang/String;)V

    .line 3004
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public publish(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 2687
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2688
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->connect()V

    .line 2689
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->publish(Ljava/lang/String;Ljava/lang/String;)V

    .line 2690
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public pubsubChannels(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 3386
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3387
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->pubsubChannels(Ljava/lang/String;)V

    .line 3388
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public pubsubNumPat()Ljava/lang/Long;
    .locals 1

    .line 3392
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3393
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->pubsubNumPat()V

    .line 3394
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public varargs pubsubNumSub([Ljava/lang/String;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 3398
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3399
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->pubsubNumSub([Ljava/lang/String;)V

    .line 3400
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->PUBSUB_NUMSUB_MAP:Lredis/clients/jedis/Builder;

    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lredis/clients/jedis/Builder;->build(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    return-object p1
.end method

.method public randomKey()Ljava/lang/String;
    .locals 1

    .line 257
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 258
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->randomKey()V

    .line 259
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public readonly()Ljava/lang/String;
    .locals 1

    .line 3260
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->readonly()V

    .line 3261
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public rename(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 272
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 273
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->rename(Ljava/lang/String;Ljava/lang/String;)V

    .line 274
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public renamenx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 286
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 287
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->renamenx(Ljava/lang/String;Ljava/lang/String;)V

    .line 288
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public restore(Ljava/lang/String;I[B)Ljava/lang/String;
    .locals 1

    .line 2979
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2980
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->restore(Ljava/lang/String;I[B)V

    .line 2981
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public rpop(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1069
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1070
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->rpop(Ljava/lang/String;)V

    .line 1071
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public rpoplpush(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1090
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1091
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->rpoplpush(Ljava/lang/String;Ljava/lang/String;)V

    .line 1092
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public varargs rpush(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 863
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 864
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->rpush(Ljava/lang/String;[Ljava/lang/String;)V

    .line 865
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs rpushx(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 2515
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->rpushx(Ljava/lang/String;[Ljava/lang/String;)V

    .line 2516
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs sadd(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 1107
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1108
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sadd(Ljava/lang/String;[Ljava/lang/String;)V

    .line 1109
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public scan(I)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3065
    new-instance v0, Lredis/clients/jedis/ScanParams;

    invoke-direct {v0}, Lredis/clients/jedis/ScanParams;-><init>()V

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Jedis;->scan(ILredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public scan(ILredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lredis/clients/jedis/ScanParams;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3075
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3076
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->scan(ILredis/clients/jedis/ScanParams;)V

    .line 3077
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object p1

    .line 3078
    new-instance p2, Ljava/lang/String;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    check-cast v0, [B

    invoke-direct {p2, v0}, Ljava/lang/String;-><init>([B)V

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    .line 3079
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x1

    .line 3080
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 3081
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 3082
    invoke-static {v1}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3084
    :cond_0
    new-instance p1, Lredis/clients/jedis/ScanResult;

    invoke-direct {p1, p2, v0}, Lredis/clients/jedis/ScanResult;-><init>(ILjava/util/List;)V

    return-object p1
.end method

.method public scan(Ljava/lang/String;)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 3180
    new-instance v0, Lredis/clients/jedis/ScanParams;

    invoke-direct {v0}, Lredis/clients/jedis/ScanParams;-><init>()V

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Jedis;->scan(Ljava/lang/String;Lredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public scan(Ljava/lang/String;Lredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/ScanParams;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 3184
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3185
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->scan(Ljava/lang/String;Lredis/clients/jedis/ScanParams;)V

    .line 3186
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object p1

    .line 3187
    new-instance p2, Ljava/lang/String;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    check-cast v0, [B

    invoke-direct {p2, v0}, Ljava/lang/String;-><init>([B)V

    .line 3188
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x1

    .line 3189
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 3190
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 3191
    invoke-static {v1}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3193
    :cond_0
    new-instance p1, Lredis/clients/jedis/ScanResult;

    invoke-direct {p1, p2, v0}, Lredis/clients/jedis/ScanResult;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object p1
.end method

.method public scard(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 1206
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1207
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->scard(Ljava/lang/String;)V

    .line 1208
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public scriptExists(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 2763
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Jedis;->scriptExists([Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    return-object p1
.end method

.method public varargs scriptExists([Ljava/lang/String;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 2767
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->scriptExists([Ljava/lang/String;)V

    .line 2768
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerMultiBulkReply()Ljava/util/List;

    move-result-object p1

    .line 2769
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2771
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 2772
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    const-wide/16 v3, 0x1

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :goto_1
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public scriptLoad(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 2778
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->scriptLoad(Ljava/lang/String;)V

    .line 2779
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public varargs sdiff([Ljava/lang/String;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1326
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1327
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->sdiff([Ljava/lang/String;)V

    .line 1328
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->STRING_SET:Lredis/clients/jedis/Builder;

    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lredis/clients/jedis/Builder;->build(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public varargs sdiffstore(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 1339
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1340
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sdiffstore(Ljava/lang/String;[Ljava/lang/String;)V

    .line 1341
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public sentinelFailover(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 2941
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "failover"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Lredis/clients/jedis/Client;->sentinel([Ljava/lang/String;)V

    .line 2942
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public sentinelGetMasterAddrByName(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2875
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "get-master-addr-by-name"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Lredis/clients/jedis/Client;->sentinel([Ljava/lang/String;)V

    .line 2876
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object p1

    .line 2877
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->STRING_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Builder;->build(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public sentinelMasters()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 2855
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    const-string v1, "masters"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lredis/clients/jedis/Client;->sentinel([Ljava/lang/String;)V

    .line 2856
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object v0

    .line 2858
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2859
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 2860
    sget-object v3, Lredis/clients/jedis/BuilderFactory;->STRING_MAP:Lredis/clients/jedis/Builder;

    check-cast v2, Ljava/util/List;

    invoke-virtual {v3, v2}, Lredis/clients/jedis/Builder;->build(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public sentinelMonitor(Ljava/lang/String;Ljava/lang/String;II)Ljava/lang/String;
    .locals 4

    .line 2946
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "monitor"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object p1, v1, v2

    const/4 p1, 0x2

    aput-object p2, v1, p1

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x3

    aput-object p1, v1, p2

    .line 2947
    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x4

    aput-object p1, v1, p2

    .line 2946
    invoke-virtual {v0, v1}, Lredis/clients/jedis/Client;->sentinel([Ljava/lang/String;)V

    .line 2948
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public sentinelRemove(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 2952
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "remove"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Lredis/clients/jedis/Client;->sentinel([Ljava/lang/String;)V

    .line 2953
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public sentinelReset(Ljava/lang/String;)Ljava/lang/Long;
    .locals 4

    .line 2889
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "reset"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Lredis/clients/jedis/Client;->sentinel([Ljava/lang/String;)V

    .line 2890
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public sentinelSet(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 2958
    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result v0

    const/4 v1, 0x2

    mul-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v1

    .line 2959
    new-array v0, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "set"

    .line 2961
    aput-object v3, v0, v2

    const/4 v2, 0x1

    .line 2962
    aput-object p1, v0, v2

    .line 2963
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    add-int/lit8 v2, v1, 0x1

    .line 2964
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v0, v1

    add-int/lit8 v1, v2, 0x1

    .line 2965
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    aput-object p2, v0, v2

    goto :goto_0

    .line 2968
    :cond_0
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, v0}, Lredis/clients/jedis/Client;->sentinel([Ljava/lang/String;)V

    .line 2969
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public sentinelSlaves(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 2930
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "slaves"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Lredis/clients/jedis/Client;->sentinel([Ljava/lang/String;)V

    .line 2931
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object p1

    .line 2933
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2934
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 2935
    sget-object v2, Lredis/clients/jedis/BuilderFactory;->STRING_MAP:Lredis/clients/jedis/Builder;

    check-cast v1, Ljava/util/List;

    invoke-virtual {v2, v1}, Lredis/clients/jedis/Builder;->build(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 119
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 120
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 3027
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3028
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 3029
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .locals 6

    .line 3034
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3035
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 3036
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;
    .locals 7

    .line 137
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 138
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-wide v5, p5

    invoke-virtual/range {v0 .. v6}, Lredis/clients/jedis/Client;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    .line 139
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setDataSource(Lredis/clients/util/Pool;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lredis/clients/util/Pool<",
            "Lredis/clients/jedis/Jedis;",
            ">;)V"
        }
    .end annotation

    .line 3417
    iput-object p1, p0, Lredis/clients/jedis/Jedis;->dataSource:Lredis/clients/util/Pool;

    return-void
.end method

.method public setbit(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/Boolean;
    .locals 1

    .line 2560
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->setbit(Ljava/lang/String;JLjava/lang/String;)V

    .line 2561
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    const-wide/16 p3, 0x1

    cmp-long v0, p1, p3

    if-nez v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public setbit(Ljava/lang/String;JZ)Ljava/lang/Boolean;
    .locals 1

    .line 2555
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->setbit(Ljava/lang/String;JZ)V

    .line 2556
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    const-wide/16 p3, 0x1

    cmp-long v0, p1, p3

    if-nez v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public setex(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 437
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 438
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->setex(Ljava/lang/String;ILjava/lang/String;)V

    .line 439
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setnx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 420
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 421
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->setnx(Ljava/lang/String;Ljava/lang/String;)V

    .line 422
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public setrange(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 2576
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->setrange(Ljava/lang/String;JLjava/lang/String;)V

    .line 2577
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs sinter([Ljava/lang/String;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1242
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1243
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->sinter([Ljava/lang/String;)V

    .line 1244
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    .line 1246
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 1248
    :cond_0
    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public varargs sinterstore(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 1262
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1263
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sinterstore(Ljava/lang/String;[Ljava/lang/String;)V

    .line 1264
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public sismember(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 3

    .line 1221
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1222
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sismember(Ljava/lang/String;Ljava/lang/String;)V

    .line 1223
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    const-wide/16 v0, 0x1

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public slowlogGet()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lredis/clients/util/Slowlog;",
            ">;"
        }
    .end annotation

    .line 2783
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->slowlogGet()V

    .line 2784
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lredis/clients/util/Slowlog;->from(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public slowlogGet(J)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lredis/clients/util/Slowlog;",
            ">;"
        }
    .end annotation

    .line 2788
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->slowlogGet(J)V

    .line 2789
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lredis/clients/util/Slowlog;->from(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public smembers(Ljava/lang/String;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1121
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1122
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->smembers(Ljava/lang/String;)V

    .line 1123
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    .line 1125
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 1127
    :cond_0
    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public smove(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 1193
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1194
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->smove(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1195
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public sort(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 1820
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1821
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sort(Ljava/lang/String;Ljava/lang/String;)V

    .line 1822
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public sort(Ljava/lang/String;Lredis/clients/jedis/SortingParams;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 1801
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1802
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->sort(Ljava/lang/String;Lredis/clients/jedis/SortingParams;Ljava/lang/String;)V

    .line 1803
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public sort(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1590
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1591
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->sort(Ljava/lang/String;)V

    .line 1592
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public sort(Ljava/lang/String;Lredis/clients/jedis/SortingParams;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/SortingParams;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1670
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1671
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sort(Ljava/lang/String;Lredis/clients/jedis/SortingParams;)V

    .line 1672
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public spop(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1158
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1159
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->spop(Ljava/lang/String;)V

    .line 1160
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public spop(Ljava/lang/String;J)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1164
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1165
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->spop(Ljava/lang/String;J)V

    .line 1166
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    .line 1168
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 1170
    :cond_0
    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public srandmember(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1355
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1356
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->srandmember(Ljava/lang/String;)V

    .line 1357
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public srandmember(Ljava/lang/String;I)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1361
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1362
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->srandmember(Ljava/lang/String;I)V

    .line 1363
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public varargs srem(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 1141
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1142
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->srem(Ljava/lang/String;[Ljava/lang/String;)V

    .line 1143
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public sscan(Ljava/lang/String;I)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3126
    new-instance v0, Lredis/clients/jedis/ScanParams;

    invoke-direct {v0}, Lredis/clients/jedis/ScanParams;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lredis/clients/jedis/Jedis;->sscan(Ljava/lang/String;ILredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public sscan(Ljava/lang/String;ILredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Lredis/clients/jedis/ScanParams;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3136
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3137
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->sscan(Ljava/lang/String;ILredis/clients/jedis/ScanParams;)V

    .line 3138
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object p1

    .line 3139
    new-instance p2, Ljava/lang/String;

    const/4 p3, 0x0

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [B

    check-cast p3, [B

    invoke-direct {p2, p3}, Ljava/lang/String;-><init>([B)V

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    .line 3140
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x1

    .line 3141
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 3142
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 3143
    invoke-static {v0}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3145
    :cond_0
    new-instance p1, Lredis/clients/jedis/ScanResult;

    invoke-direct {p1, p2, p3}, Lredis/clients/jedis/ScanResult;-><init>(ILjava/util/List;)V

    return-object p1
.end method

.method public sscan(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 3217
    new-instance v0, Lredis/clients/jedis/ScanParams;

    invoke-direct {v0}, Lredis/clients/jedis/ScanParams;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lredis/clients/jedis/Jedis;->sscan(Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public sscan(Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/ScanParams;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 3221
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3222
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->sscan(Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)V

    .line 3223
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object p1

    .line 3224
    new-instance p2, Ljava/lang/String;

    const/4 p3, 0x0

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [B

    check-cast p3, [B

    invoke-direct {p2, p3}, Ljava/lang/String;-><init>([B)V

    .line 3225
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x1

    .line 3226
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 3227
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 3228
    invoke-static {v0}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3230
    :cond_0
    new-instance p1, Lredis/clients/jedis/ScanResult;

    invoke-direct {p1, p2, p3}, Lredis/clients/jedis/ScanResult;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object p1
.end method

.method public strlen(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 2492
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->strlen(Ljava/lang/String;)V

    .line 2493
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs subscribe(Lredis/clients/jedis/JedisPubSub;[Ljava/lang/String;)V
    .locals 1

    .line 2678
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->setTimeoutInfinite()V

    .line 2680
    :try_start_0
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, v0, p2}, Lredis/clients/jedis/JedisPubSub;->proceed(Lredis/clients/jedis/Client;[Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2682
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p2}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    throw p1
.end method

.method public substr(Ljava/lang/String;II)Ljava/lang/String;
    .locals 1

    .line 638
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 639
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->substr(Ljava/lang/String;II)V

    .line 640
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public varargs sunion([Ljava/lang/String;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1280
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1281
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->sunion([Ljava/lang/String;)V

    .line 1282
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    .line 1284
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 1286
    :cond_0
    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public varargs sunionstore(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 1299
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1300
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sunionstore(Ljava/lang/String;[Ljava/lang/String;)V

    .line 1301
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public ttl(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 358
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 359
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->ttl(Ljava/lang/String;)V

    .line 360
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public type(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 210
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 211
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->type(Ljava/lang/String;)V

    .line 212
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public varargs watch([Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1572
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->watch([Ljava/lang/String;)V

    .line 1573
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public zadd(Ljava/lang/String;DLjava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 1383
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1384
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->zadd(Ljava/lang/String;DLjava/lang/String;)V

    .line 1385
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zadd(Ljava/lang/String;DLjava/lang/String;Lredis/clients/jedis/params/sortedset/ZAddParams;)Ljava/lang/Long;
    .locals 6

    .line 1391
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1392
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zadd(Ljava/lang/String;DLjava/lang/String;Lredis/clients/jedis/params/sortedset/ZAddParams;)V

    .line 1393
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zadd(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Long;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)",
            "Ljava/lang/Long;"
        }
    .end annotation

    .line 1397
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1398
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zadd(Ljava/lang/String;Ljava/util/Map;)V

    .line 1399
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zadd(Ljava/lang/String;Ljava/util/Map;Lredis/clients/jedis/params/sortedset/ZAddParams;)Ljava/lang/Long;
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
            "Ljava/lang/Long;"
        }
    .end annotation

    .line 1404
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1405
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zadd(Ljava/lang/String;Ljava/util/Map;Lredis/clients/jedis/params/sortedset/ZAddParams;)V

    .line 1406
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zcard(Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 1549
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1550
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->zcard(Ljava/lang/String;)V

    .line 1551
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zcount(Ljava/lang/String;DD)Ljava/lang/Long;
    .locals 6

    .line 1892
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1893
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zcount(Ljava/lang/String;DD)V

    .line 1894
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zcount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 1898
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1899
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zcount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1900
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zincrby(Ljava/lang/String;DLjava/lang/String;)Ljava/lang/Double;
    .locals 1

    .line 1456
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1457
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->zincrby(Ljava/lang/String;DLjava/lang/String;)V

    .line 1458
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    .line 1459
    invoke-static {p1}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public zincrby(Ljava/lang/String;DLjava/lang/String;Lredis/clients/jedis/params/sortedset/ZIncrByParams;)Ljava/lang/Double;
    .locals 6

    .line 1464
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1465
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zincrby(Ljava/lang/String;DLjava/lang/String;Lredis/clients/jedis/params/sortedset/ZIncrByParams;)V

    .line 1466
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 1471
    :cond_0
    invoke-static {p1}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public varargs zinterstore(Ljava/lang/String;Lredis/clients/jedis/ZParams;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 2427
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2428
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zinterstore(Ljava/lang/String;Lredis/clients/jedis/ZParams;[Ljava/lang/String;)V

    .line 2429
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs zinterstore(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 2390
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2391
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zinterstore(Ljava/lang/String;[Ljava/lang/String;)V

    .line 2392
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zlexcount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 2434
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2435
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zlexcount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2436
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zrange(Ljava/lang/String;JJ)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JJ)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1411
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1412
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrange(Ljava/lang/String;JJ)V

    .line 1413
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    .line 1415
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 1417
    :cond_0
    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2441
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2442
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2443
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    .line 2445
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 2447
    :cond_0
    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2453
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2454
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 2455
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    .line 2457
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 2459
    :cond_0
    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScore(Ljava/lang/String;DD)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DD)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1952
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1953
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeByScore(Ljava/lang/String;DD)V

    .line 1954
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    .line 1956
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 1958
    :cond_0
    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScore(Ljava/lang/String;DDII)Ljava/util/Set;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DDII)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2020
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2021
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lredis/clients/jedis/Client;->zrangeByScore(Ljava/lang/String;DDII)V

    .line 2022
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    .line 2024
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 2026
    :cond_0
    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1962
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1963
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1964
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    .line 1966
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 1968
    :cond_0
    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2031
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2032
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 2033
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    .line 2035
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 2037
    :cond_0
    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScoreWithScores(Ljava/lang/String;DD)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DD)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 2088
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2089
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeByScoreWithScores(Ljava/lang/String;DD)V

    .line 2090
    invoke-direct {p0}, Lredis/clients/jedis/Jedis;->getTupledSet()Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScoreWithScores(Ljava/lang/String;DDII)Ljava/util/Set;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DDII)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 2148
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2149
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lredis/clients/jedis/Client;->zrangeByScoreWithScores(Ljava/lang/String;DDII)V

    .line 2150
    invoke-direct {p0}, Lredis/clients/jedis/Jedis;->getTupledSet()Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 2094
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2095
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2096
    invoke-direct {p0}, Lredis/clients/jedis/Jedis;->getTupledSet()Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 2155
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2156
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 2157
    invoke-direct {p0}, Lredis/clients/jedis/Jedis;->getTupledSet()Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeWithScores(Ljava/lang/String;JJ)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JJ)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 1529
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1530
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeWithScores(Ljava/lang/String;JJ)V

    .line 1531
    invoke-direct {p0}, Lredis/clients/jedis/Jedis;->getTupledSet()Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrank(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 1491
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1492
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zrank(Ljava/lang/String;Ljava/lang/String;)V

    .line 1493
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs zrem(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 1432
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1433
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zrem(Ljava/lang/String;[Ljava/lang/String;)V

    .line 1434
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 2486
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2487
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zremrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2488
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByRank(Ljava/lang/String;JJ)Ljava/lang/Long;
    .locals 6

    .line 2256
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2257
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zremrangeByRank(Ljava/lang/String;JJ)V

    .line 2258
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByScore(Ljava/lang/String;DD)Ljava/lang/Long;
    .locals 6

    .line 2275
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2276
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zremrangeByScore(Ljava/lang/String;DD)V

    .line 2277
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 2281
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2282
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zremrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2283
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zrevrange(Ljava/lang/String;JJ)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JJ)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1519
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1520
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrange(Ljava/lang/String;JJ)V

    .line 1521
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    .line 1523
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 1525
    :cond_0
    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2464
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2465
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrevrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2466
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    .line 2468
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 2470
    :cond_0
    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2475
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2476
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 2477
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    .line 2479
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 2481
    :cond_0
    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScore(Ljava/lang/String;DD)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DD)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2178
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2179
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeByScore(Ljava/lang/String;DD)V

    .line 2180
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    .line 2182
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 2184
    :cond_0
    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScore(Ljava/lang/String;DDII)Ljava/util/Set;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DDII)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2199
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2200
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lredis/clients/jedis/Client;->zrevrangeByScore(Ljava/lang/String;DDII)V

    .line 2201
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    .line 2203
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 2205
    :cond_0
    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2188
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2189
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrevrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2190
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    .line 2192
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 2194
    :cond_0
    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2230
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2231
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 2232
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_0

    .line 2234
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 2236
    :cond_0
    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScoreWithScores(Ljava/lang/String;DD)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DD)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 2209
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2210
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeByScoreWithScores(Ljava/lang/String;DD)V

    .line 2211
    invoke-direct {p0}, Lredis/clients/jedis/Jedis;->getTupledSet()Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScoreWithScores(Ljava/lang/String;DDII)Ljava/util/Set;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "DDII)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 2216
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2217
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move v6, p6

    move v7, p7

    invoke-virtual/range {v0 .. v7}, Lredis/clients/jedis/Client;->zrevrangeByScoreWithScores(Ljava/lang/String;DDII)V

    .line 2218
    invoke-direct {p0}, Lredis/clients/jedis/Jedis;->getTupledSet()Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 2240
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2241
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrevrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2242
    invoke-direct {p0}, Lredis/clients/jedis/Jedis;->getTupledSet()Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "II)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 2223
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2224
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 2225
    invoke-direct {p0}, Lredis/clients/jedis/Jedis;->getTupledSet()Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeWithScores(Ljava/lang/String;JJ)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JJ)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 1535
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1536
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeWithScores(Ljava/lang/String;JJ)V

    .line 1537
    invoke-direct {p0}, Lredis/clients/jedis/Jedis;->getTupledSet()Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrank(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 1513
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1514
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zrevrank(Ljava/lang/String;Ljava/lang/String;)V

    .line 1515
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zscan(Ljava/lang/String;I)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Lredis/clients/jedis/ScanResult<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3155
    new-instance v0, Lredis/clients/jedis/ScanParams;

    invoke-direct {v0}, Lredis/clients/jedis/ScanParams;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lredis/clients/jedis/Jedis;->zscan(Ljava/lang/String;ILredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public zscan(Ljava/lang/String;ILredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Lredis/clients/jedis/ScanParams;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 3165
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3166
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zscan(Ljava/lang/String;ILredis/clients/jedis/ScanParams;)V

    .line 3167
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object p1

    .line 3168
    new-instance p2, Ljava/lang/String;

    const/4 p3, 0x0

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [B

    check-cast p3, [B

    invoke-direct {p2, p3}, Ljava/lang/String;-><init>([B)V

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    .line 3169
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x1

    .line 3170
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 3171
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 3172
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3173
    new-instance v0, Lredis/clients/jedis/Tuple;

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-static {v1}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v1

    .line 3174
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v2

    .line 3173
    invoke-static {v2}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lredis/clients/jedis/Tuple;-><init>(Ljava/lang/String;Ljava/lang/Double;)V

    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3176
    :cond_0
    new-instance p1, Lredis/clients/jedis/ScanResult;

    invoke-direct {p1, p2, p3}, Lredis/clients/jedis/ScanResult;-><init>(ILjava/util/List;)V

    return-object p1
.end method

.method public zscan(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 3234
    new-instance v0, Lredis/clients/jedis/ScanParams;

    invoke-direct {v0}, Lredis/clients/jedis/ScanParams;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lredis/clients/jedis/Jedis;->zscan(Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public zscan(Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/ScanParams;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 3238
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 3239
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zscan(Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)V

    .line 3240
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object p1

    .line 3241
    new-instance p2, Ljava/lang/String;

    const/4 p3, 0x0

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, [B

    check-cast p3, [B

    invoke-direct {p2, p3}, Ljava/lang/String;-><init>([B)V

    .line 3242
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x1

    .line 3243
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 3244
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 3245
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3246
    new-instance v0, Lredis/clients/jedis/Tuple;

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-static {v1}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v1

    .line 3247
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v2

    .line 3246
    invoke-static {v2}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lredis/clients/jedis/Tuple;-><init>(Ljava/lang/String;Ljava/lang/Double;)V

    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3249
    :cond_0
    new-instance p1, Lredis/clients/jedis/ScanResult;

    invoke-direct {p1, p2, p3}, Lredis/clients/jedis/ScanResult;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object p1
.end method

.method public zscore(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Double;
    .locals 1

    .line 1565
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 1566
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zscore(Ljava/lang/String;Ljava/lang/String;)V

    .line 1567
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1568
    new-instance p2, Ljava/lang/Double;

    invoke-direct {p2, p1}, Ljava/lang/Double;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    return-object p2
.end method

.method public varargs zunionstore(Ljava/lang/String;Lredis/clients/jedis/ZParams;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 2354
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2355
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zunionstore(Ljava/lang/String;Lredis/clients/jedis/ZParams;[Ljava/lang/String;)V

    .line 2356
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs zunionstore(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 1

    .line 2317
    invoke-virtual {p0}, Lredis/clients/jedis/Jedis;->checkIsInMultiOrPipeline()V

    .line 2318
    iget-object v0, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zunionstore(Ljava/lang/String;[Ljava/lang/String;)V

    .line 2319
    iget-object p1, p0, Lredis/clients/jedis/Jedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
