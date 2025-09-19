.class abstract Lcom/taobao/aranger/core/handler/invoc/IPCInvocationHandler;
.super Ljava/lang/Object;
.source "IPCInvocationHandler.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    const-class v0, Lcom/taobao/aranger/core/handler/invoc/IPCInvocationHandler;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/taobao/aranger/core/handler/invoc/IPCInvocationHandler;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private processReply(Lcom/taobao/aranger/core/entity/Reply;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/taobao/aranger/exception/IPCException;
        }
    .end annotation

    .line 66
    invoke-virtual {p1}, Lcom/taobao/aranger/core/entity/Reply;->getFlowParameterWrappers()[Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-virtual {p1}, Lcom/taobao/aranger/core/entity/Reply;->getFlowParameterWrappers()[Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    move-result-object v0

    array-length v0, v0

    if-eqz v0, :cond_8

    .line 67
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    .line 68
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getParameterAnnotations()[[Ljava/lang/annotation/Annotation;

    move-result-object p2

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 70
    :goto_0
    array-length v4, p3

    if-ge v2, v4, :cond_8

    .line 76
    :try_start_0
    aget-object v4, p2, v2

    const-class v5, Lcom/taobao/aranger/annotation/parameter/out;

    invoke-static {v4, v5}, Lcom/taobao/aranger/utils/TypeUtils;->arrayContainsAnnotation([Ljava/lang/annotation/Annotation;Ljava/lang/Class;)Z

    move-result v4

    if-nez v4, :cond_0

    aget-object v4, p2, v2

    const-class v5, Lcom/taobao/aranger/annotation/parameter/inout;

    .line 77
    invoke-static {v4, v5}, Lcom/taobao/aranger/utils/TypeUtils;->arrayContainsAnnotation([Ljava/lang/annotation/Annotation;Ljava/lang/Class;)Z

    move-result v4

    if-eqz v4, :cond_7

    .line 78
    :cond_0
    invoke-virtual {p1}, Lcom/taobao/aranger/core/entity/Reply;->getFlowParameterWrappers()[Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    move-result-object v4

    add-int/lit8 v5, v3, 0x1

    aget-object v3, v4, v3

    invoke-virtual {v3}, Lcom/taobao/aranger/core/wrapper/ParameterWrapper;->getData()Ljava/lang/Object;

    move-result-object v3

    .line 79
    aget-object v4, p3, v2

    if-nez v4, :cond_1

    .line 80
    aput-object v3, p3, v2

    goto/16 :goto_2

    .line 81
    :cond_1
    aget-object v4, v0, v2

    invoke-virtual {v4}, Ljava/lang/Class;->isArray()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 82
    aget-object v4, v0, v2

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    aget-object v6, p3, v2

    invoke-static {v4, v6, v3}, Lcom/taobao/aranger/utils/TypeUtils;->convertObjectToArray(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    goto/16 :goto_2

    .line 83
    :cond_2
    const-class v4, Ljava/util/List;

    aget-object v6, v0, v2

    invoke-virtual {v4, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 84
    aget-object v4, p3, v2

    check-cast v4, Ljava/util/List;

    check-cast v3, Ljava/util/List;

    invoke-static {v4, v3}, Ljava/util/Collections;->copy(Ljava/util/List;Ljava/util/List;)V

    goto/16 :goto_2

    .line 85
    :cond_3
    const-class v4, Ljava/util/Map;

    aget-object v6, v0, v2

    invoke-virtual {v4, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 86
    check-cast v3, Ljava/util/Map;

    .line 87
    aget-object v4, p3, v2

    check-cast v4, Ljava/util/Map;

    .line 88
    invoke-interface {v4}, Ljava/util/Map;->clear()V

    if-eqz v3, :cond_6

    .line 90
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    .line 91
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 92
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v4, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 95
    :cond_4
    const-class v4, Lcom/taobao/aranger/intf/IDataFlow;

    aget-object v6, v0, v2

    invoke-virtual {v4, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 97
    aget-object v4, p3, v2

    check-cast v4, Lcom/taobao/aranger/intf/IDataFlow;

    invoke-interface {v4, v3}, Lcom/taobao/aranger/intf/IDataFlow;->readFromObject(Ljava/lang/Object;)V

    goto :goto_2

    .line 98
    :cond_5
    const-class v4, Landroid/os/Parcelable;

    aget-object v6, v0, v2

    invoke-virtual {v4, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 100
    aget-object v4, v0, v2

    const-string v6, "readFromParcel"

    const/4 v7, 0x1

    new-array v8, v7, [Ljava/lang/Class;

    const-class v9, Landroid/os/Parcel;

    aput-object v9, v8, v1

    invoke-virtual {v4, v6, v8}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 101
    invoke-virtual {v4, v7}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 102
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v6

    .line 103
    check-cast v3, Landroid/os/Parcelable;

    invoke-interface {v3, v6, v1}, Landroid/os/Parcelable;->writeToParcel(Landroid/os/Parcel;I)V

    .line 105
    invoke-virtual {v6, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 106
    aget-object v3, p3, v2

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v6, v7, v1

    invoke-virtual {v4, v3, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_6
    :goto_2
    move v3, v5

    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :catch_0
    move-exception p1

    .line 111
    sget-object p2, Lcom/taobao/aranger/core/handler/invoc/IPCInvocationHandler;->TAG:Ljava/lang/String;

    new-array p3, v1, [Ljava/lang/Object;

    const-string v0, "[processReply]"

    invoke-static {p2, v0, p1, p3}, Lcom/taobao/aranger/logs/IPCLog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 112
    new-instance p2, Lcom/taobao/aranger/exception/IPCException;

    const/16 p3, 0x1a

    invoke-direct {p2, p3, p1}, Lcom/taobao/aranger/exception/IPCException;-><init>(ILjava/lang/Throwable;)V

    throw p2

    .line 117
    :cond_8
    invoke-virtual {p1}, Lcom/taobao/aranger/core/entity/Reply;->getResult()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method abstract internalInvoke(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Lcom/taobao/aranger/core/entity/Reply;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/taobao/aranger/exception/IPCException;
        }
    .end annotation
.end method

.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/taobao/aranger/exception/IPCException;
        }
    .end annotation

    .line 35
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    move-result-object p1

    const-class v0, Ljava/lang/Object;

    if-ne p1, v0, :cond_0

    .line 37
    :try_start_0
    invoke-virtual {p2, p0, p3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 39
    new-instance p2, Lcom/taobao/aranger/exception/IPCException;

    const/16 p3, 0x12

    invoke-direct {p2, p3, p1}, Lcom/taobao/aranger/exception/IPCException;-><init>(ILjava/lang/Throwable;)V

    throw p2

    .line 42
    :cond_0
    invoke-virtual {p0, p2, p3}, Lcom/taobao/aranger/core/handler/invoc/IPCInvocationHandler;->internalInvoke(Ljava/lang/reflect/Method;[Ljava/lang/Object;)Lcom/taobao/aranger/core/entity/Reply;

    move-result-object p1

    invoke-direct {p0, p1, p2, p3}, Lcom/taobao/aranger/core/handler/invoc/IPCInvocationHandler;->processReply(Lcom/taobao/aranger/core/entity/Reply;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
