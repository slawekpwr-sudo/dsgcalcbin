.class public abstract Lredis/clients/jedis/JedisClusterCommand;
.super Ljava/lang/Object;
.source "JedisClusterCommand.java"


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
.field private askConnection:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lredis/clients/jedis/Jedis;",
            ">;"
        }
    .end annotation
.end field

.field private connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

.field private maxAttempts:I


# direct methods
.method public constructor <init>(Lredis/clients/jedis/JedisClusterConnectionHandler;I)V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    iput-object v0, p0, Lredis/clients/jedis/JedisClusterCommand;->askConnection:Ljava/lang/ThreadLocal;

    .line 20
    iput-object p1, p0, Lredis/clients/jedis/JedisClusterCommand;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    .line 21
    iput p2, p0, Lredis/clients/jedis/JedisClusterCommand;->maxAttempts:I

    return-void
.end method

.method private releaseConnection(Lredis/clients/jedis/Jedis;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 170
    invoke-virtual {p1}, Lredis/clients/jedis/Jedis;->close()V

    :cond_0
    return-void
.end method

.method private runWithRetries([BIZZ)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BIZZ)TT;"
        }
    .end annotation

    if-lez p2, :cond_6

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p4, :cond_0

    .line 107
    :try_start_0
    iget-object v3, p0, Lredis/clients/jedis/JedisClusterCommand;->askConnection:Ljava/lang/ThreadLocal;

    invoke-virtual {v3}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lredis/clients/jedis/Jedis;
    :try_end_0
    .catch Lredis/clients/jedis/exceptions/JedisNoReachableClusterNodeException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Lredis/clients/jedis/exceptions/JedisConnectionException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Lredis/clients/jedis/exceptions/JedisRedirectionException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 108
    :try_start_1
    invoke-virtual {v3}, Lredis/clients/jedis/Jedis;->asking()Ljava/lang/String;
    :try_end_1
    .catch Lredis/clients/jedis/exceptions/JedisNoReachableClusterNodeException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Lredis/clients/jedis/exceptions/JedisConnectionException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lredis/clients/jedis/exceptions/JedisRedirectionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 p4, 0x0

    goto :goto_0

    :catch_0
    move-exception p3

    goto :goto_1

    :catch_1
    move-exception v0

    goto :goto_3

    :catch_2
    move-exception p1

    move-object v1, v3

    goto/16 :goto_4

    :catchall_0
    move-exception p1

    goto/16 :goto_5

    :catch_3
    move-exception p3

    move-object v3, v1

    goto :goto_1

    :catch_4
    move-exception v0

    move-object v3, v1

    goto :goto_3

    :catch_5
    move-exception p1

    goto :goto_4

    :cond_0
    if-eqz p3, :cond_1

    .line 114
    :try_start_2
    iget-object v3, p0, Lredis/clients/jedis/JedisClusterCommand;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    invoke-virtual {v3}, Lredis/clients/jedis/JedisClusterConnectionHandler;->getConnection()Lredis/clients/jedis/Jedis;

    move-result-object v3

    goto :goto_0

    .line 116
    :cond_1
    iget-object v3, p0, Lredis/clients/jedis/JedisClusterCommand;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    invoke-static {p1}, Lredis/clients/util/JedisClusterCRC16;->getSlot([B)I

    move-result v4

    invoke-virtual {v3, v4}, Lredis/clients/jedis/JedisClusterConnectionHandler;->getConnectionFromSlot(I)Lredis/clients/jedis/Jedis;

    move-result-object v3
    :try_end_2
    .catch Lredis/clients/jedis/exceptions/JedisNoReachableClusterNodeException; {:try_start_2 .. :try_end_2} :catch_5
    .catch Lredis/clients/jedis/exceptions/JedisConnectionException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Lredis/clients/jedis/exceptions/JedisRedirectionException; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 120
    :goto_0
    :try_start_3
    invoke-virtual {p0, v3}, Lredis/clients/jedis/JedisClusterCommand;->execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;

    move-result-object p1
    :try_end_3
    .catch Lredis/clients/jedis/exceptions/JedisNoReachableClusterNodeException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Lredis/clients/jedis/exceptions/JedisConnectionException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Lredis/clients/jedis/exceptions/JedisRedirectionException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 164
    invoke-direct {p0, v3}, Lredis/clients/jedis/JedisClusterCommand;->releaseConnection(Lredis/clients/jedis/Jedis;)V

    return-object p1

    .line 144
    :goto_1
    :try_start_4
    instance-of v4, p3, Lredis/clients/jedis/exceptions/JedisMovedDataException;

    if-eqz v4, :cond_2

    .line 147
    iget-object v4, p0, Lredis/clients/jedis/JedisClusterCommand;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    invoke-virtual {v4, v3}, Lredis/clients/jedis/JedisClusterConnectionHandler;->renewSlotCache(Lredis/clients/jedis/Jedis;)V

    .line 151
    :cond_2
    invoke-direct {p0, v3}, Lredis/clients/jedis/JedisClusterCommand;->releaseConnection(Lredis/clients/jedis/Jedis;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 154
    :try_start_5
    instance-of v3, p3, Lredis/clients/jedis/exceptions/JedisAskDataException;

    if-eqz v3, :cond_3

    .line 156
    iget-object p4, p0, Lredis/clients/jedis/JedisClusterCommand;->askConnection:Ljava/lang/ThreadLocal;

    iget-object v3, p0, Lredis/clients/jedis/JedisClusterCommand;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    invoke-virtual {p3}, Lredis/clients/jedis/exceptions/JedisRedirectionException;->getTargetNode()Lredis/clients/jedis/HostAndPort;

    move-result-object p3

    invoke-virtual {v3, p3}, Lredis/clients/jedis/JedisClusterConnectionHandler;->getConnectionFromNode(Lredis/clients/jedis/HostAndPort;)Lredis/clients/jedis/Jedis;

    move-result-object p3

    invoke-virtual {p4, p3}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    const/4 p4, 0x1

    goto :goto_2

    .line 157
    :cond_3
    instance-of v3, p3, Lredis/clients/jedis/exceptions/JedisMovedDataException;

    if-eqz v3, :cond_4

    :goto_2
    sub-int/2addr p2, v2

    .line 162
    invoke-direct {p0, p1, p2, v0, p4}, Lredis/clients/jedis/JedisClusterCommand;->runWithRetries([BIZZ)Ljava/lang/Object;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 164
    invoke-direct {p0, v1}, Lredis/clients/jedis/JedisClusterCommand;->releaseConnection(Lredis/clients/jedis/Jedis;)V

    return-object p1

    .line 159
    :cond_4
    :try_start_6
    new-instance p1, Lredis/clients/jedis/exceptions/JedisClusterException;

    invoke-direct {p1, p3}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/Throwable;)V

    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 126
    :goto_3
    :try_start_7
    invoke-direct {p0, v3}, Lredis/clients/jedis/JedisClusterCommand;->releaseConnection(Lredis/clients/jedis/Jedis;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    if-le p2, v2, :cond_5

    sub-int/2addr p2, v2

    .line 141
    :try_start_8
    invoke-direct {p0, p1, p2, p3, p4}, Lredis/clients/jedis/JedisClusterCommand;->runWithRetries([BIZZ)Ljava/lang/Object;

    move-result-object p1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 164
    invoke-direct {p0, v1}, Lredis/clients/jedis/JedisClusterCommand;->releaseConnection(Lredis/clients/jedis/Jedis;)V

    return-object p1

    .line 135
    :cond_5
    :try_start_9
    iget-object p1, p0, Lredis/clients/jedis/JedisClusterCommand;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    invoke-virtual {p1}, Lredis/clients/jedis/JedisClusterConnectionHandler;->renewSlotCache()V

    .line 138
    throw v0

    :catchall_1
    move-exception p1

    move-object v1, v3

    goto :goto_5

    .line 123
    :goto_4
    throw p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 164
    :goto_5
    invoke-direct {p0, v1}, Lredis/clients/jedis/JedisClusterCommand;->releaseConnection(Lredis/clients/jedis/Jedis;)V

    throw p1

    .line 98
    :cond_6
    new-instance p1, Lredis/clients/jedis/exceptions/JedisClusterMaxRedirectionsException;

    const-string p2, "Too many Cluster redirections?"

    invoke-direct {p1, p2}, Lredis/clients/jedis/exceptions/JedisClusterMaxRedirectionsException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public abstract execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lredis/clients/jedis/Jedis;",
            ")TT;"
        }
    .end annotation
.end method

.method public varargs run(I[Ljava/lang/String;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    if-eqz p2, :cond_2

    .line 35
    array-length v0, p2

    if-eqz v0, :cond_2

    .line 41
    array-length v0, p2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-le v0, v1, :cond_1

    .line 42
    aget-object v0, p2, v2

    invoke-static {v0}, Lredis/clients/util/JedisClusterCRC16;->getSlot(Ljava/lang/String;)I

    move-result v0

    :goto_0
    if-ge v1, p1, :cond_1

    .line 44
    aget-object v3, p2, v1

    invoke-static {v3}, Lredis/clients/util/JedisClusterCRC16;->getSlot(Ljava/lang/String;)I

    move-result v3

    if-ne v0, v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 46
    :cond_0
    new-instance p1, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string p2, "No way to dispatch this command to Redis Cluster because keys have different slots."

    invoke-direct {p1, p2}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 52
    :cond_1
    aget-object p1, p2, v2

    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    iget p2, p0, Lredis/clients/jedis/JedisClusterCommand;->maxAttempts:I

    invoke-direct {p0, p1, p2, v2, v2}, Lredis/clients/jedis/JedisClusterCommand;->runWithRetries([BIZZ)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 36
    :cond_2
    new-instance p1, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string p2, "No way to dispatch this command to Redis Cluster."

    invoke-direct {p1, p2}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public run(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 31
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    iget v0, p0, Lredis/clients/jedis/JedisClusterCommand;->maxAttempts:I

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1, v1}, Lredis/clients/jedis/JedisClusterCommand;->runWithRetries([BIZZ)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 28
    :cond_0
    new-instance p1, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string v0, "No way to dispatch this command to Redis Cluster."

    invoke-direct {p1, v0}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public varargs runBinary(I[[B)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[[B)TT;"
        }
    .end annotation

    if-eqz p2, :cond_2

    .line 64
    array-length v0, p2

    if-eqz v0, :cond_2

    .line 70
    array-length v0, p2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-le v0, v1, :cond_1

    .line 71
    aget-object v0, p2, v2

    invoke-static {v0}, Lredis/clients/util/JedisClusterCRC16;->getSlot([B)I

    move-result v0

    :goto_0
    if-ge v1, p1, :cond_1

    .line 73
    aget-object v3, p2, v1

    invoke-static {v3}, Lredis/clients/util/JedisClusterCRC16;->getSlot([B)I

    move-result v3

    if-ne v0, v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 75
    :cond_0
    new-instance p1, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string p2, "No way to dispatch this command to Redis Cluster because keys have different slots."

    invoke-direct {p1, p2}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 81
    :cond_1
    aget-object p1, p2, v2

    iget p2, p0, Lredis/clients/jedis/JedisClusterCommand;->maxAttempts:I

    invoke-direct {p0, p1, p2, v2, v2}, Lredis/clients/jedis/JedisClusterCommand;->runWithRetries([BIZZ)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 65
    :cond_2
    new-instance p1, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string p2, "No way to dispatch this command to Redis Cluster."

    invoke-direct {p1, p2}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public runBinary([B)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)TT;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 60
    iget v0, p0, Lredis/clients/jedis/JedisClusterCommand;->maxAttempts:I

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1, v1}, Lredis/clients/jedis/JedisClusterCommand;->runWithRetries([BIZZ)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 57
    :cond_0
    new-instance p1, Lredis/clients/jedis/exceptions/JedisClusterException;

    const-string v0, "No way to dispatch this command to Redis Cluster."

    invoke-direct {p1, v0}, Lredis/clients/jedis/exceptions/JedisClusterException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public runWithAnyNode()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 87
    :try_start_0
    iget-object v1, p0, Lredis/clients/jedis/JedisClusterCommand;->connectionHandler:Lredis/clients/jedis/JedisClusterConnectionHandler;

    invoke-virtual {v1}, Lredis/clients/jedis/JedisClusterConnectionHandler;->getConnection()Lredis/clients/jedis/Jedis;

    move-result-object v0

    .line 88
    invoke-virtual {p0, v0}, Lredis/clients/jedis/JedisClusterCommand;->execute(Lredis/clients/jedis/Jedis;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catch Lredis/clients/jedis/exceptions/JedisConnectionException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 92
    invoke-direct {p0, v0}, Lredis/clients/jedis/JedisClusterCommand;->releaseConnection(Lredis/clients/jedis/Jedis;)V

    return-object v1

    :catchall_0
    move-exception v1

    goto :goto_0

    :catch_0
    move-exception v1

    .line 90
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 92
    :goto_0
    invoke-direct {p0, v0}, Lredis/clients/jedis/JedisClusterCommand;->releaseConnection(Lredis/clients/jedis/Jedis;)V

    throw v1
.end method
