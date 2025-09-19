.class public Lorg/apache/ftpserver/command/impl/PASS;
.super Lorg/apache/ftpserver/command/AbstractCommand;
.source "PASS.java"


# instance fields
.field private final LOG:Lorg/slf4j/Logger;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 55
    invoke-direct {p0}, Lorg/apache/ftpserver/command/AbstractCommand;-><init>()V

    .line 57
    const-class v0, Lorg/apache/ftpserver/command/impl/PASS;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/ftpserver/command/impl/PASS;->LOG:Lorg/slf4j/Logger;

    return-void
.end method

.method private delayAfterLoginFailure(I)V
    .locals 3

    if-lez p1, :cond_0

    .line 260
    iget-object v0, p0, Lorg/apache/ftpserver/command/impl/PASS;->LOG:Lorg/slf4j/Logger;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Waiting for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " milliseconds due to login failure"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    int-to-long v0, p1

    .line 264
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method


# virtual methods
.method public execute(Lorg/apache/ftpserver/impl/FtpIoSession;Lorg/apache/ftpserver/impl/FtpServerContext;Lorg/apache/ftpserver/ftplet/FtpRequest;)V
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/apache/ftpserver/ftplet/FtpException;
        }
    .end annotation

    move-object v1, p0

    move-object/from16 v8, p1

    .line 69
    invoke-interface/range {p2 .. p2}, Lorg/apache/ftpserver/impl/FtpServerContext;->getFtpStatistics()Lorg/apache/ftpserver/ftplet/FtpStatistics;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lorg/apache/ftpserver/impl/ServerFtpStatistics;

    const/4 v10, 0x0

    .line 73
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Lorg/apache/ftpserver/impl/FtpIoSession;->resetState()V

    .line 76
    invoke-interface/range {p3 .. p3}, Lorg/apache/ftpserver/ftplet/FtpRequest;->getArgument()Ljava/lang/String;

    move-result-object v11

    .line 80
    invoke-virtual/range {p1 .. p1}, Lorg/apache/ftpserver/impl/FtpIoSession;->getUserArgument()Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_0

    .line 82
    invoke-virtual/range {p1 .. p1}, Lorg/apache/ftpserver/impl/FtpIoSession;->getUser()Lorg/apache/ftpserver/ftplet/User;

    move-result-object v0

    if-nez v0, :cond_0

    const/16 v5, 0x1f7

    const-string v6, "PASS"

    const/4 v7, 0x0

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    move-object/from16 v4, p2

    .line 83
    invoke-static/range {v2 .. v7}, Lorg/apache/ftpserver/impl/LocalizedFtpReply;->translate(Lorg/apache/ftpserver/impl/FtpIoSession;Lorg/apache/ftpserver/ftplet/FtpRequest;Lorg/apache/ftpserver/impl/FtpServerContext;ILjava/lang/String;Ljava/lang/String;)Lorg/apache/ftpserver/impl/LocalizedFtpReply;

    move-result-object v0

    invoke-virtual {v8, v0}, Lorg/apache/ftpserver/impl/FtpIoSession;->write(Ljava/lang/Object;)Lorg/apache/mina/core/future/WriteFuture;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 252
    invoke-virtual/range {p1 .. p1}, Lorg/apache/ftpserver/impl/FtpIoSession;->reinitialize()V

    return-void

    .line 90
    :cond_0
    :try_start_1
    invoke-virtual/range {p1 .. p1}, Lorg/apache/ftpserver/impl/FtpIoSession;->isLoggedIn()Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v5, 0xca

    const-string v6, "PASS"

    const/4 v7, 0x0

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    move-object/from16 v4, p2

    .line 91
    invoke-static/range {v2 .. v7}, Lorg/apache/ftpserver/impl/LocalizedFtpReply;->translate(Lorg/apache/ftpserver/impl/FtpIoSession;Lorg/apache/ftpserver/ftplet/FtpRequest;Lorg/apache/ftpserver/impl/FtpServerContext;ILjava/lang/String;Ljava/lang/String;)Lorg/apache/ftpserver/impl/LocalizedFtpReply;

    move-result-object v0

    invoke-virtual {v8, v0}, Lorg/apache/ftpserver/impl/FtpIoSession;->write(Ljava/lang/Object;)Lorg/apache/mina/core/future/WriteFuture;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 252
    invoke-virtual/range {p1 .. p1}, Lorg/apache/ftpserver/impl/FtpIoSession;->reinitialize()V

    return-void

    :cond_1
    const/4 v2, 0x1

    if-eqz v12, :cond_2

    :try_start_2
    const-string v0, "anonymous"

    .line 100
    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v13, 0x1

    goto :goto_0

    :cond_2
    const/4 v13, 0x0

    :goto_0
    if-eqz v13, :cond_4

    .line 102
    invoke-interface {v9}, Lorg/apache/ftpserver/impl/ServerFtpStatistics;->getCurrentAnonymousLoginNumber()I

    move-result v0

    .line 103
    invoke-interface/range {p2 .. p2}, Lorg/apache/ftpserver/impl/FtpServerContext;->getConnectionConfig()Lorg/apache/ftpserver/ConnectionConfig;

    move-result-object v3

    .line 104
    invoke-interface {v3}, Lorg/apache/ftpserver/ConnectionConfig;->getMaxAnonymousLogins()I

    move-result v3

    if-nez v3, :cond_3

    .line 106
    iget-object v4, v1, Lorg/apache/ftpserver/command/impl/PASS;->LOG:Lorg/slf4j/Logger;

    const-string v5, "Currently {} anonymous users logged in, unlimited allowed"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v4, v5, v6}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_1

    .line 108
    :cond_3
    iget-object v4, v1, Lorg/apache/ftpserver/command/impl/PASS;->LOG:Lorg/slf4j/Logger;

    const-string v5, "Currently {} out of {} anonymous users logged in"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v4, v5, v6, v7}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_1
    if-lt v0, v3, :cond_4

    .line 112
    iget-object v0, v1, Lorg/apache/ftpserver/command/impl/PASS;->LOG:Lorg/slf4j/Logger;

    const-string v2, "Too many anonymous users logged in, user will be disconnected"

    invoke-interface {v0, v2}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    const/16 v5, 0x1a5

    const-string v6, "PASS.anonymous"

    const/4 v7, 0x0

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    move-object/from16 v4, p2

    .line 115
    invoke-static/range {v2 .. v7}, Lorg/apache/ftpserver/impl/LocalizedFtpReply;->translate(Lorg/apache/ftpserver/impl/FtpIoSession;Lorg/apache/ftpserver/ftplet/FtpRequest;Lorg/apache/ftpserver/impl/FtpServerContext;ILjava/lang/String;Ljava/lang/String;)Lorg/apache/ftpserver/impl/LocalizedFtpReply;

    move-result-object v0

    .line 114
    invoke-virtual {v8, v0}, Lorg/apache/ftpserver/impl/FtpIoSession;->write(Ljava/lang/Object;)Lorg/apache/mina/core/future/WriteFuture;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 252
    invoke-virtual/range {p1 .. p1}, Lorg/apache/ftpserver/impl/FtpIoSession;->reinitialize()V

    return-void

    .line 126
    :cond_4
    :try_start_3
    invoke-interface {v9}, Lorg/apache/ftpserver/impl/ServerFtpStatistics;->getCurrentLoginNumber()I

    move-result v0

    .line 127
    invoke-interface/range {p2 .. p2}, Lorg/apache/ftpserver/impl/FtpServerContext;->getConnectionConfig()Lorg/apache/ftpserver/ConnectionConfig;

    move-result-object v3

    invoke-interface {v3}, Lorg/apache/ftpserver/ConnectionConfig;->getMaxLogins()I

    move-result v3

    if-nez v3, :cond_5

    .line 129
    iget-object v4, v1, Lorg/apache/ftpserver/command/impl/PASS;->LOG:Lorg/slf4j/Logger;

    const-string v5, "Currently {} users logged in, unlimited allowed"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v4, v5, v6}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_2

    .line 131
    :cond_5
    iget-object v4, v1, Lorg/apache/ftpserver/command/impl/PASS;->LOG:Lorg/slf4j/Logger;

    const-string v5, "Currently {} out of {} users logged in"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v4, v5, v6, v7}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_2
    if-eqz v3, :cond_6

    if-lt v0, v3, :cond_6

    .line 134
    iget-object v0, v1, Lorg/apache/ftpserver/command/impl/PASS;->LOG:Lorg/slf4j/Logger;

    const-string v2, "Too many users logged in, user will be disconnected"

    invoke-interface {v0, v2}, Lorg/slf4j/Logger;->debug(Ljava/lang/String;)V

    const/16 v5, 0x1a5

    const-string v6, "PASS.login"

    const/4 v7, 0x0

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    move-object/from16 v4, p2

    .line 137
    invoke-static/range {v2 .. v7}, Lorg/apache/ftpserver/impl/LocalizedFtpReply;->translate(Lorg/apache/ftpserver/impl/FtpIoSession;Lorg/apache/ftpserver/ftplet/FtpRequest;Lorg/apache/ftpserver/impl/FtpServerContext;ILjava/lang/String;Ljava/lang/String;)Lorg/apache/ftpserver/impl/LocalizedFtpReply;

    move-result-object v0

    .line 136
    invoke-virtual {v8, v0}, Lorg/apache/ftpserver/impl/FtpIoSession;->write(Ljava/lang/Object;)Lorg/apache/mina/core/future/WriteFuture;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 252
    invoke-virtual/range {p1 .. p1}, Lorg/apache/ftpserver/impl/FtpIoSession;->reinitialize()V

    return-void

    .line 147
    :cond_6
    :try_start_4
    invoke-interface/range {p2 .. p2}, Lorg/apache/ftpserver/impl/FtpServerContext;->getUserManager()Lorg/apache/ftpserver/ftplet/UserManager;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    const/4 v3, 0x0

    .line 150
    :try_start_5
    new-instance v4, Lorg/apache/ftpserver/usermanager/impl/UserMetadata;

    invoke-direct {v4}, Lorg/apache/ftpserver/usermanager/impl/UserMetadata;-><init>()V

    .line 152
    invoke-virtual/range {p1 .. p1}, Lorg/apache/ftpserver/impl/FtpIoSession;->getRemoteAddress()Ljava/net/SocketAddress;

    move-result-object v5

    instance-of v5, v5, Ljava/net/InetSocketAddress;

    if-eqz v5, :cond_7

    .line 154
    invoke-virtual/range {p1 .. p1}, Lorg/apache/ftpserver/impl/FtpIoSession;->getRemoteAddress()Ljava/net/SocketAddress;

    move-result-object v5

    check-cast v5, Ljava/net/InetSocketAddress;

    invoke-virtual {v5}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v5

    .line 153
    invoke-virtual {v4, v5}, Lorg/apache/ftpserver/usermanager/impl/UserMetadata;->setInetAddress(Ljava/net/InetAddress;)V

    .line 157
    :cond_7
    invoke-virtual/range {p1 .. p1}, Lorg/apache/ftpserver/impl/FtpIoSession;->getClientCertificates()[Ljava/security/cert/Certificate;

    move-result-object v5

    .line 156
    invoke-virtual {v4, v5}, Lorg/apache/ftpserver/usermanager/impl/UserMetadata;->setCertificateChain([Ljava/security/cert/Certificate;)V

    if-eqz v13, :cond_8

    .line 161
    new-instance v5, Lorg/apache/ftpserver/usermanager/AnonymousAuthentication;

    invoke-direct {v5, v4}, Lorg/apache/ftpserver/usermanager/AnonymousAuthentication;-><init>(Lorg/apache/ftpserver/usermanager/impl/UserMetadata;)V

    goto :goto_3

    .line 163
    :cond_8
    new-instance v5, Lorg/apache/ftpserver/usermanager/UsernamePasswordAuthentication;

    invoke-direct {v5, v12, v11, v4}, Lorg/apache/ftpserver/usermanager/UsernamePasswordAuthentication;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/apache/ftpserver/usermanager/impl/UserMetadata;)V

    .line 167
    :goto_3
    invoke-interface {v0, v5}, Lorg/apache/ftpserver/ftplet/UserManager;->authenticate(Lorg/apache/ftpserver/ftplet/Authentication;)Lorg/apache/ftpserver/ftplet/User;

    move-result-object v0
    :try_end_5
    .catch Lorg/apache/ftpserver/ftplet/AuthenticationFailedException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_5

    :catch_0
    move-exception v0

    .line 172
    :try_start_6
    iget-object v4, v1, Lorg/apache/ftpserver/command/impl/PASS;->LOG:Lorg/slf4j/Logger;

    const-string v5, "PASS.execute()"

    invoke-interface {v4, v5, v0}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_4
    move-object v0, v3

    goto :goto_5

    .line 169
    :catch_1
    iget-object v0, v1, Lorg/apache/ftpserver/command/impl/PASS;->LOG:Lorg/slf4j/Logger;

    const-string v4, "User failed to log in"

    invoke-interface {v0, v4}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    goto :goto_4

    .line 177
    :goto_5
    invoke-virtual/range {p1 .. p1}, Lorg/apache/ftpserver/impl/FtpIoSession;->getUser()Lorg/apache/ftpserver/ftplet/User;

    move-result-object v4

    .line 178
    invoke-virtual/range {p1 .. p1}, Lorg/apache/ftpserver/impl/FtpIoSession;->getUserArgument()Ljava/lang/String;

    move-result-object v5

    .line 179
    invoke-virtual/range {p1 .. p1}, Lorg/apache/ftpserver/impl/FtpIoSession;->getMaxIdleTime()I

    move-result v6

    if-eqz v0, :cond_a

    .line 182
    invoke-interface {v0}, Lorg/apache/ftpserver/ftplet/User;->getEnabled()Z

    move-result v7

    if-nez v7, :cond_9

    const/16 v5, 0x212

    const-string v6, "PASS"

    const/4 v7, 0x0

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    move-object/from16 v4, p2

    .line 185
    invoke-static/range {v2 .. v7}, Lorg/apache/ftpserver/impl/LocalizedFtpReply;->translate(Lorg/apache/ftpserver/impl/FtpIoSession;Lorg/apache/ftpserver/ftplet/FtpRequest;Lorg/apache/ftpserver/impl/FtpServerContext;ILjava/lang/String;Ljava/lang/String;)Lorg/apache/ftpserver/impl/LocalizedFtpReply;

    move-result-object v0

    .line 184
    invoke-virtual {v8, v0}, Lorg/apache/ftpserver/impl/FtpIoSession;->write(Ljava/lang/Object;)Lorg/apache/mina/core/future/WriteFuture;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 252
    invoke-virtual/range {p1 .. p1}, Lorg/apache/ftpserver/impl/FtpIoSession;->reinitialize()V

    return-void

    .line 195
    :cond_9
    :try_start_7
    invoke-virtual {v8, v0}, Lorg/apache/ftpserver/impl/FtpIoSession;->setUser(Lorg/apache/ftpserver/ftplet/User;)V

    .line 196
    invoke-virtual {v8, v3}, Lorg/apache/ftpserver/impl/FtpIoSession;->setUserArgument(Ljava/lang/String;)V

    .line 197
    invoke-interface {v0}, Lorg/apache/ftpserver/ftplet/User;->getMaxIdleTime()I

    move-result v3

    invoke-virtual {v8, v3}, Lorg/apache/ftpserver/impl/FtpIoSession;->setMaxIdleTime(I)V

    const/4 v14, 0x1

    goto :goto_6

    .line 200
    :cond_a
    invoke-virtual {v8, v3}, Lorg/apache/ftpserver/impl/FtpIoSession;->setUser(Lorg/apache/ftpserver/ftplet/User;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    const/4 v14, 0x0

    :goto_6
    if-nez v14, :cond_d

    .line 205
    :try_start_8
    invoke-virtual {v8, v4}, Lorg/apache/ftpserver/impl/FtpIoSession;->setUser(Lorg/apache/ftpserver/ftplet/User;)V

    .line 206
    invoke-virtual {v8, v5}, Lorg/apache/ftpserver/impl/FtpIoSession;->setUserArgument(Ljava/lang/String;)V

    .line 207
    invoke-virtual {v8, v6}, Lorg/apache/ftpserver/impl/FtpIoSession;->setMaxIdleTime(I)V

    .line 209
    invoke-interface/range {p2 .. p2}, Lorg/apache/ftpserver/impl/FtpServerContext;->getConnectionConfig()Lorg/apache/ftpserver/ConnectionConfig;

    move-result-object v0

    .line 210
    invoke-interface {v0}, Lorg/apache/ftpserver/ConnectionConfig;->getLoginFailureDelay()I

    move-result v0

    .line 209
    invoke-direct {p0, v0}, Lorg/apache/ftpserver/command/impl/PASS;->delayAfterLoginFailure(I)V

    .line 212
    iget-object v0, v1, Lorg/apache/ftpserver/command/impl/PASS;->LOG:Lorg/slf4j/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Login failure - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    const/16 v5, 0x212

    const-string v6, "PASS"

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    move-object/from16 v4, p2

    move-object v7, v12

    .line 213
    invoke-static/range {v2 .. v7}, Lorg/apache/ftpserver/impl/LocalizedFtpReply;->translate(Lorg/apache/ftpserver/impl/FtpIoSession;Lorg/apache/ftpserver/ftplet/FtpRequest;Lorg/apache/ftpserver/impl/FtpServerContext;ILjava/lang/String;Ljava/lang/String;)Lorg/apache/ftpserver/impl/LocalizedFtpReply;

    move-result-object v0

    invoke-virtual {v8, v0}, Lorg/apache/ftpserver/impl/FtpIoSession;->write(Ljava/lang/Object;)Lorg/apache/mina/core/future/WriteFuture;

    .line 215
    invoke-interface {v9, v8}, Lorg/apache/ftpserver/impl/ServerFtpStatistics;->setLoginFail(Lorg/apache/ftpserver/impl/FtpIoSession;)V

    .line 217
    invoke-virtual/range {p1 .. p1}, Lorg/apache/ftpserver/impl/FtpIoSession;->increaseFailedLogins()V

    .line 220
    invoke-interface/range {p2 .. p2}, Lorg/apache/ftpserver/impl/FtpServerContext;->getConnectionConfig()Lorg/apache/ftpserver/ConnectionConfig;

    move-result-object v0

    .line 221
    invoke-interface {v0}, Lorg/apache/ftpserver/ConnectionConfig;->getMaxLoginFailures()I

    move-result v0

    if-eqz v0, :cond_b

    .line 223
    invoke-virtual/range {p1 .. p1}, Lorg/apache/ftpserver/impl/FtpIoSession;->getFailedLogins()I

    move-result v2

    if-lt v2, v0, :cond_b

    .line 224
    iget-object v0, v1, Lorg/apache/ftpserver/command/impl/PASS;->LOG:Lorg/slf4j/Logger;

    const-string v2, "User exceeded the number of allowed failed logins, session will be closed"

    invoke-interface {v0, v2}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    .line 226
    invoke-virtual {v8, v10}, Lorg/apache/ftpserver/impl/FtpIoSession;->close(Z)Lorg/apache/mina/core/future/CloseFuture;

    move-result-object v0

    const-wide/16 v2, 0x2710

    invoke-interface {v0, v2, v3}, Lorg/apache/mina/core/future/CloseFuture;->awaitUninterruptibly(J)Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    :cond_b
    if-nez v14, :cond_c

    .line 252
    invoke-virtual/range {p1 .. p1}, Lorg/apache/ftpserver/impl/FtpIoSession;->reinitialize()V

    :cond_c
    return-void

    .line 233
    :cond_d
    :try_start_9
    invoke-interface/range {p2 .. p2}, Lorg/apache/ftpserver/impl/FtpServerContext;->getFileSystemManager()Lorg/apache/ftpserver/ftplet/FileSystemFactory;

    move-result-object v2

    .line 235
    invoke-interface {v2, v0}, Lorg/apache/ftpserver/ftplet/FileSystemFactory;->createFileSystemView(Lorg/apache/ftpserver/ftplet/User;)Lorg/apache/ftpserver/ftplet/FileSystemView;

    move-result-object v0

    .line 236
    invoke-virtual {v8, v0}, Lorg/apache/ftpserver/impl/FtpIoSession;->setLogin(Lorg/apache/ftpserver/ftplet/FileSystemView;)V

    .line 237
    invoke-interface {v9, v8}, Lorg/apache/ftpserver/impl/ServerFtpStatistics;->setLogin(Lorg/apache/ftpserver/impl/FtpIoSession;)V

    const/16 v5, 0xe6

    const-string v6, "PASS"

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    move-object/from16 v4, p2

    move-object v7, v12

    .line 240
    invoke-static/range {v2 .. v7}, Lorg/apache/ftpserver/impl/LocalizedFtpReply;->translate(Lorg/apache/ftpserver/impl/FtpIoSession;Lorg/apache/ftpserver/ftplet/FtpRequest;Lorg/apache/ftpserver/impl/FtpServerContext;ILjava/lang/String;Ljava/lang/String;)Lorg/apache/ftpserver/impl/LocalizedFtpReply;

    move-result-object v0

    invoke-virtual {v8, v0}, Lorg/apache/ftpserver/impl/FtpIoSession;->write(Ljava/lang/Object;)Lorg/apache/mina/core/future/WriteFuture;

    if-eqz v13, :cond_e

    .line 243
    iget-object v0, v1, Lorg/apache/ftpserver/command/impl/PASS;->LOG:Lorg/slf4j/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Anonymous login success - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lorg/slf4j/Logger;->info(Ljava/lang/String;)V

    goto :goto_7

    .line 245
    :cond_e
    iget-object v0, v1, Lorg/apache/ftpserver/command/impl/PASS;->LOG:Lorg/slf4j/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Login success - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lorg/slf4j/Logger;->info(Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    :goto_7
    if-nez v14, :cond_f

    .line 252
    invoke-virtual/range {p1 .. p1}, Lorg/apache/ftpserver/impl/FtpIoSession;->reinitialize()V

    :cond_f
    return-void

    :catchall_0
    move-exception v0

    move v10, v14

    goto :goto_8

    :catchall_1
    move-exception v0

    :goto_8
    if-nez v10, :cond_10

    invoke-virtual/range {p1 .. p1}, Lorg/apache/ftpserver/impl/FtpIoSession;->reinitialize()V

    :cond_10
    throw v0
.end method
