.class public Lcom/taobao/aranger/core/handler/reply/impl/GetInstanceReplyHandler;
.super Lcom/taobao/aranger/core/handler/reply/BaseReplyHandler;
.source "GetInstanceReplyHandler.java"


# static fields
.field private static final sProxyMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/taobao/aranger/intf/IObjectProxy;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private mObjectClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field

.field private mObjectProxy:Lcom/taobao/aranger/intf/IObjectProxy;

.field private mProxyConstructor:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor<",
            "*>;"
        }
    .end annotation
.end field

.field private mSingleId:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/taobao/aranger/core/handler/reply/impl/GetInstanceReplyHandler;->sProxyMap:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method public constructor <init>(Lcom/taobao/aranger/core/entity/Call;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/taobao/aranger/exception/IPCException;
        }
    .end annotation

    .line 35
    invoke-direct {p0, p1}, Lcom/taobao/aranger/core/handler/reply/BaseReplyHandler;-><init>(Lcom/taobao/aranger/core/entity/Call;)V

    .line 36
    invoke-static {}, Lcom/taobao/aranger/utils/TypeCenter;->getInstance()Lcom/taobao/aranger/utils/TypeCenter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/taobao/aranger/core/entity/Call;->getObjectWrapper()Lcom/taobao/aranger/core/wrapper/ObjectWrapper;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/taobao/aranger/utils/TypeCenter;->getClassType(Lcom/taobao/aranger/core/wrapper/BaseWrapper;)Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/aranger/core/handler/reply/impl/GetInstanceReplyHandler;->mObjectClass:Ljava/lang/Class;

    .line 37
    sget-object v0, Lcom/taobao/aranger/core/handler/reply/impl/GetInstanceReplyHandler;->sProxyMap:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v1, p0, Lcom/taobao/aranger/core/handler/reply/impl/GetInstanceReplyHandler;->mObjectClass:Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/taobao/aranger/intf/IObjectProxy;

    iput-object v0, p0, Lcom/taobao/aranger/core/handler/reply/impl/GetInstanceReplyHandler;->mObjectProxy:Lcom/taobao/aranger/intf/IObjectProxy;

    .line 38
    iget-object v0, p0, Lcom/taobao/aranger/core/handler/reply/impl/GetInstanceReplyHandler;->mObjectProxy:Lcom/taobao/aranger/intf/IObjectProxy;

    if-nez v0, :cond_0

    .line 39
    invoke-virtual {p1}, Lcom/taobao/aranger/core/entity/Call;->getMethodWrapper()Lcom/taobao/aranger/core/wrapper/MethodWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/taobao/aranger/core/entity/Call;->getParameterWrappers()[Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/taobao/aranger/utils/TypeUtils;->getMethodId(Ljava/lang/String;[Lcom/taobao/aranger/core/wrapper/ParameterWrapper;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/taobao/aranger/core/handler/reply/impl/GetInstanceReplyHandler;->mSingleId:Ljava/lang/String;

    .line 42
    invoke-static {}, Lcom/taobao/aranger/utils/TypeCenter;->getInstance()Lcom/taobao/aranger/utils/TypeCenter;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/taobao/aranger/core/handler/reply/impl/GetInstanceReplyHandler;->mObjectClass:Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "$$IPCProxy"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/taobao/aranger/utils/TypeCenter;->getClassType(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Class;

    .line 41
    invoke-static {p1, v0}, Lcom/taobao/aranger/utils/TypeUtils;->getConstructor(Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    iput-object p1, p0, Lcom/taobao/aranger/core/handler/reply/impl/GetInstanceReplyHandler;->mProxyConstructor:Ljava/lang/reflect/Constructor;

    :cond_0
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

    .line 49
    :try_start_0
    iget-object v0, p0, Lcom/taobao/aranger/core/handler/reply/impl/GetInstanceReplyHandler;->mObjectProxy:Lcom/taobao/aranger/intf/IObjectProxy;

    if-nez v0, :cond_0

    .line 50
    iget-object v0, p0, Lcom/taobao/aranger/core/handler/reply/impl/GetInstanceReplyHandler;->mProxyConstructor:Ljava/lang/reflect/Constructor;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/taobao/aranger/intf/IObjectProxy;

    iput-object v0, p0, Lcom/taobao/aranger/core/handler/reply/impl/GetInstanceReplyHandler;->mObjectProxy:Lcom/taobao/aranger/intf/IObjectProxy;

    .line 51
    iget-object v0, p0, Lcom/taobao/aranger/core/handler/reply/impl/GetInstanceReplyHandler;->mObjectProxy:Lcom/taobao/aranger/intf/IObjectProxy;

    iget-object v1, p0, Lcom/taobao/aranger/core/handler/reply/impl/GetInstanceReplyHandler;->mSingleId:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Lcom/taobao/aranger/intf/IObjectProxy;->create(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 52
    sget-object p1, Lcom/taobao/aranger/core/handler/reply/impl/GetInstanceReplyHandler;->sProxyMap:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v0, p0, Lcom/taobao/aranger/core/handler/reply/impl/GetInstanceReplyHandler;->mObjectClass:Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/aranger/core/handler/reply/impl/GetInstanceReplyHandler;->mObjectProxy:Lcom/taobao/aranger/intf/IObjectProxy;

    invoke-virtual {p1, v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    :cond_0
    invoke-static {}, Lcom/taobao/aranger/utils/ObjectCenter;->getInstance()Lcom/taobao/aranger/utils/ObjectCenter;

    move-result-object p1

    iget-object v0, p0, Lcom/taobao/aranger/core/handler/reply/impl/GetInstanceReplyHandler;->mCall:Lcom/taobao/aranger/core/entity/Call;

    invoke-virtual {v0}, Lcom/taobao/aranger/core/entity/Call;->getObjectWrapper()Lcom/taobao/aranger/core/wrapper/ObjectWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/aranger/core/wrapper/ObjectWrapper;->getTimeStamp()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/aranger/core/handler/reply/impl/GetInstanceReplyHandler;->mObjectProxy:Lcom/taobao/aranger/intf/IObjectProxy;

    invoke-virtual {p1, v0, v1}, Lcom/taobao/aranger/utils/ObjectCenter;->putObject(Ljava/lang/String;Lcom/taobao/aranger/intf/IObjectProxy;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x0

    return-object p1

    :catch_0
    move-exception p1

    .line 57
    instance-of v0, p1, Lcom/taobao/aranger/exception/IPCException;

    if-eqz v0, :cond_1

    .line 58
    check-cast p1, Lcom/taobao/aranger/exception/IPCException;

    throw p1

    .line 60
    :cond_1
    new-instance v0, Lcom/taobao/aranger/exception/IPCException;

    const/16 v1, 0x18

    invoke-direct {v0, v1, p1}, Lcom/taobao/aranger/exception/IPCException;-><init>(ILjava/lang/Throwable;)V

    throw v0
.end method
