.class public Lredis/clients/jedis/JedisCluster;
.super Lredis/clients/jedis/BinaryJedisCluster;
.source "JedisCluster.java"

# interfaces
.implements Lredis/clients/jedis/JedisCommands;
.implements Lredis/clients/jedis/MultiKeyJedisClusterCommands;
.implements Lredis/clients/jedis/JedisClusterScriptingCommands;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lredis/clients/jedis/JedisCluster$Reset;
    }
.end annotation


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

    .line 62
    invoke-direct {p0, p1, v0}, Lredis/clients/jedis/JedisCluster;-><init>(Ljava/util/Set;I)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Set;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/HostAndPort;",
            ">;I)V"
        }
    .end annotation

    const/4 v0, 0x5

    .line 66
    invoke-direct {p0, p1, p2, v0}, Lredis/clients/jedis/JedisCluster;-><init>(Ljava/util/Set;II)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Set;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/HostAndPort;",
            ">;II)V"
        }
    .end annotation

    .line 70
    new-instance v0, Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;

    invoke-direct {v0}, Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;-><init>()V

    invoke-direct {p0, p1, p2, p3, v0}, Lredis/clients/jedis/JedisCluster;-><init>(Ljava/util/Set;IILorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Set;IIILjava/lang/String;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V
    .locals 0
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

    .line 93
    invoke-direct/range {p0 .. p6}, Lredis/clients/jedis/BinaryJedisCluster;-><init>(Ljava/util/Set;IIILjava/lang/String;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Set;IIILorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V
    .locals 0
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

    .line 88
    invoke-direct/range {p0 .. p5}, Lredis/clients/jedis/BinaryJedisCluster;-><init>(Ljava/util/Set;IIILorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Set;IILorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V
    .locals 0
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

    .line 83
    invoke-direct {p0, p1, p2, p3, p4}, Lredis/clients/jedis/BinaryJedisCluster;-><init>(Ljava/util/Set;IILorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Set;ILorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/HostAndPort;",
            ">;I",
            "Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x5

    .line 78
    invoke-direct {p0, p1, p2, v0, p3}, Lredis/clients/jedis/JedisCluster;-><init>(Ljava/util/Set;IILorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Set;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/HostAndPort;",
            ">;",
            "Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;",
            ")V"
        }
    .end annotation

    const/16 v0, 0x7d0

    const/4 v1, 0x5

    .line 74
    invoke-direct {p0, p1, v0, v1, p2}, Lredis/clients/jedis/JedisCluster;-><init>(Ljava/util/Set;IILorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V

    return-void
.end method

.method public constructor <init>(Lredis/clients/jedis/HostAndPort;)V
    .locals 1

    .line 27
    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    const/16 v0, 0x7d0

    invoke-direct {p0, p1, v0}, Lredis/clients/jedis/JedisCluster;-><init>(Ljava/util/Set;I)V

    return-void
.end method

.method public constructor <init>(Lredis/clients/jedis/HostAndPort;I)V
    .locals 1

    .line 31
    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    const/4 v0, 0x5

    invoke-direct {p0, p1, p2, v0}, Lredis/clients/jedis/JedisCluster;-><init>(Ljava/util/Set;II)V

    return-void
.end method

.method public constructor <init>(Lredis/clients/jedis/HostAndPort;II)V
    .locals 1

    .line 35
    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    new-instance v0, Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;

    invoke-direct {v0}, Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;-><init>()V

    invoke-direct {p0, p1, p2, p3, v0}, Lredis/clients/jedis/JedisCluster;-><init>(Ljava/util/Set;IILorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V

    return-void
.end method

.method public constructor <init>(Lredis/clients/jedis/HostAndPort;IIILjava/lang/String;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V
    .locals 7

    .line 58
    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    move-object v0, p0

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/BinaryJedisCluster;-><init>(Ljava/util/Set;IIILjava/lang/String;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V

    return-void
.end method

.method public constructor <init>(Lredis/clients/jedis/HostAndPort;IIILorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V
    .locals 6

    .line 53
    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    move-object v0, p0

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedisCluster;-><init>(Ljava/util/Set;IIILorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V

    return-void
.end method

.method public constructor <init>(Lredis/clients/jedis/HostAndPort;IILorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V
    .locals 0

    .line 48
    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3, p4}, Lredis/clients/jedis/JedisCluster;-><init>(Ljava/util/Set;IILorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V

    return-void
.end method

.method public constructor <init>(Lredis/clients/jedis/HostAndPort;ILorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V
    .locals 1

    .line 43
    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    const/4 v0, 0x5

    invoke-direct {p0, p1, p2, v0, p3}, Lredis/clients/jedis/JedisCluster;-><init>(Ljava/util/Set;IILorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V

    return-void
.end method

.method public constructor <init>(Lredis/clients/jedis/HostAndPort;Lorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V
    .locals 2

    .line 39
    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    const/16 v0, 0x7d0

    const/4 v1, 0x5

    invoke-direct {p0, p1, v0, v1, p2}, Lredis/clients/jedis/JedisCluster;-><init>(Ljava/util/Set;IILorg/apache/commons/pool2/impl/GenericObjectPoolConfig;)V

    return-void
.end method


# virtual methods
.method public append(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 7

    .line 369
    new-instance v6, Lredis/clients/jedis/JedisCluster$28;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$28;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;)V

    .line 374
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$28;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public bitcount(Ljava/lang/String;)Ljava/lang/Long;
    .locals 3

    .line 1223
    new-instance v0, Lredis/clients/jedis/JedisCluster$112;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$112;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 1228
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$112;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public bitcount(Ljava/lang/String;JJ)Ljava/lang/Long;
    .locals 10

    .line 1233
    new-instance v9, Lredis/clients/jedis/JedisCluster$113;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$113;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;JJ)V

    .line 1238
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$113;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs bitfield(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;
    .locals 7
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

    .line 2015
    new-instance v6, Lredis/clients/jedis/JedisCluster$181;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$181;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;[Ljava/lang/String;)V

    .line 2020
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$181;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public varargs bitop(Lredis/clients/jedis/BitOP;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 9

    .line 1678
    invoke-static {p2, p3}, Lredis/clients/util/KeyMergeUtil;->merge(Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1680
    new-instance v8, Lredis/clients/jedis/JedisCluster$153;

    iget-object v3, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v4, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v1, v8

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    invoke-direct/range {v1 .. v7}, Lredis/clients/jedis/JedisCluster$153;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILredis/clients/jedis/BitOP;Ljava/lang/String;[Ljava/lang/String;)V

    array-length p1, v0

    .line 1685
    invoke-virtual {v8, p1, v0}, Lredis/clients/jedis/JedisCluster$153;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public bitpos(Ljava/lang/String;Z)Ljava/lang/Long;
    .locals 7

    .line 1266
    new-instance v6, Lredis/clients/jedis/JedisCluster$115;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$115;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Z)V

    .line 1271
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$115;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public bitpos(Ljava/lang/String;ZLredis/clients/jedis/BitPosParams;)Ljava/lang/Long;
    .locals 8

    .line 1276
    new-instance v7, Lredis/clients/jedis/JedisCluster$116;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$116;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;ZLredis/clients/jedis/BitPosParams;)V

    .line 1281
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$116;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public blpop(ILjava/lang/String;)Ljava/util/List;
    .locals 7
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

    .line 1369
    new-instance v6, Lredis/clients/jedis/JedisCluster$125;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$125;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;IILjava/lang/String;)V

    .line 1374
    invoke-virtual {v6, p2}, Lredis/clients/jedis/JedisCluster$125;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public varargs blpop(I[Ljava/lang/String;)Ljava/util/List;
    .locals 7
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

    .line 1399
    new-instance v6, Lredis/clients/jedis/JedisCluster$128;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$128;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;II[Ljava/lang/String;)V

    array-length p1, p2

    .line 1404
    invoke-virtual {v6, p1, p2}, Lredis/clients/jedis/JedisCluster$128;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public blpop(Ljava/lang/String;)Ljava/util/List;
    .locals 3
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

    .line 1821
    new-instance v0, Lredis/clients/jedis/JedisCluster$165;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$165;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 1826
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$165;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public brpop(ILjava/lang/String;)Ljava/util/List;
    .locals 7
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

    .line 1379
    new-instance v6, Lredis/clients/jedis/JedisCluster$126;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$126;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;IILjava/lang/String;)V

    .line 1384
    invoke-virtual {v6, p2}, Lredis/clients/jedis/JedisCluster$126;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public varargs brpop(I[Ljava/lang/String;)Ljava/util/List;
    .locals 7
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

    .line 1410
    new-instance v6, Lredis/clients/jedis/JedisCluster$129;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$129;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;II[Ljava/lang/String;)V

    array-length p1, p2

    .line 1415
    invoke-virtual {v6, p1, p2}, Lredis/clients/jedis/JedisCluster$129;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public brpop(Ljava/lang/String;)Ljava/util/List;
    .locals 3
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

    .line 1835
    new-instance v0, Lredis/clients/jedis/JedisCluster$166;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$166;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 1840
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$166;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public brpoplpush(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;
    .locals 8

    .line 1636
    new-instance v7, Lredis/clients/jedis/JedisCluster$149;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$149;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;I)V

    const/4 p3, 0x2

    new-array v0, p3, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p2, v0, p1

    .line 1641
    invoke-virtual {v7, p3, v0}, Lredis/clients/jedis/JedisCluster$149;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public decr(Ljava/lang/String;)Ljava/lang/Long;
    .locals 3

    .line 329
    new-instance v0, Lredis/clients/jedis/JedisCluster$24;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$24;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 334
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$24;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public decrBy(Ljava/lang/String;J)Ljava/lang/Long;
    .locals 8

    .line 319
    new-instance v7, Lredis/clients/jedis/JedisCluster$23;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$23;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;J)V

    .line 324
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$23;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public del(Ljava/lang/String;)Ljava/lang/Long;
    .locals 3

    .line 1202
    new-instance v0, Lredis/clients/jedis/JedisCluster$110;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$110;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 1207
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$110;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs del([Ljava/lang/String;)Ljava/lang/Long;
    .locals 3

    .line 1389
    new-instance v0, Lredis/clients/jedis/JedisCluster$127;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$127;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[Ljava/lang/String;)V

    array-length v1, p1

    .line 1394
    invoke-virtual {v0, v1, p1}, Lredis/clients/jedis/JedisCluster$127;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public echo(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1213
    new-instance v0, Lredis/clients/jedis/JedisCluster$111;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$111;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 1218
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$111;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public varargs eval(Ljava/lang/String;I[Ljava/lang/String;)Ljava/lang/Object;
    .locals 8

    .line 1712
    new-instance v7, Lredis/clients/jedis/JedisCluster$156;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$156;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;I[Ljava/lang/String;)V

    .line 1717
    invoke-virtual {v7, p2, p3}, Lredis/clients/jedis/JedisCluster$156;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public eval(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3

    .line 1722
    new-instance v0, Lredis/clients/jedis/JedisCluster$157;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$157;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 1727
    invoke-virtual {v0, p2}, Lredis/clients/jedis/JedisCluster$157;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public eval(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Ljava/lang/Object;
    .locals 8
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

    .line 1732
    new-instance v7, Lredis/clients/jedis/JedisCluster$158;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$158;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 1737
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    new-array p3, p3, [Ljava/lang/String;

    invoke-interface {p2, p3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    invoke-virtual {v7, p1, p2}, Lredis/clients/jedis/JedisCluster$158;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public varargs evalsha(Ljava/lang/String;I[Ljava/lang/String;)Ljava/lang/Object;
    .locals 8

    .line 1742
    new-instance v7, Lredis/clients/jedis/JedisCluster$159;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$159;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;I[Ljava/lang/String;)V

    .line 1747
    invoke-virtual {v7, p2, p3}, Lredis/clients/jedis/JedisCluster$159;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public evalsha(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3

    .line 1762
    new-instance v0, Lredis/clients/jedis/JedisCluster$161;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$161;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 1767
    invoke-virtual {v0, p2}, Lredis/clients/jedis/JedisCluster$161;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public evalsha(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Ljava/lang/Object;
    .locals 8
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

    .line 1752
    new-instance v7, Lredis/clients/jedis/JedisCluster$160;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$160;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 1757
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    new-array p3, p3, [Ljava/lang/String;

    invoke-interface {p2, p3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    invoke-virtual {v7, p1, p2}, Lredis/clients/jedis/JedisCluster$160;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public exists(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 3

    .line 129
    new-instance v0, Lredis/clients/jedis/JedisCluster$4;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$4;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 134
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$4;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    return-object p1
.end method

.method public varargs exists([Ljava/lang/String;)Ljava/lang/Long;
    .locals 3

    .line 139
    new-instance v0, Lredis/clients/jedis/JedisCluster$5;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$5;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[Ljava/lang/String;)V

    array-length v1, p1

    .line 144
    invoke-virtual {v0, v1, p1}, Lredis/clients/jedis/JedisCluster$5;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public expire(Ljava/lang/String;I)Ljava/lang/Long;
    .locals 7

    .line 169
    new-instance v6, Lredis/clients/jedis/JedisCluster$8;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$8;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;I)V

    .line 174
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$8;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public expireAt(Ljava/lang/String;J)Ljava/lang/Long;
    .locals 8

    .line 189
    new-instance v7, Lredis/clients/jedis/JedisCluster$10;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$10;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;J)V

    .line 194
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$10;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public geoadd(Ljava/lang/String;DDLjava/lang/String;)Ljava/lang/Long;
    .locals 12

    move-object v10, p0

    .line 1910
    new-instance v11, Lredis/clients/jedis/JedisCluster$171;

    iget-object v2, v10, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, v10, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v11

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide/from16 v7, p4

    move-object/from16 v9, p6

    invoke-direct/range {v0 .. v9}, Lredis/clients/jedis/JedisCluster$171;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;DDLjava/lang/String;)V

    move-object v0, p1

    .line 1915
    invoke-virtual {v11, p1}, Lredis/clients/jedis/JedisCluster$171;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    return-object v0
.end method

.method public geoadd(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Long;
    .locals 7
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

    .line 1920
    new-instance v6, Lredis/clients/jedis/JedisCluster$172;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$172;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/util/Map;)V

    .line 1925
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$172;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public geodist(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Double;
    .locals 8

    .line 1930
    new-instance v7, Lredis/clients/jedis/JedisCluster$173;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$173;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1935
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$173;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Double;

    return-object p1
.end method

.method public geodist(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/GeoUnit;)Ljava/lang/Double;
    .locals 9

    .line 1941
    new-instance v8, Lredis/clients/jedis/JedisCluster$174;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v8

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/JedisCluster$174;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/GeoUnit;)V

    .line 1946
    invoke-virtual {v8, p1}, Lredis/clients/jedis/JedisCluster$174;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Double;

    return-object p1
.end method

.method public varargs geohash(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;
    .locals 7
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

    .line 1951
    new-instance v6, Lredis/clients/jedis/JedisCluster$175;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$175;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;[Ljava/lang/String;)V

    .line 1956
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$175;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public varargs geopos(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;
    .locals 7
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

    .line 1961
    new-instance v6, Lredis/clients/jedis/JedisCluster$176;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$176;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;[Ljava/lang/String;)V

    .line 1966
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$176;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public georadius(Ljava/lang/String;DDDLredis/clients/jedis/GeoUnit;)Ljava/util/List;
    .locals 14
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

    move-object v12, p0

    .line 1972
    new-instance v13, Lredis/clients/jedis/JedisCluster$177;

    iget-object v2, v12, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, v12, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v13

    move-object v1, p0

    move-object v4, p1

    move-wide/from16 v5, p2

    move-wide/from16 v7, p4

    move-wide/from16 v9, p6

    move-object/from16 v11, p8

    invoke-direct/range {v0 .. v11}, Lredis/clients/jedis/JedisCluster$177;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;DDDLredis/clients/jedis/GeoUnit;)V

    move-object v0, p1

    .line 1977
    invoke-virtual {v13, p1}, Lredis/clients/jedis/JedisCluster$177;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public georadius(Ljava/lang/String;DDDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)Ljava/util/List;
    .locals 15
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

    move-object v13, p0

    .line 1983
    new-instance v14, Lredis/clients/jedis/JedisCluster$178;

    iget-object v2, v13, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, v13, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v14

    move-object v1, p0

    move-object/from16 v4, p1

    move-wide/from16 v5, p2

    move-wide/from16 v7, p4

    move-wide/from16 v9, p6

    move-object/from16 v11, p8

    move-object/from16 v12, p9

    invoke-direct/range {v0 .. v12}, Lredis/clients/jedis/JedisCluster$178;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;DDDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)V

    move-object/from16 v0, p1

    .line 1988
    invoke-virtual {v14, v0}, Lredis/clients/jedis/JedisCluster$178;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public georadiusByMember(Ljava/lang/String;Ljava/lang/String;DLredis/clients/jedis/GeoUnit;)Ljava/util/List;
    .locals 10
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

    .line 1994
    new-instance v9, Lredis/clients/jedis/JedisCluster$179;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-wide v6, p3

    move-object v8, p5

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$179;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;DLredis/clients/jedis/GeoUnit;)V

    .line 1999
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$179;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public georadiusByMember(Ljava/lang/String;Ljava/lang/String;DLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)Ljava/util/List;
    .locals 12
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

    move-object v10, p0

    .line 2005
    new-instance v11, Lredis/clients/jedis/JedisCluster$180;

    iget-object v2, v10, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, v10, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v11

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-wide v6, p3

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    invoke-direct/range {v0 .. v9}, Lredis/clients/jedis/JedisCluster$180;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;DLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)V

    move-object v0, p1

    .line 2010
    invoke-virtual {v11, p1}, Lredis/clients/jedis/JedisCluster$180;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public get(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 119
    new-instance v0, Lredis/clients/jedis/JedisCluster$3;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$3;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 124
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$3;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public getSet(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 279
    new-instance v6, Lredis/clients/jedis/JedisCluster$19;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$19;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;)V

    .line 284
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$19;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public getbit(Ljava/lang/String;J)Ljava/lang/Boolean;
    .locals 8

    .line 249
    new-instance v7, Lredis/clients/jedis/JedisCluster$16;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$16;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;J)V

    .line 254
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$16;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    return-object p1
.end method

.method public getrange(Ljava/lang/String;JJ)Ljava/lang/String;
    .locals 10

    .line 269
    new-instance v9, Lredis/clients/jedis/JedisCluster$18;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$18;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;JJ)V

    .line 274
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$18;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public varargs hdel(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 7

    .line 469
    new-instance v6, Lredis/clients/jedis/JedisCluster$38;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$38;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;[Ljava/lang/String;)V

    .line 474
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$38;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public hexists(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 7

    .line 459
    new-instance v6, Lredis/clients/jedis/JedisCluster$37;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$37;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;)V

    .line 464
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$37;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    return-object p1
.end method

.method public hget(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 399
    new-instance v6, Lredis/clients/jedis/JedisCluster$31;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$31;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;)V

    .line 404
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$31;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public hgetAll(Ljava/lang/String;)Ljava/util/Map;
    .locals 3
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

    .line 509
    new-instance v0, Lredis/clients/jedis/JedisCluster$42;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$42;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 514
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$42;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    return-object p1
.end method

.method public hincrBy(Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/Long;
    .locals 9

    .line 439
    new-instance v8, Lredis/clients/jedis/JedisCluster$35;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v8

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-wide v6, p3

    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/JedisCluster$35;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;J)V

    .line 444
    invoke-virtual {v8, p1}, Lredis/clients/jedis/JedisCluster$35;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public hincrByFloat(Ljava/lang/String;Ljava/lang/String;D)Ljava/lang/Double;
    .locals 9

    .line 449
    new-instance v8, Lredis/clients/jedis/JedisCluster$36;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v8

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-wide v6, p3

    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/JedisCluster$36;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;D)V

    .line 454
    invoke-virtual {v8, p1}, Lredis/clients/jedis/JedisCluster$36;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Double;

    return-object p1
.end method

.method public hkeys(Ljava/lang/String;)Ljava/util/Set;
    .locals 3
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

    .line 489
    new-instance v0, Lredis/clients/jedis/JedisCluster$40;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$40;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 494
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$40;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public hlen(Ljava/lang/String;)Ljava/lang/Long;
    .locals 3

    .line 479
    new-instance v0, Lredis/clients/jedis/JedisCluster$39;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$39;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 484
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$39;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs hmget(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;
    .locals 7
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

    .line 429
    new-instance v6, Lredis/clients/jedis/JedisCluster$34;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$34;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;[Ljava/lang/String;)V

    .line 434
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$34;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public hmset(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;
    .locals 7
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

    .line 419
    new-instance v6, Lredis/clients/jedis/JedisCluster$33;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$33;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/util/Map;)V

    .line 424
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$33;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public hscan(Ljava/lang/String;I)Lredis/clients/jedis/ScanResult;
    .locals 7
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

    .line 1866
    new-instance v6, Lredis/clients/jedis/JedisCluster$168;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$168;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;I)V

    .line 1872
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$168;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/ScanResult;

    return-object p1
.end method

.method public hscan(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/ScanResult;
    .locals 7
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

    .line 1286
    new-instance v6, Lredis/clients/jedis/JedisCluster$117;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$117;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;)V

    .line 1292
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$117;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/ScanResult;

    return-object p1
.end method

.method public hscan(Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 8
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

    .line 1298
    new-instance v7, Lredis/clients/jedis/JedisCluster$118;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$118;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)V

    .line 1304
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$118;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/ScanResult;

    return-object p1
.end method

.method public hset(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 8

    .line 389
    new-instance v7, Lredis/clients/jedis/JedisCluster$30;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$30;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 394
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$30;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public hsetnx(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 8

    .line 409
    new-instance v7, Lredis/clients/jedis/JedisCluster$32;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$32;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 414
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$32;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public hvals(Ljava/lang/String;)Ljava/util/List;
    .locals 3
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

    .line 499
    new-instance v0, Lredis/clients/jedis/JedisCluster$41;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$41;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 504
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$41;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public incr(Ljava/lang/String;)Ljava/lang/Long;
    .locals 3

    .line 359
    new-instance v0, Lredis/clients/jedis/JedisCluster$27;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$27;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 364
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$27;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public incrBy(Ljava/lang/String;J)Ljava/lang/Long;
    .locals 8

    .line 339
    new-instance v7, Lredis/clients/jedis/JedisCluster$25;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$25;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;J)V

    .line 344
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$25;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public incrByFloat(Ljava/lang/String;D)Ljava/lang/Double;
    .locals 8

    .line 349
    new-instance v7, Lredis/clients/jedis/JedisCluster$26;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$26;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;D)V

    .line 354
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$26;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Double;

    return-object p1
.end method

.method public lindex(Ljava/lang/String;J)Ljava/lang/String;
    .locals 8

    .line 569
    new-instance v7, Lredis/clients/jedis/JedisCluster$48;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$48;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;J)V

    .line 574
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$48;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public linsert(Ljava/lang/String;Lredis/clients/jedis/BinaryClient$LIST_POSITION;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 9

    .line 1172
    new-instance v8, Lredis/clients/jedis/JedisCluster$107;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v8

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/JedisCluster$107;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Lredis/clients/jedis/BinaryClient$LIST_POSITION;Ljava/lang/String;Ljava/lang/String;)V

    .line 1177
    invoke-virtual {v8, p1}, Lredis/clients/jedis/JedisCluster$107;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public llen(Ljava/lang/String;)Ljava/lang/Long;
    .locals 3

    .line 539
    new-instance v0, Lredis/clients/jedis/JedisCluster$45;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$45;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 544
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$45;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public lpop(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 599
    new-instance v0, Lredis/clients/jedis/JedisCluster$51;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$51;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 604
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$51;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public varargs lpush(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 7

    .line 529
    new-instance v6, Lredis/clients/jedis/JedisCluster$44;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$44;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;[Ljava/lang/String;)V

    .line 534
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$44;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs lpushx(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 7

    .line 1182
    new-instance v6, Lredis/clients/jedis/JedisCluster$108;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$108;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;[Ljava/lang/String;)V

    .line 1187
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$108;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public lrange(Ljava/lang/String;JJ)Ljava/util/List;
    .locals 10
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

    .line 549
    new-instance v9, Lredis/clients/jedis/JedisCluster$46;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$46;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;JJ)V

    .line 554
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$46;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public lrem(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/Long;
    .locals 9

    .line 589
    new-instance v8, Lredis/clients/jedis/JedisCluster$50;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v8

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/JedisCluster$50;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;JLjava/lang/String;)V

    .line 594
    invoke-virtual {v8, p1}, Lredis/clients/jedis/JedisCluster$50;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public lset(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;
    .locals 9

    .line 579
    new-instance v8, Lredis/clients/jedis/JedisCluster$49;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v8

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/JedisCluster$49;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;JLjava/lang/String;)V

    .line 584
    invoke-virtual {v8, p1}, Lredis/clients/jedis/JedisCluster$49;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public ltrim(Ljava/lang/String;JJ)Ljava/lang/String;
    .locals 10

    .line 559
    new-instance v9, Lredis/clients/jedis/JedisCluster$47;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$47;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;JJ)V

    .line 564
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$47;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public varargs mget([Ljava/lang/String;)Ljava/util/List;
    .locals 3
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

    .line 1420
    new-instance v0, Lredis/clients/jedis/JedisCluster$130;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$130;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[Ljava/lang/String;)V

    array-length v1, p1

    .line 1425
    invoke-virtual {v0, v1, p1}, Lredis/clients/jedis/JedisCluster$130;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public move(Ljava/lang/String;I)Ljava/lang/Long;
    .locals 7
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1850
    new-instance v6, Lredis/clients/jedis/JedisCluster$167;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$167;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;I)V

    .line 1855
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$167;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs mset([Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 1430
    array-length v0, p1

    div-int/lit8 v0, v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 1432
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    mul-int/lit8 v2, v1, 0x2

    .line 1433
    aget-object v2, p1, v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1436
    :cond_0
    new-instance v1, Lredis/clients/jedis/JedisCluster$131;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v1, p0, v2, v3, p1}, Lredis/clients/jedis/JedisCluster$131;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[Ljava/lang/String;)V

    array-length p1, v0

    .line 1441
    invoke-virtual {v1, p1, v0}, Lredis/clients/jedis/JedisCluster$131;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public varargs msetnx([Ljava/lang/String;)Ljava/lang/Long;
    .locals 4

    .line 1446
    array-length v0, p1

    div-int/lit8 v0, v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 1448
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    mul-int/lit8 v2, v1, 0x2

    .line 1449
    aget-object v2, p1, v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1452
    :cond_0
    new-instance v1, Lredis/clients/jedis/JedisCluster$132;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v1, p0, v2, v3, p1}, Lredis/clients/jedis/JedisCluster$132;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[Ljava/lang/String;)V

    array-length p1, v0

    .line 1457
    invoke-virtual {v1, p1, v0}, Lredis/clients/jedis/JedisCluster$132;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public persist(Ljava/lang/String;)Ljava/lang/Long;
    .locals 3

    .line 149
    new-instance v0, Lredis/clients/jedis/JedisCluster$6;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$6;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 154
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$6;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public pexpire(Ljava/lang/String;J)Ljava/lang/Long;
    .locals 8

    .line 179
    new-instance v7, Lredis/clients/jedis/JedisCluster$9;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$9;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;J)V

    .line 184
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$9;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public pexpireAt(Ljava/lang/String;J)Ljava/lang/Long;
    .locals 8

    .line 199
    new-instance v7, Lredis/clients/jedis/JedisCluster$11;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$11;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;J)V

    .line 204
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$11;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs pfadd(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 7

    .line 1349
    new-instance v6, Lredis/clients/jedis/JedisCluster$123;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$123;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;[Ljava/lang/String;)V

    .line 1354
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$123;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public pfcount(Ljava/lang/String;)J
    .locals 3

    .line 1359
    new-instance v0, Lredis/clients/jedis/JedisCluster$124;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$124;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 1364
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$124;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public varargs pfcount([Ljava/lang/String;)J
    .locals 3

    .line 1702
    new-instance v0, Lredis/clients/jedis/JedisCluster$155;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$155;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[Ljava/lang/String;)V

    array-length v1, p1

    .line 1707
    invoke-virtual {v0, v1, p1}, Lredis/clients/jedis/JedisCluster$155;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public varargs pfmerge(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 1690
    invoke-static {p1, p2}, Lredis/clients/util/KeyMergeUtil;->merge(Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1692
    new-instance v7, Lredis/clients/jedis/JedisCluster$154;

    iget-object v3, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v4, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v1, v7

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lredis/clients/jedis/JedisCluster$154;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;[Ljava/lang/String;)V

    array-length p1, v0

    .line 1697
    invoke-virtual {v7, p1, v0}, Lredis/clients/jedis/JedisCluster$154;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public psetex(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;
    .locals 9

    .line 309
    new-instance v8, Lredis/clients/jedis/JedisCluster$22;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v8

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/JedisCluster$22;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;JLjava/lang/String;)V

    .line 314
    invoke-virtual {v8, p1}, Lredis/clients/jedis/JedisCluster$22;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public varargs psubscribe(Lredis/clients/jedis/JedisPubSub;[Ljava/lang/String;)V
    .locals 7

    .line 1667
    new-instance v6, Lredis/clients/jedis/JedisCluster$152;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$152;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILredis/clients/jedis/JedisPubSub;[Ljava/lang/String;)V

    .line 1673
    invoke-virtual {v6}, Lredis/clients/jedis/JedisCluster$152;->runWithAnyNode()Ljava/lang/Object;

    return-void
.end method

.method public pttl(Ljava/lang/String;)Ljava/lang/Long;
    .locals 3

    .line 219
    new-instance v0, Lredis/clients/jedis/JedisCluster$13;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$13;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 224
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$13;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public publish(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 7

    .line 1646
    new-instance v6, Lredis/clients/jedis/JedisCluster$150;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$150;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;)V

    .line 1651
    invoke-virtual {v6}, Lredis/clients/jedis/JedisCluster$150;->runWithAnyNode()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public rename(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 1462
    new-instance v6, Lredis/clients/jedis/JedisCluster$133;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$133;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    .line 1467
    invoke-virtual {v6, v0, v1}, Lredis/clients/jedis/JedisCluster$133;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public renamenx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 7

    .line 1472
    new-instance v6, Lredis/clients/jedis/JedisCluster$134;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$134;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    .line 1477
    invoke-virtual {v6, v0, v1}, Lredis/clients/jedis/JedisCluster$134;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public rpop(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 609
    new-instance v0, Lredis/clients/jedis/JedisCluster$52;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$52;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 614
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$52;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public rpoplpush(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 1482
    new-instance v6, Lredis/clients/jedis/JedisCluster$135;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$135;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    .line 1487
    invoke-virtual {v6, v0, v1}, Lredis/clients/jedis/JedisCluster$135;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public varargs rpush(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 7

    .line 519
    new-instance v6, Lredis/clients/jedis/JedisCluster$43;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$43;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;[Ljava/lang/String;)V

    .line 524
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$43;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs rpushx(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 7

    .line 1192
    new-instance v6, Lredis/clients/jedis/JedisCluster$109;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$109;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;[Ljava/lang/String;)V

    .line 1197
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$109;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs sadd(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 7

    .line 619
    new-instance v6, Lredis/clients/jedis/JedisCluster$53;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$53;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;[Ljava/lang/String;)V

    .line 624
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$53;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public scan(Ljava/lang/String;Lredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 9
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

    .line 1246
    const-class v0, Lredis/clients/jedis/JedisCluster;

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lredis/clients/jedis/ScanParams;->match()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 1250
    invoke-static {v1}, Lredis/clients/util/JedisClusterHashTagUtil;->isClusterCompliantMatchPattern(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1252
    new-instance v0, Lredis/clients/jedis/JedisCluster$114;

    iget-object v5, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v6, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v3, v0

    move-object v4, p0

    move-object v7, p1

    move-object v8, p2

    invoke-direct/range {v3 .. v8}, Lredis/clients/jedis/JedisCluster$114;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Lredis/clients/jedis/ScanParams;)V

    .line 1258
    invoke-static {v1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$114;->runBinary([B)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/ScanResult;

    return-object p1

    .line 1260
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

    .line 1247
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

.method public scard(Ljava/lang/String;)Ljava/lang/Long;
    .locals 3

    .line 669
    new-instance v0, Lredis/clients/jedis/JedisCluster$58;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$58;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 674
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$58;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public scriptExists(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 3

    .line 1772
    new-instance v0, Lredis/clients/jedis/JedisCluster$162;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$162;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 1777
    invoke-virtual {v0, p2}, Lredis/clients/jedis/JedisCluster$162;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    return-object p1
.end method

.method public varargs scriptExists(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 1782
    new-instance v0, Lredis/clients/jedis/JedisCluster$163;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p2}, Lredis/clients/jedis/JedisCluster$163;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[Ljava/lang/String;)V

    .line 1787
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$163;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public scriptLoad(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1792
    new-instance v0, Lredis/clients/jedis/JedisCluster$164;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$164;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 1797
    invoke-virtual {v0, p2}, Lredis/clients/jedis/JedisCluster$164;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public varargs sdiff([Ljava/lang/String;)Ljava/util/Set;
    .locals 3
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

    .line 1492
    new-instance v0, Lredis/clients/jedis/JedisCluster$136;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$136;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[Ljava/lang/String;)V

    array-length v1, p1

    .line 1497
    invoke-virtual {v0, v1, p1}, Lredis/clients/jedis/JedisCluster$136;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public varargs sdiffstore(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 8

    .line 1502
    invoke-static {p1, p2}, Lredis/clients/util/KeyMergeUtil;->merge(Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1504
    new-instance v7, Lredis/clients/jedis/JedisCluster$137;

    iget-object v3, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v4, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v1, v7

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lredis/clients/jedis/JedisCluster$137;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;[Ljava/lang/String;)V

    array-length p1, v0

    .line 1509
    invoke-virtual {v7, p1, v0}, Lredis/clients/jedis/JedisCluster$137;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 98
    new-instance v6, Lredis/clients/jedis/JedisCluster$1;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$1;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;)V

    .line 103
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$1;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1812
    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/JedisCluster;->setnx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    const-wide/16 v0, 0x1

    cmp-long p3, p1, v0

    if-nez p3, :cond_0

    const-string p1, "OK"

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;
    .locals 12

    move-object v10, p0

    .line 109
    new-instance v11, Lredis/clients/jedis/JedisCluster$2;

    iget-object v2, v10, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, v10, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v11

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object/from16 v7, p4

    move-wide/from16 v8, p5

    invoke-direct/range {v0 .. v9}, Lredis/clients/jedis/JedisCluster$2;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    move-object v0, p1

    .line 114
    invoke-virtual {v11, p1}, Lredis/clients/jedis/JedisCluster$2;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public setbit(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/Boolean;
    .locals 9

    .line 239
    new-instance v8, Lredis/clients/jedis/JedisCluster$15;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v8

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/JedisCluster$15;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;JLjava/lang/String;)V

    .line 244
    invoke-virtual {v8, p1}, Lredis/clients/jedis/JedisCluster$15;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    return-object p1
.end method

.method public setbit(Ljava/lang/String;JZ)Ljava/lang/Boolean;
    .locals 9

    .line 229
    new-instance v8, Lredis/clients/jedis/JedisCluster$14;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v8

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move v7, p4

    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/JedisCluster$14;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;JZ)V

    .line 234
    invoke-virtual {v8, p1}, Lredis/clients/jedis/JedisCluster$14;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    return-object p1
.end method

.method public setex(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 299
    new-instance v7, Lredis/clients/jedis/JedisCluster$21;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$21;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;ILjava/lang/String;)V

    .line 304
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$21;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public setnx(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 7

    .line 289
    new-instance v6, Lredis/clients/jedis/JedisCluster$20;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$20;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;)V

    .line 294
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$20;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public setrange(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/Long;
    .locals 9

    .line 259
    new-instance v8, Lredis/clients/jedis/JedisCluster$17;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v8

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/JedisCluster$17;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;JLjava/lang/String;)V

    .line 264
    invoke-virtual {v8, p1}, Lredis/clients/jedis/JedisCluster$17;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs sinter([Ljava/lang/String;)Ljava/util/Set;
    .locals 3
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

    .line 1514
    new-instance v0, Lredis/clients/jedis/JedisCluster$138;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$138;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[Ljava/lang/String;)V

    array-length v1, p1

    .line 1519
    invoke-virtual {v0, v1, p1}, Lredis/clients/jedis/JedisCluster$138;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public varargs sinterstore(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 8

    .line 1524
    invoke-static {p1, p2}, Lredis/clients/util/KeyMergeUtil;->merge(Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1526
    new-instance v7, Lredis/clients/jedis/JedisCluster$139;

    iget-object v3, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v4, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v1, v7

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lredis/clients/jedis/JedisCluster$139;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;[Ljava/lang/String;)V

    array-length p1, v0

    .line 1531
    invoke-virtual {v7, p1, v0}, Lredis/clients/jedis/JedisCluster$139;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public sismember(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 7

    .line 679
    new-instance v6, Lredis/clients/jedis/JedisCluster$59;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$59;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;)V

    .line 684
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$59;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    return-object p1
.end method

.method public smembers(Ljava/lang/String;)Ljava/util/Set;
    .locals 3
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

    .line 629
    new-instance v0, Lredis/clients/jedis/JedisCluster$54;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$54;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 634
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$54;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public smove(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 8

    .line 1536
    new-instance v7, Lredis/clients/jedis/JedisCluster$140;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$140;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p3, 0x2

    new-array v0, p3, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p2, v0, p1

    .line 1541
    invoke-virtual {v7, p3, v0}, Lredis/clients/jedis/JedisCluster$140;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public sort(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 7

    .line 1556
    new-instance v6, Lredis/clients/jedis/JedisCluster$142;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$142;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    .line 1561
    invoke-virtual {v6, v0, v1}, Lredis/clients/jedis/JedisCluster$142;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public sort(Ljava/lang/String;Lredis/clients/jedis/SortingParams;Ljava/lang/String;)Ljava/lang/Long;
    .locals 8

    .line 1546
    new-instance v7, Lredis/clients/jedis/JedisCluster$141;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$141;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Lredis/clients/jedis/SortingParams;Ljava/lang/String;)V

    const/4 p2, 0x2

    new-array v0, p2, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p3, v0, p1

    .line 1551
    invoke-virtual {v7, p2, v0}, Lredis/clients/jedis/JedisCluster$141;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public sort(Ljava/lang/String;)Ljava/util/List;
    .locals 3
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

    .line 871
    new-instance v0, Lredis/clients/jedis/JedisCluster$78;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$78;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 876
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$78;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public sort(Ljava/lang/String;Lredis/clients/jedis/SortingParams;)Ljava/util/List;
    .locals 7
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

    .line 881
    new-instance v6, Lredis/clients/jedis/JedisCluster$79;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$79;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Lredis/clients/jedis/SortingParams;)V

    .line 886
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$79;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public spop(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 649
    new-instance v0, Lredis/clients/jedis/JedisCluster$56;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$56;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 654
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$56;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public spop(Ljava/lang/String;J)Ljava/util/Set;
    .locals 8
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

    .line 659
    new-instance v7, Lredis/clients/jedis/JedisCluster$57;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$57;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;J)V

    .line 664
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$57;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public srandmember(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 689
    new-instance v0, Lredis/clients/jedis/JedisCluster$60;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$60;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 694
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$60;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public srandmember(Ljava/lang/String;I)Ljava/util/List;
    .locals 7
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

    .line 699
    new-instance v6, Lredis/clients/jedis/JedisCluster$61;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$61;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;I)V

    .line 704
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$61;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public varargs srem(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 7

    .line 639
    new-instance v6, Lredis/clients/jedis/JedisCluster$55;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$55;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;[Ljava/lang/String;)V

    .line 644
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$55;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public sscan(Ljava/lang/String;I)Lredis/clients/jedis/ScanResult;
    .locals 7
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

    .line 1883
    new-instance v6, Lredis/clients/jedis/JedisCluster$169;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$169;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;I)V

    .line 1888
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$169;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/ScanResult;

    return-object p1
.end method

.method public sscan(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/ScanResult;
    .locals 7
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

    .line 1309
    new-instance v6, Lredis/clients/jedis/JedisCluster$119;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$119;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;)V

    .line 1314
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$119;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/ScanResult;

    return-object p1
.end method

.method public sscan(Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 8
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

    .line 1319
    new-instance v7, Lredis/clients/jedis/JedisCluster$120;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$120;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)V

    .line 1324
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$120;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/ScanResult;

    return-object p1
.end method

.method public strlen(Ljava/lang/String;)Ljava/lang/Long;
    .locals 3

    .line 709
    new-instance v0, Lredis/clients/jedis/JedisCluster$62;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$62;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 714
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$62;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs subscribe(Lredis/clients/jedis/JedisPubSub;[Ljava/lang/String;)V
    .locals 7

    .line 1656
    new-instance v6, Lredis/clients/jedis/JedisCluster$151;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$151;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILredis/clients/jedis/JedisPubSub;[Ljava/lang/String;)V

    .line 1662
    invoke-virtual {v6}, Lredis/clients/jedis/JedisCluster$151;->runWithAnyNode()Ljava/lang/Object;

    return-void
.end method

.method public substr(Ljava/lang/String;II)Ljava/lang/String;
    .locals 8

    .line 379
    new-instance v7, Lredis/clients/jedis/JedisCluster$29;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    move v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$29;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;II)V

    .line 384
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$29;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public varargs sunion([Ljava/lang/String;)Ljava/util/Set;
    .locals 3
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

    .line 1566
    new-instance v0, Lredis/clients/jedis/JedisCluster$143;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$143;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;I[Ljava/lang/String;)V

    array-length v1, p1

    .line 1571
    invoke-virtual {v0, v1, p1}, Lredis/clients/jedis/JedisCluster$143;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public varargs sunionstore(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 8

    .line 1576
    invoke-static {p1, p2}, Lredis/clients/util/KeyMergeUtil;->merge(Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1578
    new-instance v7, Lredis/clients/jedis/JedisCluster$144;

    iget-object v3, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v4, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v1, v7

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lredis/clients/jedis/JedisCluster$144;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;[Ljava/lang/String;)V

    array-length p1, v0

    .line 1583
    invoke-virtual {v7, p1, v0}, Lredis/clients/jedis/JedisCluster$144;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public ttl(Ljava/lang/String;)Ljava/lang/Long;
    .locals 3

    .line 209
    new-instance v0, Lredis/clients/jedis/JedisCluster$12;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$12;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 214
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$12;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public type(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 159
    new-instance v0, Lredis/clients/jedis/JedisCluster$7;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$7;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 164
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$7;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public zadd(Ljava/lang/String;DLjava/lang/String;)Ljava/lang/Long;
    .locals 9

    .line 719
    new-instance v8, Lredis/clients/jedis/JedisCluster$63;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v8

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/JedisCluster$63;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;DLjava/lang/String;)V

    .line 724
    invoke-virtual {v8, p1}, Lredis/clients/jedis/JedisCluster$63;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zadd(Ljava/lang/String;DLjava/lang/String;Lredis/clients/jedis/params/sortedset/ZAddParams;)Ljava/lang/Long;
    .locals 10

    .line 730
    new-instance v9, Lredis/clients/jedis/JedisCluster$64;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-object v7, p4

    move-object v8, p5

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$64;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;DLjava/lang/String;Lredis/clients/jedis/params/sortedset/ZAddParams;)V

    .line 735
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$64;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zadd(Ljava/lang/String;Ljava/util/Map;)Ljava/lang/Long;
    .locals 7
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

    .line 740
    new-instance v6, Lredis/clients/jedis/JedisCluster$65;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$65;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/util/Map;)V

    .line 745
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$65;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zadd(Ljava/lang/String;Ljava/util/Map;Lredis/clients/jedis/params/sortedset/ZAddParams;)Ljava/lang/Long;
    .locals 8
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

    .line 750
    new-instance v7, Lredis/clients/jedis/JedisCluster$66;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$66;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/util/Map;Lredis/clients/jedis/params/sortedset/ZAddParams;)V

    .line 755
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$66;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zcard(Ljava/lang/String;)Ljava/lang/Long;
    .locals 3

    .line 851
    new-instance v0, Lredis/clients/jedis/JedisCluster$76;

    iget-object v1, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v2, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    invoke-direct {v0, p0, v1, v2, p1}, Lredis/clients/jedis/JedisCluster$76;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;)V

    .line 856
    invoke-virtual {v0, p1}, Lredis/clients/jedis/JedisCluster$76;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zcount(Ljava/lang/String;DD)Ljava/lang/Long;
    .locals 10

    .line 891
    new-instance v9, Lredis/clients/jedis/JedisCluster$80;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$80;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;DD)V

    .line 896
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$80;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zcount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 8

    .line 901
    new-instance v7, Lredis/clients/jedis/JedisCluster$81;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$81;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 906
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$81;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zincrby(Ljava/lang/String;DLjava/lang/String;)Ljava/lang/Double;
    .locals 9

    .line 780
    new-instance v8, Lredis/clients/jedis/JedisCluster$69;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v8

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lredis/clients/jedis/JedisCluster$69;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;DLjava/lang/String;)V

    .line 785
    invoke-virtual {v8, p1}, Lredis/clients/jedis/JedisCluster$69;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Double;

    return-object p1
.end method

.method public zincrby(Ljava/lang/String;DLjava/lang/String;Lredis/clients/jedis/params/sortedset/ZIncrByParams;)Ljava/lang/Double;
    .locals 10

    .line 791
    new-instance v9, Lredis/clients/jedis/JedisCluster$70;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-object v7, p4

    move-object v8, p5

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$70;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;DLjava/lang/String;Lredis/clients/jedis/params/sortedset/ZIncrByParams;)V

    .line 796
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$70;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Double;

    return-object p1
.end method

.method public varargs zinterstore(Ljava/lang/String;Lredis/clients/jedis/ZParams;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 9

    .line 1600
    invoke-static {p1, p3}, Lredis/clients/util/KeyMergeUtil;->merge(Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1602
    new-instance v8, Lredis/clients/jedis/JedisCluster$146;

    iget-object v3, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v4, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v1, v8

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    invoke-direct/range {v1 .. v7}, Lredis/clients/jedis/JedisCluster$146;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Lredis/clients/jedis/ZParams;[Ljava/lang/String;)V

    array-length p1, v0

    .line 1607
    invoke-virtual {v8, p1, v0}, Lredis/clients/jedis/JedisCluster$146;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs zinterstore(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 8

    .line 1588
    invoke-static {p1, p2}, Lredis/clients/util/KeyMergeUtil;->merge(Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1590
    new-instance v7, Lredis/clients/jedis/JedisCluster$145;

    iget-object v3, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v4, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v1, v7

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lredis/clients/jedis/JedisCluster$145;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;[Ljava/lang/String;)V

    array-length p1, v0

    .line 1595
    invoke-virtual {v7, p1, v0}, Lredis/clients/jedis/JedisCluster$145;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zlexcount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 8

    .line 1109
    new-instance v7, Lredis/clients/jedis/JedisCluster$101;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$101;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1114
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$101;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zrange(Ljava/lang/String;JJ)Ljava/util/Set;
    .locals 10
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

    .line 760
    new-instance v9, Lredis/clients/jedis/JedisCluster$67;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$67;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;JJ)V

    .line 765
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$67;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .locals 8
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

    .line 1119
    new-instance v7, Lredis/clients/jedis/JedisCluster$102;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$102;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1124
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$102;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;
    .locals 10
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

    .line 1130
    new-instance v9, Lredis/clients/jedis/JedisCluster$103;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move v7, p4

    move v8, p5

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$103;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 1135
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$103;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrangeByScore(Ljava/lang/String;DD)Ljava/util/Set;
    .locals 10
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

    .line 911
    new-instance v9, Lredis/clients/jedis/JedisCluster$82;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$82;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;DD)V

    .line 916
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$82;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrangeByScore(Ljava/lang/String;DDII)Ljava/util/Set;
    .locals 13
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

    move-object v11, p0

    .line 942
    new-instance v12, Lredis/clients/jedis/JedisCluster$85;

    iget-object v2, v11, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, v11, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v12

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide/from16 v7, p4

    move/from16 v9, p6

    move/from16 v10, p7

    invoke-direct/range {v0 .. v10}, Lredis/clients/jedis/JedisCluster$85;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;DDII)V

    move-object v0, p1

    .line 947
    invoke-virtual {v12, p1}, Lredis/clients/jedis/JedisCluster$85;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    return-object v0
.end method

.method public zrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .locals 8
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

    .line 921
    new-instance v7, Lredis/clients/jedis/JedisCluster$83;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$83;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 926
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$83;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;
    .locals 10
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

    .line 963
    new-instance v9, Lredis/clients/jedis/JedisCluster$87;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move v7, p4

    move v8, p5

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$87;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 968
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$87;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrangeByScoreWithScores(Ljava/lang/String;DD)Ljava/util/Set;
    .locals 10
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

    .line 984
    new-instance v9, Lredis/clients/jedis/JedisCluster$89;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$89;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;DD)V

    .line 989
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$89;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrangeByScoreWithScores(Ljava/lang/String;DDII)Ljava/util/Set;
    .locals 13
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

    move-object v11, p0

    .line 1005
    new-instance v12, Lredis/clients/jedis/JedisCluster$91;

    iget-object v2, v11, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, v11, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v12

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide/from16 v7, p4

    move/from16 v9, p6

    move/from16 v10, p7

    invoke-direct/range {v0 .. v10}, Lredis/clients/jedis/JedisCluster$91;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;DDII)V

    move-object v0, p1

    .line 1010
    invoke-virtual {v12, p1}, Lredis/clients/jedis/JedisCluster$91;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    return-object v0
.end method

.method public zrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .locals 8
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

    .line 1026
    new-instance v7, Lredis/clients/jedis/JedisCluster$93;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$93;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1031
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$93;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;
    .locals 10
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

    .line 1047
    new-instance v9, Lredis/clients/jedis/JedisCluster$95;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move v7, p4

    move v8, p5

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$95;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 1052
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$95;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrangeWithScores(Ljava/lang/String;JJ)Ljava/util/Set;
    .locals 10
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

    .line 831
    new-instance v9, Lredis/clients/jedis/JedisCluster$74;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$74;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;JJ)V

    .line 836
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$74;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrank(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 7

    .line 801
    new-instance v6, Lredis/clients/jedis/JedisCluster$71;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$71;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;)V

    .line 806
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$71;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs zrem(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 7

    .line 770
    new-instance v6, Lredis/clients/jedis/JedisCluster$68;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$68;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;[Ljava/lang/String;)V

    .line 775
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$68;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zremrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 8

    .line 1161
    new-instance v7, Lredis/clients/jedis/JedisCluster$106;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$106;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1166
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$106;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zremrangeByRank(Ljava/lang/String;JJ)Ljava/lang/Long;
    .locals 10

    .line 1079
    new-instance v9, Lredis/clients/jedis/JedisCluster$98;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$98;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;JJ)V

    .line 1084
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$98;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zremrangeByScore(Ljava/lang/String;DD)Ljava/lang/Long;
    .locals 10

    .line 1089
    new-instance v9, Lredis/clients/jedis/JedisCluster$99;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$99;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;DD)V

    .line 1094
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$99;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zremrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 8

    .line 1099
    new-instance v7, Lredis/clients/jedis/JedisCluster$100;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$100;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1104
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$100;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zrevrange(Ljava/lang/String;JJ)Ljava/util/Set;
    .locals 10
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

    .line 821
    new-instance v9, Lredis/clients/jedis/JedisCluster$73;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$73;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;JJ)V

    .line 826
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$73;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrevrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .locals 8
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

    .line 1140
    new-instance v7, Lredis/clients/jedis/JedisCluster$104;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$104;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1145
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$104;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrevrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;
    .locals 10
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

    .line 1151
    new-instance v9, Lredis/clients/jedis/JedisCluster$105;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move v7, p4

    move v8, p5

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$105;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 1156
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$105;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrevrangeByScore(Ljava/lang/String;DD)Ljava/util/Set;
    .locals 10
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

    .line 931
    new-instance v9, Lredis/clients/jedis/JedisCluster$84;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$84;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;DD)V

    .line 936
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$84;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrevrangeByScore(Ljava/lang/String;DDII)Ljava/util/Set;
    .locals 13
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

    move-object v11, p0

    .line 974
    new-instance v12, Lredis/clients/jedis/JedisCluster$88;

    iget-object v2, v11, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, v11, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v12

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide/from16 v7, p4

    move/from16 v9, p6

    move/from16 v10, p7

    invoke-direct/range {v0 .. v10}, Lredis/clients/jedis/JedisCluster$88;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;DDII)V

    move-object v0, p1

    .line 979
    invoke-virtual {v12, p1}, Lredis/clients/jedis/JedisCluster$88;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    return-object v0
.end method

.method public zrevrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .locals 8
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

    .line 952
    new-instance v7, Lredis/clients/jedis/JedisCluster$86;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$86;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 957
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$86;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrevrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;
    .locals 10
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

    .line 1016
    new-instance v9, Lredis/clients/jedis/JedisCluster$92;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move v7, p4

    move v8, p5

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$92;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 1021
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$92;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrevrangeByScoreWithScores(Ljava/lang/String;DD)Ljava/util/Set;
    .locals 10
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

    .line 994
    new-instance v9, Lredis/clients/jedis/JedisCluster$90;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$90;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;DD)V

    .line 999
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$90;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrevrangeByScoreWithScores(Ljava/lang/String;DDII)Ljava/util/Set;
    .locals 13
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

    move-object v11, p0

    .line 1058
    new-instance v12, Lredis/clients/jedis/JedisCluster$96;

    iget-object v2, v11, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, v11, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v12

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide/from16 v7, p4

    move/from16 v9, p6

    move/from16 v10, p7

    invoke-direct/range {v0 .. v10}, Lredis/clients/jedis/JedisCluster$96;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;DDII)V

    move-object v0, p1

    .line 1063
    invoke-virtual {v12, p1}, Lredis/clients/jedis/JedisCluster$96;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    return-object v0
.end method

.method public zrevrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/Set;
    .locals 8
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

    .line 1036
    new-instance v7, Lredis/clients/jedis/JedisCluster$94;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$94;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1041
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$94;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrevrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)Ljava/util/Set;
    .locals 10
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

    .line 1069
    new-instance v9, Lredis/clients/jedis/JedisCluster$97;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move v7, p4

    move v8, p5

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$97;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 1074
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$97;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrevrangeWithScores(Ljava/lang/String;JJ)Ljava/util/Set;
    .locals 10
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

    .line 841
    new-instance v9, Lredis/clients/jedis/JedisCluster$75;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v9

    move-object v1, p0

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisCluster$75;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;JJ)V

    .line 846
    invoke-virtual {v9, p1}, Lredis/clients/jedis/JedisCluster$75;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    return-object p1
.end method

.method public zrevrank(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Long;
    .locals 7

    .line 811
    new-instance v6, Lredis/clients/jedis/JedisCluster$72;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$72;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;)V

    .line 816
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$72;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public zscan(Ljava/lang/String;I)Lredis/clients/jedis/ScanResult;
    .locals 7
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

    .line 1899
    new-instance v6, Lredis/clients/jedis/JedisCluster$170;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$170;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;I)V

    .line 1904
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$170;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/ScanResult;

    return-object p1
.end method

.method public zscan(Ljava/lang/String;Ljava/lang/String;)Lredis/clients/jedis/ScanResult;
    .locals 7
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

    .line 1329
    new-instance v6, Lredis/clients/jedis/JedisCluster$121;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$121;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;)V

    .line 1334
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$121;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/ScanResult;

    return-object p1
.end method

.method public zscan(Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 8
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

    .line 1339
    new-instance v7, Lredis/clients/jedis/JedisCluster$122;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v7

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisCluster$122;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)V

    .line 1344
    invoke-virtual {v7, p1}, Lredis/clients/jedis/JedisCluster$122;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/ScanResult;

    return-object p1
.end method

.method public zscore(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Double;
    .locals 7

    .line 861
    new-instance v6, Lredis/clients/jedis/JedisCluster$77;

    iget-object v2, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v3, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v0, v6

    move-object v1, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisCluster$77;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Ljava/lang/String;)V

    .line 866
    invoke-virtual {v6, p1}, Lredis/clients/jedis/JedisCluster$77;->run(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Double;

    return-object p1
.end method

.method public varargs zunionstore(Ljava/lang/String;Lredis/clients/jedis/ZParams;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 9

    .line 1624
    invoke-static {p1, p3}, Lredis/clients/util/KeyMergeUtil;->merge(Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1626
    new-instance v8, Lredis/clients/jedis/JedisCluster$148;

    iget-object v3, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v4, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v1, v8

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    invoke-direct/range {v1 .. v7}, Lredis/clients/jedis/JedisCluster$148;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;Lredis/clients/jedis/ZParams;[Ljava/lang/String;)V

    array-length p1, v0

    .line 1631
    invoke-virtual {v8, p1, v0}, Lredis/clients/jedis/JedisCluster$148;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs zunionstore(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/Long;
    .locals 8

    .line 1612
    invoke-static {p1, p2}, Lredis/clients/util/KeyMergeUtil;->merge(Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1614
    new-instance v7, Lredis/clients/jedis/JedisCluster$147;

    iget-object v3, p0, Lredis/clients/jedis/JedisCluster;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    iget v4, p0, Lredis/clients/jedis/JedisCluster;->maxAttempts:I

    move-object v1, v7

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lredis/clients/jedis/JedisCluster$147;-><init>(Lredis/clients/jedis/JedisCluster;Lredis/clients/jedis/JedisClusterConnectionHandler;ILjava/lang/String;[Ljava/lang/String;)V

    array-length p1, v0

    .line 1619
    invoke-virtual {v7, p1, v0}, Lredis/clients/jedis/JedisCluster$147;->run(I[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method
