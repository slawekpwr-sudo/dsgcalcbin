.class public Lcom/taobao/aranger/core/adapter/impl/NewInstanceWrapperAdapter;
.super Ljava/lang/Object;
.source "NewInstanceWrapperAdapter.java"

# interfaces
.implements Lcom/taobao/aranger/core/adapter/MethodWrapperAdapter;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public wrapperMethod([Lcom/taobao/aranger/core/wrapper/ParameterWrapper;)Lcom/taobao/aranger/core/wrapper/MethodWrapper;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/taobao/aranger/exception/IPCException;
        }
    .end annotation

    .line 19
    invoke-static {}, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->obtain()Lcom/taobao/aranger/core/wrapper/MethodWrapper;

    move-result-object v0

    .line 20
    invoke-static {p1}, Lcom/taobao/aranger/utils/TypeUtils;->convertParameterTypes([Lcom/taobao/aranger/core/wrapper/ParameterWrapper;)[Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/taobao/aranger/core/wrapper/MethodWrapper;->setParameterTypes([Ljava/lang/String;)Lcom/taobao/aranger/core/wrapper/MethodWrapper;

    move-result-object p1

    return-object p1
.end method
