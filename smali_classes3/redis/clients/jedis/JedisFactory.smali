.class Lredis/clients/jedis/JedisFactory;
.super Ljava/lang/Object;
.source "JedisFactory.java"

# interfaces
.implements Lorg/apache/commons/pool2/PooledObjectFactory;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/apache/commons/pool2/PooledObjectFactory<",
        "Lredis/clients/jedis/Jedis;",
        ">;"
    }
.end annotation


# instance fields
.field private final clientName:Ljava/lang/String;

.field private final connectionTimeout:I

.field private final database:I

.field private final hostAndPort:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lredis/clients/jedis/HostAndPort;",
            ">;"
        }
    .end annotation
.end field

.field private hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

.field private final password:Ljava/lang/String;

.field private final soTimeout:I

.field private final ssl:Z

.field private sslParameters:Ljavax/net/ssl/SSLParameters;

.field private final sslSocketFactory:Ljavax/net/ssl/SSLSocketFactory;


# direct methods
.method public constructor <init>(Ljava/lang/String;IIILjava/lang/String;ILjava/lang/String;ZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 2

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lredis/clients/jedis/JedisFactory;->hostAndPort:Ljava/util/concurrent/atomic/AtomicReference;

    .line 37
    iget-object v0, p0, Lredis/clients/jedis/JedisFactory;->hostAndPort:Ljava/util/concurrent/atomic/AtomicReference;

    new-instance v1, Lredis/clients/jedis/HostAndPort;

    invoke-direct {v1, p1, p2}, Lredis/clients/jedis/HostAndPort;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 38
    iput p3, p0, Lredis/clients/jedis/JedisFactory;->connectionTimeout:I

    .line 39
    iput p4, p0, Lredis/clients/jedis/JedisFactory;->soTimeout:I

    .line 40
    iput-object p5, p0, Lredis/clients/jedis/JedisFactory;->password:Ljava/lang/String;

    .line 41
    iput p6, p0, Lredis/clients/jedis/JedisFactory;->database:I

    .line 42
    iput-object p7, p0, Lredis/clients/jedis/JedisFactory;->clientName:Ljava/lang/String;

    .line 43
    iput-boolean p8, p0, Lredis/clients/jedis/JedisFactory;->ssl:Z

    .line 44
    iput-object p9, p0, Lredis/clients/jedis/JedisFactory;->sslSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    .line 45
    iput-object p10, p0, Lredis/clients/jedis/JedisFactory;->sslParameters:Ljavax/net/ssl/SSLParameters;

    .line 46
    iput-object p11, p0, Lredis/clients/jedis/JedisFactory;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    return-void
.end method

.method public constructor <init>(Ljava/net/URI;IILjava/lang/String;ZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 4

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lredis/clients/jedis/JedisFactory;->hostAndPort:Ljava/util/concurrent/atomic/AtomicReference;

    .line 52
    invoke-static {p1}, Lredis/clients/util/JedisURIHelper;->isValid(Ljava/net/URI;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 57
    iget-object v0, p0, Lredis/clients/jedis/JedisFactory;->hostAndPort:Ljava/util/concurrent/atomic/AtomicReference;

    new-instance v1, Lredis/clients/jedis/HostAndPort;

    invoke-virtual {p1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Ljava/net/URI;->getPort()I

    move-result v3

    invoke-direct {v1, v2, v3}, Lredis/clients/jedis/HostAndPort;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 58
    iput p2, p0, Lredis/clients/jedis/JedisFactory;->connectionTimeout:I

    .line 59
    iput p3, p0, Lredis/clients/jedis/JedisFactory;->soTimeout:I

    .line 60
    invoke-static {p1}, Lredis/clients/util/JedisURIHelper;->getPassword(Ljava/net/URI;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lredis/clients/jedis/JedisFactory;->password:Ljava/lang/String;

    .line 61
    invoke-static {p1}, Lredis/clients/util/JedisURIHelper;->getDBIndex(Ljava/net/URI;)I

    move-result p1

    iput p1, p0, Lredis/clients/jedis/JedisFactory;->database:I

    .line 62
    iput-object p4, p0, Lredis/clients/jedis/JedisFactory;->clientName:Ljava/lang/String;

    .line 63
    iput-boolean p5, p0, Lredis/clients/jedis/JedisFactory;->ssl:Z

    .line 64
    iput-object p6, p0, Lredis/clients/jedis/JedisFactory;->sslSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    .line 65
    iput-object p7, p0, Lredis/clients/jedis/JedisFactory;->sslParameters:Ljavax/net/ssl/SSLParameters;

    .line 66
    iput-object p8, p0, Lredis/clients/jedis/JedisFactory;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    return-void

    .line 53
    :cond_0
    new-instance p2, Lredis/clients/jedis/exceptions/InvalidURIException;

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/lang/Object;

    const/4 p4, 0x0

    .line 54
    invoke-virtual {p1}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p3, p4

    const-string p1, "Cannot open Redis connection due invalid URI. %s"

    .line 53
    invoke-static {p1, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lredis/clients/jedis/exceptions/InvalidURIException;-><init>(Ljava/lang/String;)V

    throw p2
.end method


# virtual methods
.method public activateObject(Lorg/apache/commons/pool2/PooledObject;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/pool2/PooledObject<",
            "Lredis/clients/jedis/Jedis;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 75
    invoke-interface {p1}, Lorg/apache/commons/pool2/PooledObject;->getObject()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/BinaryJedis;

    .line 76
    invoke-virtual {p1}, Lredis/clients/jedis/BinaryJedis;->getDB()Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iget v2, p0, Lredis/clients/jedis/JedisFactory;->database:I

    int-to-long v3, v2

    cmp-long v5, v0, v3

    if-eqz v5, :cond_0

    .line 77
    invoke-virtual {p1, v2}, Lredis/clients/jedis/BinaryJedis;->select(I)Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public destroyObject(Lorg/apache/commons/pool2/PooledObject;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/pool2/PooledObject<",
            "Lredis/clients/jedis/Jedis;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 84
    invoke-interface {p1}, Lorg/apache/commons/pool2/PooledObject;->getObject()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/BinaryJedis;

    .line 85
    invoke-virtual {p1}, Lredis/clients/jedis/BinaryJedis;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 88
    :try_start_0
    invoke-virtual {p1}, Lredis/clients/jedis/BinaryJedis;->quit()Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 91
    :catch_0
    :try_start_1
    invoke-virtual {p1}, Lredis/clients/jedis/BinaryJedis;->disconnect()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_0
    return-void
.end method

.method public makeObject()Lorg/apache/commons/pool2/PooledObject;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/apache/commons/pool2/PooledObject<",
            "Lredis/clients/jedis/Jedis;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 101
    iget-object v0, p0, Lredis/clients/jedis/JedisFactory;->hostAndPort:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lredis/clients/jedis/HostAndPort;

    .line 102
    new-instance v10, Lredis/clients/jedis/Jedis;

    invoke-virtual {v0}, Lredis/clients/jedis/HostAndPort;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lredis/clients/jedis/HostAndPort;->getPort()I

    move-result v3

    iget v4, p0, Lredis/clients/jedis/JedisFactory;->connectionTimeout:I

    iget v5, p0, Lredis/clients/jedis/JedisFactory;->soTimeout:I

    iget-boolean v6, p0, Lredis/clients/jedis/JedisFactory;->ssl:Z

    iget-object v7, p0, Lredis/clients/jedis/JedisFactory;->sslSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    iget-object v8, p0, Lredis/clients/jedis/JedisFactory;->sslParameters:Ljavax/net/ssl/SSLParameters;

    iget-object v9, p0, Lredis/clients/jedis/JedisFactory;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    move-object v1, v10

    invoke-direct/range {v1 .. v9}, Lredis/clients/jedis/Jedis;-><init>(Ljava/lang/String;IIIZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    .line 106
    :try_start_0
    invoke-virtual {v10}, Lredis/clients/jedis/Jedis;->connect()V

    .line 107
    iget-object v0, p0, Lredis/clients/jedis/JedisFactory;->password:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 108
    iget-object v0, p0, Lredis/clients/jedis/JedisFactory;->password:Ljava/lang/String;

    invoke-virtual {v10, v0}, Lredis/clients/jedis/Jedis;->auth(Ljava/lang/String;)Ljava/lang/String;

    .line 110
    :cond_0
    iget v0, p0, Lredis/clients/jedis/JedisFactory;->database:I

    if-eqz v0, :cond_1

    .line 111
    iget v0, p0, Lredis/clients/jedis/JedisFactory;->database:I

    invoke-virtual {v10, v0}, Lredis/clients/jedis/Jedis;->select(I)Ljava/lang/String;

    .line 113
    :cond_1
    iget-object v0, p0, Lredis/clients/jedis/JedisFactory;->clientName:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 114
    iget-object v0, p0, Lredis/clients/jedis/JedisFactory;->clientName:Ljava/lang/String;

    invoke-virtual {v10, v0}, Lredis/clients/jedis/Jedis;->clientSetname(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Lredis/clients/jedis/exceptions/JedisException; {:try_start_0 .. :try_end_0} :catch_0

    .line 121
    :cond_2
    new-instance v0, Lorg/apache/commons/pool2/impl/DefaultPooledObject;

    invoke-direct {v0, v10}, Lorg/apache/commons/pool2/impl/DefaultPooledObject;-><init>(Ljava/lang/Object;)V

    return-object v0

    :catch_0
    move-exception v0

    .line 117
    invoke-virtual {v10}, Lredis/clients/jedis/Jedis;->close()V

    .line 118
    throw v0
.end method

.method public passivateObject(Lorg/apache/commons/pool2/PooledObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/pool2/PooledObject<",
            "Lredis/clients/jedis/Jedis;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    return-void
.end method

.method public setHostAndPort(Lredis/clients/jedis/HostAndPort;)V
    .locals 1

    .line 70
    iget-object v0, p0, Lredis/clients/jedis/JedisFactory;->hostAndPort:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public validateObject(Lorg/apache/commons/pool2/PooledObject;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/pool2/PooledObject<",
            "Lredis/clients/jedis/Jedis;",
            ">;)Z"
        }
    .end annotation

    .line 132
    invoke-interface {p1}, Lorg/apache/commons/pool2/PooledObject;->getObject()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lredis/clients/jedis/BinaryJedis;

    const/4 v0, 0x0

    .line 134
    :try_start_0
    iget-object v1, p0, Lredis/clients/jedis/JedisFactory;->hostAndPort:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lredis/clients/jedis/HostAndPort;

    .line 136
    invoke-virtual {p1}, Lredis/clients/jedis/BinaryJedis;->getClient()Lredis/clients/jedis/Client;

    move-result-object v2

    invoke-virtual {v2}, Lredis/clients/jedis/Client;->getHost()Ljava/lang/String;

    move-result-object v2

    .line 137
    invoke-virtual {p1}, Lredis/clients/jedis/BinaryJedis;->getClient()Lredis/clients/jedis/Client;

    move-result-object v3

    invoke-virtual {v3}, Lredis/clients/jedis/Client;->getPort()I

    move-result v3

    .line 139
    invoke-virtual {v1}, Lredis/clients/jedis/HostAndPort;->getHost()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 140
    invoke-virtual {v1}, Lredis/clients/jedis/HostAndPort;->getPort()I

    move-result v1

    if-ne v1, v3, :cond_0

    invoke-virtual {p1}, Lredis/clients/jedis/BinaryJedis;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 141
    invoke-virtual {p1}, Lredis/clients/jedis/BinaryJedis;->ping()Ljava/lang/String;

    move-result-object p1

    const-string v1, "PONG"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    :catch_0
    :cond_0
    return v0
.end method
