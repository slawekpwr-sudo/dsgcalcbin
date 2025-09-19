.class public Lorg/apache/ftpserver/impl/IODataConnectionFactory;
.super Ljava/lang/Object;
.source "IODataConnectionFactory.java"

# interfaces
.implements Lorg/apache/ftpserver/impl/ServerDataConnectionFactory;


# instance fields
.field private final LOG:Lorg/slf4j/Logger;

.field address:Ljava/net/InetAddress;

.field private dataSoc:Ljava/net/Socket;

.field private isZip:Z

.field passive:Z

.field port:I

.field requestTime:J

.field secure:Z

.field servSoc:Ljava/net/ServerSocket;

.field private serverContext:Lorg/apache/ftpserver/impl/FtpServerContext;

.field serverControlAddress:Ljava/net/InetAddress;

.field session:Lorg/apache/ftpserver/impl/FtpIoSession;


# direct methods
.method public constructor <init>(Lorg/apache/ftpserver/impl/FtpServerContext;Lorg/apache/ftpserver/impl/FtpIoSession;)V
    .locals 3

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    const-class v0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;

    .line 52
    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->LOG:Lorg/slf4j/Logger;

    const/4 v0, 0x0

    .line 62
    iput v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->port:I

    const-wide/16 v1, 0x0

    .line 64
    iput-wide v1, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->requestTime:J

    .line 66
    iput-boolean v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->passive:Z

    .line 68
    iput-boolean v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->secure:Z

    .line 70
    iput-boolean v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->isZip:Z

    .line 78
    iput-object p2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->session:Lorg/apache/ftpserver/impl/FtpIoSession;

    .line 79
    iput-object p1, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->serverContext:Lorg/apache/ftpserver/impl/FtpServerContext;

    if-eqz p2, :cond_0

    .line 80
    invoke-virtual {p2}, Lorg/apache/ftpserver/impl/FtpIoSession;->getListener()Lorg/apache/ftpserver/listener/Listener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 81
    invoke-virtual {p2}, Lorg/apache/ftpserver/impl/FtpIoSession;->getListener()Lorg/apache/ftpserver/listener/Listener;

    move-result-object p1

    invoke-interface {p1}, Lorg/apache/ftpserver/listener/Listener;->getDataConnectionConfiguration()Lorg/apache/ftpserver/DataConnectionConfiguration;

    move-result-object p1

    invoke-interface {p1}, Lorg/apache/ftpserver/DataConnectionConfiguration;->isImplicitSsl()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 82
    iput-boolean p1, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->secure:Z

    :cond_0
    return-void
.end method

.method private declared-synchronized createDataSocket()Ljava/net/Socket;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    const/4 v0, 0x0

    .line 266
    :try_start_0
    iput-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->dataSoc:Ljava/net/Socket;

    .line 267
    iget-object v1, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->session:Lorg/apache/ftpserver/impl/FtpIoSession;

    invoke-virtual {v1}, Lorg/apache/ftpserver/impl/FtpIoSession;->getListener()Lorg/apache/ftpserver/listener/Listener;

    move-result-object v1

    .line 268
    invoke-interface {v1}, Lorg/apache/ftpserver/listener/Listener;->getDataConnectionConfiguration()Lorg/apache/ftpserver/DataConnectionConfiguration;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 270
    :try_start_1
    iget-boolean v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->passive:Z

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_4

    .line 271
    iget-boolean v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->secure:Z

    if-eqz v0, :cond_2

    .line 272
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->LOG:Lorg/slf4j/Logger;

    const-string v2, "Opening secure active data connection"

    invoke-interface {v0, v2}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    .line 273
    invoke-direct {p0}, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->getSslConfiguration()Lorg/apache/ftpserver/ssl/SslConfiguration;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 280
    invoke-interface {v0}, Lorg/apache/ftpserver/ssl/SslConfiguration;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v2

    .line 283
    invoke-virtual {v2}, Ljavax/net/ssl/SSLSocketFactory;->createSocket()Ljava/net/Socket;

    move-result-object v2

    check-cast v2, Ljavax/net/ssl/SSLSocket;

    .line 284
    invoke-virtual {v2, v3}, Ljavax/net/ssl/SSLSocket;->setUseClientMode(Z)V

    .line 287
    invoke-interface {v0}, Lorg/apache/ftpserver/ssl/SslConfiguration;->getEnabledCipherSuites()[Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 288
    invoke-interface {v0}, Lorg/apache/ftpserver/ssl/SslConfiguration;->getEnabledCipherSuites()[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljavax/net/ssl/SSLSocket;->setEnabledCipherSuites([Ljava/lang/String;)V

    .line 290
    :cond_0
    iput-object v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->dataSoc:Ljava/net/Socket;

    goto :goto_0

    .line 275
    :cond_1
    new-instance v0, Lorg/apache/ftpserver/ftplet/FtpException;

    const-string v1, "Data connection SSL not configured"

    invoke-direct {v0, v1}, Lorg/apache/ftpserver/ftplet/FtpException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 292
    :cond_2
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->LOG:Lorg/slf4j/Logger;

    const-string v2, "Opening active data connection"

    invoke-interface {v0, v2}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    .line 293
    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    iput-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->dataSoc:Ljava/net/Socket;

    .line 296
    :goto_0
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->dataSoc:Ljava/net/Socket;

    invoke-virtual {v0, v4}, Ljava/net/Socket;->setReuseAddress(Z)V

    .line 299
    invoke-interface {v1}, Lorg/apache/ftpserver/DataConnectionConfiguration;->getActiveLocalAddress()Ljava/lang/String;

    move-result-object v0

    .line 298
    invoke-direct {p0, v0}, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->resolveAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    if-nez v0, :cond_3

    .line 303
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->session:Lorg/apache/ftpserver/impl/FtpIoSession;

    invoke-virtual {v0}, Lorg/apache/ftpserver/impl/FtpIoSession;->getLocalAddress()Ljava/net/SocketAddress;

    move-result-object v0

    check-cast v0, Ljava/net/InetSocketAddress;

    invoke-virtual {v0}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    .line 306
    :cond_3
    new-instance v2, Ljava/net/InetSocketAddress;

    invoke-interface {v1}, Lorg/apache/ftpserver/DataConnectionConfiguration;->getActiveLocalPort()I

    move-result v3

    invoke-direct {v2, v0, v3}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    .line 308
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->LOG:Lorg/slf4j/Logger;

    const-string v3, "Binding active data connection to {}"

    invoke-interface {v0, v3, v2}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Object;)V

    .line 309
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->dataSoc:Ljava/net/Socket;

    invoke-virtual {v0, v2}, Ljava/net/Socket;->bind(Ljava/net/SocketAddress;)V

    .line 311
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->dataSoc:Ljava/net/Socket;

    new-instance v2, Ljava/net/InetSocketAddress;

    iget-object v3, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->address:Ljava/net/InetAddress;

    iget v4, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->port:I

    invoke-direct {v2, v3, v4}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {v0, v2}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;)V

    goto/16 :goto_3

    .line 314
    :cond_4
    iget-boolean v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->secure:Z

    if-eqz v2, :cond_9

    .line 315
    iget-object v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->LOG:Lorg/slf4j/Logger;

    const-string v5, "Opening secure passive data connection"

    invoke-interface {v2, v5}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    .line 320
    invoke-direct {p0}, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->getSslConfiguration()Lorg/apache/ftpserver/ssl/SslConfiguration;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 328
    invoke-interface {v2}, Lorg/apache/ftpserver/ssl/SslConfiguration;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v5

    .line 330
    iget-object v6, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->servSoc:Ljava/net/ServerSocket;

    invoke-virtual {v6}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v6

    .line 334
    invoke-virtual {v6}, Ljava/net/Socket;->getInetAddress()Ljava/net/InetAddress;

    move-result-object v7

    invoke-virtual {v7}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v7

    .line 335
    invoke-virtual {v6}, Ljava/net/Socket;->getPort()I

    move-result v8

    .line 333
    invoke-virtual {v5, v6, v7, v8, v4}, Ljavax/net/ssl/SSLSocketFactory;->createSocket(Ljava/net/Socket;Ljava/lang/String;IZ)Ljava/net/Socket;

    move-result-object v5

    check-cast v5, Ljavax/net/ssl/SSLSocket;

    .line 336
    invoke-virtual {v5, v3}, Ljavax/net/ssl/SSLSocket;->setUseClientMode(Z)V

    .line 339
    invoke-interface {v2}, Lorg/apache/ftpserver/ssl/SslConfiguration;->getClientAuth()Lorg/apache/ftpserver/ssl/ClientAuth;

    move-result-object v3

    sget-object v6, Lorg/apache/ftpserver/ssl/ClientAuth;->NEED:Lorg/apache/ftpserver/ssl/ClientAuth;

    if-ne v3, v6, :cond_5

    .line 340
    invoke-virtual {v5, v4}, Ljavax/net/ssl/SSLSocket;->setNeedClientAuth(Z)V

    goto :goto_1

    .line 341
    :cond_5
    invoke-interface {v2}, Lorg/apache/ftpserver/ssl/SslConfiguration;->getClientAuth()Lorg/apache/ftpserver/ssl/ClientAuth;

    move-result-object v3

    sget-object v6, Lorg/apache/ftpserver/ssl/ClientAuth;->WANT:Lorg/apache/ftpserver/ssl/ClientAuth;

    if-ne v3, v6, :cond_6

    .line 342
    invoke-virtual {v5, v4}, Ljavax/net/ssl/SSLSocket;->setWantClientAuth(Z)V

    .line 345
    :cond_6
    :goto_1
    invoke-interface {v2}, Lorg/apache/ftpserver/ssl/SslConfiguration;->getEnabledCipherSuites()[Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 347
    invoke-interface {v2}, Lorg/apache/ftpserver/ssl/SslConfiguration;->getEnabledCipherSuites()[Ljava/lang/String;

    move-result-object v2

    .line 346
    invoke-virtual {v5, v2}, Ljavax/net/ssl/SSLSocket;->setEnabledCipherSuites([Ljava/lang/String;)V

    .line 350
    :cond_7
    iput-object v5, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->dataSoc:Ljava/net/Socket;

    goto :goto_2

    .line 324
    :cond_8
    new-instance v0, Lorg/apache/ftpserver/ftplet/FtpException;

    const-string v1, "Data connection SSL not configured"

    invoke-direct {v0, v1}, Lorg/apache/ftpserver/ftplet/FtpException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 352
    :cond_9
    iget-object v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->LOG:Lorg/slf4j/Logger;

    const-string v3, "Opening passive data connection"

    invoke-interface {v2, v3}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    .line 354
    iget-object v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->servSoc:Ljava/net/ServerSocket;

    invoke-virtual {v2}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v2

    iput-object v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->dataSoc:Ljava/net/Socket;

    .line 357
    :goto_2
    invoke-interface {v1}, Lorg/apache/ftpserver/DataConnectionConfiguration;->isPassiveIpCheck()Z

    move-result v2

    if-eqz v2, :cond_a

    .line 360
    iget-object v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->session:Lorg/apache/ftpserver/impl/FtpIoSession;

    invoke-virtual {v2}, Lorg/apache/ftpserver/impl/FtpIoSession;->getRemoteAddress()Ljava/net/SocketAddress;

    move-result-object v2

    check-cast v2, Ljava/net/InetSocketAddress;

    invoke-virtual {v2}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v2

    .line 361
    iget-object v3, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->dataSoc:Ljava/net/Socket;

    invoke-virtual {v3}, Ljava/net/Socket;->getInetAddress()Ljava/net/InetAddress;

    move-result-object v3

    .line 362
    invoke-virtual {v3, v2}, Ljava/net/InetAddress;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a

    .line 363
    iget-object v1, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->LOG:Lorg/slf4j/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Passive IP Check failed. Closing data connection from "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " as it does not match the expected address "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    .line 367
    invoke-virtual {p0}, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->closeDataConnection()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 368
    monitor-exit p0

    return-object v0

    .line 372
    :cond_a
    :try_start_2
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->session:Lorg/apache/ftpserver/impl/FtpIoSession;

    invoke-virtual {v0}, Lorg/apache/ftpserver/impl/FtpIoSession;->getListener()Lorg/apache/ftpserver/listener/Listener;

    move-result-object v0

    .line 373
    invoke-interface {v0}, Lorg/apache/ftpserver/listener/Listener;->getDataConnectionConfiguration()Lorg/apache/ftpserver/DataConnectionConfiguration;

    move-result-object v0

    .line 375
    iget-object v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->dataSoc:Ljava/net/Socket;

    invoke-interface {v0}, Lorg/apache/ftpserver/DataConnectionConfiguration;->getIdleTime()I

    move-result v0

    mul-int/lit16 v0, v0, 0x3e8

    invoke-virtual {v2, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 376
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->LOG:Lorg/slf4j/Logger;

    const-string v2, "Passive data connection opened"

    invoke-interface {v0, v2}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 383
    :goto_3
    :try_start_3
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->dataSoc:Ljava/net/Socket;

    invoke-interface {v1}, Lorg/apache/ftpserver/DataConnectionConfiguration;->getIdleTime()I

    move-result v1

    mul-int/lit16 v1, v1, 0x3e8

    invoke-virtual {v0, v1}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 388
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->dataSoc:Ljava/net/Socket;

    instance-of v0, v0, Ljavax/net/ssl/SSLSocket;

    if-eqz v0, :cond_b

    .line 389
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->dataSoc:Ljava/net/Socket;

    check-cast v0, Ljavax/net/ssl/SSLSocket;

    invoke-virtual {v0}, Ljavax/net/ssl/SSLSocket;->startHandshake()V

    .line 392
    :cond_b
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->dataSoc:Ljava/net/Socket;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object v0

    :catch_0
    move-exception v0

    .line 379
    :try_start_4
    invoke-virtual {p0}, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->closeDataConnection()V

    .line 380
    iget-object v1, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->LOG:Lorg/slf4j/Logger;

    const-string v2, "FtpDataConnection.getDataSocket()"

    invoke-interface {v1, v2, v0}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 381
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private getSslConfiguration()Lorg/apache/ftpserver/ssl/SslConfiguration;
    .locals 1

    .line 142
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->session:Lorg/apache/ftpserver/impl/FtpIoSession;

    invoke-virtual {v0}, Lorg/apache/ftpserver/impl/FtpIoSession;->getListener()Lorg/apache/ftpserver/listener/Listener;

    move-result-object v0

    .line 143
    invoke-interface {v0}, Lorg/apache/ftpserver/listener/Listener;->getDataConnectionConfiguration()Lorg/apache/ftpserver/DataConnectionConfiguration;

    move-result-object v0

    .line 145
    invoke-interface {v0}, Lorg/apache/ftpserver/DataConnectionConfiguration;->getSslConfiguration()Lorg/apache/ftpserver/ssl/SslConfiguration;

    move-result-object v0

    if-nez v0, :cond_0

    .line 149
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->session:Lorg/apache/ftpserver/impl/FtpIoSession;

    invoke-virtual {v0}, Lorg/apache/ftpserver/impl/FtpIoSession;->getListener()Lorg/apache/ftpserver/listener/Listener;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/ftpserver/listener/Listener;->getSslConfiguration()Lorg/apache/ftpserver/ssl/SslConfiguration;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method private resolveAddress(Ljava/lang/String;)Ljava/net/InetAddress;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/ftpserver/DataConnectionException;
        }
    .end annotation

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 405
    :cond_0
    :try_start_0
    invoke-static {p1}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object p1
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 407
    new-instance v0, Lorg/apache/ftpserver/DataConnectionException;

    const-string v1, "Failed to resolve address"

    invoke-direct {v0, v1, p1}, Lorg/apache/ftpserver/DataConnectionException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method public declared-synchronized closeDataConnection()V
    .locals 4

    monitor-enter p0

    .line 93
    :try_start_0
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->dataSoc:Ljava/net/Socket;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 95
    :try_start_1
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->dataSoc:Ljava/net/Socket;

    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 97
    :try_start_2
    iget-object v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->LOG:Lorg/slf4j/Logger;

    const-string v3, "FtpDataConnection.closeDataSocket()"

    invoke-interface {v2, v3, v0}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 99
    :goto_0
    iput-object v1, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->dataSoc:Ljava/net/Socket;

    .line 103
    :cond_0
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->servSoc:Ljava/net/ServerSocket;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_2

    .line 105
    :try_start_3
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->servSoc:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :catch_1
    move-exception v0

    .line 107
    :try_start_4
    iget-object v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->LOG:Lorg/slf4j/Logger;

    const-string v3, "FtpDataConnection.closeDataSocket()"

    invoke-interface {v2, v3, v0}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 110
    :goto_1
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->session:Lorg/apache/ftpserver/impl/FtpIoSession;

    if-eqz v0, :cond_1

    .line 111
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->session:Lorg/apache/ftpserver/impl/FtpIoSession;

    invoke-virtual {v0}, Lorg/apache/ftpserver/impl/FtpIoSession;->getListener()Lorg/apache/ftpserver/listener/Listener;

    move-result-object v0

    .line 112
    invoke-interface {v0}, Lorg/apache/ftpserver/listener/Listener;->getDataConnectionConfiguration()Lorg/apache/ftpserver/DataConnectionConfiguration;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 114
    iget v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->port:I

    invoke-interface {v0, v2}, Lorg/apache/ftpserver/DataConnectionConfiguration;->releasePassivePort(I)V

    .line 118
    :cond_1
    iput-object v1, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->servSoc:Ljava/net/ServerSocket;

    :cond_2
    const-wide/16 v0, 0x0

    .line 122
    iput-wide v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->requestTime:J
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 123
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public dispose()V
    .locals 0

    .line 478
    invoke-virtual {p0}, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->closeDataConnection()V

    return-void
.end method

.method public getInetAddress()Ljava/net/InetAddress;
    .locals 1

    .line 239
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->address:Ljava/net/InetAddress;

    return-object v0
.end method

.method public getPort()I
    .locals 1

    .line 248
    iget v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->port:I

    return v0
.end method

.method public declared-synchronized initActiveDataConnection(Ljava/net/InetSocketAddress;)V
    .locals 2

    monitor-enter p0

    .line 132
    :try_start_0
    invoke-virtual {p0}, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->closeDataConnection()V

    const/4 v0, 0x0

    .line 135
    iput-boolean v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->passive:Z

    .line 136
    invoke-virtual {p1}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->address:Ljava/net/InetAddress;

    .line 137
    invoke-virtual {p1}, Ljava/net/InetSocketAddress;->getPort()I

    move-result p1

    iput p1, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->port:I

    .line 138
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->requestTime:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 139
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized initPassiveDataConnection()Ljava/net/InetSocketAddress;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/ftpserver/DataConnectionException;
        }
    .end annotation

    monitor-enter p0

    .line 160
    :try_start_0
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->LOG:Lorg/slf4j/Logger;

    const-string v1, "Initiating passive data connection"

    invoke-interface {v0, v1}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    .line 162
    invoke-virtual {p0}, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->closeDataConnection()V

    .line 165
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->session:Lorg/apache/ftpserver/impl/FtpIoSession;

    invoke-virtual {v0}, Lorg/apache/ftpserver/impl/FtpIoSession;->getListener()Lorg/apache/ftpserver/listener/Listener;

    move-result-object v0

    .line 166
    invoke-interface {v0}, Lorg/apache/ftpserver/listener/Listener;->getDataConnectionConfiguration()Lorg/apache/ftpserver/DataConnectionConfiguration;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/ftpserver/DataConnectionConfiguration;->requestPassivePort()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_3

    .line 175
    :try_start_1
    iget-object v1, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->session:Lorg/apache/ftpserver/impl/FtpIoSession;

    invoke-virtual {v1}, Lorg/apache/ftpserver/impl/FtpIoSession;->getListener()Lorg/apache/ftpserver/listener/Listener;

    move-result-object v1

    .line 176
    invoke-interface {v1}, Lorg/apache/ftpserver/listener/Listener;->getDataConnectionConfiguration()Lorg/apache/ftpserver/DataConnectionConfiguration;

    move-result-object v1

    .line 178
    invoke-interface {v1}, Lorg/apache/ftpserver/DataConnectionConfiguration;->getPassiveAddress()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    .line 181
    iget-object v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->serverControlAddress:Ljava/net/InetAddress;

    iput-object v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->address:Ljava/net/InetAddress;

    goto :goto_0

    .line 183
    :cond_0
    invoke-interface {v1}, Lorg/apache/ftpserver/DataConnectionConfiguration;->getPassiveAddress()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->resolveAddress(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2

    iput-object v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->address:Ljava/net/InetAddress;

    .line 186
    :goto_0
    iget-boolean v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->secure:Z

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 187
    iget-object v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->LOG:Lorg/slf4j/Logger;

    const-string v4, "Opening SSL passive data connection on address \"{}\" and port {}"

    iget-object v5, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->address:Ljava/net/InetAddress;

    .line 190
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 188
    invoke-interface {v2, v4, v5, v6}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 191
    invoke-direct {p0}, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->getSslConfiguration()Lorg/apache/ftpserver/ssl/SslConfiguration;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 201
    new-instance v2, Ljava/net/ServerSocket;

    iget-object v4, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->address:Ljava/net/InetAddress;

    invoke-direct {v2, v0, v3, v4}, Ljava/net/ServerSocket;-><init>(IILjava/net/InetAddress;)V

    iput-object v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->servSoc:Ljava/net/ServerSocket;

    .line 202
    iget-object v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->LOG:Lorg/slf4j/Logger;

    const-string v3, "SSL Passive data connection created on address \"{}\" and port {}"

    iget-object v4, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->address:Ljava/net/InetAddress;

    .line 205
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 203
    invoke-interface {v2, v3, v4, v0}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_1

    .line 193
    :cond_1
    new-instance v0, Lorg/apache/ftpserver/DataConnectionException;

    const-string v1, "Data connection SSL required but not configured."

    invoke-direct {v0, v1}, Lorg/apache/ftpserver/DataConnectionException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 207
    :cond_2
    iget-object v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->LOG:Lorg/slf4j/Logger;

    const-string v4, "Opening passive data connection on address \"{}\" and port {}"

    iget-object v5, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->address:Ljava/net/InetAddress;

    .line 210
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 208
    invoke-interface {v2, v4, v5, v6}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 211
    new-instance v2, Ljava/net/ServerSocket;

    iget-object v4, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->address:Ljava/net/InetAddress;

    invoke-direct {v2, v0, v3, v4}, Ljava/net/ServerSocket;-><init>(IILjava/net/InetAddress;)V

    iput-object v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->servSoc:Ljava/net/ServerSocket;

    .line 212
    iget-object v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->LOG:Lorg/slf4j/Logger;

    const-string v3, "Passive data connection created on address \"{}\" and port {}"

    iget-object v4, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->address:Ljava/net/InetAddress;

    .line 215
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 213
    invoke-interface {v2, v3, v4, v0}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 217
    :goto_1
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->servSoc:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v0

    iput v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->port:I

    .line 218
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->servSoc:Ljava/net/ServerSocket;

    invoke-interface {v1}, Lorg/apache/ftpserver/DataConnectionConfiguration;->getIdleTime()I

    move-result v1

    mul-int/lit16 v1, v1, 0x3e8

    invoke-virtual {v0, v1}, Ljava/net/ServerSocket;->setSoTimeout(I)V

    const/4 v0, 0x1

    .line 221
    iput-boolean v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->passive:Z

    .line 222
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->requestTime:J

    .line 224
    new-instance v0, Ljava/net/InetSocketAddress;

    iget-object v1, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->address:Ljava/net/InetAddress;

    iget v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->port:I

    invoke-direct {v0, v1, v2}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    :catch_0
    move-exception v0

    .line 226
    :try_start_2
    invoke-virtual {p0}, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->closeDataConnection()V

    .line 227
    new-instance v1, Lorg/apache/ftpserver/DataConnectionException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to initate passive data connection: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 229
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/apache/ftpserver/DataConnectionException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :cond_3
    const/4 v0, 0x0

    .line 168
    iput-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->servSoc:Ljava/net/ServerSocket;

    .line 169
    new-instance v0, Lorg/apache/ftpserver/DataConnectionException;

    const-string v1, "Cannot find an available passive port."

    invoke-direct {v0, v1}, Lorg/apache/ftpserver/DataConnectionException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public isSecure()Z
    .locals 1

    .line 418
    iget-boolean v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->secure:Z

    return v0
.end method

.method public declared-synchronized isTimeout(J)Z
    .locals 6

    monitor-enter p0

    .line 450
    :try_start_0
    iget-wide v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->requestTime:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    cmp-long v5, v0, v2

    if-nez v5, :cond_0

    .line 451
    monitor-exit p0

    return v4

    .line 455
    :cond_0
    :try_start_1
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->dataSoc:Ljava/net/Socket;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_1

    .line 456
    monitor-exit p0

    return v4

    .line 460
    :cond_1
    :try_start_2
    iget-object v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->session:Lorg/apache/ftpserver/impl/FtpIoSession;

    invoke-virtual {v0}, Lorg/apache/ftpserver/impl/FtpIoSession;->getListener()Lorg/apache/ftpserver/listener/Listener;

    move-result-object v0

    .line 461
    invoke-interface {v0}, Lorg/apache/ftpserver/listener/Listener;->getDataConnectionConfiguration()Lorg/apache/ftpserver/DataConnectionConfiguration;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/ftpserver/DataConnectionConfiguration;->getIdleTime()I

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    mul-int/lit16 v0, v0, 0x3e8

    if-nez v0, :cond_2

    .line 463
    monitor-exit p0

    return v4

    .line 467
    :cond_2
    :try_start_3
    iget-wide v1, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->requestTime:J
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    sub-long/2addr p1, v1

    int-to-long v0, v0

    cmp-long v2, p1, v0

    if-gez v2, :cond_3

    .line 468
    monitor-exit p0

    return v4

    :cond_3
    const/4 p1, 0x1

    .line 471
    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public isZipMode()Z
    .locals 1

    .line 434
    iget-boolean v0, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->isZip:Z

    return v0
.end method

.method public openConnection()Lorg/apache/ftpserver/ftplet/DataConnection;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 257
    new-instance v0, Lorg/apache/ftpserver/impl/IODataConnection;

    invoke-direct {p0}, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->createDataSocket()Ljava/net/Socket;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->session:Lorg/apache/ftpserver/impl/FtpIoSession;

    invoke-direct {v0, v1, v2, p0}, Lorg/apache/ftpserver/impl/IODataConnection;-><init>(Ljava/net/Socket;Lorg/apache/ftpserver/impl/FtpIoSession;Lorg/apache/ftpserver/impl/ServerDataConnectionFactory;)V

    return-object v0
.end method

.method public setSecure(Z)V
    .locals 0

    .line 425
    iput-boolean p1, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->secure:Z

    return-void
.end method

.method public setServerControlAddress(Ljava/net/InetAddress;)V
    .locals 0

    .line 485
    iput-object p1, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->serverControlAddress:Ljava/net/InetAddress;

    return-void
.end method

.method public setZipMode(Z)V
    .locals 0

    .line 441
    iput-boolean p1, p0, Lorg/apache/ftpserver/impl/IODataConnectionFactory;->isZip:Z

    return-void
.end method
