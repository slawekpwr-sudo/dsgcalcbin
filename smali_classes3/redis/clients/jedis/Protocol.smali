.class public final Lredis/clients/jedis/Protocol;
.super Ljava/lang/Object;
.source "Protocol.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lredis/clients/jedis/Protocol$Keyword;,
        Lredis/clients/jedis/Protocol$Command;
    }
.end annotation


# static fields
.field private static final ASK_RESPONSE:Ljava/lang/String; = "ASK"

.field public static final ASTERISK_BYTE:B = 0x2at

.field private static final BUSY_RESPONSE:Ljava/lang/String; = "BUSY"

.field public static final BYTES_FALSE:[B

.field public static final BYTES_TRUE:[B

.field public static final CHARSET:Ljava/lang/String; = "UTF-8"

.field private static final CLUSTERDOWN_RESPONSE:Ljava/lang/String; = "CLUSTERDOWN"

.field public static final CLUSTER_ADDSLOTS:Ljava/lang/String; = "addslots"

.field public static final CLUSTER_COUNTKEYINSLOT:Ljava/lang/String; = "countkeysinslot"

.field public static final CLUSTER_DELSLOTS:Ljava/lang/String; = "delslots"

.field public static final CLUSTER_FAILOVER:Ljava/lang/String; = "failover"

.field public static final CLUSTER_FLUSHSLOT:Ljava/lang/String; = "flushslots"

.field public static final CLUSTER_FORGET:Ljava/lang/String; = "forget"

.field public static final CLUSTER_GETKEYSINSLOT:Ljava/lang/String; = "getkeysinslot"

.field public static final CLUSTER_INFO:Ljava/lang/String; = "info"

.field public static final CLUSTER_KEYSLOT:Ljava/lang/String; = "keyslot"

.field public static final CLUSTER_MEET:Ljava/lang/String; = "meet"

.field public static final CLUSTER_NODES:Ljava/lang/String; = "nodes"

.field public static final CLUSTER_REPLICATE:Ljava/lang/String; = "replicate"

.field public static final CLUSTER_RESET:Ljava/lang/String; = "reset"

.field public static final CLUSTER_SAVECONFIG:Ljava/lang/String; = "saveconfig"

.field public static final CLUSTER_SETSLOT:Ljava/lang/String; = "setslot"

.field public static final CLUSTER_SETSLOT_IMPORTING:Ljava/lang/String; = "importing"

.field public static final CLUSTER_SETSLOT_MIGRATING:Ljava/lang/String; = "migrating"

.field public static final CLUSTER_SETSLOT_NODE:Ljava/lang/String; = "node"

.field public static final CLUSTER_SETSLOT_STABLE:Ljava/lang/String; = "stable"

.field public static final CLUSTER_SLAVES:Ljava/lang/String; = "slaves"

.field public static final CLUSTER_SLOTS:Ljava/lang/String; = "slots"

.field public static final COLON_BYTE:B = 0x3at

.field public static final DEFAULT_DATABASE:I = 0x0

.field public static final DEFAULT_HOST:Ljava/lang/String; = "localhost"

.field public static final DEFAULT_PORT:I = 0x18eb

.field public static final DEFAULT_SENTINEL_PORT:I = 0x670b

.field public static final DEFAULT_TIMEOUT:I = 0x7d0

.field public static final DOLLAR_BYTE:B = 0x24t

.field public static final MINUS_BYTE:B = 0x2dt

.field private static final MOVED_RESPONSE:Ljava/lang/String; = "MOVED"

.field private static final NOSCRIPT_RESPONSE:Ljava/lang/String; = "NOSCRIPT"

.field public static final PLUS_BYTE:B = 0x2bt

.field public static final PUBSUB_CHANNELS:Ljava/lang/String; = "channels"

.field public static final PUBSUB_NUMSUB:Ljava/lang/String; = "numsub"

.field public static final PUBSUB_NUM_PAT:Ljava/lang/String; = "numpat"

.field public static final SENTINEL_FAILOVER:Ljava/lang/String; = "failover"

.field public static final SENTINEL_GET_MASTER_ADDR_BY_NAME:Ljava/lang/String; = "get-master-addr-by-name"

.field public static final SENTINEL_MASTERS:Ljava/lang/String; = "masters"

.field public static final SENTINEL_MONITOR:Ljava/lang/String; = "monitor"

.field public static final SENTINEL_REMOVE:Ljava/lang/String; = "remove"

.field public static final SENTINEL_RESET:Ljava/lang/String; = "reset"

.field public static final SENTINEL_SET:Ljava/lang/String; = "set"

.field public static final SENTINEL_SLAVES:Ljava/lang/String; = "slaves"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x1

    .line 75
    invoke-static {v0}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object v0

    sput-object v0, Lredis/clients/jedis/Protocol;->BYTES_TRUE:[B

    const/4 v0, 0x0

    .line 76
    invoke-static {v0}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object v0

    sput-object v0, Lredis/clients/jedis/Protocol;->BYTES_FALSE:[B

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static parseTargetHostAndSlot(Ljava/lang/String;)[Ljava/lang/String;
    .locals 5

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, " "

    .line 141
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x2

    .line 142
    aget-object v2, p0, v1

    invoke-static {v2}, Lredis/clients/jedis/HostAndPort;->extractParts(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    .line 143
    aget-object p0, p0, v3

    const/4 v4, 0x0

    aput-object p0, v0, v4

    .line 144
    aget-object p0, v2, v4

    aput-object p0, v0, v3

    .line 145
    aget-object p0, v2, v3

    aput-object p0, v0, v1

    return-object v0
.end method

.method private static process(Lredis/clients/util/RedisInputStream;)Ljava/lang/Object;
    .locals 3

    .line 151
    invoke-virtual {p0}, Lredis/clients/util/RedisInputStream;->readByte()B

    move-result v0

    const/16 v1, 0x2b

    if-ne v0, v1, :cond_0

    .line 153
    invoke-static {p0}, Lredis/clients/jedis/Protocol;->processStatusCodeReply(Lredis/clients/util/RedisInputStream;)[B

    move-result-object p0

    return-object p0

    :cond_0
    const/16 v1, 0x24

    if-ne v0, v1, :cond_1

    .line 155
    invoke-static {p0}, Lredis/clients/jedis/Protocol;->processBulkReply(Lredis/clients/util/RedisInputStream;)[B

    move-result-object p0

    return-object p0

    :cond_1
    const/16 v1, 0x2a

    if-ne v0, v1, :cond_2

    .line 157
    invoke-static {p0}, Lredis/clients/jedis/Protocol;->processMultiBulkReply(Lredis/clients/util/RedisInputStream;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_2
    const/16 v1, 0x3a

    if-ne v0, v1, :cond_3

    .line 159
    invoke-static {p0}, Lredis/clients/jedis/Protocol;->processInteger(Lredis/clients/util/RedisInputStream;)Ljava/lang/Long;

    move-result-object p0

    return-object p0

    :cond_3
    const/16 v1, 0x2d

    if-ne v0, v1, :cond_4

    .line 161
    invoke-static {p0}, Lredis/clients/jedis/Protocol;->processError(Lredis/clients/util/RedisInputStream;)V

    const/4 p0, 0x0

    return-object p0

    .line 164
    :cond_4
    new-instance p0, Lredis/clients/jedis/exceptions/JedisConnectionException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown reply: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-char v0, v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static processBulkReply(Lredis/clients/util/RedisInputStream;)[B
    .locals 5

    .line 173
    invoke-virtual {p0}, Lredis/clients/util/RedisInputStream;->readIntCrLf()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 178
    :cond_0
    new-array v2, v0, [B

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_2

    sub-int v4, v0, v3

    .line 181
    invoke-virtual {p0, v2, v3, v4}, Lredis/clients/util/RedisInputStream;->read([BII)I

    move-result v4

    if-eq v4, v1, :cond_1

    add-int/2addr v3, v4

    goto :goto_0

    .line 182
    :cond_1
    new-instance p0, Lredis/clients/jedis/exceptions/JedisConnectionException;

    const-string v0, "It seems like server has closed the connection."

    invoke-direct {p0, v0}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 188
    :cond_2
    invoke-virtual {p0}, Lredis/clients/util/RedisInputStream;->readByte()B

    .line 189
    invoke-virtual {p0}, Lredis/clients/util/RedisInputStream;->readByte()B

    return-object v2
.end method

.method private static processError(Lredis/clients/util/RedisInputStream;)V
    .locals 6

    .line 109
    invoke-virtual {p0}, Lredis/clients/util/RedisInputStream;->readLine()Ljava/lang/String;

    move-result-object p0

    const-string v0, "MOVED"

    .line 112
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-nez v0, :cond_4

    const-string v0, "ASK"

    .line 116
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "CLUSTERDOWN"

    .line 120
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "BUSY"

    .line 122
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "NOSCRIPT"

    .line 124
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 125
    new-instance v0, Lredis/clients/jedis/exceptions/JedisNoScriptException;

    invoke-direct {v0, p0}, Lredis/clients/jedis/exceptions/JedisNoScriptException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 127
    :cond_0
    new-instance v0, Lredis/clients/jedis/exceptions/JedisDataException;

    invoke-direct {v0, p0}, Lredis/clients/jedis/exceptions/JedisDataException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 123
    :cond_1
    new-instance v0, Lredis/clients/jedis/exceptions/JedisBusyException;

    invoke-direct {v0, p0}, Lredis/clients/jedis/exceptions/JedisBusyException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 121
    :cond_2
    new-instance v0, Lredis/clients/jedis/exceptions/JedisClusterException;

    invoke-direct {v0, p0}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 117
    :cond_3
    invoke-static {p0}, Lredis/clients/jedis/Protocol;->parseTargetHostAndSlot(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 118
    new-instance v4, Lredis/clients/jedis/exceptions/JedisAskDataException;

    new-instance v5, Lredis/clients/jedis/HostAndPort;

    aget-object v3, v0, v3

    aget-object v2, v0, v2

    .line 119
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-direct {v5, v3, v2}, Lredis/clients/jedis/HostAndPort;-><init>(Ljava/lang/String;I)V

    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {v4, p0, v5, v0}, Lredis/clients/jedis/exceptions/JedisAskDataException;-><init>(Ljava/lang/String;Lredis/clients/jedis/HostAndPort;I)V

    throw v4

    .line 113
    :cond_4
    invoke-static {p0}, Lredis/clients/jedis/Protocol;->parseTargetHostAndSlot(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 114
    new-instance v4, Lredis/clients/jedis/exceptions/JedisMovedDataException;

    new-instance v5, Lredis/clients/jedis/HostAndPort;

    aget-object v3, v0, v3

    aget-object v2, v0, v2

    .line 115
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-direct {v5, v3, v2}, Lredis/clients/jedis/HostAndPort;-><init>(Ljava/lang/String;I)V

    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {v4, p0, v5, v0}, Lredis/clients/jedis/exceptions/JedisMovedDataException;-><init>(Ljava/lang/String;Lredis/clients/jedis/HostAndPort;I)V

    throw v4
.end method

.method private static processInteger(Lredis/clients/util/RedisInputStream;)Ljava/lang/Long;
    .locals 2

    .line 195
    invoke-virtual {p0}, Lredis/clients/util/RedisInputStream;->readLongCrLf()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method private static processMultiBulkReply(Lredis/clients/util/RedisInputStream;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lredis/clients/util/RedisInputStream;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 199
    invoke-virtual {p0}, Lredis/clients/util/RedisInputStream;->readIntCrLf()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 203
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 206
    :try_start_0
    invoke-static {p0}, Lredis/clients/jedis/Protocol;->process(Lredis/clients/util/RedisInputStream;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lredis/clients/jedis/exceptions/JedisDataException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    .line 208
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method private static processStatusCodeReply(Lredis/clients/util/RedisInputStream;)[B
    .locals 0

    .line 169
    invoke-virtual {p0}, Lredis/clients/util/RedisInputStream;->readLineBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public static read(Lredis/clients/util/RedisInputStream;)Ljava/lang/Object;
    .locals 0

    .line 215
    invoke-static {p0}, Lredis/clients/jedis/Protocol;->process(Lredis/clients/util/RedisInputStream;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static readErrorLineIfPossible(Lredis/clients/util/RedisInputStream;)Ljava/lang/String;
    .locals 2

    .line 131
    invoke-virtual {p0}, Lredis/clients/util/RedisInputStream;->readByte()B

    move-result v0

    const/16 v1, 0x2d

    if-eq v0, v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 136
    :cond_0
    invoke-virtual {p0}, Lredis/clients/util/RedisInputStream;->readLine()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static varargs sendCommand(Lredis/clients/util/RedisOutputStream;Lredis/clients/jedis/Protocol$Command;[[B)V
    .locals 0

    .line 84
    iget-object p1, p1, Lredis/clients/jedis/Protocol$Command;->raw:[B

    invoke-static {p0, p1, p2}, Lredis/clients/jedis/Protocol;->sendCommand(Lredis/clients/util/RedisOutputStream;[B[[B)V

    return-void
.end method

.method private static varargs sendCommand(Lredis/clients/util/RedisOutputStream;[B[[B)V
    .locals 4

    const/16 v0, 0x2a

    .line 90
    :try_start_0
    invoke-virtual {p0, v0}, Lredis/clients/util/RedisOutputStream;->write(B)V

    .line 91
    array-length v0, p2

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lredis/clients/util/RedisOutputStream;->writeIntCrLf(I)V

    const/16 v0, 0x24

    .line 92
    invoke-virtual {p0, v0}, Lredis/clients/util/RedisOutputStream;->write(B)V

    .line 93
    array-length v1, p1

    invoke-virtual {p0, v1}, Lredis/clients/util/RedisOutputStream;->writeIntCrLf(I)V

    .line 94
    invoke-virtual {p0, p1}, Lredis/clients/util/RedisOutputStream;->write([B)V

    .line 95
    invoke-virtual {p0}, Lredis/clients/util/RedisOutputStream;->writeCrLf()V

    .line 97
    array-length p1, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    aget-object v2, p2, v1

    .line 98
    invoke-virtual {p0, v0}, Lredis/clients/util/RedisOutputStream;->write(B)V

    .line 99
    array-length v3, v2

    invoke-virtual {p0, v3}, Lredis/clients/util/RedisOutputStream;->writeIntCrLf(I)V

    .line 100
    invoke-virtual {p0, v2}, Lredis/clients/util/RedisOutputStream;->write([B)V

    .line 101
    invoke-virtual {p0}, Lredis/clients/util/RedisOutputStream;->writeCrLf()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void

    :catch_0
    move-exception p0

    .line 104
    new-instance p1, Lredis/clients/jedis/exceptions/JedisConnectionException;

    invoke-direct {p1, p0}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method public static final toByteArray(D)[B
    .locals 3

    .line 231
    invoke-static {p0, p1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0

    if-eqz v0, :cond_1

    const-wide/high16 v0, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    cmpl-double v2, p0, v0

    if-nez v2, :cond_0

    const-string p0, "+inf"

    goto :goto_0

    :cond_0
    const-string p0, "-inf"

    .line 232
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    return-object p0

    .line 234
    :cond_1
    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method public static final toByteArray(I)[B
    .locals 0

    .line 223
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method public static final toByteArray(J)[B
    .locals 0

    .line 227
    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method public static final toByteArray(Z)[B
    .locals 0

    if-eqz p0, :cond_0

    .line 219
    sget-object p0, Lredis/clients/jedis/Protocol;->BYTES_TRUE:[B

    goto :goto_0

    :cond_0
    sget-object p0, Lredis/clients/jedis/Protocol;->BYTES_FALSE:[B

    :goto_0
    return-object p0
.end method
