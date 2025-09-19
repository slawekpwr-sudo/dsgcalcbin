.class public Lcom/taobao/aranger/core/adapter/impl/GetInstanceMethodWrapperAdapter;
.super Ljava/lang/Object;
.source "GetInstanceMethodWrapperAdapter.java"

# interfaces
.implements Lcom/taobao/aranger/core/adapter/MethodWrapperAdapter;


# instance fields
.field private final mMethodName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/taobao/aranger/core/adapter/impl/GetInstanceMethodWrapperAdapter;->mMethodName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public wrapperMethod([Lcom/taobao/aranger/core/wrapper/ParameterWrapper;)Lcom/taobao/aranger/core/wrapper/MethodWrapper;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/taobao/aranger/exception/IPCException;
        }
    .end annotation

    .line 25
    invoke-static {}, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->obtain()Lcom/taobao/aranger/core/wrapper/MethodWrapper;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/aranger/core/adapter/impl/GetInstanceMethodWrapperAdapter;->mMethodName:Ljava/lang/String;

    .line 26
    invoke-virtual {v0, v1}, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->setMethodName(Ljava/lang/String;)Lcom/taobao/aranger/core/wrapper/MethodWrapper;

    move-result-object v0

    .line 27
    invoke-static {p1}, Lcom/taobao/aranger/utils/TypeUtils;->convertParameterTypes([Lcom/taobao/aranger/core/wrapper/ParameterWrapper;)[Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->setParameterTypes([Ljava/lang/String;)Lcom/taobao/aranger/core/wrapper/MethodWrapper;

    move-result-object p1

    return-object p1
.end method
