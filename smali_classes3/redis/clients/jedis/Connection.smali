.class public Lredis/clients/jedis/Connection;
.super Ljava/lang/Object;
.source "Connection.java"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field private static final EMPTY_ARGS:[[B


# instance fields
.field private broken:Z

.field private connectionTimeout:I

.field private host:Ljava/lang/String;

.field private hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

.field private inputStream:Lredis/clients/util/RedisInputStream;

.field private outputStream:Lredis/clients/util/RedisOutputStream;

.field private pipelinedCommands:I

.field private port:I

.field private soTimeout:I

.field private socket:Ljava/net/Socket;

.field private ssl:Z

.field private sslParameters:Ljavax/net/ssl/SSLParameters;

.field private sslSocketFactory:Ljavax/net/ssl/SSLSocketFactory;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [[B

    .line 26
    sput-object v0, Lredis/clients/jedis/Connection;->EMPTY_ARGS:[[B

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "localhost"

    .line 28
    iput-object v0, p0, Lredis/clients/jedis/Connection;->host:Ljava/lang/String;

    const/16 v0, 0x18eb

    .line 29
    iput v0, p0, Lredis/clients/jedis/Connection;->port:I

    const/4 v0, 0x0

    .line 33
    iput v0, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    const/16 v1, 0x7d0

    .line 34
    iput v1, p0, Lredis/clients/jedis/Connection;->connectionTimeout:I

    .line 35
    iput v1, p0, Lredis/clients/jedis/Connection;->soTimeout:I

    .line 36
    iput-boolean v0, p0, Lredis/clients/jedis/Connection;->broken:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "localhost"

    .line 28
    iput-object v0, p0, Lredis/clients/jedis/Connection;->host:Ljava/lang/String;

    const/16 v0, 0x18eb

    .line 29
    iput v0, p0, Lredis/clients/jedis/Connection;->port:I

    const/4 v0, 0x0

    .line 33
    iput v0, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    const/16 v1, 0x7d0

    .line 34
    iput v1, p0, Lredis/clients/jedis/Connection;->connectionTimeout:I

    .line 35
    iput v1, p0, Lredis/clients/jedis/Connection;->soTimeout:I

    .line 36
    iput-boolean v0, p0, Lredis/clients/jedis/Connection;->broken:Z

    .line 46
    iput-object p1, p0, Lredis/clients/jedis/Connection;->host:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 2

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "localhost"

    .line 28
    iput-object v0, p0, Lredis/clients/jedis/Connection;->host:Ljava/lang/String;

    const/16 v0, 0x18eb

    .line 29
    iput v0, p0, Lredis/clients/jedis/Connection;->port:I

    const/4 v0, 0x0

    .line 33
    iput v0, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    const/16 v1, 0x7d0

    .line 34
    iput v1, p0, Lredis/clients/jedis/Connection;->connectionTimeout:I

    .line 35
    iput v1, p0, Lredis/clients/jedis/Connection;->soTimeout:I

    .line 36
    iput-boolean v0, p0, Lredis/clients/jedis/Connection;->broken:Z

    .line 50
    iput-object p1, p0, Lredis/clients/jedis/Connection;->host:Ljava/lang/String;

    .line 51
    iput p2, p0, Lredis/clients/jedis/Connection;->port:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZ)V
    .locals 2

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "localhost"

    .line 28
    iput-object v0, p0, Lredis/clients/jedis/Connection;->host:Ljava/lang/String;

    const/16 v0, 0x18eb

    .line 29
    iput v0, p0, Lredis/clients/jedis/Connection;->port:I

    const/4 v0, 0x0

    .line 33
    iput v0, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    const/16 v1, 0x7d0

    .line 34
    iput v1, p0, Lredis/clients/jedis/Connection;->connectionTimeout:I

    .line 35
    iput v1, p0, Lredis/clients/jedis/Connection;->soTimeout:I

    .line 36
    iput-boolean v0, p0, Lredis/clients/jedis/Connection;->broken:Z

    .line 55
    iput-object p1, p0, Lredis/clients/jedis/Connection;->host:Ljava/lang/String;

    .line 56
    iput p2, p0, Lredis/clients/jedis/Connection;->port:I

    .line 57
    iput-boolean p3, p0, Lredis/clients/jedis/Connection;->ssl:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 2

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "localhost"

    .line 28
    iput-object v0, p0, Lredis/clients/jedis/Connection;->host:Ljava/lang/String;

    const/16 v0, 0x18eb

    .line 29
    iput v0, p0, Lredis/clients/jedis/Connection;->port:I

    const/4 v0, 0x0

    .line 33
    iput v0, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    const/16 v1, 0x7d0

    .line 34
    iput v1, p0, Lredis/clients/jedis/Connection;->connectionTimeout:I

    .line 35
    iput v1, p0, Lredis/clients/jedis/Connection;->soTimeout:I

    .line 36
    iput-boolean v0, p0, Lredis/clients/jedis/Connection;->broken:Z

    .line 63
    iput-object p1, p0, Lredis/clients/jedis/Connection;->host:Ljava/lang/String;

    .line 64
    iput p2, p0, Lredis/clients/jedis/Connection;->port:I

    .line 65
    iput-boolean p3, p0, Lredis/clients/jedis/Connection;->ssl:Z

    .line 66
    iput-object p4, p0, Lredis/clients/jedis/Connection;->sslSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    .line 67
    iput-object p5, p0, Lredis/clients/jedis/Connection;->sslParameters:Ljavax/net/ssl/SSLParameters;

    .line 68
    iput-object p6, p0, Lredis/clients/jedis/Connection;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 0

    .line 214
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->disconnect()V

    return-void
.end method

.method public connect()V
    .locals 6

    .line 170
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->isConnected()Z

    move-result v0

    if-nez v0, :cond_4

    const/4 v0, 0x1

    .line 172
    :try_start_0
    new-instance v1, Ljava/net/Socket;

    invoke-direct {v1}, Ljava/net/Socket;-><init>()V

    iput-object v1, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    .line 174
    iget-object v1, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    invoke-virtual {v1, v0}, Ljava/net/Socket;->setReuseAddress(Z)V

    .line 175
    iget-object v1, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    invoke-virtual {v1, v0}, Ljava/net/Socket;->setKeepAlive(Z)V

    .line 177
    iget-object v1, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    invoke-virtual {v1, v0}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    .line 179
    iget-object v1, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Ljava/net/Socket;->setSoLinger(ZI)V

    .line 184
    iget-object v1, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    new-instance v3, Ljava/net/InetSocketAddress;

    iget-object v4, p0, Lredis/clients/jedis/Connection;->host:Ljava/lang/String;

    iget v5, p0, Lredis/clients/jedis/Connection;->port:I

    invoke-direct {v3, v4, v5}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    iget v4, p0, Lredis/clients/jedis/Connection;->connectionTimeout:I

    invoke-virtual {v1, v3, v4}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 185
    iget-object v1, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    iget v3, p0, Lredis/clients/jedis/Connection;->soTimeout:I

    invoke-virtual {v1, v3}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 187
    iget-boolean v1, p0, Lredis/clients/jedis/Connection;->ssl:Z

    if-eqz v1, :cond_3

    .line 188
    iget-object v1, p0, Lredis/clients/jedis/Connection;->sslSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    if-nez v1, :cond_0

    .line 189
    invoke-static {}, Ljavax/net/ssl/SSLSocketFactory;->getDefault()Ljavax/net/SocketFactory;

    move-result-object v1

    check-cast v1, Ljavax/net/ssl/SSLSocketFactory;

    iput-object v1, p0, Lredis/clients/jedis/Connection;->sslSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    .line 191
    :cond_0
    iget-object v1, p0, Lredis/clients/jedis/Connection;->sslSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    iget-object v3, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    iget-object v4, p0, Lredis/clients/jedis/Connection;->host:Ljava/lang/String;

    iget v5, p0, Lredis/clients/jedis/Connection;->port:I

    invoke-virtual {v1, v3, v4, v5, v0}, Ljavax/net/ssl/SSLSocketFactory;->createSocket(Ljava/net/Socket;Ljava/lang/String;IZ)Ljava/net/Socket;

    move-result-object v1

    check-cast v1, Ljavax/net/ssl/SSLSocket;

    iput-object v1, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    .line 192
    iget-object v1, p0, Lredis/clients/jedis/Connection;->sslParameters:Ljavax/net/ssl/SSLParameters;

    if-eqz v1, :cond_1

    .line 193
    iget-object v1, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    check-cast v1, Ljavax/net/ssl/SSLSocket;

    iget-object v3, p0, Lredis/clients/jedis/Connection;->sslParameters:Ljavax/net/ssl/SSLParameters;

    invoke-virtual {v1, v3}, Ljavax/net/ssl/SSLSocket;->setSSLParameters(Ljavax/net/ssl/SSLParameters;)V

    .line 195
    :cond_1
    iget-object v1, p0, Lredis/clients/jedis/Connection;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lredis/clients/jedis/Connection;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    iget-object v3, p0, Lredis/clients/jedis/Connection;->host:Ljava/lang/String;

    iget-object v4, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    check-cast v4, Ljavax/net/ssl/SSLSocket;

    .line 196
    invoke-virtual {v4}, Ljavax/net/ssl/SSLSocket;->getSession()Ljavax/net/ssl/SSLSession;

    move-result-object v4

    invoke-interface {v1, v3, v4}, Ljavax/net/ssl/HostnameVerifier;->verify(Ljava/lang/String;Ljavax/net/ssl/SSLSession;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    const-string v1, "The connection to \'%s\' failed ssl/tls hostname verification."

    new-array v3, v0, [Ljava/lang/Object;

    .line 197
    iget-object v4, p0, Lredis/clients/jedis/Connection;->host:Ljava/lang/String;

    aput-object v4, v3, v2

    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 199
    new-instance v2, Lredis/clients/jedis/exceptions/JedisConnectionException;

    invoke-direct {v2, v1}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 203
    :cond_3
    :goto_0
    new-instance v1, Lredis/clients/util/RedisOutputStream;

    iget-object v2, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    invoke-virtual {v2}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Lredis/clients/util/RedisOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v1, p0, Lredis/clients/jedis/Connection;->outputStream:Lredis/clients/util/RedisOutputStream;

    .line 204
    new-instance v1, Lredis/clients/util/RedisInputStream;

    iget-object v2, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    invoke-virtual {v2}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Lredis/clients/util/RedisInputStream;-><init>(Ljava/io/InputStream;)V

    iput-object v1, p0, Lredis/clients/jedis/Connection;->inputStream:Lredis/clients/util/RedisInputStream;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 206
    iput-boolean v0, p0, Lredis/clients/jedis/Connection;->broken:Z

    .line 207
    new-instance v0, Lredis/clients/jedis/exceptions/JedisConnectionException;

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_4
    :goto_1
    return-void
.end method

.method public disconnect()V
    .locals 2

    .line 218
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 220
    :try_start_0
    iget-object v0, p0, Lredis/clients/jedis/Connection;->outputStream:Lredis/clients/util/RedisOutputStream;

    invoke-virtual {v0}, Lredis/clients/util/RedisOutputStream;->flush()V

    .line 221
    iget-object v0, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 226
    iget-object v0, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    invoke-static {v0}, Lredis/clients/util/IOUtils;->closeQuietly(Ljava/net/Socket;)V

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x1

    .line 223
    :try_start_1
    iput-boolean v1, p0, Lredis/clients/jedis/Connection;->broken:Z

    .line 224
    new-instance v1, Lredis/clients/jedis/exceptions/JedisConnectionException;

    invoke-direct {v1, v0}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/Throwable;)V

    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 226
    :goto_0
    iget-object v1, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    invoke-static {v1}, Lredis/clients/util/IOUtils;->closeQuietly(Ljava/net/Socket;)V

    throw v0

    :cond_0
    :goto_1
    return-void
.end method

.method protected flush()V
    .locals 2

    .line 331
    :try_start_0
    iget-object v0, p0, Lredis/clients/jedis/Connection;->outputStream:Lredis/clients/util/RedisOutputStream;

    invoke-virtual {v0}, Lredis/clients/util/RedisOutputStream;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x1

    .line 333
    iput-boolean v1, p0, Lredis/clients/jedis/Connection;->broken:Z

    .line 334
    new-instance v1, Lredis/clients/jedis/exceptions/JedisConnectionException;

    invoke-direct {v1, v0}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public getAll()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 302
    invoke-virtual {p0, v0}, Lredis/clients/jedis/Connection;->getAll(I)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getAll(I)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 306
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 307
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->flush()V

    .line 308
    :goto_0
    iget v1, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    if-le v1, p1, :cond_0

    .line 310
    :try_start_0
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->readProtocolWithCheckingBroken()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lredis/clients/jedis/exceptions/JedisDataException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 312
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 314
    :goto_1
    iget v1, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public getBinaryBulkReply()[B
    .locals 1

    .line 257
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->flush()V

    .line 258
    iget v0, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    .line 259
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->readProtocolWithCheckingBroken()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    check-cast v0, [B

    return-object v0
.end method

.method public getBinaryMultiBulkReply()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 274
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->flush()V

    .line 275
    iget v0, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    .line 276
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->readProtocolWithCheckingBroken()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public getBulkReply()Ljava/lang/String;
    .locals 1

    .line 248
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->getBinaryBulkReply()[B

    move-result-object v0

    if-eqz v0, :cond_0

    .line 250
    invoke-static {v0}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getConnectionTimeout()I
    .locals 1

    .line 76
    iget v0, p0, Lredis/clients/jedis/Connection;->connectionTimeout:I

    return v0
.end method

.method public getHost()Ljava/lang/String;
    .locals 1

    .line 154
    iget-object v0, p0, Lredis/clients/jedis/Connection;->host:Ljava/lang/String;

    return-object v0
.end method

.method public getIntegerMultiBulkReply()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 296
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->flush()V

    .line 297
    iget v0, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    .line 298
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->readProtocolWithCheckingBroken()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public getIntegerReply()Ljava/lang/Long;
    .locals 1

    .line 263
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->flush()V

    .line 264
    iget v0, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    .line 265
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->readProtocolWithCheckingBroken()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    return-object v0
.end method

.method public getMultiBulkReply()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 269
    sget-object v0, Lredis/clients/jedis/BuilderFactory;->STRING_LIST:Lredis/clients/jedis/Builder;

    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lredis/clients/jedis/Builder;->build(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public getObjectMultiBulkReply()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 289
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->flush()V

    .line 290
    iget v0, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    .line 291
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->getRawObjectMultiBulkReply()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getOne()Ljava/lang/Object;
    .locals 1

    .line 320
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->flush()V

    .line 321
    iget v0, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    .line 322
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->readProtocolWithCheckingBroken()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getPort()I
    .locals 1

    .line 162
    iget v0, p0, Lredis/clients/jedis/Connection;->port:I

    return v0
.end method

.method public getRawObjectMultiBulkReply()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 285
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->readProtocolWithCheckingBroken()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public getSoTimeout()I
    .locals 1

    .line 80
    iget v0, p0, Lredis/clients/jedis/Connection;->soTimeout:I

    return v0
.end method

.method public getSocket()Ljava/net/Socket;
    .locals 1

    .line 72
    iget-object v0, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    return-object v0
.end method

.method public getStatusCodeReply()Ljava/lang/String;
    .locals 1

    .line 237
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->flush()V

    .line 238
    iget v0, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    .line 239
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->readProtocolWithCheckingBroken()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    check-cast v0, [B

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 243
    :cond_0
    invoke-static {v0}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isBroken()Z
    .locals 1

    .line 326
    iget-boolean v0, p0, Lredis/clients/jedis/Connection;->broken:Z

    return v0
.end method

.method public isConnected()Z
    .locals 1

    .line 232
    iget-object v0, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/net/Socket;->isBound()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    .line 233
    invoke-virtual {v0}, Ljava/net/Socket;->isInputShutdown()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->isOutputShutdown()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected readProtocolWithCheckingBroken()Ljava/lang/Object;
    .locals 2

    .line 340
    :try_start_0
    iget-object v0, p0, Lredis/clients/jedis/Connection;->inputStream:Lredis/clients/util/RedisInputStream;

    invoke-static {v0}, Lredis/clients/jedis/Protocol;->read(Lredis/clients/util/RedisInputStream;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Lredis/clients/jedis/exceptions/JedisConnectionException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    const/4 v1, 0x1

    .line 342
    iput-boolean v1, p0, Lredis/clients/jedis/Connection;->broken:Z

    .line 343
    throw v0
.end method

.method public resetPipelinedCount()V
    .locals 1

    const/4 v0, 0x0

    .line 280
    iput v0, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    return-void
.end method

.method public rollbackTimeout()V
    .locals 2

    .line 105
    :try_start_0
    iget-object v0, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    iget v1, p0, Lredis/clients/jedis/Connection;->soTimeout:I

    invoke-virtual {v0, v1}, Ljava/net/Socket;->setSoTimeout(I)V
    :try_end_0
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x1

    .line 107
    iput-boolean v1, p0, Lredis/clients/jedis/Connection;->broken:Z

    .line 108
    new-instance v1, Lredis/clients/jedis/exceptions/JedisConnectionException;

    invoke-direct {v1, v0}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method protected sendCommand(Lredis/clients/jedis/Protocol$Command;)Lredis/clients/jedis/Connection;
    .locals 1

    .line 121
    sget-object v0, Lredis/clients/jedis/Connection;->EMPTY_ARGS:[[B

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Connection;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    move-result-object p1

    return-object p1
.end method

.method protected varargs sendCommand(Lredis/clients/jedis/Protocol$Command;[Ljava/lang/String;)Lredis/clients/jedis/Connection;
    .locals 3

    .line 113
    array-length v0, p2

    new-array v0, v0, [[B

    const/4 v1, 0x0

    .line 114
    :goto_0
    array-length v2, p2

    if-ge v1, v2, :cond_0

    .line 115
    aget-object v2, p2, v1

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 117
    :cond_0
    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/Connection;->sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;

    move-result-object p1

    return-object p1
.end method

.method protected varargs sendCommand(Lredis/clients/jedis/Protocol$Command;[[B)Lredis/clients/jedis/Connection;
    .locals 3

    const/4 v0, 0x1

    .line 126
    :try_start_0
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->connect()V

    .line 127
    iget-object v1, p0, Lredis/clients/jedis/Connection;->outputStream:Lredis/clients/util/RedisOutputStream;

    invoke-static {v1, p1, p2}, Lredis/clients/jedis/Protocol;->sendCommand(Lredis/clients/util/RedisOutputStream;Lredis/clients/jedis/Protocol$Command;[[B)V

    .line 128
    iget p1, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I

    add-int/2addr p1, v0

    iput p1, p0, Lredis/clients/jedis/Connection;->pipelinedCommands:I
    :try_end_0
    .catch Lredis/clients/jedis/exceptions/JedisConnectionException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p1

    .line 136
    :try_start_1
    iget-object p2, p0, Lredis/clients/jedis/Connection;->inputStream:Lredis/clients/util/RedisInputStream;

    invoke-static {p2}, Lredis/clients/jedis/Protocol;->readErrorLineIfPossible(Lredis/clients/util/RedisInputStream;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 137
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 138
    new-instance v1, Lredis/clients/jedis/exceptions/JedisConnectionException;

    invoke-virtual {p1}, Lredis/clients/jedis/exceptions/JedisConnectionException;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    invoke-direct {v1, p2, v2}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object p1, v1

    .line 148
    :catch_1
    :cond_0
    iput-boolean v0, p0, Lredis/clients/jedis/Connection;->broken:Z

    .line 149
    throw p1
.end method

.method public setConnectionTimeout(I)V
    .locals 0

    .line 84
    iput p1, p0, Lredis/clients/jedis/Connection;->connectionTimeout:I

    return-void
.end method

.method public setHost(Ljava/lang/String;)V
    .locals 0

    .line 158
    iput-object p1, p0, Lredis/clients/jedis/Connection;->host:Ljava/lang/String;

    return-void
.end method

.method public setPort(I)V
    .locals 0

    .line 166
    iput p1, p0, Lredis/clients/jedis/Connection;->port:I

    return-void
.end method

.method public setSoTimeout(I)V
    .locals 0

    .line 88
    iput p1, p0, Lredis/clients/jedis/Connection;->soTimeout:I

    return-void
.end method

.method public setTimeoutInfinite()V
    .locals 2

    .line 93
    :try_start_0
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    .line 94
    invoke-virtual {p0}, Lredis/clients/jedis/Connection;->connect()V

    .line 96
    :cond_0
    iget-object v0, p0, Lredis/clients/jedis/Connection;->socket:Ljava/net/Socket;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/net/Socket;->setSoTimeout(I)V
    :try_end_0
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x1

    .line 98
    iput-boolean v1, p0, Lredis/clients/jedis/Connection;->broken:Z

    .line 99
    new-instance v1, Lredis/clients/jedis/exceptions/JedisConnectionException;

    invoke-direct {v1, v0}, Lredis/clients/jedis/exceptions/JedisConnectionException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method
