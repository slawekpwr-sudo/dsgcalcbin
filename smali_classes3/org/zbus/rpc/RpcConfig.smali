.class public Lorg/zbus/rpc/RpcConfig;
.super Ljava/lang/Object;
.source "RpcConfig.java"


# instance fields
.field protected encoding:Ljava/lang/String;

.field protected module:Ljava/lang/String;

.field protected timeout:I

.field protected verbose:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 27
    iput-object v0, p0, Lorg/zbus/rpc/RpcConfig;->module:Ljava/lang/String;

    const/16 v0, 0x2710

    .line 28
    iput v0, p0, Lorg/zbus/rpc/RpcConfig;->timeout:I

    const-string v0, "UTF-8"

    .line 29
    iput-object v0, p0, Lorg/zbus/rpc/RpcConfig;->encoding:Ljava/lang/String;

    const/4 v0, 0x0

    .line 30
    iput-boolean v0, p0, Lorg/zbus/rpc/RpcConfig;->verbose:Z

    return-void
.end method


# virtual methods
.method public getEncoding()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lorg/zbus/rpc/RpcConfig;->encoding:Ljava/lang/String;

    return-object v0
.end method

.method public getModule()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lorg/zbus/rpc/RpcConfig;->module:Ljava/lang/String;

    return-object v0
.end method

.method public getTimeout()I
    .locals 1

    .line 39
    iget v0, p0, Lorg/zbus/rpc/RpcConfig;->timeout:I

    return v0
.end method

.method public isVerbose()Z
    .locals 1

    .line 51
    iget-boolean v0, p0, Lorg/zbus/rpc/RpcConfig;->verbose:Z

    return v0
.end method

.method public setEncoding(Ljava/lang/String;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lorg/zbus/rpc/RpcConfig;->encoding:Ljava/lang/String;

    return-void
.end method

.method public setModule(Ljava/lang/String;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lorg/zbus/rpc/RpcConfig;->module:Ljava/lang/String;

    return-void
.end method

.method public setTimeout(I)V
    .locals 0

    .line 42
    iput p1, p0, Lorg/zbus/rpc/RpcConfig;->timeout:I

    return-void
.end method

.method public setVerbose(Z)V
    .locals 0

    .line 54
    iput-boolean p1, p0, Lorg/zbus/rpc/RpcConfig;->verbose:Z

    return-void
.end method
