.class public Lredis/clients/jedis/Client;
.super Lredis/clients/jedis/BinaryClient;
.source "Client.java"

# interfaces
.implements Lredis/clients/jedis/Commands;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Lredis/clients/jedis/BinaryClient;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lredis/clients/jedis/BinaryClient;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZ)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2, p3}, Lredis/clients/jedis/BinaryClient;-><init>(Ljava/lang/String;IZ)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 0

    .line 42
    invoke-direct/range {p0 .. p6}, Lredis/clients/jedis/BinaryClient;-><init>(Ljava/lang/String;IZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    return-void
.end method

.method private convertMemberCoordinateMapToBinary(Ljava/util/Map;)Ljava/util/HashMap;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/GeoCoordinate;",
            ">;)",
            "Ljava/util/HashMap<",
            "[B",
            "Lredis/clients/jedis/GeoCoordinate;",
            ">;"
        }
    .end annotation

    .line 1111
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1113
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1114
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private convertScoreMembersToBinary(Ljava/util/Map;)Ljava/util/HashMap;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)",
            "Ljava/util/HashMap<",
            "[B",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 1101
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1103
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1104
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private varargs getByteParams([Ljava/lang/String;)[[B
    .locals 3

    .line 1093
    array-length v0, p1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 1094
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_0

    .line 1095
    aget-object v2, p1, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public append(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 162
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->append([B[B)V

    return-void
.end method

.method public bitcount(Ljava/lang/String;)V
    .locals 0

    .line 784
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->bitcount([B)V

    return-void
.end method

.method public bitcount(Ljava/lang/String;JJ)V
    .locals 6

    .line 788
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->bitcount([BJJ)V

    return-void
.end method

.method public varargs bitfield(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 6

    .line 1121
    array-length v0, p2

    new-array v0, v0, [[B

    .line 1123
    array-length v1, p2

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v4, p2, v2

    add-int/lit8 v5, v3, 0x1

    .line 1124
    invoke-static {v4}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v4

    aput-object v4, v0, v3

    add-int/lit8 v2, v2, 0x1

    move v3, v5

    goto :goto_0

    .line 1126
    :cond_0
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Client;->bitfield([B[[B)V

    return-void
.end method

.method public varargs bitop(Lredis/clients/jedis/BitOP;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 792
    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-direct {p0, p3}, Lredis/clients/jedis/Client;->getByteParams([Ljava/lang/String;)[[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->bitop(Lredis/clients/jedis/BitOP;[B[[B)V

    return-void
.end method

.method public bitpos(Ljava/lang/String;ZLredis/clients/jedis/BitPosParams;)V
    .locals 0

    .line 683
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->bitpos([BZLredis/clients/jedis/BitPosParams;)V

    return-void
.end method

.method public varargs blpop(I[Ljava/lang/String;)V
    .locals 5

    .line 447
    array-length v0, p2

    add-int/lit8 v0, v0, 0x1

    .line 448
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 449
    array-length v2, p2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, p2, v3

    .line 450
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 452
    :cond_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 453
    new-array p1, v0, [Ljava/lang/String;

    invoke-interface {v1, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->blpop([Ljava/lang/String;)V

    return-void
.end method

.method public blpop([Ljava/lang/String;)V
    .locals 3

    .line 439
    array-length v0, p1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 440
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 441
    aget-object v2, p1, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 443
    :cond_0
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->blpop([[B)V

    return-void
.end method

.method public varargs brpop(I[Ljava/lang/String;)V
    .locals 5

    .line 473
    array-length v0, p2

    add-int/lit8 v0, v0, 0x1

    .line 474
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 475
    array-length v2, p2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, p2, v3

    .line 476
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 478
    :cond_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 479
    new-array p1, v0, [Ljava/lang/String;

    invoke-interface {v1, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->brpop([Ljava/lang/String;)V

    return-void
.end method

.method public brpop([Ljava/lang/String;)V
    .locals 3

    .line 465
    array-length v0, p1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 466
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 467
    aget-object v2, p1, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 469
    :cond_0
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->brpop([[B)V

    return-void
.end method

.method public brpoplpush(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 667
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->brpoplpush([B[BI)V

    return-void
.end method

.method public clientKill(Ljava/lang/String;)V
    .locals 0

    .line 856
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->clientKill([B)V

    return-void
.end method

.method public clientSetname(Ljava/lang/String;)V
    .locals 0

    .line 860
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->clientSetname([B)V

    return-void
.end method

.method public cluster(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [[B

    .line 947
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 948
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->cluster([[B)V

    return-void
.end method

.method public varargs cluster(Ljava/lang/String;[I)V
    .locals 3

    .line 919
    array-length v0, p2

    const/4 v1, 0x1

    add-int/2addr v0, v1

    new-array v0, v0, [[B

    .line 920
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    add-int/lit8 v2, v1, -0x1

    .line 921
    aget v2, p2, v2

    invoke-static {v2}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 923
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    aput-object p1, v0, p2

    .line 924
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->cluster([[B)V

    return-void
.end method

.method public varargs cluster(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 3

    .line 937
    array-length v0, p2

    const/4 v1, 0x1

    add-int/2addr v0, v1

    new-array v0, v0, [[B

    .line 938
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    add-int/lit8 v2, v1, -0x1

    .line 939
    aget-object v2, p2, v2

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 941
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    aput-object p1, v0, p2

    .line 942
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->cluster([[B)V

    return-void
.end method

.method public varargs clusterAddSlots([I)V
    .locals 1

    const-string v0, "addslots"

    .line 964
    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/Client;->cluster(Ljava/lang/String;[I)V

    return-void
.end method

.method public clusterCountKeysInSlot(I)V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 1027
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "countkeysinslot"

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Client;->cluster(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public varargs clusterDelSlots([I)V
    .locals 1

    const-string v0, "delslots"

    .line 968
    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/Client;->cluster(Ljava/lang/String;[I)V

    return-void
.end method

.method public clusterFailover()V
    .locals 1

    const-string v0, "failover"

    .line 1043
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->cluster(Ljava/lang/String;)V

    return-void
.end method

.method public clusterFlushSlots()V
    .locals 1

    const-string v0, "flushslots"

    .line 1019
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->cluster(Ljava/lang/String;)V

    return-void
.end method

.method public clusterForget(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "forget"

    .line 1015
    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Client;->cluster(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public clusterGetKeysInSlot(II)V
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [I

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    aput p2, v0, p1

    const-string p1, "getkeysinslot"

    .line 977
    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Client;->cluster(Ljava/lang/String;[I)V

    return-void
.end method

.method public clusterInfo()V
    .locals 1

    const-string v0, "info"

    .line 972
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->cluster(Ljava/lang/String;)V

    return-void
.end method

.method public clusterKeySlot(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "keyslot"

    .line 1023
    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Client;->cluster(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public clusterMeet(Ljava/lang/String;I)V
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 956
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v0, p2

    const-string p1, "meet"

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Client;->cluster(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public clusterNodes()V
    .locals 1

    const-string v0, "nodes"

    .line 952
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->cluster(Ljava/lang/String;)V

    return-void
.end method

.method public clusterReplicate(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "replicate"

    .line 1035
    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Client;->cluster(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public clusterReset(Lredis/clients/jedis/JedisCluster$Reset;)V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 960
    invoke-virtual {p1}, Lredis/clients/jedis/JedisCluster$Reset;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "reset"

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Client;->cluster(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public clusterSaveConfig()V
    .locals 1

    const-string v0, "saveconfig"

    .line 1031
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->cluster(Ljava/lang/String;)V

    return-void
.end method

.method public clusterSetSlotImporting(ILjava/lang/String;)V
    .locals 2

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    .line 990
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    const-string v1, "importing"

    aput-object v1, v0, p1

    const/4 p1, 0x2

    aput-object p2, v0, p1

    const-string p1, "setslot"

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Client;->cluster(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public clusterSetSlotMigrating(ILjava/lang/String;)V
    .locals 2

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    .line 985
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    const-string v1, "migrating"

    aput-object v1, v0, p1

    const/4 p1, 0x2

    aput-object p2, v0, p1

    const-string p1, "setslot"

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Client;->cluster(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public clusterSetSlotNode(ILjava/lang/String;)V
    .locals 2

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    .line 981
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    const-string v1, "node"

    aput-object v1, v0, p1

    const/4 p1, 0x2

    aput-object p2, v0, p1

    const-string p1, "setslot"

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Client;->cluster(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public clusterSetSlotStable(I)V
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    .line 1011
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    const-string v1, "stable"

    aput-object v1, v0, p1

    const-string p1, "setslot"

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Client;->cluster(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public clusterSlaves(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "slaves"

    .line 1039
    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Client;->cluster(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public clusterSlots()V
    .locals 1

    const-string v0, "slots"

    .line 1047
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->cluster(Ljava/lang/String;)V

    return-void
.end method

.method public configGet(Ljava/lang/String;)V
    .locals 0

    .line 747
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->configGet([B)V

    return-void
.end method

.method public configSet(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 743
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->configSet([B[B)V

    return-void
.end method

.method public decr(Ljava/lang/String;)V
    .locals 0

    .line 150
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->decr([B)V

    return-void
.end method

.method public decrBy(Ljava/lang/String;J)V
    .locals 0

    .line 146
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->decrBy([BJ)V

    return-void
.end method

.method public varargs del([Ljava/lang/String;)V
    .locals 3

    .line 70
    array-length v0, p1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 71
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_0

    .line 72
    aget-object v2, p1, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 74
    :cond_0
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->del([[B)V

    return-void
.end method

.method public dump(Ljava/lang/String;)V
    .locals 0

    .line 804
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->dump([B)V

    return-void
.end method

.method public echo(Ljava/lang/String;)V
    .locals 0

    .line 658
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->echo([B)V

    return-void
.end method

.method public varargs eval(Ljava/lang/String;I[Ljava/lang/String;)V
    .locals 0

    .line 751
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p2

    invoke-direct {p0, p3}, Lredis/clients/jedis/Client;->getByteParams([Ljava/lang/String;)[[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->eval([B[B[[B)V

    return-void
.end method

.method public varargs evalsha(Ljava/lang/String;I[Ljava/lang/String;)V
    .locals 0

    .line 755
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p2

    invoke-direct {p0, p3}, Lredis/clients/jedis/Client;->getByteParams([Ljava/lang/String;)[[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->evalsha([B[B[[B)V

    return-void
.end method

.method public exists(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [[B

    .line 61
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->exists([[B)V

    return-void
.end method

.method public varargs exists([Ljava/lang/String;)V
    .locals 0

    .line 65
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encodeMany([Ljava/lang/String;)[[B

    move-result-object p1

    .line 66
    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->exists([[B)V

    return-void
.end method

.method public expire(Ljava/lang/String;I)V
    .locals 0

    .line 94
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->expire([BI)V

    return-void
.end method

.method public expireAt(Ljava/lang/String;J)V
    .locals 0

    .line 98
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->expireAt([BJ)V

    return-void
.end method

.method public geoadd(Ljava/lang/String;DDLjava/lang/String;)V
    .locals 7

    .line 1051
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {p6}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v6

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v6}, Lredis/clients/jedis/Client;->geoadd([BDD[B)V

    return-void
.end method

.method public geoadd(Ljava/lang/String;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lredis/clients/jedis/GeoCoordinate;",
            ">;)V"
        }
    .end annotation

    .line 1055
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-direct {p0, p2}, Lredis/clients/jedis/Client;->convertMemberCoordinateMapToBinary(Ljava/util/Map;)Ljava/util/HashMap;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->geoadd([BLjava/util/Map;)V

    return-void
.end method

.method public geodist(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1059
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->geodist([B[B[B)V

    return-void
.end method

.method public geodist(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/GeoUnit;)V
    .locals 0

    .line 1063
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->geodist([B[B[BLredis/clients/jedis/GeoUnit;)V

    return-void
.end method

.method public varargs geohash(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 1067
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encodeMany([Ljava/lang/String;)[[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->geohash([B[[B)V

    return-void
.end method

.method public geopos(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 1071
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encodeMany([Ljava/lang/String;)[[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->geopos([B[[B)V

    return-void
.end method

.method public georadius(Ljava/lang/String;DDDLredis/clients/jedis/GeoUnit;)V
    .locals 9

    .line 1075
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    move-wide v6, p6

    move-object/from16 v8, p8

    invoke-virtual/range {v0 .. v8}, Lredis/clients/jedis/Client;->georadius([BDDDLredis/clients/jedis/GeoUnit;)V

    return-void
.end method

.method public georadius(Ljava/lang/String;DDDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)V
    .locals 10

    .line 1080
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    move-wide/from16 v6, p6

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    invoke-virtual/range {v0 .. v9}, Lredis/clients/jedis/Client;->georadius([BDDDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)V

    return-void
.end method

.method public georadiusByMember(Ljava/lang/String;Ljava/lang/String;DLredis/clients/jedis/GeoUnit;)V
    .locals 6

    .line 1084
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    move-object v0, p0

    move-wide v3, p3

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->georadiusByMember([B[BDLredis/clients/jedis/GeoUnit;)V

    return-void
.end method

.method public georadiusByMember(Ljava/lang/String;Ljava/lang/String;DLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)V
    .locals 7

    .line 1089
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    move-object v0, p0

    move-wide v3, p3

    move-object v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lredis/clients/jedis/Client;->georadiusByMember([B[BDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)V

    return-void
.end method

.method public get(Ljava/lang/String;)V
    .locals 0

    .line 57
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->get([B)V

    return-void
.end method

.method public getSet(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 110
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->getSet([B[B)V

    return-void
.end method

.method public getbit(Ljava/lang/String;J)V
    .locals 0

    .line 679
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->getbit([BJ)V

    return-void
.end method

.method public getrange(Ljava/lang/String;JJ)V
    .locals 6

    .line 691
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->getrange([BJJ)V

    return-void
.end method

.method public varargs hdel(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 206
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encodeMany([Ljava/lang/String;)[[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->hdel([B[[B)V

    return-void
.end method

.method public hexists(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 202
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->hexists([B[B)V

    return-void
.end method

.method public hget(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 174
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->hget([B[B)V

    return-void
.end method

.method public hgetAll(Ljava/lang/String;)V
    .locals 0

    .line 222
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->hgetAll([B)V

    return-void
.end method

.method public hincrBy(Ljava/lang/String;Ljava/lang/String;J)V
    .locals 0

    .line 198
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->hincrBy([B[BJ)V

    return-void
.end method

.method public hincrByFloat(Ljava/lang/String;Ljava/lang/String;D)V
    .locals 0

    .line 869
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->hincrByFloat([B[BD)V

    return-void
.end method

.method public hkeys(Ljava/lang/String;)V
    .locals 0

    .line 214
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->hkeys([B)V

    return-void
.end method

.method public hlen(Ljava/lang/String;)V
    .locals 0

    .line 210
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->hlen([B)V

    return-void
.end method

.method public varargs hmget(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 3

    .line 190
    array-length v0, p2

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 191
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 192
    aget-object v2, p2, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 194
    :cond_0
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Client;->hmget([B[[B)V

    return-void
.end method

.method public hmset(Ljava/lang/String;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 182
    new-instance v0, Ljava/util/HashMap;

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 183
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 184
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 186
    :cond_0
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Client;->hmset([BLjava/util/Map;)V

    return-void
.end method

.method public hscan(Ljava/lang/String;ILredis/clients/jedis/ScanParams;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 879
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->hscan([BILredis/clients/jedis/ScanParams;)V

    return-void
.end method

.method public hscan(Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)V
    .locals 0

    .line 907
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->hscan([B[BLredis/clients/jedis/ScanParams;)V

    return-void
.end method

.method public hset(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 170
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->hset([B[B[B)V

    return-void
.end method

.method public hsetnx(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 178
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->hsetnx([B[B[B)V

    return-void
.end method

.method public hvals(Ljava/lang/String;)V
    .locals 0

    .line 218
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->hvals([B)V

    return-void
.end method

.method public incr(Ljava/lang/String;)V
    .locals 0

    .line 158
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->incr([B)V

    return-void
.end method

.method public incrBy(Ljava/lang/String;J)V
    .locals 0

    .line 154
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->incrBy([BJ)V

    return-void
.end method

.method public incrByFloat(Ljava/lang/String;D)V
    .locals 0

    .line 829
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->incrByFloat([BD)V

    return-void
.end method

.method public keys(Ljava/lang/String;)V
    .locals 0

    .line 82
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->keys([B)V

    return-void
.end method

.method public lindex(Ljava/lang/String;J)V
    .locals 0

    .line 246
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->lindex([BJ)V

    return-void
.end method

.method public linsert(Ljava/lang/String;Lredis/clients/jedis/BinaryClient$LIST_POSITION;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 663
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p3

    invoke-static {p4}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->linsert([BLredis/clients/jedis/BinaryClient$LIST_POSITION;[B[B)V

    return-void
.end method

.method public llen(Ljava/lang/String;)V
    .locals 0

    .line 234
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->llen([B)V

    return-void
.end method

.method public lpop(Ljava/lang/String;)V
    .locals 0

    .line 258
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->lpop([B)V

    return-void
.end method

.method public varargs lpush(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 230
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encodeMany([Ljava/lang/String;)[[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->lpush([B[[B)V

    return-void
.end method

.method public varargs lpushx(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 646
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-direct {p0, p2}, Lredis/clients/jedis/Client;->getByteParams([Ljava/lang/String;)[[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->lpushx([B[[B)V

    return-void
.end method

.method public lrange(Ljava/lang/String;JJ)V
    .locals 6

    .line 238
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->lrange([BJJ)V

    return-void
.end method

.method public lrem(Ljava/lang/String;JLjava/lang/String;)V
    .locals 0

    .line 254
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p4}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->lrem([BJ[B)V

    return-void
.end method

.method public lset(Ljava/lang/String;JLjava/lang/String;)V
    .locals 0

    .line 250
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p4}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->lset([BJ[B)V

    return-void
.end method

.method public ltrim(Ljava/lang/String;JJ)V
    .locals 6

    .line 242
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->ltrim([BJJ)V

    return-void
.end method

.method public varargs mget([Ljava/lang/String;)V
    .locals 3

    .line 114
    array-length v0, p1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 115
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 116
    aget-object v2, p1, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 118
    :cond_0
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->mget([[B)V

    return-void
.end method

.method public migrate(Ljava/lang/String;ILjava/lang/String;II)V
    .locals 6

    .line 865
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v3

    move-object v0, p0

    move v2, p2

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->migrate([BI[BII)V

    return-void
.end method

.method public move(Ljava/lang/String;I)V
    .locals 0

    .line 106
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->move([BI)V

    return-void
.end method

.method public varargs mset([Ljava/lang/String;)V
    .locals 3

    .line 130
    array-length v0, p1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 131
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_0

    .line 132
    aget-object v2, p1, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 134
    :cond_0
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->mset([[B)V

    return-void
.end method

.method public varargs msetnx([Ljava/lang/String;)V
    .locals 3

    .line 138
    array-length v0, p1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 139
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_0

    .line 140
    aget-object v2, p1, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 142
    :cond_0
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->msetnx([[B)V

    return-void
.end method

.method public objectEncoding(Ljava/lang/String;)V
    .locals 0

    .line 780
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->objectEncoding([B)V

    return-void
.end method

.method public objectIdletime(Ljava/lang/String;)V
    .locals 0

    .line 776
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->objectIdletime([B)V

    return-void
.end method

.method public objectRefcount(Ljava/lang/String;)V
    .locals 0

    .line 772
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->objectRefcount([B)V

    return-void
.end method

.method public persist(Ljava/lang/String;)V
    .locals 0

    .line 650
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->persist([B)V

    return-void
.end method

.method public pexpire(Ljava/lang/String;I)V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    int-to-long v0, p2

    .line 813
    invoke-virtual {p0, p1, v0, v1}, Lredis/clients/jedis/Client;->pexpire(Ljava/lang/String;J)V

    return-void
.end method

.method public pexpire(Ljava/lang/String;J)V
    .locals 0

    .line 817
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->pexpire([BJ)V

    return-void
.end method

.method public pexpireAt(Ljava/lang/String;J)V
    .locals 0

    .line 821
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->pexpireAt([BJ)V

    return-void
.end method

.method public varargs pfadd(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 995
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encodeMany([Ljava/lang/String;)[[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->pfadd([B[[B)V

    return-void
.end method

.method public pfcount(Ljava/lang/String;)V
    .locals 0

    .line 999
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->pfcount([B)V

    return-void
.end method

.method public varargs pfcount([Ljava/lang/String;)V
    .locals 0

    .line 1003
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encodeMany([Ljava/lang/String;)[[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->pfcount([[B)V

    return-void
.end method

.method public varargs pfmerge(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 1007
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encodeMany([Ljava/lang/String;)[[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->pfmerge([B[[B)V

    return-void
.end method

.method public psetex(Ljava/lang/String;ILjava/lang/String;)V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    int-to-long v0, p2

    .line 834
    invoke-virtual {p0, p1, v0, v1, p3}, Lredis/clients/jedis/Client;->psetex(Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public psetex(Ljava/lang/String;JLjava/lang/String;)V
    .locals 0

    .line 838
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p4}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->psetex([BJ[B)V

    return-void
.end method

.method public varargs psubscribe([Ljava/lang/String;)V
    .locals 3

    .line 707
    array-length v0, p1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 708
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 709
    aget-object v2, p1, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 711
    :cond_0
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->psubscribe([[B)V

    return-void
.end method

.method public pttl(Ljava/lang/String;)V
    .locals 0

    .line 825
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->pttl([B)V

    return-void
.end method

.method public publish(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 695
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->publish([B[B)V

    return-void
.end method

.method public varargs pubsub(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 3

    .line 928
    array-length v0, p2

    const/4 v1, 0x1

    add-int/2addr v0, v1

    new-array v0, v0, [[B

    .line 929
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    add-int/lit8 v2, v1, -0x1

    .line 930
    aget-object v2, p2, v2

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    .line 932
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    aput-object p1, v0, p2

    .line 933
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->pubsub([[B)V

    return-void
.end method

.method public pubsubChannels(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "channels"

    .line 731
    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Client;->pubsub(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public pubsubNumPat()V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "numpat"

    .line 735
    invoke-virtual {p0, v1, v0}, Lredis/clients/jedis/Client;->pubsub(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public varargs pubsubNumSub([Ljava/lang/String;)V
    .locals 1

    const-string v0, "numsub"

    .line 739
    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/Client;->pubsub(Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public varargs punsubscribe([Ljava/lang/String;)V
    .locals 3

    .line 715
    array-length v0, p1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 716
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 717
    aget-object v2, p1, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 719
    :cond_0
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->punsubscribe([[B)V

    return-void
.end method

.method public rename(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 86
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->rename([B[B)V

    return-void
.end method

.method public renamenx(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 90
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->renamenx([B[B)V

    return-void
.end method

.method public restore(Ljava/lang/String;I[B)V
    .locals 0

    .line 808
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->restore([BI[B)V

    return-void
.end method

.method public rpop(Ljava/lang/String;)V
    .locals 0

    .line 262
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->rpop([B)V

    return-void
.end method

.method public rpoplpush(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 266
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->rpoplpush([B[B)V

    return-void
.end method

.method public varargs rpush(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 226
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encodeMany([Ljava/lang/String;)[[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->rpush([B[[B)V

    return-void
.end method

.method public varargs rpushx(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 654
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-direct {p0, p2}, Lredis/clients/jedis/Client;->getByteParams([Ljava/lang/String;)[[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->rpushx([B[[B)V

    return-void
.end method

.method public varargs sadd(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 270
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encodeMany([Ljava/lang/String;)[[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->sadd([B[[B)V

    return-void
.end method

.method public scan(Ljava/lang/String;Lredis/clients/jedis/ScanParams;)V
    .locals 0

    .line 903
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->scan([BLredis/clients/jedis/ScanParams;)V

    return-void
.end method

.method public scard(Ljava/lang/String;)V
    .locals 0

    .line 294
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->scard([B)V

    return-void
.end method

.method public varargs scriptExists([Ljava/lang/String;)V
    .locals 3

    .line 759
    array-length v0, p1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 760
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 761
    aget-object v2, p1, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 763
    :cond_0
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->scriptExists([[B)V

    return-void
.end method

.method public scriptLoad(Ljava/lang/String;)V
    .locals 0

    .line 767
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->scriptLoad([B)V

    return-void
.end method

.method public varargs sdiff([Ljava/lang/String;)V
    .locals 3

    .line 334
    array-length v0, p1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 335
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 336
    aget-object v2, p1, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 338
    :cond_0
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->sdiff([[B)V

    return-void
.end method

.method public varargs sdiffstore(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 3

    .line 342
    array-length v0, p2

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 343
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 344
    aget-object v2, p2, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 346
    :cond_0
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Client;->sdiffstore([B[[B)V

    return-void
.end method

.method public varargs sentinel([Ljava/lang/String;)V
    .locals 3

    .line 796
    array-length v0, p1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 797
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 798
    aget-object v2, p1, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 800
    :cond_0
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->sentinel([[B)V

    return-void
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 47
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->set([B[B)V

    return-void
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 842
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->set([B[B[B)V

    return-void
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 6

    .line 847
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v3

    .line 848
    invoke-static {p4}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v4

    move-object v0, p0

    move v5, p5

    .line 847
    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->set([B[B[B[BI)V

    return-void
.end method

.method public set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 7

    .line 52
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v3

    .line 53
    invoke-static {p4}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v4

    move-object v0, p0

    move-wide v5, p5

    .line 52
    invoke-virtual/range {v0 .. v6}, Lredis/clients/jedis/Client;->set([B[B[B[BJ)V

    return-void
.end method

.method public setbit(Ljava/lang/String;JLjava/lang/String;)V
    .locals 0

    .line 675
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p4}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->setbit([BJ[B)V

    return-void
.end method

.method public setbit(Ljava/lang/String;JZ)V
    .locals 0

    .line 671
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->setbit([BJZ)V

    return-void
.end method

.method public setex(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 126
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->setex([BI[B)V

    return-void
.end method

.method public setnx(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 122
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->setnx([B[B)V

    return-void
.end method

.method public setrange(Ljava/lang/String;JLjava/lang/String;)V
    .locals 0

    .line 687
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p4}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->setrange([BJ[B)V

    return-void
.end method

.method public varargs sinter([Ljava/lang/String;)V
    .locals 3

    .line 302
    array-length v0, p1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 303
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 304
    aget-object v2, p1, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 306
    :cond_0
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->sinter([[B)V

    return-void
.end method

.method public varargs sinterstore(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 3

    .line 310
    array-length v0, p2

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 311
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 312
    aget-object v2, p2, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 314
    :cond_0
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Client;->sinterstore([B[[B)V

    return-void
.end method

.method public sismember(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 298
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->sismember([B[B)V

    return-void
.end method

.method public smembers(Ljava/lang/String;)V
    .locals 0

    .line 274
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->smembers([B)V

    return-void
.end method

.method public smove(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 290
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->smove([B[B[B)V

    return-void
.end method

.method public sort(Ljava/lang/String;)V
    .locals 0

    .line 431
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->sort([B)V

    return-void
.end method

.method public sort(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 461
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->sort([B[B)V

    return-void
.end method

.method public sort(Ljava/lang/String;Lredis/clients/jedis/SortingParams;)V
    .locals 0

    .line 435
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->sort([BLredis/clients/jedis/SortingParams;)V

    return-void
.end method

.method public sort(Ljava/lang/String;Lredis/clients/jedis/SortingParams;Ljava/lang/String;)V
    .locals 0

    .line 457
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->sort([BLredis/clients/jedis/SortingParams;[B)V

    return-void
.end method

.method public spop(Ljava/lang/String;)V
    .locals 0

    .line 282
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->spop([B)V

    return-void
.end method

.method public spop(Ljava/lang/String;J)V
    .locals 0

    .line 286
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->spop([BJ)V

    return-void
.end method

.method public srandmember(Ljava/lang/String;)V
    .locals 0

    .line 350
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->srandmember([B)V

    return-void
.end method

.method public srandmember(Ljava/lang/String;I)V
    .locals 0

    .line 852
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->srandmember([BI)V

    return-void
.end method

.method public varargs srem(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 278
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encodeMany([Ljava/lang/String;)[[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->srem([B[[B)V

    return-void
.end method

.method public sscan(Ljava/lang/String;ILredis/clients/jedis/ScanParams;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 889
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->sscan([BILredis/clients/jedis/ScanParams;)V

    return-void
.end method

.method public sscan(Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)V
    .locals 0

    .line 911
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->sscan([B[BLredis/clients/jedis/ScanParams;)V

    return-void
.end method

.method public strlen(Ljava/lang/String;)V
    .locals 0

    .line 642
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->strlen([B)V

    return-void
.end method

.method public varargs subscribe([Ljava/lang/String;)V
    .locals 3

    .line 723
    array-length v0, p1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 724
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 725
    aget-object v2, p1, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 727
    :cond_0
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->subscribe([[B)V

    return-void
.end method

.method public substr(Ljava/lang/String;II)V
    .locals 0

    .line 166
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->substr([BII)V

    return-void
.end method

.method public varargs sunion([Ljava/lang/String;)V
    .locals 3

    .line 318
    array-length v0, p1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 319
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 320
    aget-object v2, p1, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 322
    :cond_0
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->sunion([[B)V

    return-void
.end method

.method public varargs sunionstore(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 3

    .line 326
    array-length v0, p2

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 327
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 328
    aget-object v2, p2, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 330
    :cond_0
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Client;->sunionstore([B[[B)V

    return-void
.end method

.method public ttl(Ljava/lang/String;)V
    .locals 0

    .line 102
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->ttl([B)V

    return-void
.end method

.method public type(Ljava/lang/String;)V
    .locals 0

    .line 78
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->type([B)V

    return-void
.end method

.method public varargs unsubscribe([Ljava/lang/String;)V
    .locals 3

    .line 699
    array-length v0, p1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 700
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 701
    aget-object v2, p1, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 703
    :cond_0
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->unsubscribe([[B)V

    return-void
.end method

.method public varargs watch([Ljava/lang/String;)V
    .locals 3

    .line 423
    array-length v0, p1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 424
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 425
    aget-object v2, p1, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 427
    :cond_0
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Client;->watch([[B)V

    return-void
.end method

.method public zadd(Ljava/lang/String;DLjava/lang/String;)V
    .locals 0

    .line 354
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p4}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->zadd([BD[B)V

    return-void
.end method

.method public zadd(Ljava/lang/String;DLjava/lang/String;Lredis/clients/jedis/params/sortedset/ZAddParams;)V
    .locals 6

    .line 360
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {p4}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v4

    move-object v0, p0

    move-wide v2, p2

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zadd([BD[BLredis/clients/jedis/params/sortedset/ZAddParams;)V

    return-void
.end method

.method public zadd(Ljava/lang/String;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    .line 365
    invoke-direct {p0, p2}, Lredis/clients/jedis/Client;->convertScoreMembersToBinary(Ljava/util/Map;)Ljava/util/HashMap;

    move-result-object p2

    .line 366
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->zaddBinary([BLjava/util/Map;)V

    return-void
.end method

.method public zadd(Ljava/lang/String;Ljava/util/Map;Lredis/clients/jedis/params/sortedset/ZAddParams;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;",
            "Lredis/clients/jedis/params/sortedset/ZAddParams;",
            ")V"
        }
    .end annotation

    .line 371
    invoke-direct {p0, p2}, Lredis/clients/jedis/Client;->convertScoreMembersToBinary(Ljava/util/Map;)Ljava/util/HashMap;

    move-result-object p2

    .line 372
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->zaddBinary([BLjava/util/Map;Lredis/clients/jedis/params/sortedset/ZAddParams;)V

    return-void
.end method

.method public zcard(Ljava/lang/String;)V
    .locals 0

    .line 415
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/Client;->zcard([B)V

    return-void
.end method

.method public zcount(Ljava/lang/String;DD)V
    .locals 0

    .line 483
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->zcount([B[B[B)V

    return-void
.end method

.method public zcount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 487
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->zcount([B[B[B)V

    return-void
.end method

.method public zincrby(Ljava/lang/String;DLjava/lang/String;)V
    .locals 0

    .line 385
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p4}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->zincrby([BD[B)V

    return-void
.end method

.method public zincrby(Ljava/lang/String;DLjava/lang/String;Lredis/clients/jedis/params/sortedset/ZIncrByParams;)V
    .locals 6

    .line 390
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {p4}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v4

    move-object v0, p0

    move-wide v2, p2

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zincrby([BD[BLredis/clients/jedis/params/sortedset/ZIncrByParams;)V

    return-void
.end method

.method public varargs zinterstore(Ljava/lang/String;Lredis/clients/jedis/ZParams;[Ljava/lang/String;)V
    .locals 3

    .line 607
    array-length v0, p3

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 608
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 609
    aget-object v2, p3, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 611
    :cond_0
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2, v0}, Lredis/clients/jedis/Client;->zinterstore([BLredis/clients/jedis/ZParams;[[B)V

    return-void
.end method

.method public varargs zinterstore(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 3

    .line 599
    array-length v0, p2

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 600
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 601
    aget-object v2, p2, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 603
    :cond_0
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Client;->zinterstore([B[[B)V

    return-void
.end method

.method public zlexcount(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 615
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->zlexcount([B[B[B)V

    return-void
.end method

.method public zrange(Ljava/lang/String;JJ)V
    .locals 6

    .line 377
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrange([BJJ)V

    return-void
.end method

.method public zrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 619
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrangeByLex([B[B[B)V

    return-void
.end method

.method public zrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 6

    .line 624
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v3

    move-object v0, p0

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeByLex([B[B[BII)V

    return-void
.end method

.method public zrangeByScore(Ljava/lang/String;DD)V
    .locals 0

    .line 491
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrangeByScore([B[B[B)V

    return-void
.end method

.method public zrangeByScore(Ljava/lang/String;DDII)V
    .locals 6

    .line 500
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v3

    move-object v0, p0

    move v4, p6

    move v5, p7

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeByScore([B[B[BII)V

    return-void
.end method

.method public zrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 495
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrangeByScore([B[B[B)V

    return-void
.end method

.method public zrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 6

    .line 519
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v3

    move-object v0, p0

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeByScore([B[B[BII)V

    return-void
.end method

.method public zrangeByScoreWithScores(Ljava/lang/String;DD)V
    .locals 0

    .line 504
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrangeByScoreWithScores([B[B[B)V

    return-void
.end method

.method public zrangeByScoreWithScores(Ljava/lang/String;DDII)V
    .locals 6

    .line 509
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v3

    move-object v0, p0

    move v4, p6

    move v5, p7

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeByScoreWithScores([B[B[BII)V

    return-void
.end method

.method public zrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 524
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    .line 525
    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p3

    .line 524
    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrangeByScoreWithScores([B[B[B)V

    return-void
.end method

.method public zrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 6

    .line 530
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    .line 531
    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v3

    move-object v0, p0

    move v4, p4

    move v5, p5

    .line 530
    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeByScoreWithScores([B[B[BII)V

    return-void
.end method

.method public zrangeWithScores(Ljava/lang/String;JJ)V
    .locals 6

    .line 407
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeWithScores([BJJ)V

    return-void
.end method

.method public zrank(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 395
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->zrank([B[B)V

    return-void
.end method

.method public varargs zrem(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 381
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encodeMany([Ljava/lang/String;)[[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->zrem([B[[B)V

    return-void
.end method

.method public zremrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 638
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->zremrangeByLex([B[B[B)V

    return-void
.end method

.method public zremrangeByRank(Ljava/lang/String;JJ)V
    .locals 6

    .line 571
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zremrangeByRank([BJJ)V

    return-void
.end method

.method public zremrangeByScore(Ljava/lang/String;DD)V
    .locals 0

    .line 575
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->zremrangeByScore([B[B[B)V

    return-void
.end method

.method public zremrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 579
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->zremrangeByScore([B[B[B)V

    return-void
.end method

.method public zrevrange(Ljava/lang/String;JJ)V
    .locals 6

    .line 403
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrange([BJJ)V

    return-void
.end method

.method public zrevrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 629
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrevrangeByLex([B[B[B)V

    return-void
.end method

.method public zrevrangeByLex(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 6

    .line 633
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v3

    move-object v0, p0

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeByLex([B[B[BII)V

    return-void
.end method

.method public zrevrangeByScore(Ljava/lang/String;DD)V
    .locals 0

    .line 514
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrevrangeByScore([B[B[B)V

    return-void
.end method

.method public zrevrangeByScore(Ljava/lang/String;DDII)V
    .locals 6

    .line 540
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v3

    move-object v0, p0

    move v4, p6

    move v5, p7

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeByScore([B[B[BII)V

    return-void
.end method

.method public zrevrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 535
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrevrangeByScore([B[B[B)V

    return-void
.end method

.method public zrevrangeByScore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 6

    .line 545
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v3

    move-object v0, p0

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeByScore([B[B[BII)V

    return-void
.end method

.method public zrevrangeByScoreWithScores(Ljava/lang/String;DD)V
    .locals 0

    .line 550
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrevrangeByScoreWithScores([B[B[B)V

    return-void
.end method

.method public zrevrangeByScoreWithScores(Ljava/lang/String;DDII)V
    .locals 6

    .line 560
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v3

    move-object v0, p0

    move v4, p6

    move v5, p7

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeByScoreWithScores([B[B[BII)V

    return-void
.end method

.method public zrevrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 554
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    .line 555
    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p3

    .line 554
    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrevrangeByScoreWithScores([B[B[B)V

    return-void
.end method

.method public zrevrangeByScoreWithScores(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 6

    .line 566
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    .line 567
    invoke-static {p3}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v3

    move-object v0, p0

    move v4, p4

    move v5, p5

    .line 566
    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeByScoreWithScores([B[B[BII)V

    return-void
.end method

.method public zrevrangeWithScores(Ljava/lang/String;JJ)V
    .locals 6

    .line 411
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v1

    move-object v0, p0

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeWithScores([BJJ)V

    return-void
.end method

.method public zrevrank(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 399
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->zrevrank([B[B)V

    return-void
.end method

.method public zscan(Ljava/lang/String;ILredis/clients/jedis/ScanParams;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 899
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->zscan([BILredis/clients/jedis/ScanParams;)V

    return-void
.end method

.method public zscan(Ljava/lang/String;Ljava/lang/String;Lredis/clients/jedis/ScanParams;)V
    .locals 0

    .line 915
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/Client;->zscan([B[BLredis/clients/jedis/ScanParams;)V

    return-void
.end method

.method public zscore(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 419
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/Client;->zscore([B[B)V

    return-void
.end method

.method public varargs zunionstore(Ljava/lang/String;Lredis/clients/jedis/ZParams;[Ljava/lang/String;)V
    .locals 3

    .line 591
    array-length v0, p3

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 592
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 593
    aget-object v2, p3, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 595
    :cond_0
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, p2, v0}, Lredis/clients/jedis/Client;->zunionstore([BLredis/clients/jedis/ZParams;[[B)V

    return-void
.end method

.method public varargs zunionstore(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 3

    .line 583
    array-length v0, p2

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 584
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 585
    aget-object v2, p2, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 587
    :cond_0
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Client;->zunionstore([B[[B)V

    return-void
.end method
