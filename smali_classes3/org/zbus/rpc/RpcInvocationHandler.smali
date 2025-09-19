.class Lorg/zbus/rpc/RpcInvocationHandler;
.super Ljava/lang/Object;
.source "RpcFactory.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# static fields
.field private static final REMOTE_METHOD_CALL:Ljava/lang/Object;


# instance fields
.field private rpc:Lorg/zbus/rpc/RpcInvoker;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 115
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lorg/zbus/rpc/RpcInvocationHandler;->REMOTE_METHOD_CALL:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lorg/zbus/rpc/RpcInvoker;)V
    .locals 0

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 118
    iput-object p1, p0, Lorg/zbus/rpc/RpcInvocationHandler;->rpc:Lorg/zbus/rpc/RpcInvoker;

    return-void
.end method


# virtual methods
.method protected handleLocalMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 133
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    .line 134
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object p2

    const-string v0, "equals"

    .line 136
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    array-length v0, p2

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    const/4 v0, 0x0

    aget-object v1, p2, v0

    const-class v2, Ljava/lang/Object;

    .line 137
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 138
    aget-object p1, p3, v0

    if-eqz p1, :cond_1

    .line 139
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/reflect/Proxy;->isProxyClass(Ljava/lang/Class;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    .line 141
    :cond_0
    invoke-static {p1}, Ljava/lang/reflect/Proxy;->getInvocationHandler(Ljava/lang/Object;)Ljava/lang/reflect/InvocationHandler;

    move-result-object p1

    check-cast p1, Lorg/zbus/rpc/RpcInvocationHandler;

    .line 142
    new-instance p2, Ljava/lang/Boolean;

    iget-object p3, p0, Lorg/zbus/rpc/RpcInvocationHandler;->rpc:Lorg/zbus/rpc/RpcInvoker;

    iget-object p1, p1, Lorg/zbus/rpc/RpcInvocationHandler;->rpc:Lorg/zbus/rpc/RpcInvoker;

    invoke-virtual {p3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    invoke-direct {p2, p1}, Ljava/lang/Boolean;-><init>(Z)V

    return-object p2

    .line 140
    :cond_1
    :goto_0
    new-instance p1, Ljava/lang/Boolean;

    invoke-direct {p1, v0}, Ljava/lang/Boolean;-><init>(Z)V

    return-object p1

    :cond_2
    const-string p3, "hashCode"

    .line 143
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    array-length p3, p2

    if-nez p3, :cond_3

    .line 144
    new-instance p1, Ljava/lang/Integer;

    iget-object p2, p0, Lorg/zbus/rpc/RpcInvocationHandler;->rpc:Lorg/zbus/rpc/RpcInvoker;

    invoke-virtual {p2}, Ljava/lang/Object;->hashCode()I

    move-result p2

    invoke-direct {p1, p2}, Ljava/lang/Integer;-><init>(I)V

    return-object p1

    :cond_3
    const-string p3, "toString"

    .line 145
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    array-length p1, p2

    if-nez p1, :cond_4

    .line 146
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "RpcInvocationHandler["

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lorg/zbus/rpc/RpcInvocationHandler;->rpc:Lorg/zbus/rpc/RpcInvoker;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, "]"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 148
    :cond_4
    sget-object p1, Lorg/zbus/rpc/RpcInvocationHandler;->REMOTE_METHOD_CALL:Ljava/lang/Object;

    return-object p1
.end method

.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    if-nez p3, :cond_0

    const/4 p3, 0x0

    new-array p3, p3, [Ljava/lang/Object;

    .line 125
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lorg/zbus/rpc/RpcInvocationHandler;->handleLocalMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 126
    sget-object v0, Lorg/zbus/rpc/RpcInvocationHandler;->REMOTE_METHOD_CALL:Ljava/lang/Object;

    if-eq p1, v0, :cond_1

    return-object p1

    .line 127
    :cond_1
    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object p1

    .line 128
    iget-object v0, p0, Lorg/zbus/rpc/RpcInvocationHandler;->rpc:Lorg/zbus/rpc/RpcInvoker;

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {v0, p1, v1, p2, p3}, Lorg/zbus/rpc/RpcInvoker;->invokeSync(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
