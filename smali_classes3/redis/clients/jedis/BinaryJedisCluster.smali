.class public Lredis/clients/jedis/BinaryJedisCluster;
.super Ljava/lang/Object;
.source "BinaryJedisCluster.java"

# interfaces
.implements Lredis/clients/jedis/BasicCommands;
.implements Lredis/clients/jedis/BinaryJedisClusterCommands;
.implements Lredis/clients/jedis/MultiKeyBinaryJedisClusterCommands;
.implements Lredis/clients/jedis/JedisClusterBinaryScriptingCommands;
.implements Ljava/io/Closeable;


# static fields
.field protected static final DEFAULT_MAX_REDIRECTIONS:I = 0x5

.field protected static final DEFAULT_TIMEOUT:I = 0x7d0

.field public static final HASHSLOTS:S = 0x4000s


# instance fields
.field protected connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

.field protected maxAttempts:I


# direct methods
.method public constructor <init>(Ljava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/HostAndPort;",
            ">;)V"
        }
    .end annotation

    const/16 v0, 0x7d0

    .line 36
    invoke-direct {p0, p1, v0}, Lredis/clients/jedis/BinaryJedisCluster;-><init>(Ljava/util/Set;I)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Set;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/HostAndPort;",
            ">;I)V"
        }
    .end annotation

    .line 32
    new-instance v0, Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;

    invoke-direct {v0}, Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;-><init>()V

    const/4 v1, 0x5

    invoke-direct {p0, p1, p2, v1, v0}, Lredis/clients/jedis/BinaryJedisCluster;-><init>(Ljava/util/Set;IILorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Set;IIILjava/lang/String;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/HostAndPort;",
            ">;III",
            "Ljava/lang/String;",
            "Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;",
            ")V"
        }
    .end annotation

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    new-instance v6, Lredis/clients/jedis/JedisSlotBasedConnectionHandler;

    move-object v0, v6

    move-object v1, p1

    move-object v2, p6

    move v3, p2

    move v4, p3

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisSlotBasedConnectionHandler;-><init>(Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;IILjava/lang/String;)V

    iput-object v6, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    .line 56
    iput p4, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    return-void
.end method

.method public constructor <init>(Ljava/util/Set;IIILorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/HostAndPort;",
            ">;III",
            "Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;",
            ")V"
        }
    .end annotation

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Lredis/clients/jedis/JedisSlotBasedConnectionHandler;

    invoke-direct {v0, p1, p5, p2, p3}, Lredis/clients/jedis/JedisSlotBasedConnectionHandler;-><init>(Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;II)V

    iput-object v0, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    .line 50
    iput p4, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    return-void
.end method

.method public constructor <init>(Ljava/util/Set;IILorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/HostAndPort;",
            ">;II",
            "Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;",
            ")V"
        }
    .end annotation

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance v0, Lredis/clients/jedis/JedisSlotBasedConnectionHandler;

    invoke-direct {v0, p1, p4, p2}, Lredis/clients/jedis/JedisSlotBasedConnectionHandler;-><init>(Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;I)V

    iput-object v0, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    .line 43
    iput p3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    return-void
.end method


# virtual methods
.method public append([B[B)Ljava/lang/Long;
    .locals 7

    .line 323
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$26;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$26;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B)V

    .line 328
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$26;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public auth(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1718
    new-instance p1, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string v0, "No way to dispatch this command to Redis Cluster."

    invoke-direct {p1, v0}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bgrewriteaof()Ljava/lang/String;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1748
    new-instance v0, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string v1, "No way to dispatch this command to Redis Cluster."

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public bgsave()Ljava/lang/String;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1738
    new-instance v0, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string v1, "No way to dispatch this command to Redis Cluster."

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public bitcount([B)Ljava/lang/Long;
    .locals 3

    .line 1105
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$103;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$103;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 1110
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$103;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public bitcount([BJJ)Ljava/lang/Long;
    .locals 10

    .line 1115
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$104;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$104;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJJ)V

    .line 1120
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$104;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs bitfield([B[[B)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 2045
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$171;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$171;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[[B)V

    .line 2050
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$171;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public varargs bitop(Lredis/clients/jedis/BitOP;[B[[B)Ljava/lang/Long;
    .locals 9

    .line 1615
    invoke-static {p2, p3}, Lredis/clients/util/KeyMergeUtil;->merge([B[[B)[[B

    move-result-object v0

    .line 1617
    new-instance v8, Lredis/clients/jedis/BinaryJedisCluster$151;

    iget-object v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v4, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v1, v8

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    invoke-direct/range {v1 .. v7}, Lredis/clients/jedis/BinaryJedisCluster$151;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILredis/clients/jedis/BitOP;[B[[B)V

    array-length p1, v0

    .line 1622
    invoke-virtual {v8, p1, v0}, Lredis/clients/jedis/BinaryJedisCluster$151;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs blpop(I[[B)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[[B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 1337
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$126;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$126;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;II[[B)V

    array-length p1, p2

    .line 1342
    invoke-virtual {v6, p1, p2}, Lredis/clients/jedis/BinaryJedisCluster$126;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public varargs brpop(I[[B)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[[B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 1347
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$127;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$127;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;II[[B)V

    array-length p1, p2

    .line 1352
    invoke-virtual {v6, p1, p2}, Lredis/clients/jedis/BinaryJedisCluster$127;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public brpoplpush([B[BI)[B
    .locals 8

    .line 1573
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$147;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$147;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[BI)V

    const/4 p3, 0x2

    new-array v0, p3, [[B

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p2, v0, p1

    .line 1578
    invoke-virtual {v7, p3, v0}, Lredis/clients/jedis/BinaryJedisCluster$147;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    if-eqz v0, :cond_0

    .line 62
    invoke-virtual {v0}, Lredis/clients/jedis/JedisClusterConnectionHandler;->close()V

    :cond_0
    return-void
.end method

.method public configResetStat()Ljava/lang/String;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1838
    new-instance v0, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string v1, "No way to dispatch this command to Redis Cluster."

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public dbSize()Ljava/lang/Long;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1688
    new-instance v0, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string v1, "No way to dispatch this command to Redis Cluster."

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public debug(Lredis/clients/jedis/DebugParams;)Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1828
    new-instance p1, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string v0, "No way to dispatch this command to Redis Cluster."

    invoke-direct {p1, v0}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public decr([B)Ljava/lang/Long;
    .locals 3

    .line 283
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$22;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$22;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 288
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$22;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public decrBy([BJ)Ljava/lang/Long;
    .locals 8

    .line 273
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$21;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$21;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJ)V

    .line 278
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$21;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public del([B)Ljava/lang/Long;
    .locals 3

    .line 1084
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$101;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$101;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 1089
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$101;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs del([[B)Ljava/lang/Long;
    .locals 3

    .line 1327
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$125;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$125;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[[B)V

    array-length v1, p1

    .line 1332
    invoke-virtual {v0, v1, p1}, Lredis/clients/jedis/BinaryJedisCluster$125;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public echo([B)[B
    .locals 3

    .line 1095
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$102;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$102;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 1100
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$102;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method

.method public varargs eval([BI[[B)Ljava/lang/Object;
    .locals 8

    .line 1227
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$115;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$115;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BI[[B)V

    .line 1232
    invoke-virtual {v7, p2, p3}, Lredis/clients/jedis/BinaryJedisCluster$115;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public eval([BLjava/util/List;Ljava/util/List;)Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/List<",
            "[B>;",
            "Ljava/util/List<",
            "[B>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1237
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$116;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$116;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BLjava/util/List;Ljava/util/List;)V

    .line 1242
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    new-array p3, p3, [[B

    invoke-interface {p2, p3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [[B

    invoke-virtual {v7, p1, p2}, Lredis/clients/jedis/BinaryJedisCluster$116;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public eval([B[B)Ljava/lang/Object;
    .locals 3

    .line 1247
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$117;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$117;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 1252
    invoke-virtual {v0, p2}, Lredis/clients/jedis/BinaryJedisCluster$117;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public varargs eval([B[B[[B)Ljava/lang/Object;
    .locals 8

    .line 1217
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$114;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$114;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[[B)V

    .line 1222
    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v7, p1, p3}, Lredis/clients/jedis/BinaryJedisCluster$114;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public varargs evalsha([BI[[B)Ljava/lang/Object;
    .locals 8

    .line 1277
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$120;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$120;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BI[[B)V

    .line 1282
    invoke-virtual {v7, p2, p3}, Lredis/clients/jedis/BinaryJedisCluster$120;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public evalsha([BLjava/util/List;Ljava/util/List;)Ljava/lang/Object;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/List<",
            "[B>;",
            "Ljava/util/List<",
            "[B>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1267
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$119;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$119;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BLjava/util/List;Ljava/util/List;)V

    .line 1272
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    new-array p3, p3, [[B

    invoke-interface {p2, p3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [[B

    invoke-virtual {v7, p1, p2}, Lredis/clients/jedis/BinaryJedisCluster$119;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public evalsha([B[B)Ljava/lang/Object;
    .locals 3

    .line 1257
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$118;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$118;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 1262
    invoke-virtual {v0, p2}, Lredis/clients/jedis/BinaryJedisCluster$118;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public exists([B)Ljava/lang/Boolean;
    .locals 3

    .line 103
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$4;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$4;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 108
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$4;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    return-object p1
.end method

.method public varargs exists([[B)Ljava/lang/Long;
    .locals 3

    .line 113
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$5;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$5;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[[B)V

    array-length v1, p1

    .line 118
    invoke-virtual {v0, v1, p1}, Lredis/clients/jedis/BinaryJedisCluster$5;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public expire([BI)Ljava/lang/Long;
    .locals 7

    .line 143
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$8;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$8;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BI)V

    .line 148
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$8;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public expireAt([BJ)Ljava/lang/Long;
    .locals 8

    .line 163
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$10;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$10;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJ)V

    .line 168
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$10;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public flushAll()Ljava/lang/String;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1708
    new-instance v0, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string v1, "No way to dispatch this command to Redis Cluster."

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public flushDB()Ljava/lang/String;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1678
    new-instance v0, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string v1, "No way to dispatch this command to Redis Cluster."

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public geoadd([BDD[B)Ljava/lang/Long;
    .locals 12

    move-object v10, p0

    .line 1854
    new-instance v11, Lredis/clients/jedis/BinaryJedisCluster$154;

    iget-object v2, v10, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, v10, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v11

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide/from16 v7, p4

    move-object/from16 v9, p6

    invoke-direct/range {v0 .. v9}, Lredis/clients/jedis/BinaryJedisCluster$154;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BDD[B)V

    move-object v0, p1

    .line 1859
    invoke-virtual {v11, p1}, Lredis/clients/jedis/BinaryJedisCluster$154;->runBinary([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    return-object v0
.end method

.method public geoadd([BLjava/util/Map;)Ljava/lang/Long;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "[B",
            "Lredis/clients/jedis/GeoCoordinate;",
            ">;)",
            "Ljava/lang/Long;"
        }
    .end annotation

    .line 1864
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$155;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$155;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BLjava/util/Map;)V

    .line 1869
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$155;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public geodist([B[B[B)Ljava/lang/Double;
    .locals 8

    .line 1874
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$156;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$156;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[B)V

    .line 1879
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$156;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Double;

    return-object p1
.end method

.method public geodist([B[B[BLredis/clients/jedis/GeoUnit;)Ljava/lang/Double;
    .locals 9

    .line 1885
    new-instance v8, Lredis/clients/jedis/BinaryJedisCluster$157;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v8

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/BinaryJedisCluster$157;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[BLredis/clients/jedis/GeoUnit;)V

    .line 1890
    invoke-virtual {v8, p1}, Lredis/clients/jedis/BinaryJedisCluster$157;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Double;

    return-object p1
.end method

.method public varargs geohash([B[[B)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 1895
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$158;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$158;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[[B)V

    .line 1900
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$158;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public varargs geopos([B[[B)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoCoordinate;",
            ">;"
        }
    .end annotation

    .line 1905
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$159;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$159;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[[B)V

    .line 1910
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$159;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public georadius([BDDDLredis/clients/jedis/GeoUnit;)Ljava/util/List;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDD",
            "Lredis/clients/jedis/GeoUnit;",
            ")",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;"
        }
    .end annotation

    move-object v12, p0

    .line 1916
    new-instance v13, Lredis/clients/jedis/BinaryJedisCluster$160;

    iget-object v2, v12, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, v12, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v13

    move-object v1, p0

    move-object v4, p1

    move-wide/from16 v5, p2

    move-wide/from16 v7, p4

    move-wide/from16 v9, p6

    move-object/from16 v11, p8

    invoke-direct/range {v0 .. v11}, Lredis/clients/jedis/BinaryJedisCluster$160;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BDDDLredis/clients/jedis/GeoUnit;)V

    move-object v0, p1

    .line 1921
    invoke-virtual {v13, p1}, Lredis/clients/jedis/BinaryJedisCluster$160;->runBinary([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public georadius([BDDDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)Ljava/util/List;
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDD",
            "Lredis/clients/jedis/GeoUnit;",
            "Lredis/clients/jedis/params/geo/GeoRadiusParam;",
            ")",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;"
        }
    .end annotation

    move-object v13, p0

    .line 1927
    new-instance v14, Lredis/clients/jedis/BinaryJedisCluster$161;

    iget-object v2, v13, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, v13, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v14

    move-object v1, p0

    move-object/from16 v4, p1

    move-wide/from16 v5, p2

    move-wide/from16 v7, p4

    move-wide/from16 v9, p6

    move-object/from16 v11, p8

    move-object/from16 v12, p9

    invoke-direct/range {v0 .. v12}, Lredis/clients/jedis/BinaryJedisCluster$161;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BDDDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)V

    move-object/from16 v0, p1

    .line 1932
    invoke-virtual {v14, v0}, Lredis/clients/jedis/BinaryJedisCluster$161;->runBinary([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public georadiusByMember([B[BDLredis/clients/jedis/GeoUnit;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[BD",
            "Lredis/clients/jedis/GeoUnit;",
            ")",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;"
        }
    .end annotation

    .line 1938
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$162;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-wide v6, p3

    move-object v8, p5

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$162;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[BDLredis/clients/jedis/GeoUnit;)V

    .line 1943
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$162;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public georadiusByMember([B[BDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[BD",
            "Lredis/clients/jedis/GeoUnit;",
            "Lredis/clients/jedis/params/geo/GeoRadiusParam;",
            ")",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;"
        }
    .end annotation

    move-object v10, p0

    .line 1949
    new-instance v11, Lredis/clients/jedis/BinaryJedisCluster$163;

    iget-object v2, v10, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, v10, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v11

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-wide v6, p3

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    invoke-direct/range {v0 .. v9}, Lredis/clients/jedis/BinaryJedisCluster$163;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[BDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)V

    move-object v0, p1

    .line 1954
    invoke-virtual {v11, p1}, Lredis/clients/jedis/BinaryJedisCluster$163;->runBinary([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public get([B)[B
    .locals 3

    .line 93
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$3;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$3;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 98
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$3;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method

.method public getClusterNodes()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/JedisPool;",
            ">;"
        }
    .end annotation

    .line 67
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    invoke-virtual {v0}, Lredis/clients/jedis/JedisClusterConnectionHandler;->getNodes()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getDB()Ljava/lang/Long;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1818
    new-instance v0, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string v1, "No way to dispatch this command to Redis Cluster."

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getSet([B[B)[B
    .locals 7

    .line 243
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$18;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$18;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B)V

    .line 248
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$18;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method

.method public getbit([BJ)Ljava/lang/Boolean;
    .locals 8

    .line 213
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$15;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$15;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJ)V

    .line 218
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$15;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    return-object p1
.end method

.method public getrange([BJJ)[B
    .locals 10

    .line 233
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$17;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$17;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJJ)V

    .line 238
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$17;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method

.method public varargs hdel([B[[B)Ljava/lang/Long;
    .locals 7

    .line 423
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$36;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$36;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[[B)V

    .line 428
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$36;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public hexists([B[B)Ljava/lang/Boolean;
    .locals 7

    .line 413
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$35;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$35;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B)V

    .line 418
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$35;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    return-object p1
.end method

.method public hget([B[B)[B
    .locals 7

    .line 353
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$29;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$29;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B)V

    .line 358
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$29;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method

.method public hgetAll([B)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/Map<",
            "[B[B>;"
        }
    .end annotation

    .line 463
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$40;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$40;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 468
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$40;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    return-object p1
.end method

.method public hincrBy([B[BJ)Ljava/lang/Long;
    .locals 9

    .line 393
    new-instance v8, Lredis/clients/jedis/BinaryJedisCluster$33;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v8

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-wide v6, p3

    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/BinaryJedisCluster$33;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[BJ)V

    .line 398
    invoke-virtual {v8, p1}, Lredis/clients/jedis/BinaryJedisCluster$33;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public hincrByFloat([B[BD)Ljava/lang/Double;
    .locals 9

    .line 403
    new-instance v8, Lredis/clients/jedis/BinaryJedisCluster$34;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v8

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-wide v6, p3

    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/BinaryJedisCluster$34;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[BD)V

    .line 408
    invoke-virtual {v8, p1}, Lredis/clients/jedis/BinaryJedisCluster$34;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Double;

    return-object p1
.end method

.method public hkeys([B)Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 443
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$38;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$38;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 448
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$38;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public hlen([B)Ljava/lang/Long;
    .locals 3

    .line 433
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$37;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$37;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 438
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$37;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs hmget([B[[B)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 383
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$32;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$32;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[[B)V

    .line 388
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$32;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public hmset([BLjava/util/Map;)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "[B[B>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 373
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$31;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$31;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BLjava/util/Map;)V

    .line 378
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$31;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public hscan([B[B)Lredis/clients/jedis/ScanResult;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/util/Map$Entry<",
            "[B[B>;>;"
        }
    .end annotation

    .line 1982
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$165;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$165;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B)V

    .line 1988
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$165;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/ScanResult;

    return-object p1
.end method

.method public hscan([B[BLredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B",
            "Lredis/clients/jedis/ScanParams;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/util/Map$Entry<",
            "[B[B>;>;"
        }
    .end annotation

    .line 1994
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$166;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$166;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[BLredis/clients/jedis/ScanParams;)V

    .line 2000
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$166;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/ScanResult;

    return-object p1
.end method

.method public hset([B[B[B)Ljava/lang/Long;
    .locals 8

    .line 343
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$28;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$28;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[B)V

    .line 348
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$28;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public hsetnx([B[B[B)Ljava/lang/Long;
    .locals 8

    .line 363
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$30;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$30;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[B)V

    .line 368
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$30;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public hvals([B)Ljava/util/Collection;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/Collection<",
            "[B>;"
        }
    .end annotation

    .line 453
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$39;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$39;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 458
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$39;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    return-object p1
.end method

.method public incr([B)Ljava/lang/Long;
    .locals 3

    .line 313
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$25;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$25;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 318
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$25;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public incrBy([BJ)Ljava/lang/Long;
    .locals 8

    .line 293
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$23;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$23;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJ)V

    .line 298
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$23;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public incrByFloat([BD)Ljava/lang/Double;
    .locals 8

    .line 303
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$24;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$24;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BD)V

    .line 308
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$24;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Double;

    return-object p1
.end method

.method public info()Ljava/lang/String;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1778
    new-instance v0, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string v1, "No way to dispatch this command to Redis Cluster."

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public info(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1788
    new-instance p1, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string v0, "No way to dispatch this command to Redis Cluster."

    invoke-direct {p1, v0}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public lastsave()Ljava/lang/Long;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1758
    new-instance v0, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string v1, "No way to dispatch this command to Redis Cluster."

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public lindex([BJ)[B
    .locals 8

    .line 523
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$46;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$46;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJ)V

    .line 528
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$46;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method

.method public linsert([BLredis/clients/jedis/BinaryClient$LIST_POSITION;[B[B)Ljava/lang/Long;
    .locals 9

    .line 1054
    new-instance v8, Lredis/clients/jedis/BinaryJedisCluster$98;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v8

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/BinaryJedisCluster$98;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BLredis/clients/jedis/BinaryClient$LIST_POSITION;[B[B)V

    .line 1059
    invoke-virtual {v8, p1}, Lredis/clients/jedis/BinaryJedisCluster$98;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public llen([B)Ljava/lang/Long;
    .locals 3

    .line 493
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$43;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$43;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 498
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$43;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public lpop([B)[B
    .locals 3

    .line 553
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$49;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$49;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 558
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$49;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method

.method public varargs lpush([B[[B)Ljava/lang/Long;
    .locals 7

    .line 483
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$42;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$42;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[[B)V

    .line 488
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$42;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs lpushx([B[[B)Ljava/lang/Long;
    .locals 7

    .line 1064
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$99;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$99;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[[B)V

    .line 1069
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$99;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public lrange([BJJ)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 503
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$44;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$44;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJJ)V

    .line 508
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$44;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public lrem([BJ[B)Ljava/lang/Long;
    .locals 9

    .line 543
    new-instance v8, Lredis/clients/jedis/BinaryJedisCluster$48;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v8

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/BinaryJedisCluster$48;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJ[B)V

    .line 548
    invoke-virtual {v8, p1}, Lredis/clients/jedis/BinaryJedisCluster$48;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public lset([BJ[B)Ljava/lang/String;
    .locals 9

    .line 533
    new-instance v8, Lredis/clients/jedis/BinaryJedisCluster$47;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v8

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/BinaryJedisCluster$47;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJ[B)V

    .line 538
    invoke-virtual {v8, p1}, Lredis/clients/jedis/BinaryJedisCluster$47;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public ltrim([BJJ)Ljava/lang/String;
    .locals 10

    .line 513
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$45;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$45;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJJ)V

    .line 518
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$45;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public varargs mget([[B)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 1357
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$128;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$128;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[[B)V

    array-length v1, p1

    .line 1362
    invoke-virtual {v0, v1, p1}, Lredis/clients/jedis/BinaryJedisCluster$128;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public varargs mset([[B)Ljava/lang/String;
    .locals 4

    .line 1367
    array-length v0, p1

    div-int/lit8 v0, v0, 0x2

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 1369
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    mul-int/lit8 v2, v1, 0x2

    .line 1370
    aget-object v2, p1, v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1373
    :cond_0
    new-instance v1, Lredis/clients/jedis/BinaryJedisCluster$129;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v1, p0, v2, v3, p1}, Lredis/clients/jedis/BinaryJedisCluster$129;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[[B)V

    array-length p1, v0

    .line 1378
    invoke-virtual {v1, p1, v0}, Lredis/clients/jedis/BinaryJedisCluster$129;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public varargs msetnx([[B)Ljava/lang/Long;
    .locals 4

    .line 1383
    array-length v0, p1

    div-int/lit8 v0, v0, 0x2

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 1385
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    mul-int/lit8 v2, v1, 0x2

    .line 1386
    aget-object v2, p1, v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1389
    :cond_0
    new-instance v1, Lredis/clients/jedis/BinaryJedisCluster$130;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v1, p0, v2, v3, p1}, Lredis/clients/jedis/BinaryJedisCluster$130;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[[B)V

    array-length p1, v0

    .line 1394
    invoke-virtual {v1, p1, v0}, Lredis/clients/jedis/BinaryJedisCluster$130;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public persist([B)Ljava/lang/Long;
    .locals 3

    .line 123
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$6;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$6;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 128
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$6;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public pexpire([BJ)Ljava/lang/Long;
    .locals 8

    .line 153
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$9;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$9;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJ)V

    .line 158
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$9;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public pexpireAt([BJ)Ljava/lang/Long;
    .locals 8

    .line 173
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$11;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$11;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJ)V

    .line 178
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$11;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs pfadd([B[[B)Ljava/lang/Long;
    .locals 7

    .line 1125
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$105;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$105;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[[B)V

    .line 1130
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$105;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public pfcount([B)J
    .locals 3

    .line 1135
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$106;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$106;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 1140
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$106;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public varargs pfcount([[B)Ljava/lang/Long;
    .locals 3

    .line 1639
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$153;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$153;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[[B)V

    array-length v1, p1

    .line 1644
    invoke-virtual {v0, v1, p1}, Lredis/clients/jedis/BinaryJedisCluster$153;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs pfmerge([B[[B)Ljava/lang/String;
    .locals 8

    .line 1627
    invoke-static {p1, p2}, Lredis/clients/util/KeyMergeUtil;->merge([B[[B)[[B

    move-result-object v0

    .line 1629
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$152;

    iget-object v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v4, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v1, v7

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$152;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[[B)V

    array-length p1, v0

    .line 1634
    invoke-virtual {v7, p1, v0}, Lredis/clients/jedis/BinaryJedisCluster$152;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public ping()Ljava/lang/String;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1658
    new-instance v0, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string v1, "No way to dispatch this command to Redis Cluster."

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public varargs psubscribe(Lredis/clients/jedis/BinaryJedisPubSub;[[B)V
    .locals 7

    .line 1604
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$150;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$150;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILredis/clients/jedis/BinaryJedisPubSub;[[B)V

    .line 1610
    invoke-virtual {v6}, Lredis/clients/jedis/BinaryJedisCluster$150;->runWithAnyNode()Ljava/lang/Object;

    return-void
.end method

.method public publish([B[B)Ljava/lang/Long;
    .locals 7

    .line 1583
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$148;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$148;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B)V

    .line 1588
    invoke-virtual {v6}, Lredis/clients/jedis/BinaryJedisCluster$148;->runWithAnyNode()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public quit()Ljava/lang/String;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1668
    new-instance v0, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string v1, "No way to dispatch this command to Redis Cluster."

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public rename([B[B)Ljava/lang/String;
    .locals 7

    .line 1399
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$131;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$131;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B)V

    const/4 v0, 0x2

    new-array v1, v0, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    .line 1404
    invoke-virtual {v6, v0, v1}, Lredis/clients/jedis/BinaryJedisCluster$131;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public renamenx([B[B)Ljava/lang/Long;
    .locals 7

    .line 1409
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$132;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$132;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B)V

    const/4 v0, 0x2

    new-array v1, v0, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    .line 1414
    invoke-virtual {v6, v0, v1}, Lredis/clients/jedis/BinaryJedisCluster$132;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public rpop([B)[B
    .locals 3

    .line 563
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$50;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$50;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 568
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$50;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method

.method public rpoplpush([B[B)[B
    .locals 7

    .line 1419
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$133;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$133;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B)V

    const/4 v0, 0x2

    new-array v1, v0, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    .line 1424
    invoke-virtual {v6, v0, v1}, Lredis/clients/jedis/BinaryJedisCluster$133;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method

.method public varargs rpush([B[[B)Ljava/lang/Long;
    .locals 7

    .line 473
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$41;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$41;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[[B)V

    .line 478
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$41;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs rpushx([B[[B)Ljava/lang/Long;
    .locals 7

    .line 1074
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$100;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$100;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[[B)V

    .line 1079
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$100;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs sadd([B[[B)Ljava/lang/Long;
    .locals 7

    .line 573
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$51;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$51;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[[B)V

    .line 578
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$51;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public save()Ljava/lang/String;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1728
    new-instance v0, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string v1, "No way to dispatch this command to Redis Cluster."

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public scan([BLredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Lredis/clients/jedis/ScanParams;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "[B>;"
        }
    .end annotation

    .line 1962
    const-class v0, Lredis/clients/jedis/BinaryJedisCluster;

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lredis/clients/jedis/ScanParams;->match()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 1966
    invoke-static {v1}, Lredis/clients/util/JedisClusterHashTagUtil;->isClusterCompliantMatchPattern(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1968
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$164;

    iget-object v5, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v6, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v3, v0

    move-object v4, p0

    move-object v7, p1

    move-object v8, p2

    invoke-direct/range {v3 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$164;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BLredis/clients/jedis/ScanParams;)V

    .line 1974
    invoke-static {v1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$164;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/ScanResult;

    return-object p1

    .line 1976
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " only supports SCAN commands with MATCH patterns containing hash-tags ( curly-brackets enclosed strings )"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1963
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " only supports SCAN commands with non-empty MATCH patterns"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public scard([B)Ljava/lang/Long;
    .locals 3

    .line 623
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$56;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$56;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 628
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$56;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public scriptExists([B[[B)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 1287
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$121;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p2}, Lredis/clients/jedis/BinaryJedisCluster$121;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[[B)V

    .line 1292
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$121;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public scriptFlush([B)Ljava/lang/String;
    .locals 3

    .line 1307
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$123;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2}, Lredis/clients/jedis/BinaryJedisCluster$123;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    .line 1312
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$123;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public scriptKill([B)Ljava/lang/String;
    .locals 3

    .line 1317
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$124;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2}, Lredis/clients/jedis/BinaryJedisCluster$124;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I)V

    .line 1322
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$124;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public scriptLoad([B[B)[B
    .locals 3

    .line 1297
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$122;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$122;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 1302
    invoke-virtual {v0, p2}, Lredis/clients/jedis/BinaryJedisCluster$122;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method

.method public varargs sdiff([[B)Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 1429
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$134;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$134;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[[B)V

    array-length v1, p1

    .line 1434
    invoke-virtual {v0, v1, p1}, Lredis/clients/jedis/BinaryJedisCluster$134;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public varargs sdiffstore([B[[B)Ljava/lang/Long;
    .locals 8

    .line 1439
    invoke-static {p1, p2}, Lredis/clients/util/KeyMergeUtil;->merge([B[[B)[[B

    move-result-object v0

    .line 1441
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$135;

    iget-object v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v4, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v1, v7

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$135;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[[B)V

    array-length p1, v0

    .line 1446
    invoke-virtual {v7, p1, v0}, Lredis/clients/jedis/BinaryJedisCluster$135;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public select(I)Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1698
    new-instance p1, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string v0, "No way to dispatch this command to Redis Cluster."

    invoke-direct {p1, v0}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public set([B[B)Ljava/lang/String;
    .locals 7

    .line 72
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$1;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$1;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B)V

    .line 77
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$1;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public set([B[B[B[BJ)Ljava/lang/String;
    .locals 12

    move-object v10, p0

    .line 83
    new-instance v11, Lredis/clients/jedis/BinaryJedisCluster$2;

    iget-object v2, v10, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, v10, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v11

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object/from16 v7, p4

    move-wide/from16 v8, p5

    invoke-direct/range {v0 .. v9}, Lredis/clients/jedis/BinaryJedisCluster$2;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[B[BJ)V

    move-object v0, p1

    .line 88
    invoke-virtual {v11, p1}, Lredis/clients/jedis/BinaryJedisCluster$2;->runBinary([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public setbit([BJZ)Ljava/lang/Boolean;
    .locals 9

    .line 193
    new-instance v8, Lredis/clients/jedis/BinaryJedisCluster$13;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v8

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move v7, p4

    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/BinaryJedisCluster$13;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJZ)V

    .line 198
    invoke-virtual {v8, p1}, Lredis/clients/jedis/BinaryJedisCluster$13;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    return-object p1
.end method

.method public setbit([BJ[B)Ljava/lang/Boolean;
    .locals 9

    .line 203
    new-instance v8, Lredis/clients/jedis/BinaryJedisCluster$14;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v8

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/BinaryJedisCluster$14;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJ[B)V

    .line 208
    invoke-virtual {v8, p1}, Lredis/clients/jedis/BinaryJedisCluster$14;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    return-object p1
.end method

.method public setex([BI[B)Ljava/lang/String;
    .locals 8

    .line 263
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$20;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$20;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BI[B)V

    .line 268
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$20;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public setnx([B[B)Ljava/lang/Long;
    .locals 7

    .line 253
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$19;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$19;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B)V

    .line 258
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$19;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public setrange([BJ[B)Ljava/lang/Long;
    .locals 9

    .line 223
    new-instance v8, Lredis/clients/jedis/BinaryJedisCluster$16;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v8

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/BinaryJedisCluster$16;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJ[B)V

    .line 228
    invoke-virtual {v8, p1}, Lredis/clients/jedis/BinaryJedisCluster$16;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public shutdown()Ljava/lang/String;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1768
    new-instance v0, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string v1, "No way to dispatch this command to Redis Cluster."

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public varargs sinter([[B)Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 1451
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$136;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$136;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[[B)V

    array-length v1, p1

    .line 1456
    invoke-virtual {v0, v1, p1}, Lredis/clients/jedis/BinaryJedisCluster$136;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public varargs sinterstore([B[[B)Ljava/lang/Long;
    .locals 8

    .line 1461
    invoke-static {p1, p2}, Lredis/clients/util/KeyMergeUtil;->merge([B[[B)[[B

    move-result-object v0

    .line 1463
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$137;

    iget-object v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v4, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v1, v7

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$137;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[[B)V

    array-length p1, v0

    .line 1468
    invoke-virtual {v7, p1, v0}, Lredis/clients/jedis/BinaryJedisCluster$137;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public sismember([B[B)Ljava/lang/Boolean;
    .locals 7

    .line 633
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$57;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$57;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B)V

    .line 638
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$57;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    return-object p1
.end method

.method public slaveof(Ljava/lang/String;I)Ljava/lang/String;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1798
    new-instance p1, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string p2, "No way to dispatch this command to Redis Cluster."

    invoke-direct {p1, p2}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public slaveofNoOne()Ljava/lang/String;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1808
    new-instance v0, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string v1, "No way to dispatch this command to Redis Cluster."

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public smembers([B)Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 583
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$52;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$52;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 588
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$52;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public smove([B[B[B)Ljava/lang/Long;
    .locals 8

    .line 1473
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$138;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$138;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[B)V

    const/4 p3, 0x2

    new-array v0, p3, [[B

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p2, v0, p1

    .line 1478
    invoke-virtual {v7, p3, v0}, Lredis/clients/jedis/BinaryJedisCluster$138;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public sort([BLredis/clients/jedis/SortingParams;[B)Ljava/lang/Long;
    .locals 8

    .line 1483
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$139;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$139;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BLredis/clients/jedis/SortingParams;[B)V

    const/4 p2, 0x2

    new-array v0, p2, [[B

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p3, v0, p1

    .line 1488
    invoke-virtual {v7, p2, v0}, Lredis/clients/jedis/BinaryJedisCluster$139;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public sort([B[B)Ljava/lang/Long;
    .locals 7

    .line 1493
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$140;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$140;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B)V

    const/4 v0, 0x2

    new-array v1, v0, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    .line 1498
    invoke-virtual {v6, v0, v1}, Lredis/clients/jedis/BinaryJedisCluster$140;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public sort([B)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 815
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$75;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$75;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 820
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$75;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public sort([BLredis/clients/jedis/SortingParams;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Lredis/clients/jedis/SortingParams;",
            ")",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 825
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$76;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$76;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BLredis/clients/jedis/SortingParams;)V

    .line 830
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$76;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public spop([BJ)Ljava/util/Set;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJ)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 613
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$55;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$55;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJ)V

    .line 618
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$55;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public spop([B)[B
    .locals 3

    .line 603
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$54;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$54;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 608
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$54;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method

.method public srandmember([BI)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 1145
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$107;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$107;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BI)V

    .line 1150
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$107;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public srandmember([B)[B
    .locals 3

    .line 643
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$58;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$58;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 648
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$58;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method

.method public varargs srem([B[[B)Ljava/lang/Long;
    .locals 7

    .line 593
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$53;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$53;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[[B)V

    .line 598
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$53;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public sscan([B[B)Lredis/clients/jedis/ScanResult;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/ScanResult<",
            "[B>;"
        }
    .end annotation

    .line 2005
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$167;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$167;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B)V

    .line 2010
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$167;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/ScanResult;

    return-object p1
.end method

.method public sscan([B[BLredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B",
            "Lredis/clients/jedis/ScanParams;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "[B>;"
        }
    .end annotation

    .line 2015
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$168;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$168;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[BLredis/clients/jedis/ScanParams;)V

    .line 2020
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$168;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/ScanResult;

    return-object p1
.end method

.method public strlen([B)Ljava/lang/Long;
    .locals 3

    .line 653
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$59;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$59;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 658
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$59;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs subscribe(Lredis/clients/jedis/BinaryJedisPubSub;[[B)V
    .locals 7

    .line 1593
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$149;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$149;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILredis/clients/jedis/BinaryJedisPubSub;[[B)V

    .line 1599
    invoke-virtual {v6}, Lredis/clients/jedis/BinaryJedisCluster$149;->runWithAnyNode()Ljava/lang/Object;

    return-void
.end method

.method public substr([BII)[B
    .locals 8

    .line 333
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$27;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    move v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$27;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BII)V

    .line 338
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$27;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method

.method public varargs sunion([[B)Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 1503
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$141;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$141;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[[B)V

    array-length v1, p1

    .line 1508
    invoke-virtual {v0, v1, p1}, Lredis/clients/jedis/BinaryJedisCluster$141;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public varargs sunionstore([B[[B)Ljava/lang/Long;
    .locals 8

    .line 1513
    invoke-static {p1, p2}, Lredis/clients/util/KeyMergeUtil;->merge([B[[B)[[B

    move-result-object v0

    .line 1515
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$142;

    iget-object v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v4, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v1, v7

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$142;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[[B)V

    array-length p1, v0

    .line 1520
    invoke-virtual {v7, p1, v0}, Lredis/clients/jedis/BinaryJedisCluster$142;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public ttl([B)Ljava/lang/Long;
    .locals 3

    .line 183
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$12;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$12;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 188
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$12;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public type([B)Ljava/lang/String;
    .locals 3

    .line 133
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$7;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$7;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 138
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$7;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public waitReplicas(IJ)Ljava/lang/Long;
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1848
    new-instance p1, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string p2, "No way to dispatch this command to Redis Cluster."

    invoke-direct {p1, p2}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public zadd([BD[B)Ljava/lang/Long;
    .locals 9

    .line 663
    new-instance v8, Lredis/clients/jedis/BinaryJedisCluster$60;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v8

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/BinaryJedisCluster$60;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BD[B)V

    .line 668
    invoke-virtual {v8, p1}, Lredis/clients/jedis/BinaryJedisCluster$60;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zadd([BD[BLredis/clients/jedis/params/sortedset/ZAddParams;)Ljava/lang/Long;
    .locals 10

    .line 684
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$62;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-object v7, p4

    move-object v8, p5

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$62;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BD[BLredis/clients/jedis/params/sortedset/ZAddParams;)V

    .line 689
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$62;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zadd([BLjava/util/Map;)Ljava/lang/Long;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "[B",
            "Ljava/lang/Double;",
            ">;)",
            "Ljava/lang/Long;"
        }
    .end annotation

    .line 673
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$61;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$61;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BLjava/util/Map;)V

    .line 678
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$61;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zadd([BLjava/util/Map;Lredis/clients/jedis/params/sortedset/ZAddParams;)Ljava/lang/Long;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "[B",
            "Ljava/lang/Double;",
            ">;",
            "Lredis/clients/jedis/params/sortedset/ZAddParams;",
            ")",
            "Ljava/lang/Long;"
        }
    .end annotation

    .line 694
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$63;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$63;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BLjava/util/Map;Lredis/clients/jedis/params/sortedset/ZAddParams;)V

    .line 699
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$63;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zcard([B)Ljava/lang/Long;
    .locals 3

    .line 795
    new-instance v0, Lredis/clients/jedis/BinaryJedisCluster$73;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/BinaryJedisCluster$73;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B)V

    .line 800
    invoke-virtual {v0, p1}, Lredis/clients/jedis/BinaryJedisCluster$73;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zcount([BDD)Ljava/lang/Long;
    .locals 10

    .line 835
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$77;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$77;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BDD)V

    .line 840
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$77;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zcount([B[B[B)Ljava/lang/Long;
    .locals 8

    .line 845
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$78;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$78;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[B)V

    .line 850
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$78;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zincrby([BD[B)Ljava/lang/Double;
    .locals 9

    .line 724
    new-instance v8, Lredis/clients/jedis/BinaryJedisCluster$66;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v8

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/BinaryJedisCluster$66;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BD[B)V

    .line 729
    invoke-virtual {v8, p1}, Lredis/clients/jedis/BinaryJedisCluster$66;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Double;

    return-object p1
.end method

.method public zincrby([BD[BLredis/clients/jedis/params/sortedset/ZIncrByParams;)Ljava/lang/Double;
    .locals 10

    .line 735
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$67;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-object v7, p4

    move-object v8, p5

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$67;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BD[BLredis/clients/jedis/params/sortedset/ZIncrByParams;)V

    .line 740
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$67;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Double;

    return-object p1
.end method

.method public varargs zinterstore([BLredis/clients/jedis/ZParams;[[B)Ljava/lang/Long;
    .locals 9

    .line 1537
    invoke-static {p1, p3}, Lredis/clients/util/KeyMergeUtil;->merge([B[[B)[[B

    move-result-object v0

    .line 1539
    new-instance v8, Lredis/clients/jedis/BinaryJedisCluster$144;

    iget-object v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v4, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v1, v8

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    invoke-direct/range {v1 .. v7}, Lredis/clients/jedis/BinaryJedisCluster$144;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BLredis/clients/jedis/ZParams;[[B)V

    array-length p1, v0

    .line 1544
    invoke-virtual {v8, p1, v0}, Lredis/clients/jedis/BinaryJedisCluster$144;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs zinterstore([B[[B)Ljava/lang/Long;
    .locals 8

    .line 1525
    invoke-static {p1, p2}, Lredis/clients/util/KeyMergeUtil;->merge([B[[B)[[B

    move-result-object v0

    .line 1527
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$143;

    iget-object v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v4, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v1, v7

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$143;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[[B)V

    array-length p1, v0

    .line 1532
    invoke-virtual {v7, p1, v0}, Lredis/clients/jedis/BinaryJedisCluster$143;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zlexcount([B[B[B)Ljava/lang/Long;
    .locals 8

    .line 1155
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$108;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$108;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[B)V

    .line 1160
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$108;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zrange([BJJ)Ljava/util/Set;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 704
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$64;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$64;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJJ)V

    .line 709
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$64;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrangeByLex([B[B[B)Ljava/util/Set;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 1165
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$109;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$109;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[B)V

    .line 1170
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$109;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrangeByLex([B[B[BII)Ljava/util/Set;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 1176
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$110;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move v7, p4

    move v8, p5

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$110;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[BII)V

    .line 1181
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$110;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrangeByScore([BDD)Ljava/util/Set;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDD)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 855
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$79;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$79;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BDD)V

    .line 860
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$79;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrangeByScore([BDDII)Ljava/util/Set;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDII)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    move-object v11, p0

    .line 886
    new-instance v12, Lredis/clients/jedis/BinaryJedisCluster$82;

    iget-object v2, v11, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, v11, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v12

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide/from16 v7, p4

    move/from16 v9, p6

    move/from16 v10, p7

    invoke-direct/range {v0 .. v10}, Lredis/clients/jedis/BinaryJedisCluster$82;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BDDII)V

    move-object v0, p1

    .line 891
    invoke-virtual {v12, p1}, Lredis/clients/jedis/BinaryJedisCluster$82;->runBinary([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    return-object v0
.end method

.method public zrangeByScore([B[B[B)Ljava/util/Set;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 865
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$80;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$80;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[B)V

    .line 870
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$80;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrangeByScore([B[B[BII)Ljava/util/Set;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 907
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$84;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move v7, p4

    move v8, p5

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$84;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[BII)V

    .line 912
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$84;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrangeByScoreWithScores([BDD)Ljava/util/Set;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDD)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 928
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$86;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$86;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BDD)V

    .line 933
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$86;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrangeByScoreWithScores([BDDII)Ljava/util/Set;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDII)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    move-object v11, p0

    .line 949
    new-instance v12, Lredis/clients/jedis/BinaryJedisCluster$88;

    iget-object v2, v11, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, v11, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v12

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide/from16 v7, p4

    move/from16 v9, p6

    move/from16 v10, p7

    invoke-direct/range {v0 .. v10}, Lredis/clients/jedis/BinaryJedisCluster$88;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BDDII)V

    move-object v0, p1

    .line 954
    invoke-virtual {v12, p1}, Lredis/clients/jedis/BinaryJedisCluster$88;->runBinary([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    return-object v0
.end method

.method public zrangeByScoreWithScores([B[B[B)Ljava/util/Set;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 970
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$90;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$90;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[B)V

    .line 975
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$90;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrangeByScoreWithScores([B[B[BII)Ljava/util/Set;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 991
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$92;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move v7, p4

    move v8, p5

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$92;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[BII)V

    .line 996
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$92;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrangeWithScores([BJJ)Ljava/util/Set;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 775
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$71;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$71;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJJ)V

    .line 780
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$71;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrank([B[B)Ljava/lang/Long;
    .locals 7

    .line 745
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$68;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$68;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B)V

    .line 750
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$68;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs zrem([B[[B)Ljava/lang/Long;
    .locals 7

    .line 714
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$65;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$65;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[[B)V

    .line 719
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$65;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zremrangeByLex([B[B[B)Ljava/lang/Long;
    .locals 8

    .line 1207
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$113;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$113;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[B)V

    .line 1212
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$113;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zremrangeByRank([BJJ)Ljava/lang/Long;
    .locals 10

    .line 1023
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$95;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$95;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJJ)V

    .line 1028
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$95;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zremrangeByScore([BDD)Ljava/lang/Long;
    .locals 10

    .line 1033
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$96;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$96;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BDD)V

    .line 1038
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$96;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zremrangeByScore([B[B[B)Ljava/lang/Long;
    .locals 8

    .line 1043
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$97;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$97;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[B)V

    .line 1048
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$97;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zrevrange([BJJ)Ljava/util/Set;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 765
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$70;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$70;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJJ)V

    .line 770
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$70;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrevrangeByLex([B[B[B)Ljava/util/Set;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 1186
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$111;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$111;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[B)V

    .line 1191
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$111;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrevrangeByLex([B[B[BII)Ljava/util/Set;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 1197
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$112;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move v7, p4

    move v8, p5

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$112;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[BII)V

    .line 1202
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$112;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrevrangeByScore([BDD)Ljava/util/Set;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDD)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 875
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$81;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$81;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BDD)V

    .line 880
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$81;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrevrangeByScore([BDDII)Ljava/util/Set;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDII)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    move-object v11, p0

    .line 918
    new-instance v12, Lredis/clients/jedis/BinaryJedisCluster$85;

    iget-object v2, v11, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, v11, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v12

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide/from16 v7, p4

    move/from16 v9, p6

    move/from16 v10, p7

    invoke-direct/range {v0 .. v10}, Lredis/clients/jedis/BinaryJedisCluster$85;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BDDII)V

    move-object v0, p1

    .line 923
    invoke-virtual {v12, p1}, Lredis/clients/jedis/BinaryJedisCluster$85;->runBinary([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    return-object v0
.end method

.method public zrevrangeByScore([B[B[B)Ljava/util/Set;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 896
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$83;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$83;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[B)V

    .line 901
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$83;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrevrangeByScore([B[B[BII)Ljava/util/Set;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 960
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$89;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move v7, p4

    move v8, p5

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$89;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[BII)V

    .line 965
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$89;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrevrangeByScoreWithScores([BDD)Ljava/util/Set;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDD)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 938
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$87;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$87;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BDD)V

    .line 943
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$87;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrevrangeByScoreWithScores([BDDII)Ljava/util/Set;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDII)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    move-object v11, p0

    .line 1002
    new-instance v12, Lredis/clients/jedis/BinaryJedisCluster$93;

    iget-object v2, v11, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, v11, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v12

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide/from16 v7, p4

    move/from16 v9, p6

    move/from16 v10, p7

    invoke-direct/range {v0 .. v10}, Lredis/clients/jedis/BinaryJedisCluster$93;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BDDII)V

    move-object v0, p1

    .line 1007
    invoke-virtual {v12, p1}, Lredis/clients/jedis/BinaryJedisCluster$93;->runBinary([B)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    return-object v0
.end method

.method public zrevrangeByScoreWithScores([B[B[B)Ljava/util/Set;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 980
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$91;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$91;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[B)V

    .line 985
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$91;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrevrangeByScoreWithScores([B[B[BII)Ljava/util/Set;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 1013
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$94;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move v7, p4

    move v8, p5

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$94;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B[BII)V

    .line 1018
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$94;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrevrangeWithScores([BJJ)Ljava/util/Set;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 785
    new-instance v9, Lredis/clients/jedis/BinaryJedisCluster$72;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/BinaryJedisCluster$72;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BJJ)V

    .line 790
    invoke-virtual {v9, p1}, Lredis/clients/jedis/BinaryJedisCluster$72;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrevrank([B[B)Ljava/lang/Long;
    .locals 7

    .line 755
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$69;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$69;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B)V

    .line 760
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$69;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zscan([B[B)Lredis/clients/jedis/ScanResult;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/ScanResult<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 2025
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$169;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$169;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B)V

    .line 2030
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$169;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/ScanResult;

    return-object p1
.end method

.method public zscan([B[BLredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B",
            "Lredis/clients/jedis/ScanParams;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 2035
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$170;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$170;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[BLredis/clients/jedis/ScanParams;)V

    .line 2040
    invoke-virtual {v7, p1}, Lredis/clients/jedis/BinaryJedisCluster$170;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/ScanResult;

    return-object p1
.end method

.method public zscore([B[B)Ljava/lang/Double;
    .locals 7

    .line 805
    new-instance v6, Lredis/clients/jedis/BinaryJedisCluster$74;

    iget-object v2, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster$74;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[B)V

    .line 810
    invoke-virtual {v6, p1}, Lredis/clients/jedis/BinaryJedisCluster$74;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Double;

    return-object p1
.end method

.method public varargs zunionstore([BLredis/clients/jedis/ZParams;[[B)Ljava/lang/Long;
    .locals 9

    .line 1561
    invoke-static {p1, p3}, Lredis/clients/util/KeyMergeUtil;->merge([B[[B)[[B

    move-result-object v0

    .line 1563
    new-instance v8, Lredis/clients/jedis/BinaryJedisCluster$146;

    iget-object v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v4, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v1, v8

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    invoke-direct/range {v1 .. v7}, Lredis/clients/jedis/BinaryJedisCluster$146;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[BLredis/clients/jedis/ZParams;[[B)V

    array-length p1, v0

    .line 1568
    invoke-virtual {v8, p1, v0}, Lredis/clients/jedis/BinaryJedisCluster$146;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs zunionstore([B[[B)Ljava/lang/Long;
    .locals 8

    .line 1549
    invoke-static {p1, p2}, Lredis/clients/util/KeyMergeUtil;->merge([B[[B)[[B

    move-result-object v0

    .line 1551
    new-instance v7, Lredis/clients/jedis/BinaryJedisCluster$145;

    iget-object v3, p0, Lredis/clients/jedis/BinaryJedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v4, p0, Lredis/clients/jedis/BinaryJedisCluster;->maxAttempts:I

    move-object v1, v7

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lredis/clients/jedis/BinaryJedisCluster$145;-><init>(Lredis/clients/jedis/BinaryJedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[B[[B)V

    array-length p1, v0

    .line 1556
    invoke-virtual {v7, p1, v0}, Lredis/clients/jedis/BinaryJedisCluster$145;->runBinary(I[[B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method
