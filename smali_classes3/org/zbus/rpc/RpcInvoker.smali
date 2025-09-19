.class public Lorg/zbus/rpc/RpcInvoker;
.super Ljava/lang/Object;
.source "RpcInvoker.java"


# static fields
.field private static final log:Lorg/zbus/kit/log/Logger;


# instance fields
.field private codec:Lorg/zbus/rpc/RpcCodec;

.field private encoding:Ljava/lang/String;

.field private messageInvoker:Lorg/zbus/net/http/Message$MessageInvoker;

.field private module:Ljava/lang/String;

.field private timeout:I

.field private verbose:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 36
    const-class v0, Lorg/zbus/rpc/RpcInvoker;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/rpc/RpcInvoker;->log:Lorg/zbus/kit/log/Logger;

    return-void
.end method

.method public constructor <init>(Lorg/zbus/net/http/Message$MessageInvoker;)V
    .locals 2

    .line 47
    new-instance v0, Lorg/zbus/rpc/JsonRpcCodec;

    invoke-direct {v0}, Lorg/zbus/rpc/JsonRpcCodec;-><init>()V

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lorg/zbus/rpc/RpcInvoker;-><init>(Lorg/zbus/net/http/Message$MessageInvoker;Lorg/zbus/rpc/RpcCodec;Lorg/zbus/rpc/RpcConfig;)V

    return-void
.end method

.method public constructor <init>(Lorg/zbus/net/http/Message$MessageInvoker;Lorg/zbus/rpc/RpcCodec;)V
    .locals 1

    const/4 v0, 0x0

    .line 51
    invoke-direct {p0, p1, p2, v0}, Lorg/zbus/rpc/RpcInvoker;-><init>(Lorg/zbus/net/http/Message$MessageInvoker;Lorg/zbus/rpc/RpcCodec;Lorg/zbus/rpc/RpcConfig;)V

    return-void
.end method

.method public constructor <init>(Lorg/zbus/net/http/Message$MessageInvoker;Lorg/zbus/rpc/RpcCodec;Lorg/zbus/rpc/RpcConfig;)V
    .locals 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 41
    iput-object v0, p0, Lorg/zbus/rpc/RpcInvoker;->module:Ljava/lang/String;

    const-string v0, "UTF-8"

    .line 42
    iput-object v0, p0, Lorg/zbus/rpc/RpcInvoker;->encoding:Ljava/lang/String;

    const/16 v0, 0x2710

    .line 43
    iput v0, p0, Lorg/zbus/rpc/RpcInvoker;->timeout:I

    const/4 v0, 0x0

    .line 44
    iput-boolean v0, p0, Lorg/zbus/rpc/RpcInvoker;->verbose:Z

    .line 59
    iput-object p1, p0, Lorg/zbus/rpc/RpcInvoker;->messageInvoker:Lorg/zbus/net/http/Message$MessageInvoker;

    .line 60
    iput-object p2, p0, Lorg/zbus/rpc/RpcInvoker;->codec:Lorg/zbus/rpc/RpcCodec;

    if-eqz p3, :cond_0

    .line 62
    invoke-virtual {p3}, Lorg/zbus/rpc/RpcConfig;->getModule()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/rpc/RpcInvoker;->module:Ljava/lang/String;

    .line 63
    invoke-virtual {p3}, Lorg/zbus/rpc/RpcConfig;->getTimeout()I

    move-result p1

    iput p1, p0, Lorg/zbus/rpc/RpcInvoker;->timeout:I

    .line 64
    invoke-virtual {p3}, Lorg/zbus/rpc/RpcConfig;->getEncoding()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/zbus/rpc/RpcInvoker;->encoding:Ljava/lang/String;

    .line 65
    invoke-virtual {p3}, Lorg/zbus/rpc/RpcConfig;->isVerbose()Z

    move-result p1

    iput-boolean p1, p0, Lorg/zbus/rpc/RpcInvoker;->verbose:Z

    :cond_0
    return-void
.end method

.method public constructor <init>(Lorg/zbus/net/http/Message$MessageInvoker;Lorg/zbus/rpc/RpcConfig;)V
    .locals 1

    .line 55
    new-instance v0, Lorg/zbus/rpc/JsonRpcCodec;

    invoke-direct {v0}, Lorg/zbus/rpc/JsonRpcCodec;-><init>()V

    invoke-direct {p0, p1, v0, p2}, Lorg/zbus/rpc/RpcInvoker;-><init>(Lorg/zbus/net/http/Message$MessageInvoker;Lorg/zbus/rpc/RpcCodec;Lorg/zbus/rpc/RpcConfig;)V

    return-void
.end method

.method static synthetic access$000(Lorg/zbus/rpc/RpcInvoker;Lorg/zbus/rpc/RpcCodec$Response;)Ljava/lang/Object;
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lorg/zbus/rpc/RpcInvoker;->extractResult(Lorg/zbus/rpc/RpcCodec$Response;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lorg/zbus/rpc/RpcInvoker;)Lorg/zbus/rpc/RpcCodec;
    .locals 0

    .line 35
    iget-object p0, p0, Lorg/zbus/rpc/RpcInvoker;->codec:Lorg/zbus/rpc/RpcCodec;

    return-object p0
.end method

.method static synthetic access$200()Lorg/zbus/kit/log/Logger;
    .locals 1

    .line 35
    sget-object v0, Lorg/zbus/rpc/RpcInvoker;->log:Lorg/zbus/kit/log/Logger;

    return-object v0
.end method

.method private extractResult(Lorg/zbus/rpc/RpcCodec$Response;)Ljava/lang/Object;
    .locals 2

    .line 193
    invoke-virtual {p1}, Lorg/zbus/rpc/RpcCodec$Response;->getStackTrace()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 194
    invoke-virtual {p1}, Lorg/zbus/rpc/RpcCodec$Response;->getError()Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 196
    instance-of p1, v0, Ljava/lang/RuntimeException;

    if-eqz p1, :cond_0

    .line 197
    check-cast v0, Ljava/lang/RuntimeException;

    throw v0

    .line 199
    :cond_0
    new-instance p1, Lorg/zbus/rpc/RpcException;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    invoke-direct {p1, v1, v0}, Lorg/zbus/rpc/RpcException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 201
    :cond_1
    new-instance v0, Lorg/zbus/rpc/RpcException;

    invoke-virtual {p1}, Lorg/zbus/rpc/RpcCodec$Response;->getStackTrace()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/zbus/rpc/RpcException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 204
    :cond_2
    invoke-virtual {p1}, Lorg/zbus/rpc/RpcCodec$Response;->getResult()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public getEncoding()Ljava/lang/String;
    .locals 1

    .line 208
    iget-object v0, p0, Lorg/zbus/rpc/RpcInvoker;->encoding:Ljava/lang/String;

    return-object v0
.end method

.method public getModule()Ljava/lang/String;
    .locals 1

    .line 216
    iget-object v0, p0, Lorg/zbus/rpc/RpcInvoker;->module:Ljava/lang/String;

    return-object v0
.end method

.method public getTimeout()I
    .locals 1

    .line 229
    iget v0, p0, Lorg/zbus/rpc/RpcInvoker;->timeout:I

    return v0
.end method

.method public invokeAsync(Ljava/lang/Class;Lorg/zbus/rpc/RpcCodec$Request;Lorg/zbus/net/Sync$ResultCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Lorg/zbus/rpc/RpcCodec$Request;",
            "Lorg/zbus/net/Sync$ResultCallback<",
            "TT;>;)V"
        }
    .end annotation

    .line 151
    new-instance v0, Lorg/zbus/rpc/RpcInvoker$1;

    invoke-direct {v0, p0, p1, p3}, Lorg/zbus/rpc/RpcInvoker$1;-><init>(Lorg/zbus/rpc/RpcInvoker;Ljava/lang/Class;Lorg/zbus/net/Sync$ResultCallback;)V

    invoke-virtual {p0, p2, v0}, Lorg/zbus/rpc/RpcInvoker;->invokeAsync(Lorg/zbus/rpc/RpcCodec$Request;Lorg/zbus/net/Sync$ResultCallback;)V

    return-void
.end method

.method public invokeAsync(Lorg/zbus/rpc/RpcCodec$Request;Lorg/zbus/net/Sync$ResultCallback;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zbus/rpc/RpcCodec$Request;",
            "Lorg/zbus/net/Sync$ResultCallback<",
            "Lorg/zbus/rpc/RpcCodec$Response;",
            ">;)V"
        }
    .end annotation

    .line 167
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 168
    iget-object v2, p0, Lorg/zbus/rpc/RpcInvoker;->codec:Lorg/zbus/rpc/RpcCodec;

    invoke-interface {v2, p1}, Lorg/zbus/rpc/RpcCodec;->encodeRequest(Lorg/zbus/rpc/RpcCodec$Request;)Lorg/zbus/net/http/Message;

    move-result-object p1

    .line 169
    invoke-virtual {p0}, Lorg/zbus/rpc/RpcInvoker;->isVerbose()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 170
    sget-object v2, Lorg/zbus/rpc/RpcInvoker;->log:Lorg/zbus/kit/log/Logger;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    const-string v4, "[REQ]: %s"

    invoke-virtual {v2, v4, v3}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 173
    :cond_0
    :try_start_0
    iget-object v2, p0, Lorg/zbus/rpc/RpcInvoker;->messageInvoker:Lorg/zbus/net/http/Message$MessageInvoker;

    new-instance v3, Lorg/zbus/rpc/RpcInvoker$2;

    invoke-direct {v3, p0, v0, v1, p2}, Lorg/zbus/rpc/RpcInvoker$2;-><init>(Lorg/zbus/rpc/RpcInvoker;JLorg/zbus/net/Sync$ResultCallback;)V

    invoke-interface {v2, p1, v3}, Lorg/zbus/net/http/Message$MessageInvoker;->invokeAsync(Ljava/lang/Object;Lorg/zbus/net/Sync$ResultCallback;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 187
    new-instance p2, Lorg/zbus/rpc/RpcException;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Lorg/zbus/rpc/RpcException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public varargs invokeSync(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")TT;"
        }
    .end annotation

    .line 80
    new-instance v0, Lorg/zbus/rpc/RpcCodec$Request;

    invoke-direct {v0}, Lorg/zbus/rpc/RpcCodec$Request;-><init>()V

    iget-object v1, p0, Lorg/zbus/rpc/RpcInvoker;->module:Ljava/lang/String;

    .line 81
    invoke-virtual {v0, v1}, Lorg/zbus/rpc/RpcCodec$Request;->module(Ljava/lang/String;)Lorg/zbus/rpc/RpcCodec$Request;

    move-result-object v0

    .line 82
    invoke-virtual {v0, p2}, Lorg/zbus/rpc/RpcCodec$Request;->method(Ljava/lang/String;)Lorg/zbus/rpc/RpcCodec$Request;

    move-result-object p2

    .line 83
    invoke-virtual {p2, p3}, Lorg/zbus/rpc/RpcCodec$Request;->paramTypes([Ljava/lang/Class;)Lorg/zbus/rpc/RpcCodec$Request;

    move-result-object p2

    .line 84
    invoke-virtual {p2, p4}, Lorg/zbus/rpc/RpcCodec$Request;->params([Ljava/lang/Object;)Lorg/zbus/rpc/RpcCodec$Request;

    move-result-object p2

    iget-object p3, p0, Lorg/zbus/rpc/RpcInvoker;->encoding:Ljava/lang/String;

    .line 85
    invoke-virtual {p2, p3}, Lorg/zbus/rpc/RpcCodec$Request;->encoding(Ljava/lang/String;)Lorg/zbus/rpc/RpcCodec$Request;

    move-result-object p2

    .line 87
    invoke-virtual {p0, p1, p2}, Lorg/zbus/rpc/RpcInvoker;->invokeSync(Ljava/lang/Class;Lorg/zbus/rpc/RpcCodec$Request;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public varargs invokeSync(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ")TT;"
        }
    .end annotation

    .line 70
    new-instance v0, Lorg/zbus/rpc/RpcCodec$Request;

    invoke-direct {v0}, Lorg/zbus/rpc/RpcCodec$Request;-><init>()V

    iget-object v1, p0, Lorg/zbus/rpc/RpcInvoker;->module:Ljava/lang/String;

    .line 71
    invoke-virtual {v0, v1}, Lorg/zbus/rpc/RpcCodec$Request;->module(Ljava/lang/String;)Lorg/zbus/rpc/RpcCodec$Request;

    move-result-object v0

    .line 72
    invoke-virtual {v0, p2}, Lorg/zbus/rpc/RpcCodec$Request;->method(Ljava/lang/String;)Lorg/zbus/rpc/RpcCodec$Request;

    move-result-object p2

    .line 73
    invoke-virtual {p2, p3}, Lorg/zbus/rpc/RpcCodec$Request;->params([Ljava/lang/Object;)Lorg/zbus/rpc/RpcCodec$Request;

    move-result-object p2

    iget-object p3, p0, Lorg/zbus/rpc/RpcInvoker;->encoding:Ljava/lang/String;

    .line 74
    invoke-virtual {p2, p3}, Lorg/zbus/rpc/RpcCodec$Request;->encoding(Ljava/lang/String;)Lorg/zbus/rpc/RpcCodec$Request;

    move-result-object p2

    .line 76
    invoke-virtual {p0, p1, p2}, Lorg/zbus/rpc/RpcInvoker;->invokeSync(Ljava/lang/Class;Lorg/zbus/rpc/RpcCodec$Request;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public invokeSync(Ljava/lang/Class;Lorg/zbus/rpc/RpcCodec$Request;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;",
            "Lorg/zbus/rpc/RpcCodec$Request;",
            ")TT;"
        }
    .end annotation

    .line 91
    invoke-virtual {p0, p2}, Lorg/zbus/rpc/RpcInvoker;->invokeSync(Lorg/zbus/rpc/RpcCodec$Request;)Lorg/zbus/rpc/RpcCodec$Response;

    move-result-object p2

    .line 94
    :try_start_0
    iget-object v0, p0, Lorg/zbus/rpc/RpcInvoker;->codec:Lorg/zbus/rpc/RpcCodec;

    invoke-direct {p0, p2}, Lorg/zbus/rpc/RpcInvoker;->extractResult(Lorg/zbus/rpc/RpcCodec$Response;)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {v0, p2, p1}, Lorg/zbus/rpc/RpcCodec;->convert(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 97
    new-instance p2, Lorg/zbus/rpc/RpcException;

    invoke-virtual {p1}, Ljava/lang/ClassNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/ClassNotFoundException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    invoke-direct {p2, v0, p1}, Lorg/zbus/rpc/RpcException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method public varargs invokeSync(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 107
    new-instance v0, Lorg/zbus/rpc/RpcCodec$Request;

    invoke-direct {v0}, Lorg/zbus/rpc/RpcCodec$Request;-><init>()V

    iget-object v1, p0, Lorg/zbus/rpc/RpcInvoker;->module:Ljava/lang/String;

    .line 108
    invoke-virtual {v0, v1}, Lorg/zbus/rpc/RpcCodec$Request;->module(Ljava/lang/String;)Lorg/zbus/rpc/RpcCodec$Request;

    move-result-object v0

    .line 109
    invoke-virtual {v0, p1}, Lorg/zbus/rpc/RpcCodec$Request;->method(Ljava/lang/String;)Lorg/zbus/rpc/RpcCodec$Request;

    move-result-object p1

    .line 110
    invoke-virtual {p1, p2}, Lorg/zbus/rpc/RpcCodec$Request;->paramTypes([Ljava/lang/Class;)Lorg/zbus/rpc/RpcCodec$Request;

    move-result-object p1

    .line 111
    invoke-virtual {p1, p3}, Lorg/zbus/rpc/RpcCodec$Request;->params([Ljava/lang/Object;)Lorg/zbus/rpc/RpcCodec$Request;

    move-result-object p1

    iget-object p2, p0, Lorg/zbus/rpc/RpcInvoker;->encoding:Ljava/lang/String;

    .line 112
    invoke-virtual {p1, p2}, Lorg/zbus/rpc/RpcCodec$Request;->encoding(Ljava/lang/String;)Lorg/zbus/rpc/RpcCodec$Request;

    move-result-object p1

    .line 114
    invoke-virtual {p0, p1}, Lorg/zbus/rpc/RpcInvoker;->invokeSync(Lorg/zbus/rpc/RpcCodec$Request;)Lorg/zbus/rpc/RpcCodec$Response;

    move-result-object p1

    .line 115
    invoke-direct {p0, p1}, Lorg/zbus/rpc/RpcInvoker;->extractResult(Lorg/zbus/rpc/RpcCodec$Response;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public varargs invokeSync(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    .line 103
    invoke-virtual {p0, p1, v0, p2}, Lorg/zbus/rpc/RpcInvoker;->invokeSync(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public invokeSync(Lorg/zbus/rpc/RpcCodec$Request;)Lorg/zbus/rpc/RpcCodec$Response;
    .locals 12

    .line 121
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 122
    iget-object v2, p0, Lorg/zbus/rpc/RpcInvoker;->codec:Lorg/zbus/rpc/RpcCodec;

    invoke-interface {v2, p1}, Lorg/zbus/rpc/RpcCodec;->encodeRequest(Lorg/zbus/rpc/RpcCodec$Request;)Lorg/zbus/net/http/Message;

    move-result-object v2

    .line 123
    invoke-virtual {p0}, Lorg/zbus/rpc/RpcInvoker;->isVerbose()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_0

    .line 124
    sget-object v3, Lorg/zbus/rpc/RpcInvoker;->log:Lorg/zbus/kit/log/Logger;

    const-string v6, "[REQ]: %s"

    new-array v7, v5, [Ljava/lang/Object;

    aput-object v2, v7, v4

    invoke-virtual {v3, v6, v7}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 127
    :cond_0
    iget-object v3, p0, Lorg/zbus/rpc/RpcInvoker;->messageInvoker:Lorg/zbus/net/http/Message$MessageInvoker;

    iget v6, p0, Lorg/zbus/rpc/RpcInvoker;->timeout:I

    invoke-interface {v3, v2, v6}, Lorg/zbus/net/http/Message$MessageInvoker;->invokeSync(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/zbus/net/http/Message;

    .line 129
    invoke-virtual {p0}, Lorg/zbus/rpc/RpcInvoker;->isVerbose()Z

    move-result v6

    const/4 v7, 0x2

    if-eqz v6, :cond_1

    .line 130
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 131
    sget-object v6, Lorg/zbus/rpc/RpcInvoker;->log:Lorg/zbus/kit/log/Logger;

    const-string v10, "[REP]: Time cost=%dms\n%s"

    new-array v11, v7, [Ljava/lang/Object;

    sub-long/2addr v8, v0

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v11, v4

    aput-object v3, v11, v5

    invoke-virtual {v6, v10, v11}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    if-eqz v3, :cond_2

    .line 146
    iget-object p1, p0, Lorg/zbus/rpc/RpcInvoker;->codec:Lorg/zbus/rpc/RpcCodec;

    invoke-interface {p1, v3}, Lorg/zbus/rpc/RpcCodec;->decodeResponse(Lorg/zbus/net/http/Message;)Lorg/zbus/rpc/RpcCodec$Response;

    move-result-object p1

    return-object p1

    :cond_2
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    .line 141
    iget-object v1, p0, Lorg/zbus/rpc/RpcInvoker;->module:Ljava/lang/String;

    aput-object v1, v0, v4

    .line 142
    invoke-virtual {p1}, Lorg/zbus/rpc/RpcCodec$Request;->getMethod()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v5

    invoke-virtual {v2}, Lorg/zbus/net/http/Message;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v7

    const-string p1, "module(%s)-method(%s) request timeout\n%s"

    .line 141
    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 143
    new-instance v0, Lorg/zbus/rpc/RpcException;

    invoke-direct {v0, p1}, Lorg/zbus/rpc/RpcException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_0
    move-exception p1

    .line 137
    new-instance v0, Lorg/zbus/rpc/RpcException;

    invoke-virtual {p1}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/zbus/rpc/RpcException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    :catch_1
    move-exception p1

    .line 135
    new-instance v0, Lorg/zbus/rpc/RpcException;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lorg/zbus/rpc/RpcException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public isVerbose()Z
    .locals 1

    .line 237
    iget-boolean v0, p0, Lorg/zbus/rpc/RpcInvoker;->verbose:Z

    return v0
.end method

.method public module(Ljava/lang/String;)Lorg/zbus/rpc/RpcInvoker;
    .locals 0

    .line 224
    iput-object p1, p0, Lorg/zbus/rpc/RpcInvoker;->module:Ljava/lang/String;

    return-object p0
.end method

.method public setEncoding(Ljava/lang/String;)V
    .locals 0

    .line 212
    iput-object p1, p0, Lorg/zbus/rpc/RpcInvoker;->encoding:Ljava/lang/String;

    return-void
.end method

.method public setModule(Ljava/lang/String;)V
    .locals 0

    .line 220
    iput-object p1, p0, Lorg/zbus/rpc/RpcInvoker;->module:Ljava/lang/String;

    return-void
.end method

.method public setTimeout(I)V
    .locals 0

    .line 233
    iput p1, p0, Lorg/zbus/rpc/RpcInvoker;->timeout:I

    return-void
.end method

.method public setVerbose(Z)V
    .locals 0

    .line 241
    iput-boolean p1, p0, Lorg/zbus/rpc/RpcInvoker;->verbose:Z

    return-void
.end method
