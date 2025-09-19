.class public Lorg/zbus/rpc/RpcFactory;
.super Ljava/lang/Object;
.source "RpcFactory.java"


# static fields
.field private static final log:Lorg/zbus/kit/log/Logger;

.field private static rpcInvokerCtor:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "Lorg/zbus/rpc/RpcInvocationHandler;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final messageInvoker:Lorg/zbus/net/http/Message$MessageInvoker;

.field private rpcInvokerCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zbus/rpc/RpcInvocationHandler;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 38
    const-class v0, Lorg/zbus/rpc/RpcFactory;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/rpc/RpcFactory;->log:Lorg/zbus/kit/log/Logger;

    .line 44
    :try_start_0
    const-class v0, Lorg/zbus/rpc/RpcInvocationHandler;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    const-class v3, Lorg/zbus/rpc/RpcInvoker;

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    sput-object v0, Lorg/zbus/rpc/RpcFactory;->rpcInvokerCtor:Ljava/lang/reflect/Constructor;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 46
    sget-object v1, Lorg/zbus/rpc/RpcFactory;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public constructor <init>(Lorg/zbus/net/http/Message$MessageInvoker;)V
    .locals 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/rpc/RpcFactory;->rpcInvokerCache:Ljava/util/Map;

    .line 51
    iput-object p1, p0, Lorg/zbus/rpc/RpcFactory;->messageInvoker:Lorg/zbus/net/http/Message$MessageInvoker;

    return-void
.end method

.method private static parseRpcConfig(Ljava/lang/String;)Lorg/zbus/rpc/RpcConfig;
    .locals 8

    .line 86
    new-instance v0, Lorg/zbus/rpc/RpcConfig;

    invoke-direct {v0}, Lorg/zbus/rpc/RpcConfig;-><init>()V

    const-string v1, "\\&"

    .line 87
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 88
    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_5

    aget-object v4, p0, v3

    const-string v5, "="

    .line 89
    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 90
    aget-object v5, v4, v2

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 92
    array-length v6, v4

    const/4 v7, 0x1

    if-le v6, v7, :cond_0

    .line 93
    aget-object v4, v4, v7

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_0
    const-string v4, ""

    :goto_1
    const-string v6, "module"

    .line 95
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 96
    invoke-virtual {v0, v4}, Lorg/zbus/rpc/RpcConfig;->setModule(Ljava/lang/String;)V

    goto :goto_3

    :cond_1
    const-string v6, "encoding"

    .line 97
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 98
    invoke-virtual {v0, v4}, Lorg/zbus/rpc/RpcConfig;->setEncoding(Ljava/lang/String;)V

    goto :goto_3

    :cond_2
    const-string v6, "timeout"

    .line 99
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    const/16 v5, 0x9c4

    .line 101
    :try_start_0
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 102
    :catch_0
    invoke-virtual {v0, v5}, Lorg/zbus/rpc/RpcConfig;->setTimeout(I)V

    goto :goto_3

    :cond_3
    const-string v6, "verbose"

    .line 103
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 105
    :try_start_1
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    const/4 v4, 0x0

    .line 106
    :goto_2
    invoke-virtual {v0, v4}, Lorg/zbus/rpc/RpcConfig;->setVerbose(Z)V

    :cond_4
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_5
    return-object v0
.end method


# virtual methods
.method public getService(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 54
    new-instance v0, Lorg/zbus/rpc/RpcConfig;

    invoke-direct {v0}, Lorg/zbus/rpc/RpcConfig;-><init>()V

    invoke-virtual {p0, p1, v0}, Lorg/zbus/rpc/RpcFactory;->getService(Ljava/lang/Class;Lorg/zbus/rpc/RpcConfig;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getService(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 57
    invoke-static {p2}, Lorg/zbus/rpc/RpcFactory;->parseRpcConfig(Ljava/lang/String;)Lorg/zbus/rpc/RpcConfig;

    move-result-object p2

    .line 58
    invoke-virtual {p0, p1, p2}, Lorg/zbus/rpc/RpcFactory;->getService(Ljava/lang/Class;Lorg/zbus/rpc/RpcConfig;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getService(Ljava/lang/Class;Lorg/zbus/rpc/RpcConfig;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Lorg/zbus/rpc/RpcConfig;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 63
    invoke-virtual {p2}, Lorg/zbus/rpc/RpcConfig;->getModule()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 64
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_1

    .line 65
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 66
    invoke-virtual {p2, v0}, Lorg/zbus/rpc/RpcConfig;->setModule(Ljava/lang/String;)V

    .line 69
    :cond_1
    invoke-virtual {p2}, Lorg/zbus/rpc/RpcConfig;->getEncoding()Ljava/lang/String;

    move-result-object v1

    .line 70
    invoke-virtual {p2}, Lorg/zbus/rpc/RpcConfig;->getTimeout()I

    move-result v2

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const/4 v1, 0x2

    .line 72
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v3, v1

    const-string v1, "module=%s&&encoding=%s&&timeout=%d"

    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 74
    iget-object v2, p0, Lorg/zbus/rpc/RpcFactory;->rpcInvokerCache:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/zbus/rpc/RpcInvocationHandler;

    new-array v3, v0, [Ljava/lang/Class;

    aput-object p1, v3, v4

    if-nez v2, :cond_2

    .line 77
    new-instance p1, Lorg/zbus/rpc/RpcInvoker;

    iget-object v2, p0, Lorg/zbus/rpc/RpcFactory;->messageInvoker:Lorg/zbus/net/http/Message$MessageInvoker;

    invoke-direct {p1, v2, p2}, Lorg/zbus/rpc/RpcInvoker;-><init>(Lorg/zbus/net/http/Message$MessageInvoker;Lorg/zbus/rpc/RpcConfig;)V

    .line 78
    sget-object p2, Lorg/zbus/rpc/RpcFactory;->rpcInvokerCtor:Ljava/lang/reflect/Constructor;

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v4

    invoke-virtual {p2, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lorg/zbus/rpc/RpcInvocationHandler;

    .line 79
    iget-object p1, p0, Lorg/zbus/rpc/RpcFactory;->rpcInvokerCache:Ljava/util/Map;

    invoke-interface {p1, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    :cond_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    .line 82
    invoke-static {p1, v3, v2}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
