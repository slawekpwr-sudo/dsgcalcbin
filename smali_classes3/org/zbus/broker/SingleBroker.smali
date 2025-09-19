.class public Lorg/zbus/broker/SingleBroker;
.super Ljava/lang/Object;
.source "SingleBroker.java"

# interfaces
.implements Lorg/zbus/broker/Broker;


# static fields
.field private static final log:Lorg/zbus/kit/log/Logger;


# instance fields
.field private config:Lorg/zbus/broker/BrokerConfig;

.field private eventDriver:Lorg/zbus/net/IoDriver;

.field private final factory:Lorg/zbus/net/http/MessageClientFactory;

.field private ownEventDriver:Z

.field private final pool:Lorg/zbus/kit/pool/Pool;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lorg/zbus/kit/pool/Pool<",
            "Lorg/zbus/net/http/MessageClient;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 39
    const-class v0, Lorg/zbus/broker/SingleBroker;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/broker/SingleBroker;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    new-instance v0, Lorg/zbus/broker/BrokerConfig;

    invoke-direct {v0}, Lorg/zbus/broker/BrokerConfig;-><init>()V

    invoke-direct {p0, v0}, Lorg/zbus/broker/SingleBroker;-><init>(Lorg/zbus/broker/BrokerConfig;)V

    return-void
.end method

.method public constructor <init>(Lorg/zbus/broker/BrokerConfig;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 43
    iput-boolean v0, p0, Lorg/zbus/broker/SingleBroker;->ownEventDriver:Z

    .line 53
    iput-object p1, p0, Lorg/zbus/broker/SingleBroker;->config:Lorg/zbus/broker/BrokerConfig;

    .line 54
    invoke-virtual {p1}, Lorg/zbus/broker/BrokerConfig;->getEventDriver()Lorg/zbus/net/IoDriver;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/broker/SingleBroker;->eventDriver:Lorg/zbus/net/IoDriver;

    .line 55
    iget-object p1, p0, Lorg/zbus/broker/SingleBroker;->eventDriver:Lorg/zbus/net/IoDriver;

    if-nez p1, :cond_0

    .line 56
    new-instance p1, Lorg/zbus/net/IoDriver;

    invoke-direct {p1}, Lorg/zbus/net/IoDriver;-><init>()V

    iput-object p1, p0, Lorg/zbus/broker/SingleBroker;->eventDriver:Lorg/zbus/net/IoDriver;

    const/4 p1, 0x1

    .line 57
    iput-boolean p1, p0, Lorg/zbus/broker/SingleBroker;->ownEventDriver:Z

    .line 59
    :cond_0
    new-instance p1, Lorg/zbus/net/http/MessageClientFactory;

    iget-object v0, p0, Lorg/zbus/broker/SingleBroker;->config:Lorg/zbus/broker/BrokerConfig;

    invoke-virtual {v0}, Lorg/zbus/broker/BrokerConfig;->getBrokerAddress()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/zbus/broker/SingleBroker;->eventDriver:Lorg/zbus/net/IoDriver;

    invoke-direct {p1, v0, v1}, Lorg/zbus/net/http/MessageClientFactory;-><init>(Ljava/lang/String;Lorg/zbus/net/IoDriver;)V

    iput-object p1, p0, Lorg/zbus/broker/SingleBroker;->factory:Lorg/zbus/net/http/MessageClientFactory;

    .line 60
    iget-object p1, p0, Lorg/zbus/broker/SingleBroker;->factory:Lorg/zbus/net/http/MessageClientFactory;

    iget-object v0, p0, Lorg/zbus/broker/SingleBroker;->config:Lorg/zbus/broker/BrokerConfig;

    invoke-static {p1, v0}, Lorg/zbus/kit/pool/Pool;->getPool(Lorg/zbus/kit/pool/ObjectFactory;Lorg/zbus/kit/pool/PoolConfig;)Lorg/zbus/kit/pool/Pool;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/broker/SingleBroker;->pool:Lorg/zbus/kit/pool/Pool;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lorg/zbus/broker/SingleBroker;->pool:Lorg/zbus/kit/pool/Pool;

    invoke-virtual {v0}, Lorg/zbus/kit/pool/Pool;->close()V

    .line 66
    iget-boolean v0, p0, Lorg/zbus/broker/SingleBroker;->ownEventDriver:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/zbus/broker/SingleBroker;->eventDriver:Lorg/zbus/net/IoDriver;

    if-eqz v0, :cond_0

    .line 67
    invoke-virtual {v0}, Lorg/zbus/net/IoDriver;->close()V

    const/4 v0, 0x0

    .line 68
    iput-object v0, p0, Lorg/zbus/broker/SingleBroker;->eventDriver:Lorg/zbus/net/IoDriver;

    :cond_0
    return-void
.end method

.method public closeInvoker(Lorg/zbus/net/http/Message$MessageInvoker;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 124
    :cond_0
    instance-of v0, p1, Ljava/io/Closeable;

    if-eqz v0, :cond_1

    .line 125
    check-cast p1, Ljava/io/Closeable;

    invoke-interface {p1}, Ljava/io/Closeable;->close()V

    :cond_1
    return-void
.end method

.method public getInvoker(Lorg/zbus/broker/Broker$BrokerHint;)Lorg/zbus/net/http/Message$MessageInvoker;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    :try_start_0
    iget-object p1, p0, Lorg/zbus/broker/SingleBroker;->factory:Lorg/zbus/net/http/MessageClientFactory;

    invoke-virtual {p1}, Lorg/zbus/net/http/MessageClientFactory;->createObject()Lorg/zbus/net/http/MessageClient;

    move-result-object p1

    const-string v0, "server"

    .line 114
    iget-object v1, p0, Lorg/zbus/broker/SingleBroker;->factory:Lorg/zbus/net/http/MessageClientFactory;

    invoke-virtual {v1}, Lorg/zbus/net/http/MessageClientFactory;->getServerAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lorg/zbus/net/http/MessageClient;->attr(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 117
    new-instance v0, Lorg/zbus/broker/BrokerException;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/zbus/broker/BrokerException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public bridge synthetic invokeAsync(Ljava/lang/Object;Lorg/zbus/net/Sync$ResultCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/broker/SingleBroker;->invokeAsync(Lorg/zbus/net/http/Message;Lorg/zbus/net/Sync$ResultCallback;)V

    return-void
.end method

.method public invokeAsync(Lorg/zbus/net/http/Message;Lorg/zbus/net/Sync$ResultCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zbus/net/http/Message;",
            "Lorg/zbus/net/Sync$ResultCallback<",
            "Lorg/zbus/net/http/Message;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 75
    :try_start_0
    iget-object v1, p0, Lorg/zbus/broker/SingleBroker;->pool:Lorg/zbus/kit/pool/Pool;

    invoke-virtual {v1}, Lorg/zbus/kit/pool/Pool;->borrowObject()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/net/http/MessageClient;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 76
    :try_start_1
    invoke-virtual {v1, p1, p2}, Lorg/zbus/net/http/MessageClient;->invokeAsync(Lorg/zbus/net/Sync$Id;Lorg/zbus/net/Sync$ResultCallback;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_0

    .line 84
    iget-object p1, p0, Lorg/zbus/broker/SingleBroker;->pool:Lorg/zbus/kit/pool/Pool;

    invoke-virtual {p1, v1}, Lorg/zbus/kit/pool/Pool;->returnObject(Ljava/lang/Object;)V

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    move-object v0, v1

    goto :goto_2

    :catch_0
    move-exception p1

    move-object v0, v1

    goto :goto_0

    :catch_1
    move-exception p1

    move-object v0, v1

    goto :goto_1

    :catchall_1
    move-exception p1

    goto :goto_2

    :catch_2
    move-exception p1

    .line 80
    :goto_0
    :try_start_2
    sget-object p2, Lorg/zbus/broker/SingleBroker;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1, p1}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 81
    new-instance p2, Lorg/zbus/broker/BrokerException;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p2, v1, p1}, Lorg/zbus/broker/BrokerException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_3
    move-exception p1

    .line 78
    :goto_1
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :goto_2
    if-eqz v0, :cond_1

    .line 84
    iget-object p2, p0, Lorg/zbus/broker/SingleBroker;->pool:Lorg/zbus/kit/pool/Pool;

    invoke-virtual {p2, v0}, Lorg/zbus/kit/pool/Pool;->returnObject(Ljava/lang/Object;)V

    :cond_1
    throw p1
.end method

.method public bridge synthetic invokeSync(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 38
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1}, Lorg/zbus/broker/SingleBroker;->invokeSync(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic invokeSync(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 38
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1, p2}, Lorg/zbus/broker/SingleBroker;->invokeSync(Lorg/zbus/net/http/Message;I)Lorg/zbus/net/http/Message;

    move-result-object p1

    return-object p1
.end method

.method public invokeSync(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const/16 v0, 0x2710

    .line 91
    invoke-virtual {p0, p1, v0}, Lorg/zbus/broker/SingleBroker;->invokeSync(Lorg/zbus/net/http/Message;I)Lorg/zbus/net/http/Message;

    move-result-object p1

    return-object p1
.end method

.method public invokeSync(Lorg/zbus/net/http/Message;I)Lorg/zbus/net/http/Message;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 97
    :try_start_0
    iget-object v1, p0, Lorg/zbus/broker/SingleBroker;->pool:Lorg/zbus/kit/pool/Pool;

    invoke-virtual {v1}, Lorg/zbus/kit/pool/Pool;->borrowObject()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zbus/net/http/MessageClient;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 98
    :try_start_1
    invoke-virtual {v1, p1, p2}, Lorg/zbus/net/http/MessageClient;->invokeSync(Lorg/zbus/net/Sync$Id;I)Lorg/zbus/net/Sync$Id;

    move-result-object p1

    check-cast p1, Lorg/zbus/net/http/Message;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_0

    .line 106
    iget-object p2, p0, Lorg/zbus/broker/SingleBroker;->pool:Lorg/zbus/kit/pool/Pool;

    invoke-virtual {p2, v1}, Lorg/zbus/kit/pool/Pool;->returnObject(Ljava/lang/Object;)V

    :cond_0
    return-object p1

    :catchall_0
    move-exception p1

    move-object v0, v1

    goto :goto_2

    :catch_0
    move-exception p1

    move-object v0, v1

    goto :goto_0

    :catch_1
    move-exception p1

    move-object v0, v1

    goto :goto_1

    :catchall_1
    move-exception p1

    goto :goto_2

    :catch_2
    move-exception p1

    .line 102
    :goto_0
    :try_start_2
    sget-object p2, Lorg/zbus/broker/SingleBroker;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1, p1}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 103
    new-instance p2, Lorg/zbus/broker/BrokerException;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p2, v1, p1}, Lorg/zbus/broker/BrokerException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_3
    move-exception p1

    .line 100
    :goto_1
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :goto_2
    if-eqz v0, :cond_1

    .line 106
    iget-object p2, p0, Lorg/zbus/broker/SingleBroker;->pool:Lorg/zbus/kit/pool/Pool;

    invoke-virtual {p2, v0}, Lorg/zbus/kit/pool/Pool;->returnObject(Ljava/lang/Object;)V

    :cond_1
    throw p1
.end method
