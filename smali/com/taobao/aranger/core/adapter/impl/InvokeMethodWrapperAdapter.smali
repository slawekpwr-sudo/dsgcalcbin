.class public Lcom/taobao/aranger/core/adapter/impl/InvokeMethodWrapperAdapter;
.super Ljava/lang/Object;
.source "InvokeMethodWrapperAdapter.java"

# interfaces
.implements Lcom/taobao/aranger/core/adapter/MethodWrapperAdapter;


# instance fields
.field private mMethod:Ljava/lang/reflect/Method;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public setMethod(Ljava/lang/reflect/Method;)Lcom/taobao/aranger/core/adapter/impl/InvokeMethodWrapperAdapter;
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/taobao/aranger/core/adapter/impl/InvokeMethodWrapperAdapter;->mMethod:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method public wrapperMethod([Lcom/taobao/aranger/core/wrapper/ParameterWrapper;)Lcom/taobao/aranger/core/wrapper/MethodWrapper;
    .locals 1

    .line 28
    iget-object p1, p0, Lcom/taobao/aranger/core/adapter/impl/InvokeMethodWrapperAdapter;->mMethod:Ljava/lang/reflect/Method;

    const-class v0, Lcom/taobao/aranger/annotation/method/MethodName;

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object p1

    check-cast p1, Lcom/taobao/aranger/annotation/method/MethodName;

    .line 29
    invoke-static {}, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->obtain()Lcom/taobao/aranger/core/wrapper/MethodWrapper;

    move-result-object v0

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/taobao/aranger/core/adapter/impl/InvokeMethodWrapperAdapter;->mMethod:Ljava/lang/reflect/Method;

    .line 30
    invoke-virtual {p1}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Lcom/taobao/aranger/annotation/method/MethodName;->value()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {v0, p1}, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->setMethodName(Ljava/lang/String;)Lcom/taobao/aranger/core/wrapper/MethodWrapper;

    move-result-object p1

    iget-object v0, p0, Lcom/taobao/aranger/core/adapter/impl/InvokeMethodWrapperAdapter;->mMethod:Ljava/lang/reflect/Method;

    .line 31
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Lcom/taobao/aranger/utils/TypeUtils;->convertParameterTypes([Ljava/lang/Class;)[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->setParameterTypes([Ljava/lang/String;)Lcom/taobao/aranger/core/wrapper/MethodWrapper;

    move-result-object p1

    iget-object v0, p0, Lcom/taobao/aranger/core/adapter/impl/InvokeMethodWrapperAdapter;->mMethod:Ljava/lang/reflect/Method;

    .line 32
    invoke-virtual {v0}, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Lcom/taobao/aranger/utils/TypeUtils;->getClassId(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->setReturnType(Ljava/lang/String;)Lcom/taobao/aranger/core/wrapper/MethodWrapper;

    move-result-object p1

    return-object p1
.end method
