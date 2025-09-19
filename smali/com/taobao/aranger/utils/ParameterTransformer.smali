.class public Lcom/taobao/aranger/utils/ParameterTransformer;
.super Ljava/lang/Object;
.source "ParameterTransformer.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static unWrapperParameters([Lcom/taobao/aranger/core/wrapper/ParameterWrapper;Ljava/util/List;)[Ljava/lang/Object;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/taobao/aranger/core/wrapper/ParameterWrapper;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)[",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/taobao/aranger/exception/IPCException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p0, :cond_0

    new-array p0, v0, [Ljava/lang/Object;

    return-object p0

    .line 105
    :cond_0
    array-length v1, p0

    .line 106
    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_6

    .line 108
    aget-object v4, p0, v3

    const/4 v5, 0x0

    if-nez v4, :cond_1

    .line 110
    aput-object v5, v2, v3

    goto/16 :goto_2

    .line 112
    :cond_1
    invoke-static {}, Lcom/taobao/aranger/utils/TypeCenter;->getInstance()Lcom/taobao/aranger/utils/TypeCenter;

    move-result-object v6

    invoke-virtual {v6, v4}, Lcom/taobao/aranger/utils/TypeCenter;->getClassType(Lcom/taobao/aranger/core/wrapper/BaseWrapper;)Ljava/lang/Class;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 113
    invoke-virtual {v6}, Ljava/lang/Class;->isInterface()Z

    move-result v7

    if-eqz v7, :cond_2

    const-class v7, Lcom/taobao/aranger/annotation/type/Callback;

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v7

    if-eqz v7, :cond_2

    .line 114
    invoke-virtual {v4}, Lcom/taobao/aranger/core/wrapper/ParameterWrapper;->getTimeStamp()Ljava/lang/String;

    move-result-object v5

    const-string v7, ";"

    invoke-virtual {v5, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 115
    aget-object v7, v5, v0

    const/4 v8, 0x1

    .line 116
    aget-object v5, v5, v8

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    .line 118
    invoke-virtual {v6}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v9

    new-array v8, v8, [Ljava/lang/Class;

    aput-object v6, v8, v0

    new-instance v6, Lcom/taobao/aranger/core/handler/invoc/CallbackInvocationHandler;

    .line 120
    invoke-virtual {v4}, Lcom/taobao/aranger/core/wrapper/ParameterWrapper;->getClientServiceBinder()Landroid/os/IBinder;

    move-result-object v10

    invoke-direct {v6, v10, v7, v5}, Lcom/taobao/aranger/core/handler/invoc/CallbackInvocationHandler;-><init>(Landroid/os/IBinder;Ljava/lang/String;I)V

    .line 117
    invoke-static {v9, v8, v6}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v5

    aput-object v5, v2, v3

    .line 121
    invoke-static {}, Lcom/taobao/aranger/utils/IPCRecycle;->getInstance()Lcom/taobao/aranger/utils/IPCRecycle;

    move-result-object v5

    invoke-virtual {v4}, Lcom/taobao/aranger/core/wrapper/ParameterWrapper;->getClientServiceBinder()Landroid/os/IBinder;

    move-result-object v4

    aget-object v6, v2, v3

    invoke-virtual {v5, v4, v6, v7}, Lcom/taobao/aranger/utils/IPCRecycle;->register(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    if-eqz v6, :cond_3

    .line 122
    const-class v7, Landroid/content/Context;

    invoke-virtual {v7, v6}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 123
    invoke-static {}, Lcom/taobao/aranger/ARanger;->getContext()Landroid/content/Context;

    move-result-object v4

    aput-object v4, v2, v3

    goto :goto_2

    .line 125
    :cond_3
    invoke-virtual {v4}, Lcom/taobao/aranger/core/wrapper/ParameterWrapper;->getFlowFlag()I

    move-result v7

    if-eqz v7, :cond_4

    .line 127
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {p1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    if-nez v6, :cond_5

    goto :goto_1

    .line 129
    :cond_5
    invoke-virtual {v4}, Lcom/taobao/aranger/core/wrapper/ParameterWrapper;->getData()Ljava/lang/Object;

    move-result-object v5

    :goto_1
    aput-object v5, v2, v3

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_6
    return-object v2
.end method

.method public static wrapperParameters(Ljava/lang/reflect/Method;[Ljava/lang/Object;)[Lcom/taobao/aranger/core/wrapper/ParameterWrapper;
    .locals 9

    const/4 v0, 0x0

    if-nez p1, :cond_0

    new-array p0, v0, [Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    return-object p0

    .line 39
    :cond_0
    array-length v1, p1

    new-array v1, v1, [Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    if-nez p0, :cond_1

    .line 40
    array-length v2, p1

    new-array v2, v2, [Ljava/lang/Class;

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v2

    :goto_0
    if-nez p0, :cond_2

    .line 41
    array-length v3, p1

    filled-new-array {v3, v0}, [I

    move-result-object v3

    const-class v4, Ljava/lang/annotation/Annotation;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[Ljava/lang/annotation/Annotation;

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getParameterAnnotations()[[Ljava/lang/annotation/Annotation;

    move-result-object v3

    :goto_1
    if-nez p0, :cond_3

    new-array p0, v0, [Ljava/lang/annotation/Annotation;

    goto :goto_2

    .line 42
    :cond_3
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getAnnotations()[Ljava/lang/annotation/Annotation;

    move-result-object p0

    .line 43
    :goto_2
    array-length v4, p1

    if-ge v0, v4, :cond_b

    .line 44
    aget-object v4, v2, v0

    if-eqz v4, :cond_5

    aget-object v4, v2, v0

    invoke-virtual {v4}, Ljava/lang/Class;->isInterface()Z

    move-result v4

    if-eqz v4, :cond_5

    aget-object v4, v2, v0

    const-class v5, Lcom/taobao/aranger/annotation/type/Callback;

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v4

    if-eqz v4, :cond_5

    .line 45
    aget-object v4, p1, v0

    .line 46
    invoke-static {}, Lcom/taobao/aranger/utils/TimeStampGenerator;->getTimeStamp()Ljava/lang/String;

    move-result-object v5

    if-eqz v4, :cond_4

    .line 51
    invoke-static {}, Lcom/taobao/aranger/core/wrapper/ParameterWrapper;->obtain()Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    move-result-object v6

    aget-object v7, v2, v0

    .line 52
    invoke-virtual {v7}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/taobao/aranger/core/wrapper/ParameterWrapper;->setParameterName(Ljava/lang/String;)Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    move-result-object v6

    .line 53
    invoke-static {}, Lcom/taobao/aranger/core/ipc/provider/ClientServiceProvider;->getClientService()Lcom/taobao/aranger/core/ipc/provider/ClientServiceProvider;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/taobao/aranger/core/wrapper/ParameterWrapper;->setClientServiceBinder(Landroid/os/IBinder;)Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ";"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/taobao/aranger/core/wrapper/ParameterWrapper;->setTimeStamp(Ljava/lang/String;)Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    move-result-object v6

    aput-object v6, v1, v0

    goto :goto_3

    .line 56
    :cond_4
    invoke-static {}, Lcom/taobao/aranger/core/wrapper/ParameterWrapper;->obtain()Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    move-result-object v6

    aput-object v6, v1, v0

    .line 58
    :goto_3
    aget-object v6, v3, v0

    if-eqz v6, :cond_a

    if-eqz v4, :cond_a

    .line 59
    invoke-static {}, Lcom/taobao/aranger/utils/CallbackManager;->getInstance()Lcom/taobao/aranger/utils/CallbackManager;

    move-result-object v6

    aget-object v7, v3, v0

    const-class v8, Lcom/taobao/aranger/annotation/parameter/WeakRef;

    .line 60
    invoke-static {v7, v8}, Lcom/taobao/aranger/utils/TypeUtils;->arrayContainsAnnotation([Ljava/lang/annotation/Annotation;Ljava/lang/Class;)Z

    move-result v7

    const-class v8, Lcom/taobao/aranger/annotation/method/UIThread;

    .line 61
    invoke-static {p0, v8}, Lcom/taobao/aranger/utils/TypeUtils;->arrayContainsAnnotation([Ljava/lang/annotation/Annotation;Ljava/lang/Class;)Z

    move-result v8

    .line 59
    invoke-virtual {v6, v5, v4, v7, v8}, Lcom/taobao/aranger/utils/CallbackManager;->addCallback(Ljava/lang/String;Ljava/lang/Object;ZZ)V

    goto :goto_5

    .line 63
    :cond_5
    aget-object v4, p1, v0

    instance-of v4, v4, Landroid/content/Context;

    if-eqz v4, :cond_6

    .line 64
    invoke-static {}, Lcom/taobao/aranger/core/wrapper/ParameterWrapper;->obtain()Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    move-result-object v4

    const-class v5, Landroid/content/Context;

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/taobao/aranger/core/wrapper/ParameterWrapper;->setParameterName(Ljava/lang/String;)Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    move-result-object v4

    aput-object v4, v1, v0

    goto :goto_5

    .line 71
    :cond_6
    aget-object v4, v3, v0

    const-class v5, Lcom/taobao/aranger/annotation/parameter/out;

    invoke-static {v4, v5}, Lcom/taobao/aranger/utils/TypeUtils;->arrayContainsAnnotation([Ljava/lang/annotation/Annotation;Ljava/lang/Class;)Z

    move-result v4

    .line 72
    aget-object v5, v3, v0

    const-class v6, Lcom/taobao/aranger/annotation/parameter/inout;

    invoke-static {v5, v6}, Lcom/taobao/aranger/utils/TypeUtils;->arrayContainsAnnotation([Ljava/lang/annotation/Annotation;Ljava/lang/Class;)Z

    move-result v5

    if-nez v4, :cond_8

    if-eqz v5, :cond_7

    goto :goto_4

    .line 87
    :cond_7
    invoke-static {}, Lcom/taobao/aranger/core/wrapper/ParameterWrapper;->obtain()Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    move-result-object v4

    aget-object v5, p1, v0

    invoke-virtual {v4, v5}, Lcom/taobao/aranger/core/wrapper/ParameterWrapper;->setData(Ljava/lang/Object;)Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    move-result-object v4

    aput-object v4, v1, v0

    goto :goto_5

    :cond_8
    :goto_4
    if-eqz v5, :cond_9

    .line 77
    invoke-static {}, Lcom/taobao/aranger/core/wrapper/ParameterWrapper;->obtain()Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    move-result-object v4

    const/4 v5, 0x2

    .line 78
    invoke-virtual {v4, v5}, Lcom/taobao/aranger/core/wrapper/ParameterWrapper;->setFlowFlag(I)Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    move-result-object v4

    aget-object v5, p1, v0

    .line 79
    invoke-virtual {v4, v5}, Lcom/taobao/aranger/core/wrapper/ParameterWrapper;->setData(Ljava/lang/Object;)Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    move-result-object v4

    aput-object v4, v1, v0

    goto :goto_5

    .line 81
    :cond_9
    invoke-static {}, Lcom/taobao/aranger/core/wrapper/ParameterWrapper;->obtain()Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    move-result-object v4

    const/4 v5, 0x1

    .line 82
    invoke-virtual {v4, v5}, Lcom/taobao/aranger/core/wrapper/ParameterWrapper;->setFlowFlag(I)Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    move-result-object v4

    aget-object v5, p1, v0

    .line 83
    invoke-virtual {v4, v5}, Lcom/taobao/aranger/core/wrapper/ParameterWrapper;->setData(Ljava/lang/Object;)Lcom/taobao/aranger/core/wrapper/ParameterWrapper;

    move-result-object v4

    aput-object v4, v1, v0

    :cond_a
    :goto_5
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_2

    :cond_b
    return-object v1
.end method
