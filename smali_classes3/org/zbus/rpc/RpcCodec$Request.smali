.class public Lorg/zbus/rpc/RpcCodec$Request;
.super Ljava/lang/Object;
.source "RpcCodec.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zbus/rpc/RpcCodec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Request"
.end annotation


# instance fields
.field private encoding:Ljava/lang/String;

.field private method:Ljava/lang/String;

.field private module:Ljava/lang/String;

.field private paramTypes:[Ljava/lang/String;

.field private params:[Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 49
    iput-object v0, p0, Lorg/zbus/rpc/RpcCodec$Request;->module:Ljava/lang/String;

    const-string v0, "UTF-8"

    .line 53
    iput-object v0, p0, Lorg/zbus/rpc/RpcCodec$Request;->encoding:Ljava/lang/String;

    return-void
.end method

.method public static normalize(Lorg/zbus/rpc/RpcCodec$Request;)V
    .locals 1

    .line 113
    iget-object v0, p0, Lorg/zbus/rpc/RpcCodec$Request;->module:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    .line 114
    iput-object v0, p0, Lorg/zbus/rpc/RpcCodec$Request;->module:Ljava/lang/String;

    .line 116
    :cond_0
    iget-object v0, p0, Lorg/zbus/rpc/RpcCodec$Request;->params:[Ljava/lang/Object;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    .line 117
    iput-object v0, p0, Lorg/zbus/rpc/RpcCodec$Request;->params:[Ljava/lang/Object;

    :cond_1
    return-void
.end method


# virtual methods
.method public encoding(Ljava/lang/String;)Lorg/zbus/rpc/RpcCodec$Request;
    .locals 0

    .line 99
    iput-object p1, p0, Lorg/zbus/rpc/RpcCodec$Request;->encoding:Ljava/lang/String;

    return-object p0
.end method

.method public getEncoding()Ljava/lang/String;
    .locals 1

    .line 80
    iget-object v0, p0, Lorg/zbus/rpc/RpcCodec$Request;->encoding:Ljava/lang/String;

    return-object v0
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 62
    iget-object v0, p0, Lorg/zbus/rpc/RpcCodec$Request;->method:Ljava/lang/String;

    return-object v0
.end method

.method public getModule()Ljava/lang/String;
    .locals 1

    .line 56
    iget-object v0, p0, Lorg/zbus/rpc/RpcCodec$Request;->module:Ljava/lang/String;

    return-object v0
.end method

.method public getParamTypes()[Ljava/lang/String;
    .locals 1

    .line 74
    iget-object v0, p0, Lorg/zbus/rpc/RpcCodec$Request;->paramTypes:[Ljava/lang/String;

    return-object v0
.end method

.method public getParams()[Ljava/lang/Object;
    .locals 1

    .line 68
    iget-object v0, p0, Lorg/zbus/rpc/RpcCodec$Request;->params:[Ljava/lang/Object;

    return-object v0
.end method

.method public method(Ljava/lang/String;)Lorg/zbus/rpc/RpcCodec$Request;
    .locals 0

    .line 87
    iput-object p1, p0, Lorg/zbus/rpc/RpcCodec$Request;->method:Ljava/lang/String;

    return-object p0
.end method

.method public module(Ljava/lang/String;)Lorg/zbus/rpc/RpcCodec$Request;
    .locals 0

    .line 91
    iput-object p1, p0, Lorg/zbus/rpc/RpcCodec$Request;->module:Ljava/lang/String;

    return-object p0
.end method

.method public varargs paramTypes([Ljava/lang/Class;)Lorg/zbus/rpc/RpcCodec$Request;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Class<",
            "*>;)",
            "Lorg/zbus/rpc/RpcCodec$Request;"
        }
    .end annotation

    if-nez p1, :cond_0

    return-object p0

    .line 104
    :cond_0
    array-length v0, p1

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lorg/zbus/rpc/RpcCodec$Request;->paramTypes:[Ljava/lang/String;

    const/4 v0, 0x0

    .line 105
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_1

    .line 106
    iget-object v1, p0, Lorg/zbus/rpc/RpcCodec$Request;->paramTypes:[Ljava/lang/String;

    aget-object v2, p1, v0

    invoke-virtual {v2}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method public varargs params([Ljava/lang/Object;)Lorg/zbus/rpc/RpcCodec$Request;
    .locals 0

    .line 95
    iput-object p1, p0, Lorg/zbus/rpc/RpcCodec$Request;->params:[Ljava/lang/Object;

    return-object p0
.end method

.method public setEncoding(Ljava/lang/String;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lorg/zbus/rpc/RpcCodec$Request;->encoding:Ljava/lang/String;

    return-void
.end method

.method public setMethod(Ljava/lang/String;)V
    .locals 0

    .line 65
    iput-object p1, p0, Lorg/zbus/rpc/RpcCodec$Request;->method:Ljava/lang/String;

    return-void
.end method

.method public setModule(Ljava/lang/String;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lorg/zbus/rpc/RpcCodec$Request;->module:Ljava/lang/String;

    return-void
.end method

.method public setParamTypes([Ljava/lang/String;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lorg/zbus/rpc/RpcCodec$Request;->paramTypes:[Ljava/lang/String;

    return-void
.end method

.method public setParams([Ljava/lang/Object;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lorg/zbus/rpc/RpcCodec$Request;->params:[Ljava/lang/Object;

    return-void
.end method
