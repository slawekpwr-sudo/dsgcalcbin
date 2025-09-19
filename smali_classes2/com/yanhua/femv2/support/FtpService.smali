.class public Lcom/yanhua/femv2/support/FtpService;
.super Landroid/app/Service;
.source "FtpService.java"


# static fields
.field private static final DEF_PORT:I = 0x2f59

.field public static final ROOT_PATH_KEY:Ljava/lang/String; = "root_path_key"

.field private static final TAG:Ljava/lang/String;

.field private static rootPath:Ljava/lang/String;


# instance fields
.field private factory:Lorg/apache/ftpserver/listener/ListenerFactory;

.field private isInit:Z

.field private port:I

.field private server:Lorg/apache/ftpserver/FtpServer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 36
    const-class v0, Lcom/yanhua/femv2/support/FtpService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/support/FtpService;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const/16 v0, 0x2f59

    .line 44
    iput v0, p0, Lcom/yanhua/femv2/support/FtpService;->port:I

    const/4 v0, 0x0

    .line 46
    iput-boolean v0, p0, Lcom/yanhua/femv2/support/FtpService;->isInit:Z

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/support/FtpService;)Z
    .locals 0

    .line 35
    iget-boolean p0, p0, Lcom/yanhua/femv2/support/FtpService;->isInit:Z

    return p0
.end method

.method static synthetic access$002(Lcom/yanhua/femv2/support/FtpService;Z)Z
    .locals 0

    .line 35
    iput-boolean p1, p0, Lcom/yanhua/femv2/support/FtpService;->isInit:Z

    return p1
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 35
    sget-object v0, Lcom/yanhua/femv2/support/FtpService;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 35
    sget-object v0, Lcom/yanhua/femv2/support/FtpService;->rootPath:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$202(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 35
    sput-object p0, Lcom/yanhua/femv2/support/FtpService;->rootPath:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/support/FtpService;)Lorg/apache/ftpserver/listener/ListenerFactory;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/yanhua/femv2/support/FtpService;->factory:Lorg/apache/ftpserver/listener/ListenerFactory;

    return-object p0
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/support/FtpService;)Lorg/apache/ftpserver/FtpServer;
    .locals 0

    .line 35
    iget-object p0, p0, Lcom/yanhua/femv2/support/FtpService;->server:Lorg/apache/ftpserver/FtpServer;

    return-object p0
.end method

.method private getRandomPort()I
    .locals 4

    const/4 v0, 0x0

    .line 240
    :try_start_0
    new-instance v1, Ljava/net/ServerSocket;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Ljava/net/ServerSocket;-><init>(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 241
    :try_start_1
    invoke-virtual {v1}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 247
    :try_start_2
    invoke-virtual {v1}, Ljava/net/ServerSocket;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catch_0
    move-exception v1

    .line 249
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v3, v1

    move-object v1, v0

    move-object v0, v3

    goto :goto_4

    :catch_1
    move-exception v0

    move-object v3, v1

    move-object v1, v0

    move-object v0, v3

    goto :goto_0

    :catchall_1
    move-exception v1

    goto :goto_4

    :catch_2
    move-exception v1

    .line 243
    :goto_0
    :try_start_3
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v0, :cond_0

    .line 247
    :try_start_4
    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_1

    :catch_3
    move-exception v0

    .line 249
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_1
    const/16 v0, 0x2f59

    :goto_2
    const-wide/16 v1, 0x64

    .line 254
    :try_start_5
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_4

    goto :goto_3

    :catch_4
    move-exception v1

    .line 256
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_3
    return v0

    :goto_4
    if-eqz v0, :cond_1

    .line 247
    :try_start_6
    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_5

    goto :goto_5

    :catch_5
    move-exception v0

    .line 249
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 252
    :cond_1
    :goto_5
    throw v1
.end method

.method private intToIp(I)Ljava/lang/String;
    .locals 3

    .line 273
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    and-int/lit16 v1, p1, 0xff

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    shr-int/lit8 v2, p1, 0x8

    and-int/lit16 v2, v2, 0xff

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    shr-int/lit8 v2, p1, 0x10

    and-int/lit16 v2, v2, 0xff

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    shr-int/lit8 p1, p1, 0x18

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private startFtp()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/ftpserver/ftplet/FtpException;
        }
    .end annotation

    .line 196
    new-instance v0, Lorg/apache/ftpserver/FtpServerFactory;

    invoke-direct {v0}, Lorg/apache/ftpserver/FtpServerFactory;-><init>()V

    .line 199
    new-instance v1, Lorg/apache/ftpserver/usermanager/impl/BaseUser;

    invoke-direct {v1}, Lorg/apache/ftpserver/usermanager/impl/BaseUser;-><init>()V

    const-string v2, "anonymous"

    .line 200
    invoke-virtual {v1, v2}, Lorg/apache/ftpserver/usermanager/impl/BaseUser;->setName(Ljava/lang/String;)V

    .line 202
    sget-object v2, Lcom/yanhua/femv2/support/FtpService;->rootPath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/apache/ftpserver/usermanager/impl/BaseUser;->setHomeDirectory(Ljava/lang/String;)V

    .line 204
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 205
    new-instance v3, Lorg/apache/ftpserver/usermanager/impl/WritePermission;

    invoke-direct {v3}, Lorg/apache/ftpserver/usermanager/impl/WritePermission;-><init>()V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 206
    invoke-virtual {v1, v2}, Lorg/apache/ftpserver/usermanager/impl/BaseUser;->setAuthorities(Ljava/util/List;)V

    .line 207
    invoke-virtual {v0}, Lorg/apache/ftpserver/FtpServerFactory;->getUserManager()Lorg/apache/ftpserver/ftplet/UserManager;

    move-result-object v2

    invoke-interface {v2, v1}, Lorg/apache/ftpserver/ftplet/UserManager;->save(Lorg/apache/ftpserver/ftplet/User;)V

    .line 209
    new-instance v1, Lorg/apache/ftpserver/listener/ListenerFactory;

    invoke-direct {v1}, Lorg/apache/ftpserver/listener/ListenerFactory;-><init>()V

    iput-object v1, p0, Lcom/yanhua/femv2/support/FtpService;->factory:Lorg/apache/ftpserver/listener/ListenerFactory;

    .line 210
    iget-object v1, p0, Lcom/yanhua/femv2/support/FtpService;->factory:Lorg/apache/ftpserver/listener/ListenerFactory;

    iget v2, p0, Lcom/yanhua/femv2/support/FtpService;->port:I

    invoke-virtual {v1, v2}, Lorg/apache/ftpserver/listener/ListenerFactory;->setPort(I)V

    .line 211
    iget-object v1, p0, Lcom/yanhua/femv2/support/FtpService;->factory:Lorg/apache/ftpserver/listener/ListenerFactory;

    invoke-virtual {p0}, Lcom/yanhua/femv2/support/FtpService;->getIp()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/apache/ftpserver/listener/ListenerFactory;->setServerAddress(Ljava/lang/String;)V

    .line 212
    iget-object v1, p0, Lcom/yanhua/femv2/support/FtpService;->factory:Lorg/apache/ftpserver/listener/ListenerFactory;

    invoke-virtual {v1}, Lorg/apache/ftpserver/listener/ListenerFactory;->createListener()Lorg/apache/ftpserver/listener/Listener;

    move-result-object v1

    const-string v2, "default"

    invoke-virtual {v0, v2, v1}, Lorg/apache/ftpserver/FtpServerFactory;->addListener(Ljava/lang/String;Lorg/apache/ftpserver/listener/Listener;)V

    .line 214
    invoke-virtual {v0}, Lorg/apache/ftpserver/FtpServerFactory;->createServer()Lorg/apache/ftpserver/FtpServer;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/support/FtpService;->server:Lorg/apache/ftpserver/FtpServer;

    .line 215
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService;->server:Lorg/apache/ftpserver/FtpServer;

    invoke-interface {v0}, Lorg/apache/ftpserver/FtpServer;->start()V

    return-void
.end method

.method private stopFtp()V
    .locals 1

    .line 226
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService;->server:Lorg/apache/ftpserver/FtpServer;

    if-eqz v0, :cond_0

    .line 228
    :try_start_0
    invoke-interface {v0}, Lorg/apache/ftpserver/FtpServer;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 230
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    const/4 v0, 0x0

    .line 232
    iput-object v0, p0, Lcom/yanhua/femv2/support/FtpService;->server:Lorg/apache/ftpserver/FtpServer;

    :cond_0
    return-void
.end method


# virtual methods
.method public getIp()Ljava/lang/String;
    .locals 2

    .line 263
    invoke-virtual {p0}, Lcom/yanhua/femv2/support/FtpService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 265
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    .line 266
    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager;->setWifiEnabled(Z)Z

    .line 268
    :cond_0
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    .line 269
    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getIpAddress()I

    move-result v0

    .line 270
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/support/FtpService;->intToIp(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public init()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/ftpserver/ftplet/FtpException;
        }
    .end annotation

    .line 182
    invoke-virtual {p0}, Lcom/yanhua/femv2/support/FtpService;->release()V

    .line 184
    :try_start_0
    invoke-direct {p0}, Lcom/yanhua/femv2/support/FtpService;->startFtp()V
    :try_end_0
    .catch Lorg/apache/ftpserver/FtpServerConfigurationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/apache/ftpserver/ftplet/FtpException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 190
    invoke-virtual {v0}, Lorg/apache/ftpserver/ftplet/FtpException;->printStackTrace()V

    .line 191
    throw v0

    .line 187
    :catch_1
    invoke-direct {p0}, Lcom/yanhua/femv2/support/FtpService;->getRandomPort()I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/support/FtpService;->port:I

    .line 188
    invoke-direct {p0}, Lcom/yanhua/femv2/support/FtpService;->startFtp()V

    :goto_0
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 1

    .line 56
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 57
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 99
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 100
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    .line 101
    invoke-virtual {p0}, Lcom/yanhua/femv2/support/FtpService;->release()V

    .line 102
    sget-object v0, Lcom/yanhua/femv2/support/FtpService;->TAG:Ljava/lang/String;

    const-string v1, "\u5173\u95edftp\u670d\u52a1"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onMessage(Lcom/yanhua/femv2/support/FtpServerMsg;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->ASYNC:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 107
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/support/FtpService$2;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/support/FtpService$2;-><init>(Lcom/yanhua/femv2/support/FtpService;Lcom/yanhua/femv2/support/FtpServerMsg;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 2

    .line 62
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/support/FtpService$1;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/support/FtpService$1;-><init>(Lcom/yanhua/femv2/support/FtpService;Landroid/content/Intent;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 94
    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p1

    return p1
.end method

.method public release()V
    .locals 0

    .line 222
    invoke-direct {p0}, Lcom/yanhua/femv2/support/FtpService;->stopFtp()V

    return-void
.end method
