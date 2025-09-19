.class public Lredis/clients/jedis/BinaryClient;
.super Lredis/clients/jedis/Connection;
.source "BinaryClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lredis/clients/jedis/BinaryClient$LIST_POSITION;
    }
.end annotation


# instance fields
.field private db:J

.field private isInMulti:Z

.field private isInWatch:Z

.field private password:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Lredis/clients/jedis/Connection;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lredis/clients/jedis/Connection;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 54
    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/Connection;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZ)V
    .locals 0

    .line 58
    invoke-direct {p0, p1, p2, p3}, Lredis/clients/jedis/Connection;-><init>(Ljava/lang/String;IZ)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 0

    .line 64
    invoke-direct/range {p0 .. p6}, Lredis/clients/jedis/Connection;-><init>(Ljava/lang/String;IZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    return-void
.end method

.method private convertGeoCoordinateMapToByteArrays(Ljava/util/Map;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "[B",
            "Lredis/clients/jedis/GeoCoordinate;",
            ">;)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 1334
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 1336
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

    .line 1337
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lredis/clients/jedis/GeoCoordinate;

    .line 1338
    invoke-virtual {v2}, Lredis/clients/jedis/GeoCoordinate;->getLongitude()D

    move-result-wide v3

    invoke-static {v3, v4}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1339
    invoke-virtual {v2}, Lredis/clients/jedis/GeoCoordinate;->getLatitude()D

    move-result-wide v2

    invoke-static {v2, v3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1340
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private convertScoreMembersToByteArrays(Ljava/util/Map;)Ljava/util/ArrayList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "[B",
            "Ljava/lang/Double;",
            ">;)",
            "Ljava/util/ArrayList<",
            "[B>;"
        }
    .end annotation

    .line 1322
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 1324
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

    .line 1325
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-static {v2, v3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1326
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private joinParameters([B[[B)[[B
    .locals 3

    .line 76
    array-length v0, p2

    const/4 v1, 0x1

    add-int/2addr v0, v1

    new-array v0, v0, [[B

    const/4 v2, 0x0

    .line 77
    aput-object p1, v0, v2

    .line 78
    array-length p1, p2

    invoke-static {p2, v2, v0, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method private sendEvalCommand(Lredis/clients/jedis/Protocol$Command;[B[B[[B)V
    .locals 2

    .line 958
    array-length v0, p4

    add-int/lit8 v0, v0, 0x2

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 960
    aput-object p2, v0, v1

    const/4 p2, 0x1

    .line 961
    aput-object p3, v0, p2

    .line 963
    :goto_0
    array-length p2, p4

    if-ge v1, p2, :cond_0

    add-int/lit8 p2, v1, 0x2

    .line 964
    aget-object p3, p4, v1

    aput-object p3, v0, p2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 966
    :cond_0
    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method


# virtual methods
.method public append([B[B)V
    .locals 3

    .line 232
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->APPEND:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public asking()V
    .locals 1

    .line 1247
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ASKING:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public auth(Ljava/lang/String;)V
    .locals 3

    .line 563
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryClient;->setPassword(Ljava/lang/String;)V

    .line 564
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->AUTH:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[Ljava/lang/String;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public bgrewriteaof()V
    .locals 1

    .line 827
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->BGREWRITEAOF:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public bgsave()V
    .locals 1

    .line 823
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->BGSAVE:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public bitcount([B)V
    .locals 3

    .line 1035
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->BITCOUNT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public bitcount([BJJ)V
    .locals 3

    .line 1039
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->BITCOUNT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs bitfield([B[[B)V
    .locals 3

    .line 1347
    array-length v0, p2

    add-int/lit8 v1, v0, 0x1

    .line 1348
    new-array v1, v1, [[B

    const/4 v2, 0x0

    .line 1349
    aput-object p1, v1, v2

    const/4 p1, 0x1

    .line 1350
    invoke-static {p2, v2, v1, p1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1351
    sget-object p1, Lredis/clients/jedis/Protocol$Command;->BITFIELD:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, p1, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs bitop(Lredis/clients/jedis/BitOP;[B[[B)V
    .locals 4

    .line 1043
    sget-object v0, Lredis/clients/jedis/Protocol$Keyword;->AND:Lredis/clients/jedis/Protocol$Keyword;

    .line 1044
    array-length v1, p3

    .line 1045
    sget-object v2, Lredis/clients/jedis/BinaryClient$1;->$SwitchMap$redis$clients$jedis$BitOP:[I

    invoke-virtual {p1}, Lredis/clients/jedis/BitOP;->ordinal()I

    move-result p1

    aget p1, v2, p1

    const/4 v2, 0x1

    if-eq p1, v2, :cond_3

    const/4 v3, 0x2

    if-eq p1, v3, :cond_2

    const/4 v3, 0x3

    if-eq p1, v3, :cond_1

    const/4 v3, 0x4

    if-eq p1, v3, :cond_0

    goto :goto_0

    .line 1056
    :cond_0
    sget-object v0, Lredis/clients/jedis/Protocol$Keyword;->NOT:Lredis/clients/jedis/Protocol$Keyword;

    .line 1057
    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    goto :goto_0

    .line 1053
    :cond_1
    sget-object v0, Lredis/clients/jedis/Protocol$Keyword;->XOR:Lredis/clients/jedis/Protocol$Keyword;

    goto :goto_0

    .line 1050
    :cond_2
    sget-object v0, Lredis/clients/jedis/Protocol$Keyword;->OR:Lredis/clients/jedis/Protocol$Keyword;

    goto :goto_0

    .line 1047
    :cond_3
    sget-object v0, Lredis/clients/jedis/Protocol$Keyword;->AND:Lredis/clients/jedis/Protocol$Keyword;

    :goto_0
    add-int/lit8 p1, v1, 0x2

    .line 1061
    new-array p1, p1, [[B

    .line 1062
    iget-object v0, v0, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 v3, 0x0

    aput-object v0, p1, v3

    .line 1063
    aput-object p2, p1, v2

    :goto_1
    if-ge v3, v1, :cond_4

    add-int/lit8 p2, v3, 0x2

    .line 1065
    aget-object v0, p3, v3

    aput-object v0, p1, p2

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1068
    :cond_4
    sget-object p2, Lredis/clients/jedis/Protocol$Command;->BITOP:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, p2, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public bitpos([BZLredis/clients/jedis/BitPosParams;)V
    .locals 1

    .line 920
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 921
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 922
    invoke-static {p2}, Lredis/clients/jedis/Protocol;->toByteArray(Z)[B

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 923
    invoke-virtual {p3}, Lredis/clients/jedis/BitPosParams;->getParams()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 924
    sget-object p1, Lredis/clients/jedis/Protocol$Command;->BITPOS:Lredis/clients/jedis/Protocol$Command;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    new-array p2, p2, [[B

    invoke-interface {v0, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [[B

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs blpop(I[[B)V
    .locals 4

    .line 528
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 529
    array-length v1, p2

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p2, v2

    .line 530
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 532
    :cond_0
    invoke-static {p1}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 533
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [[B

    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[B

    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryClient;->blpop([[B)V

    return-void
.end method

.method public blpop([[B)V
    .locals 1

    .line 524
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->BLPOP:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs brpop(I[[B)V
    .locals 4

    .line 554
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 555
    array-length v1, p2

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p2, v2

    .line 556
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 558
    :cond_0
    invoke-static {p1}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 559
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [[B

    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[B

    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryClient;->brpop([[B)V

    return-void
.end method

.method public brpop([[B)V
    .locals 1

    .line 550
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->BRPOP:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public brpoplpush([B[BI)V
    .locals 3

    .line 900
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->BRPOPLPUSH:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-static {p3}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public clientGetname()V
    .locals 4

    .line 1127
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->CLIENT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    sget-object v2, Lredis/clients/jedis/Protocol$Keyword;->GETNAME:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v2, v2, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public clientKill([B)V
    .locals 4

    .line 1123
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->CLIENT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    sget-object v2, Lredis/clients/jedis/Protocol$Keyword;->KILL:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v2, v2, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public clientList()V
    .locals 4

    .line 1131
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->CLIENT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    sget-object v2, Lredis/clients/jedis/Protocol$Keyword;->LIST:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v2, v2, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public clientSetname([B)V
    .locals 4

    .line 1135
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->CLIENT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    sget-object v2, Lredis/clients/jedis/Protocol$Keyword;->SETNAME:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v2, v2, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public close()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 946
    iput-wide v0, p0, Lredis/clients/jedis/BinaryClient;->db:J

    .line 947
    invoke-super {p0}, Lredis/clients/jedis/Connection;->close()V

    return-void
.end method

.method public varargs cluster([[B)V
    .locals 1

    .line 1243
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->CLUSTER:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public configGet([B)V
    .locals 4

    .line 859
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->CONFIG:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    sget-object v2, Lredis/clients/jedis/Protocol$Keyword;->GET:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v2, v2, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public configResetStat()V
    .locals 4

    .line 904
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->CONFIG:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    sget-object v2, Lredis/clients/jedis/Protocol$Keyword;->RESETSTAT:Lredis/clients/jedis/Protocol$Keyword;

    invoke-virtual {v2}, Lredis/clients/jedis/Protocol$Keyword;->name()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[Ljava/lang/String;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public configSet([B[B)V
    .locals 4

    .line 863
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->CONFIG:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    sget-object v2, Lredis/clients/jedis/Protocol$Keyword;->SET:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v2, v2, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object p1, v1, v2

    const/4 p1, 0x2

    aput-object p2, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public connect()V
    .locals 5

    .line 92
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryClient;->isConnected()Z

    move-result v0

    if-nez v0, :cond_1

    .line 93
    invoke-super {p0}, Lredis/clients/jedis/Connection;->connect()V

    .line 94
    iget-object v0, p0, Lredis/clients/jedis/BinaryClient;->password:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 95
    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->auth(Ljava/lang/String;)V

    .line 96
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryClient;->getStatusCodeReply()Ljava/lang/String;

    .line 98
    :cond_0
    iget-wide v0, p0, Lredis/clients/jedis/BinaryClient;->db:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    .line 99
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->select(I)V

    .line 100
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryClient;->getStatusCodeReply()Ljava/lang/String;

    :cond_1
    return-void
.end method

.method public dbSize()V
    .locals 1

    .line 160
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->DBSIZE:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public debug(Lredis/clients/jedis/DebugParams;)V
    .locals 1

    .line 896
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->DEBUG:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p1}, Lredis/clients/jedis/DebugParams;->getCommand()[Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[Ljava/lang/String;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public decr([B)V
    .locals 3

    .line 216
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->DECR:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public decrBy([BJ)V
    .locals 3

    .line 212
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->DECRBY:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs del([[B)V
    .locals 1

    .line 132
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->DEL:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public discard()V
    .locals 1

    .line 491
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->DISCARD:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;

    const/4 v0, 0x0

    .line 492
    iput-boolean v0, p0, Lredis/clients/jedis/BinaryClient;->isInMulti:Z

    .line 493
    iput-boolean v0, p0, Lredis/clients/jedis/BinaryClient;->isInWatch:Z

    return-void
.end method

.method public disconnect()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 940
    iput-wide v0, p0, Lredis/clients/jedis/BinaryClient;->db:J

    .line 941
    invoke-super {p0}, Lredis/clients/jedis/Connection;->disconnect()V

    return-void
.end method

.method public dump([B)V
    .locals 3

    .line 1076
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->DUMP:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public echo([B)V
    .locals 3

    .line 887
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ECHO:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs eval([BI[[B)V
    .locals 0

    .line 974
    invoke-static {p2}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/BinaryClient;->eval([B[B[[B)V

    return-void
.end method

.method public eval([B[B[[B)V
    .locals 1

    .line 970
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->EVAL:Lredis/clients/jedis/Protocol$Command;

    invoke-direct {p0, v0, p1, p2, p3}, Lredis/clients/jedis/BinaryClient;->sendEvalCommand(Lredis/clients/jedis/Protocol$Command;[B[B[[B)V

    return-void
.end method

.method public varargs evalsha([BI[[B)V
    .locals 1

    .line 982
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->EVALSHA:Lredis/clients/jedis/Protocol$Command;

    invoke-static {p2}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p2

    invoke-direct {p0, v0, p1, p2, p3}, Lredis/clients/jedis/BinaryClient;->sendEvalCommand(Lredis/clients/jedis/Protocol$Command;[B[B[[B)V

    return-void
.end method

.method public varargs evalsha([B[B[[B)V
    .locals 1

    .line 978
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->EVALSHA:Lredis/clients/jedis/Protocol$Command;

    invoke-direct {p0, v0, p1, p2, p3}, Lredis/clients/jedis/BinaryClient;->sendEvalCommand(Lredis/clients/jedis/Protocol$Command;[B[B[[B)V

    return-void
.end method

.method public exec()V
    .locals 1

    .line 497
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->EXEC:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;

    const/4 v0, 0x0

    .line 498
    iput-boolean v0, p0, Lredis/clients/jedis/BinaryClient;->isInMulti:Z

    .line 499
    iput-boolean v0, p0, Lredis/clients/jedis/BinaryClient;->isInWatch:Z

    return-void
.end method

.method public varargs exists([[B)V
    .locals 1

    .line 128
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->EXISTS:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public expire([BI)V
    .locals 3

    .line 164
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->EXPIRE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public expireAt([BJ)V
    .locals 3

    .line 168
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->EXPIREAT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public flushAll()V
    .locals 1

    .line 184
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->FLUSHALL:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public flushDB()V
    .locals 1

    .line 140
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->FLUSHDB:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public geoadd([BDD[B)V
    .locals 3

    .line 1271
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->GEOADD:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x4

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    const/4 p1, 0x3

    aput-object p6, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public geoadd([BLjava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "[B",
            "Lredis/clients/jedis/GeoCoordinate;",
            ">;)V"
        }
    .end annotation

    .line 1275
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0x3

    add-int/lit8 v1, v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 1276
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1277
    invoke-direct {p0, p2}, Lredis/clients/jedis/BinaryClient;->convertGeoCoordinateMapToByteArrays(Ljava/util/Map;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1279
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [[B

    .line 1280
    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 1282
    sget-object p2, Lredis/clients/jedis/Protocol$Command;->GEOADD:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, p2, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public geodist([B[B[B)V
    .locals 3

    .line 1286
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->GEODIST:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public geodist([B[B[BLredis/clients/jedis/GeoUnit;)V
    .locals 3

    .line 1290
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->GEODIST:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x4

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    iget-object p1, p4, Lredis/clients/jedis/GeoUnit;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs geohash([B[[B)V
    .locals 1

    .line 1294
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->GEOHASH:Lredis/clients/jedis/Protocol$Command;

    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->joinParameters([B[[B)[[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public geopos([B[[B)V
    .locals 1

    .line 1298
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->GEOPOS:Lredis/clients/jedis/Protocol$Command;

    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->joinParameters([B[[B)[[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public georadius([BDDDLredis/clients/jedis/GeoUnit;)V
    .locals 3

    .line 1302
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->GEORADIUS:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x5

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    invoke-static {p6, p7}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x3

    aput-object p1, v1, p2

    iget-object p1, p8, Lredis/clients/jedis/GeoUnit;->raw:[B

    const/4 p2, 0x4

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public georadius([BDDDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)V
    .locals 3

    .line 1308
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->GEORADIUS:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x5

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    .line 1309
    invoke-static {p6, p7}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x3

    aput-object p1, v1, p2

    iget-object p1, p8, Lredis/clients/jedis/GeoUnit;->raw:[B

    const/4 p2, 0x4

    aput-object p1, v1, p2

    .line 1308
    invoke-virtual {p9, v1}, Lredis/clients/jedis/params/geo/GeoRadiusParam;->getByteParams([[B)[[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public georadiusByMember([B[BDLredis/clients/jedis/GeoUnit;)V
    .locals 3

    .line 1313
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->GEORADIUSBYMEMBER:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x4

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-static {p3, p4}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    iget-object p1, p5, Lredis/clients/jedis/GeoUnit;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public georadiusByMember([B[BDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)V
    .locals 3

    .line 1318
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->GEORADIUSBYMEMBER:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x4

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-static {p3, p4}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    iget-object p1, p5, Lredis/clients/jedis/GeoUnit;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-virtual {p6, v1}, Lredis/clients/jedis/params/geo/GeoRadiusParam;->getByteParams([[B)[[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public get([B)V
    .locals 3

    .line 119
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->GET:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public getDB()Ljava/lang/Long;
    .locals 2

    .line 936
    iget-wide v0, p0, Lredis/clients/jedis/BinaryClient;->db:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public getSet([B[B)V
    .locals 3

    .line 188
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->GETSET:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public getbit([BJ)V
    .locals 3

    .line 916
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->GETBIT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public getrange([BJJ)V
    .locals 3

    .line 932
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->GETRANGE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs hdel([B[[B)V
    .locals 1

    .line 278
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->HDEL:Lredis/clients/jedis/Protocol$Command;

    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->joinParameters([B[[B)[[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public hexists([B[B)V
    .locals 3

    .line 274
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->HEXISTS:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public hget([B[B)V
    .locals 3

    .line 244
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->HGET:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public hgetAll([B)V
    .locals 3

    .line 294
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->HGETALL:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public hincrBy([B[BJ)V
    .locals 3

    .line 270
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->HINCRBY:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-static {p3, p4}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public hincrByFloat([B[BD)V
    .locals 3

    .line 1149
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->HINCRBYFLOAT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-static {p3, p4}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public hkeys([B)V
    .locals 3

    .line 286
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->HKEYS:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public hlen([B)V
    .locals 3

    .line 282
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->HLEN:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs hmget([B[[B)V
    .locals 3

    .line 263
    array-length v0, p2

    const/4 v1, 0x1

    add-int/2addr v0, v1

    new-array v0, v0, [[B

    const/4 v2, 0x0

    .line 264
    aput-object p1, v0, v2

    .line 265
    array-length p1, p2

    invoke-static {p2, v2, v0, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 266
    sget-object p1, Lredis/clients/jedis/Protocol$Command;->HMGET:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public hmset([BLjava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "[B[B>;)V"
        }
    .end annotation

    .line 252
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 253
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 255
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

    .line 256
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 257
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 259
    :cond_0
    sget-object p1, Lredis/clients/jedis/Protocol$Command;->HMSET:Lredis/clients/jedis/Protocol$Command;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    new-array p2, p2, [[B

    invoke-interface {v0, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [[B

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public hscan([BILredis/clients/jedis/ScanParams;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1172
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1173
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1174
    invoke-static {p2}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1175
    invoke-virtual {p3}, Lredis/clients/jedis/ScanParams;->getParams()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1176
    sget-object p1, Lredis/clients/jedis/Protocol$Command;->HSCAN:Lredis/clients/jedis/Protocol$Command;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    new-array p2, p2, [[B

    invoke-interface {v0, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [[B

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public hscan([B[BLredis/clients/jedis/ScanParams;)V
    .locals 1

    .line 1215
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1216
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1217
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1218
    invoke-virtual {p3}, Lredis/clients/jedis/ScanParams;->getParams()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1219
    sget-object p1, Lredis/clients/jedis/Protocol$Command;->HSCAN:Lredis/clients/jedis/Protocol$Command;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    new-array p2, p2, [[B

    invoke-interface {v0, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [[B

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public hset([B[B[B)V
    .locals 3

    .line 240
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->HSET:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public hsetnx([B[B[B)V
    .locals 3

    .line 248
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->HSETNX:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public hvals([B)V
    .locals 3

    .line 290
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->HVALS:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public incr([B)V
    .locals 3

    .line 228
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->INCR:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public incrBy([BJ)V
    .locals 3

    .line 220
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->INCRBY:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public incrByFloat([BD)V
    .locals 3

    .line 224
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->INCRBYFLOAT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public info()V
    .locals 1

    .line 839
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->INFO:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public info(Ljava/lang/String;)V
    .locals 3

    .line 843
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->INFO:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[Ljava/lang/String;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public isInMulti()Z
    .locals 1

    .line 68
    iget-boolean v0, p0, Lredis/clients/jedis/BinaryClient;->isInMulti:Z

    return v0
.end method

.method public isInWatch()Z
    .locals 1

    .line 72
    iget-boolean v0, p0, Lredis/clients/jedis/BinaryClient;->isInWatch:Z

    return v0
.end method

.method public keys([B)V
    .locals 3

    .line 144
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->KEYS:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public lastsave()V
    .locals 1

    .line 831
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->LASTSAVE:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public lindex([BJ)V
    .locals 3

    .line 318
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->LINDEX:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public linsert([BLredis/clients/jedis/BinaryClient$LIST_POSITION;[B[B)V
    .locals 3

    .line 892
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->LINSERT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x4

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    iget-object p1, p2, Lredis/clients/jedis/BinaryClient$LIST_POSITION;->raw:[B

    const/4 p2, 0x1

    aput-object p1, v1, p2

    const/4 p1, 0x2

    aput-object p3, v1, p1

    const/4 p1, 0x3

    aput-object p4, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public llen([B)V
    .locals 3

    .line 306
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->LLEN:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public lpop([B)V
    .locals 3

    .line 330
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->LPOP:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs lpush([B[[B)V
    .locals 1

    .line 302
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->LPUSH:Lredis/clients/jedis/Protocol$Command;

    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->joinParameters([B[[B)[[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs lpushx([B[[B)V
    .locals 1

    .line 875
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->LPUSHX:Lredis/clients/jedis/Protocol$Command;

    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->joinParameters([B[[B)[[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public lrange([BJJ)V
    .locals 3

    .line 310
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->LRANGE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public lrem([BJ[B)V
    .locals 3

    .line 326
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->LREM:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    const/4 p1, 0x2

    aput-object p4, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public lset([BJ[B)V
    .locals 3

    .line 322
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->LSET:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    const/4 p1, 0x2

    aput-object p4, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public ltrim([BJJ)V
    .locals 3

    .line 314
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->LTRIM:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs mget([[B)V
    .locals 1

    .line 192
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->MGET:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public migrate([BI[BII)V
    .locals 3

    .line 1144
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->MIGRATE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x5

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    const/4 p1, 0x2

    aput-object p3, v1, p1

    invoke-static {p4}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x3

    aput-object p1, v1, p2

    .line 1145
    invoke-static {p5}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x4

    aput-object p1, v1, p2

    .line 1144
    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public monitor()V
    .locals 1

    .line 847
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->MONITOR:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public move([BI)V
    .locals 3

    .line 180
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->MOVE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs mset([[B)V
    .locals 1

    .line 204
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->MSET:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs msetnx([[B)V
    .locals 1

    .line 208
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->MSETNX:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public multi()V
    .locals 1

    .line 486
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->MULTI:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;

    const/4 v0, 0x1

    .line 487
    iput-boolean v0, p0, Lredis/clients/jedis/BinaryClient;->isInMulti:Z

    return-void
.end method

.method public objectEncoding([B)V
    .locals 4

    .line 1031
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->OBJECT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    sget-object v2, Lredis/clients/jedis/Protocol$Keyword;->ENCODING:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v2, v2, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public objectIdletime([B)V
    .locals 4

    .line 1027
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->OBJECT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    sget-object v2, Lredis/clients/jedis/Protocol$Keyword;->IDLETIME:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v2, v2, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public objectRefcount([B)V
    .locals 4

    .line 1023
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->OBJECT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    sget-object v2, Lredis/clients/jedis/Protocol$Keyword;->REFCOUNT:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v2, v2, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public persist([B)V
    .locals 3

    .line 879
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->PERSIST:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public pexpire([BI)V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    int-to-long v0, p2

    .line 1085
    invoke-virtual {p0, p1, v0, v1}, Lredis/clients/jedis/BinaryClient;->pexpire([BJ)V

    return-void
.end method

.method public pexpire([BJ)V
    .locals 3

    .line 1089
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->PEXPIRE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public pexpireAt([BJ)V
    .locals 3

    .line 1093
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->PEXPIREAT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs pfadd([B[[B)V
    .locals 1

    .line 1251
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->PFADD:Lredis/clients/jedis/Protocol$Command;

    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->joinParameters([B[[B)[[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public pfcount([B)V
    .locals 3

    .line 1255
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->PFCOUNT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs pfcount([[B)V
    .locals 1

    .line 1259
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->PFCOUNT:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs pfmerge([B[[B)V
    .locals 1

    .line 1263
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->PFMERGE:Lredis/clients/jedis/Protocol$Command;

    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->joinParameters([B[[B)[[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public ping()V
    .locals 1

    .line 106
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->PING:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public psetex([BI[B)V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    int-to-long v0, p2

    .line 1102
    invoke-virtual {p0, p1, v0, v1, p3}, Lredis/clients/jedis/BinaryClient;->psetex([BJ[B)V

    return-void
.end method

.method public psetex([BJ[B)V
    .locals 3

    .line 1106
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->PSETEX:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    const/4 p1, 0x2

    aput-object p4, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs psubscribe([[B)V
    .locals 1

    .line 584
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->PSUBSCRIBE:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public pttl([B)V
    .locals 3

    .line 1097
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->PTTL:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public publish([B[B)V
    .locals 3

    .line 572
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->PUBLISH:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs pubsub([[B)V
    .locals 1

    .line 596
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->PUBSUB:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public punsubscribe()V
    .locals 1

    .line 588
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->PUNSUBSCRIBE:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs punsubscribe([[B)V
    .locals 1

    .line 592
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->PUNSUBSCRIBE:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public quit()V
    .locals 2

    const-wide/16 v0, 0x0

    .line 123
    iput-wide v0, p0, Lredis/clients/jedis/BinaryClient;->db:J

    .line 124
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->QUIT:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public randomKey()V
    .locals 1

    .line 148
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->RANDOMKEY:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public readonly()V
    .locals 1

    .line 1267
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->READONLY:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public rename([B[B)V
    .locals 3

    .line 152
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->RENAME:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public renamenx([B[B)V
    .locals 3

    .line 156
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->RENAMENX:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public resetState()V
    .locals 1

    .line 951
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryClient;->isInMulti()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lredis/clients/jedis/BinaryClient;->discard()V

    .line 953
    :cond_0
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryClient;->isInWatch()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lredis/clients/jedis/BinaryClient;->unwatch()V

    :cond_1
    return-void
.end method

.method public restore([BI[B)V
    .locals 3

    .line 1080
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->RESTORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    const/4 p1, 0x2

    aput-object p3, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public rpop([B)V
    .locals 3

    .line 334
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->RPOP:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public rpoplpush([B[B)V
    .locals 3

    .line 338
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->RPOPLPUSH:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs rpush([B[[B)V
    .locals 1

    .line 298
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->RPUSH:Lredis/clients/jedis/Protocol$Command;

    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->joinParameters([B[[B)[[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs rpushx([B[[B)V
    .locals 1

    .line 883
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->RPUSHX:Lredis/clients/jedis/Protocol$Command;

    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->joinParameters([B[[B)[[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs sadd([B[[B)V
    .locals 1

    .line 342
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SADD:Lredis/clients/jedis/Protocol$Command;

    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->joinParameters([B[[B)[[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public save()V
    .locals 1

    .line 819
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SAVE:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public scan(ILredis/clients/jedis/ScanParams;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1159
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1160
    invoke-static {p1}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1161
    invoke-virtual {p2}, Lredis/clients/jedis/ScanParams;->getParams()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1162
    sget-object p1, Lredis/clients/jedis/Protocol$Command;->SCAN:Lredis/clients/jedis/Protocol$Command;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    new-array p2, p2, [[B

    invoke-interface {v0, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [[B

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public scan([BLredis/clients/jedis/ScanParams;)V
    .locals 1

    .line 1208
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1209
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1210
    invoke-virtual {p2}, Lredis/clients/jedis/ScanParams;->getParams()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1211
    sget-object p1, Lredis/clients/jedis/Protocol$Command;->SCAN:Lredis/clients/jedis/Protocol$Command;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    new-array p2, p2, [[B

    invoke-interface {v0, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [[B

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public scard([B)V
    .locals 3

    .line 366
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SCARD:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs scriptExists([[B)V
    .locals 3

    .line 990
    array-length v0, p1

    add-int/lit8 v0, v0, 0x1

    new-array v0, v0, [[B

    .line 991
    sget-object v1, Lredis/clients/jedis/Protocol$Keyword;->EXISTS:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v1, v1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 992
    :goto_0
    array-length v1, p1

    if-ge v2, v1, :cond_0

    add-int/lit8 v1, v2, 0x1

    .line 993
    aget-object v2, p1, v2

    aput-object v2, v0, v1

    move v2, v1

    goto :goto_0

    .line 995
    :cond_0
    sget-object p1, Lredis/clients/jedis/Protocol$Command;->SCRIPT:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public scriptFlush()V
    .locals 4

    .line 986
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SCRIPT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    sget-object v2, Lredis/clients/jedis/Protocol$Keyword;->FLUSH:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v2, v2, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public scriptKill()V
    .locals 4

    .line 1003
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SCRIPT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    sget-object v2, Lredis/clients/jedis/Protocol$Keyword;->KILL:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v2, v2, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public scriptLoad([B)V
    .locals 4

    .line 999
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SCRIPT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    sget-object v2, Lredis/clients/jedis/Protocol$Keyword;->LOAD:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v2, v2, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs sdiff([[B)V
    .locals 1

    .line 396
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SDIFF:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs sdiffstore([B[[B)V
    .locals 3

    .line 400
    array-length v0, p2

    const/4 v1, 0x1

    add-int/2addr v0, v1

    new-array v0, v0, [[B

    const/4 v2, 0x0

    .line 401
    aput-object p1, v0, v2

    .line 402
    array-length p1, p2

    invoke-static {p2, v2, v0, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 403
    sget-object p1, Lredis/clients/jedis/Protocol$Command;->SDIFFSTORE:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public select(I)V
    .locals 3

    .line 176
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SELECT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    invoke-static {p1}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs sentinel([[B)V
    .locals 1

    .line 1072
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SENTINEL:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public set([B[B)V
    .locals 3

    .line 110
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SET:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public set([B[B[B)V
    .locals 3

    .line 1110
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SET:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public set([B[B[B[BI)V
    .locals 3

    .line 1115
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SET:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x5

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    const/4 p1, 0x3

    aput-object p4, v1, p1

    invoke-static {p5}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x4

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public set([B[B[B[BJ)V
    .locals 3

    .line 115
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SET:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x5

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    const/4 p1, 0x3

    aput-object p4, v1, p1

    invoke-static {p5, p6}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x4

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public setDb(J)V
    .locals 0

    .line 87
    iput-wide p1, p0, Lredis/clients/jedis/BinaryClient;->db:J

    return-void
.end method

.method public setPassword(Ljava/lang/String;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lredis/clients/jedis/BinaryClient;->password:Ljava/lang/String;

    return-void
.end method

.method public setbit([BJZ)V
    .locals 3

    .line 912
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SETBIT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p4}, Lredis/clients/jedis/Protocol;->toByteArray(Z)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public setbit([BJ[B)V
    .locals 3

    .line 908
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SETBIT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    const/4 p1, 0x2

    aput-object p4, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public setex([BI[B)V
    .locals 3

    .line 200
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SETEX:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    const/4 p1, 0x2

    aput-object p3, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public setnx([B[B)V
    .locals 3

    .line 196
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SETNX:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public setrange([BJ[B)V
    .locals 3

    .line 928
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SETRANGE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    const/4 p1, 0x2

    aput-object p4, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public shutdown()V
    .locals 1

    .line 835
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SHUTDOWN:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs sinter([[B)V
    .locals 1

    .line 374
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SINTER:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs sinterstore([B[[B)V
    .locals 3

    .line 378
    array-length v0, p2

    const/4 v1, 0x1

    add-int/2addr v0, v1

    new-array v0, v0, [[B

    const/4 v2, 0x0

    .line 379
    aput-object p1, v0, v2

    .line 380
    array-length p1, p2

    invoke-static {p2, v2, v0, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 381
    sget-object p1, Lredis/clients/jedis/Protocol$Command;->SINTERSTORE:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public sismember([B[B)V
    .locals 3

    .line 370
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SISMEMBER:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public slaveof(Ljava/lang/String;I)V
    .locals 3

    .line 851
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SLAVEOF:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[Ljava/lang/String;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public slaveofNoOne()V
    .locals 4

    .line 855
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SLAVEOF:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    sget-object v2, Lredis/clients/jedis/Protocol$Keyword;->NO:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v2, v2, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Lredis/clients/jedis/Protocol$Keyword;->ONE:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v2, v2, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 v3, 0x1

    aput-object v2, v1, v3

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public slowlogGet()V
    .locals 4

    .line 1007
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SLOWLOG:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    sget-object v2, Lredis/clients/jedis/Protocol$Keyword;->GET:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v2, v2, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public slowlogGet(J)V
    .locals 4

    .line 1011
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SLOWLOG:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    sget-object v2, Lredis/clients/jedis/Protocol$Keyword;->GET:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v2, v2, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {p1, p2}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public slowlogLen()V
    .locals 4

    .line 1019
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SLOWLOG:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    sget-object v2, Lredis/clients/jedis/Protocol$Keyword;->LEN:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v2, v2, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public slowlogReset()V
    .locals 4

    .line 1015
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SLOWLOG:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    sget-object v2, Lredis/clients/jedis/Protocol$Keyword;->RESET:Lredis/clients/jedis/Protocol$Keyword;

    iget-object v2, v2, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public smembers([B)V
    .locals 3

    .line 346
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SMEMBERS:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public smove([B[B[B)V
    .locals 3

    .line 362
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SMOVE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public sort([B)V
    .locals 3

    .line 513
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SORT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public sort([BLredis/clients/jedis/SortingParams;)V
    .locals 1

    .line 517
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 518
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 519
    invoke-virtual {p2}, Lredis/clients/jedis/SortingParams;->getParams()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 520
    sget-object p1, Lredis/clients/jedis/Protocol$Command;->SORT:Lredis/clients/jedis/Protocol$Command;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    new-array p2, p2, [[B

    invoke-interface {v0, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [[B

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public sort([BLredis/clients/jedis/SortingParams;[B)V
    .locals 1

    .line 537
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 538
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 539
    invoke-virtual {p2}, Lredis/clients/jedis/SortingParams;->getParams()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 540
    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->STORE:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 541
    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 542
    sget-object p1, Lredis/clients/jedis/Protocol$Command;->SORT:Lredis/clients/jedis/Protocol$Command;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    new-array p2, p2, [[B

    invoke-interface {v0, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [[B

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public sort([B[B)V
    .locals 3

    .line 546
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SORT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->STORE:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 v2, 0x1

    aput-object p1, v1, v2

    const/4 p1, 0x2

    aput-object p2, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public spop([B)V
    .locals 3

    .line 354
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SPOP:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public spop([BJ)V
    .locals 3

    .line 358
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SPOP:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public srandmember([B)V
    .locals 3

    .line 407
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SRANDMEMBER:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public srandmember([BI)V
    .locals 3

    .line 1119
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SRANDMEMBER:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs srem([B[[B)V
    .locals 1

    .line 350
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SREM:Lredis/clients/jedis/Protocol$Command;

    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->joinParameters([B[[B)[[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public sscan([BILredis/clients/jedis/ScanParams;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1186
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1187
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1188
    invoke-static {p2}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1189
    invoke-virtual {p3}, Lredis/clients/jedis/ScanParams;->getParams()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1190
    sget-object p1, Lredis/clients/jedis/Protocol$Command;->SSCAN:Lredis/clients/jedis/Protocol$Command;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    new-array p2, p2, [[B

    invoke-interface {v0, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [[B

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public sscan([B[BLredis/clients/jedis/ScanParams;)V
    .locals 1

    .line 1223
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1224
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1225
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1226
    invoke-virtual {p3}, Lredis/clients/jedis/ScanParams;->getParams()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1227
    sget-object p1, Lredis/clients/jedis/Protocol$Command;->SSCAN:Lredis/clients/jedis/Protocol$Command;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    new-array p2, p2, [[B

    invoke-interface {v0, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [[B

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public strlen([B)V
    .locals 3

    .line 867
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->STRLEN:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs subscribe([[B)V
    .locals 1

    .line 568
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SUBSCRIBE:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public substr([BII)V
    .locals 3

    .line 236
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SUBSTR:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p3}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs sunion([[B)V
    .locals 1

    .line 385
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SUNION:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs sunionstore([B[[B)V
    .locals 3

    .line 389
    array-length v0, p2

    const/4 v1, 0x1

    add-int/2addr v0, v1

    new-array v0, v0, [[B

    const/4 v2, 0x0

    .line 390
    aput-object p1, v0, v2

    .line 391
    array-length p1, p2

    invoke-static {p2, v2, v0, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 392
    sget-object p1, Lredis/clients/jedis/Protocol$Command;->SUNIONSTORE:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public sync()V
    .locals 1

    .line 871
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->SYNC:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public time()V
    .locals 1

    .line 1139
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->TIME:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public ttl([B)V
    .locals 3

    .line 172
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->TTL:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public type([B)V
    .locals 3

    .line 136
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->TYPE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public unsubscribe()V
    .locals 1

    .line 576
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->UNSUBSCRIBE:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs unsubscribe([[B)V
    .locals 1

    .line 580
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->UNSUBSCRIBE:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public unwatch()V
    .locals 1

    .line 508
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->UNWATCH:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;

    const/4 v0, 0x0

    .line 509
    iput-boolean v0, p0, Lredis/clients/jedis/BinaryClient;->isInWatch:Z

    return-void
.end method

.method public waitReplicas(IJ)V
    .locals 3

    .line 1239
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->WAIT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    invoke-static {p1}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs watch([[B)V
    .locals 1

    .line 503
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->WATCH:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    const/4 p1, 0x1

    .line 504
    iput-boolean p1, p0, Lredis/clients/jedis/BinaryClient;->isInWatch:Z

    return-void
.end method

.method public zadd([BD[B)V
    .locals 3

    .line 411
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZADD:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    const/4 p1, 0x2

    aput-object p4, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zadd([BD[BLredis/clients/jedis/params/sortedset/ZAddParams;)V
    .locals 2

    .line 416
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZADD:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p2

    const/4 p3, 0x0

    aput-object p2, v1, p3

    const/4 p2, 0x1

    aput-object p4, v1, p2

    invoke-virtual {p5, p1, v1}, Lredis/clients/jedis/params/sortedset/ZAddParams;->getByteParams([B[[B)[[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zaddBinary([BLjava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "[B",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    .line 420
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 421
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 422
    invoke-direct {p0, p2}, Lredis/clients/jedis/BinaryClient;->convertScoreMembersToByteArrays(Ljava/util/Map;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 424
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p1, p1, [[B

    .line 425
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 427
    sget-object p2, Lredis/clients/jedis/Protocol$Command;->ZADD:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, p2, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zaddBinary([BLjava/util/Map;Lredis/clients/jedis/params/sortedset/ZAddParams;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "[B",
            "Ljava/lang/Double;",
            ">;",
            "Lredis/clients/jedis/params/sortedset/ZAddParams;",
            ")V"
        }
    .end annotation

    .line 432
    invoke-direct {p0, p2}, Lredis/clients/jedis/BinaryClient;->convertScoreMembersToByteArrays(Ljava/util/Map;)Ljava/util/ArrayList;

    move-result-object p2

    .line 433
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [[B

    .line 434
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 436
    sget-object p2, Lredis/clients/jedis/Protocol$Command;->ZADD:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p3, p1, v0}, Lredis/clients/jedis/params/sortedset/ZAddParams;->getByteParams([B[[B)[[B

    move-result-object p1

    invoke-virtual {p0, p2, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zcard([B)V
    .locals 3

    .line 478
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZCARD:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zcount([BDD)V
    .locals 3

    .line 601
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZCOUNT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zcount([BLjava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 609
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZCOUNT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p3}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zcount([B[B[B)V
    .locals 3

    .line 605
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZCOUNT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zincrby([BD[B)V
    .locals 3

    .line 448
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZINCRBY:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    const/4 p1, 0x2

    aput-object p4, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zincrby([BD[BLredis/clients/jedis/params/sortedset/ZIncrByParams;)V
    .locals 2

    .line 454
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZADD:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p2

    const/4 p3, 0x0

    aput-object p2, v1, p3

    const/4 p2, 0x1

    aput-object p4, v1, p2

    invoke-virtual {p5, p1, v1}, Lredis/clients/jedis/params/sortedset/ZIncrByParams;->getByteParams([B[[B)[[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs zinterstore([BLredis/clients/jedis/ZParams;[[B)V
    .locals 3

    .line 782
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 783
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 784
    array-length p1, p3

    invoke-static {p1}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 785
    array-length p1, p3

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    aget-object v2, p3, v1

    .line 786
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 788
    :cond_0
    invoke-virtual {p2}, Lredis/clients/jedis/ZParams;->getParams()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 789
    sget-object p1, Lredis/clients/jedis/Protocol$Command;->ZINTERSTORE:Lredis/clients/jedis/Protocol$Command;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    new-array p2, p2, [[B

    invoke-interface {v0, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [[B

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs zinterstore([B[[B)V
    .locals 4

    .line 774
    array-length v0, p2

    const/4 v1, 0x2

    add-int/2addr v0, v1

    new-array v0, v0, [[B

    const/4 v2, 0x0

    .line 775
    aput-object p1, v0, v2

    .line 776
    array-length p1, p2

    invoke-static {p1}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 v3, 0x1

    aput-object p1, v0, v3

    .line 777
    array-length p1, p2

    invoke-static {p2, v2, v0, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 778
    sget-object p1, Lredis/clients/jedis/Protocol$Command;->ZINTERSTORE:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zlexcount([B[B[B)V
    .locals 3

    .line 793
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZLEXCOUNT:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrange([BJJ)V
    .locals 3

    .line 440
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZRANGE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrangeByLex([B[B[B)V
    .locals 3

    .line 797
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZRANGEBYLEX:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrangeByLex([B[B[BII)V
    .locals 3

    .line 802
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZRANGEBYLEX:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x6

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->LIMIT:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-static {p4}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x4

    aput-object p1, v1, p2

    invoke-static {p5}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x5

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrangeByScore([BDD)V
    .locals 3

    .line 614
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrangeByScore([BDDII)V
    .locals 3

    .line 641
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x6

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->LIMIT:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-static {p6}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x4

    aput-object p1, v1, p2

    .line 642
    invoke-static {p7}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x5

    aput-object p1, v1, p2

    .line 641
    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrangeByScore([BLjava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 622
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p3}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrangeByScore([BLjava/lang/String;Ljava/lang/String;II)V
    .locals 3

    .line 648
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x6

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p3}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->LIMIT:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-static {p4}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x4

    aput-object p1, v1, p2

    .line 649
    invoke-static {p5}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x5

    aput-object p1, v1, p2

    .line 648
    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrangeByScore([B[B[B)V
    .locals 3

    .line 618
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrangeByScore([B[B[BII)V
    .locals 3

    .line 714
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x6

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->LIMIT:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-static {p4}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x4

    aput-object p1, v1, p2

    invoke-static {p5}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x5

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrangeByScoreWithScores([BDD)V
    .locals 3

    .line 668
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x4

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->WITHSCORES:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrangeByScoreWithScores([BDDII)V
    .locals 3

    .line 688
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x7

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->LIMIT:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-static {p6}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x4

    aput-object p1, v1, p2

    .line 689
    invoke-static {p7}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x5

    aput-object p1, v1, p2

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->WITHSCORES:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x6

    aput-object p1, v1, p2

    .line 688
    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrangeByScoreWithScores([BLjava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 673
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x4

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p3}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->WITHSCORES:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrangeByScoreWithScores([BLjava/lang/String;Ljava/lang/String;II)V
    .locals 3

    .line 694
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x7

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p3}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->LIMIT:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-static {p4}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x4

    aput-object p1, v1, p2

    .line 695
    invoke-static {p5}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x5

    aput-object p1, v1, p2

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->WITHSCORES:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x6

    aput-object p1, v1, p2

    .line 694
    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrangeByScoreWithScores([B[B[B)V
    .locals 3

    .line 723
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x4

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->WITHSCORES:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrangeByScoreWithScores([B[B[BII)V
    .locals 3

    .line 732
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x7

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->LIMIT:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-static {p4}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x4

    aput-object p1, v1, p2

    invoke-static {p5}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x5

    aput-object p1, v1, p2

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->WITHSCORES:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x6

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrangeWithScores([BJJ)V
    .locals 3

    .line 470
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZRANGE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x4

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->WITHSCORES:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrank([B[B)V
    .locals 3

    .line 458
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZRANK:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs zrem([B[[B)V
    .locals 1

    .line 444
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZREM:Lredis/clients/jedis/Protocol$Command;

    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->joinParameters([B[[B)[[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zremrangeByLex([B[B[B)V
    .locals 3

    .line 815
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZREMRANGEBYLEX:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zremrangeByRank([BJJ)V
    .locals 3

    .line 743
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZREMRANGEBYRANK:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zremrangeByScore([BLjava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 751
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZREMRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p3}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zremrangeByScore([B[B[B)V
    .locals 3

    .line 747
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZREMRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrevrange([BJJ)V
    .locals 3

    .line 466
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZREVRANGE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrevrangeByLex([B[B[B)V
    .locals 3

    .line 806
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZREVRANGEBYLEX:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrevrangeByLex([B[B[BII)V
    .locals 3

    .line 811
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZREVRANGEBYLEX:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x6

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->LIMIT:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-static {p4}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x4

    aput-object p1, v1, p2

    invoke-static {p5}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x5

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrevrangeByScore([BDD)V
    .locals 3

    .line 627
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZREVRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrevrangeByScore([BDDII)V
    .locals 3

    .line 655
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZREVRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x6

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->LIMIT:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-static {p6}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x4

    aput-object p1, v1, p2

    .line 656
    invoke-static {p7}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x5

    aput-object p1, v1, p2

    .line 655
    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrevrangeByScore([BLjava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 635
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZREVRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p3}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrevrangeByScore([BLjava/lang/String;Ljava/lang/String;II)V
    .locals 3

    .line 662
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZREVRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x6

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p3}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->LIMIT:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    .line 663
    invoke-static {p4}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x4

    aput-object p1, v1, p2

    invoke-static {p5}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x5

    aput-object p1, v1, p2

    .line 662
    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrevrangeByScore([B[B[B)V
    .locals 3

    .line 631
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZREVRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x3

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrevrangeByScore([B[B[BII)V
    .locals 3

    .line 719
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZREVRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x6

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->LIMIT:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-static {p4}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x4

    aput-object p1, v1, p2

    invoke-static {p5}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x5

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrevrangeByScoreWithScores([BDD)V
    .locals 3

    .line 678
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZREVRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x4

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->WITHSCORES:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrevrangeByScoreWithScores([BDDII)V
    .locals 3

    .line 701
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZREVRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x7

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->LIMIT:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-static {p6}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x4

    aput-object p1, v1, p2

    .line 702
    invoke-static {p7}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x5

    aput-object p1, v1, p2

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->WITHSCORES:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x6

    aput-object p1, v1, p2

    .line 701
    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrevrangeByScoreWithScores([BLjava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 682
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZREVRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x4

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p3}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->WITHSCORES:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrevrangeByScoreWithScores([BLjava/lang/String;Ljava/lang/String;II)V
    .locals 3

    .line 708
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZREVRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x7

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-virtual {p3}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->LIMIT:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    .line 709
    invoke-static {p4}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x4

    aput-object p1, v1, p2

    invoke-static {p5}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x5

    aput-object p1, v1, p2

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->WITHSCORES:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x6

    aput-object p1, v1, p2

    .line 708
    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrevrangeByScoreWithScores([B[B[B)V
    .locals 3

    .line 727
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZREVRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x4

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->WITHSCORES:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrevrangeByScoreWithScores([B[B[BII)V
    .locals 3

    .line 738
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZREVRANGEBYSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x7

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    const/4 p1, 0x2

    aput-object p3, v1, p1

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->LIMIT:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-static {p4}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x4

    aput-object p1, v1, p2

    .line 739
    invoke-static {p5}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 p2, 0x5

    aput-object p1, v1, p2

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->WITHSCORES:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x6

    aput-object p1, v1, p2

    .line 738
    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrevrangeWithScores([BJJ)V
    .locals 3

    .line 474
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZREVRANGE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x4

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v1, p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(J)[B

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v1, p2

    sget-object p1, Lredis/clients/jedis/Protocol$Keyword;->WITHSCORES:Lredis/clients/jedis/Protocol$Keyword;

    iget-object p1, p1, Lredis/clients/jedis/Protocol$Keyword;->raw:[B

    const/4 p2, 0x3

    aput-object p1, v1, p2

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zrevrank([B[B)V
    .locals 3

    .line 462
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZREVRANK:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zscan([BILredis/clients/jedis/ScanParams;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1200
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1201
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1202
    invoke-static {p2}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1203
    invoke-virtual {p3}, Lredis/clients/jedis/ScanParams;->getParams()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1204
    sget-object p1, Lredis/clients/jedis/Protocol$Command;->ZSCAN:Lredis/clients/jedis/Protocol$Command;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    new-array p2, p2, [[B

    invoke-interface {v0, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [[B

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zscan([B[BLredis/clients/jedis/ScanParams;)V
    .locals 1

    .line 1231
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1232
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1233
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1234
    invoke-virtual {p3}, Lredis/clients/jedis/ScanParams;->getParams()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1235
    sget-object p1, Lredis/clients/jedis/Protocol$Command;->ZSCAN:Lredis/clients/jedis/Protocol$Command;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    new-array p2, p2, [[B

    invoke-interface {v0, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [[B

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public zscore([B[B)V
    .locals 3

    .line 482
    sget-object v0, Lredis/clients/jedis/Protocol$Command;->ZSCORE:Lredis/clients/jedis/Protocol$Command;

    const/4 v1, 0x2

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-virtual {p0, v0, v1}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs zunionstore([BLredis/clients/jedis/ZParams;[[B)V
    .locals 3

    .line 763
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 764
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 765
    array-length p1, p3

    invoke-static {p1}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 766
    array-length p1, p3

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    aget-object v2, p3, v1

    .line 767
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 769
    :cond_0
    invoke-virtual {p2}, Lredis/clients/jedis/ZParams;->getParams()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 770
    sget-object p1, Lredis/clients/jedis/Protocol$Command;->ZUNIONSTORE:Lredis/clients/jedis/Protocol$Command;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p2

    new-array p2, p2, [[B

    invoke-interface {v0, p2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [[B

    invoke-virtual {p0, p1, p2}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method

.method public varargs zunionstore([B[[B)V
    .locals 4

    .line 755
    array-length v0, p2

    const/4 v1, 0x2

    add-int/2addr v0, v1

    new-array v0, v0, [[B

    const/4 v2, 0x0

    .line 756
    aput-object p1, v0, v2

    .line 757
    array-length p1, p2

    invoke-static {p1}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    const/4 v3, 0x1

    aput-object p1, v0, v3

    .line 758
    array-length p1, p2

    invoke-static {p2, v2, v0, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 759
    sget-object p1, Lredis/clients/jedis/Protocol$Command;->ZUNIONSTORE:Lredis/clients/jedis/Protocol$Command;

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/BinaryClient;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    return-void
.end method
