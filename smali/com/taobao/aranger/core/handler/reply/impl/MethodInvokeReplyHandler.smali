.class public Lcom/taobao/aranger/core/handler/reply/impl/MethodInvokeReplyHandler;
.super Lcom/taobao/aranger/core/handler/reply/BaseReplyHandler;
.source "MethodInvokeReplyHandler.java"


# instance fields
.field private final mMethodId:Ljava/lang/String;

.field private final mObjectProxy:Lcom/taobao/aranger/intf/IObjectProxy;


# direct methods
.method public constructor <init>(Lcom/taobao/aranger/core/entity/Call;)V
    .locals 2

    .line 24
    invoke-direct {p0, p1}, Lcom/taobao/aranger/core/handler/reply/BaseReplyHandler;-><init>(Lcom/taobao/aranger/core/entity/Call;)V

    .line 26
    invoke-static {}, Lcom/taobao/aranger/utils/ObjectCenter;->getInstance()Lcom/taobao/aranger/utils/ObjectCenter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/taobao/aranger/core/entity/Call;->getObjectWrapper()Lcom/taobao/aranger/core/wrapper/ObjectWrapper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/taobao/aranger/core/wrapper/ObjectWrapper;->getTimeStamp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/taobao/aranger/utils/ObjectCenter;->getObject(Ljava/lang/String;)Lcom/taobao/aranger/intf/IObjectProxy;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/aranger/core/handler/reply/impl/MethodInvokeReplyHandler;->mObjectProxy:Lcom/taobao/aranger/intf/IObjectProxy;

    .line 28
    invoke-virtual {p1}, Lcom/taobao/aranger/core/entity/Call;->getMethodWrapper()Lcom/taobao/aranger/core/wrapper/MethodWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/taobao/aranger/core/entity/Call;->getMethodWrapper()Lcom/taobao/aranger/core/wrapper/MethodWrapper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->getParameterTypes()[Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/taobao/aranger/utils/TypeUtils;->getMethodId(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/taobao/aranger/core/handler/reply/impl/MethodInvokeReplyHandler;->mMethodId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public invoke([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/taobao/aranger/exception/IPCException;
        }
    .end annotation

    .line 33
    iget-object v0, p0, Lcom/taobao/aranger/core/handler/reply/impl/MethodInvokeReplyHandler;->mObjectProxy:Lcom/taobao/aranger/intf/IObjectProxy;

    if-eqz v0, :cond_1

    .line 37
    :try_start_0
    iget-object v1, p0, Lcom/taobao/aranger/core/handler/reply/impl/MethodInvokeReplyHandler;->mMethodId:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Lcom/taobao/aranger/intf/IObjectProxy;->invoke(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 39
    instance-of v0, p1, Lcom/taobao/aranger/exception/IPCException;

    if-eqz v0, :cond_0

    .line 40
    check-cast p1, Lcom/taobao/aranger/exception/IPCException;

    throw p1

    .line 42
    :cond_0
    new-instance v0, Lcom/taobao/aranger/exception/IPCException;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p1}, Lcom/taobao/aranger/exception/IPCException;-><init>(ILjava/lang/Throwable;)V

    throw v0

    .line 34
    :cond_1
    new-instance p1, Lcom/taobao/aranger/exception/IPCException;

    const/16 v0, 0x16

    const-string v1, "can\'t find ipc object proxy"

    invoke-direct {p1, v0, v1}, Lcom/taobao/aranger/exception/IPCException;-><init>(ILjava/lang/String;)V

    throw p1
.end method
