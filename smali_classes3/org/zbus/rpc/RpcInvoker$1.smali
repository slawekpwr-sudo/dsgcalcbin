.class Lorg/zbus/rpc/RpcInvoker$1;
.super Ljava/lang/Object;
.source "RpcInvoker.java"

# interfaces
.implements Lorg/zbus/net/Sync$ResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/rpc/RpcInvoker;->invokeAsync(Ljava/lang/Class;Lorg/zbus/rpc/RpcCodec$Request;Lorg/zbus/net/Sync$ResultCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/zbus/net/Sync$ResultCallback<",
        "Lorg/zbus/rpc/RpcCodec$Response;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zbus/rpc/RpcInvoker;

.field final synthetic val$callback:Lorg/zbus/net/Sync$ResultCallback;

.field final synthetic val$clazz:Ljava/lang/Class;


# direct methods
.method constructor <init>(Lorg/zbus/rpc/RpcInvoker;Ljava/lang/Class;Lorg/zbus/net/Sync$ResultCallback;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lorg/zbus/rpc/RpcInvoker$1;->this$0:Lorg/zbus/rpc/RpcInvoker;

    iput-object p2, p0, Lorg/zbus/rpc/RpcInvoker$1;->val$clazz:Ljava/lang/Class;

    iput-object p3, p0, Lorg/zbus/rpc/RpcInvoker$1;->val$callback:Lorg/zbus/net/Sync$ResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onReturn(Ljava/lang/Object;)V
    .locals 0

    .line 151
    check-cast p1, Lorg/zbus/rpc/RpcCodec$Response;

    invoke-virtual {p0, p1}, Lorg/zbus/rpc/RpcInvoker$1;->onReturn(Lorg/zbus/rpc/RpcCodec$Response;)V

    return-void
.end method

.method public onReturn(Lorg/zbus/rpc/RpcCodec$Response;)V
    .locals 2

    .line 154
    iget-object v0, p0, Lorg/zbus/rpc/RpcInvoker$1;->this$0:Lorg/zbus/rpc/RpcInvoker;

    invoke-static {v0, p1}, Lorg/zbus/rpc/RpcInvoker;->access$000(Lorg/zbus/rpc/RpcInvoker;Lorg/zbus/rpc/RpcCodec$Response;)Ljava/lang/Object;

    move-result-object p1

    .line 157
    :try_start_0
    iget-object v0, p0, Lorg/zbus/rpc/RpcInvoker$1;->this$0:Lorg/zbus/rpc/RpcInvoker;

    invoke-static {v0}, Lorg/zbus/rpc/RpcInvoker;->access$100(Lorg/zbus/rpc/RpcInvoker;)Lorg/zbus/rpc/RpcCodec;

    move-result-object v0

    iget-object v1, p0, Lorg/zbus/rpc/RpcInvoker$1;->val$clazz:Ljava/lang/Class;

    invoke-interface {v0, p1, v1}, Lorg/zbus/rpc/RpcCodec;->convert(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    .line 158
    iget-object v0, p0, Lorg/zbus/rpc/RpcInvoker$1;->val$callback:Lorg/zbus/net/Sync$ResultCallback;

    invoke-interface {v0, p1}, Lorg/zbus/net/Sync$ResultCallback;->onReturn(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 160
    new-instance v0, Lorg/zbus/rpc/RpcException;

    invoke-virtual {p1}, Ljava/lang/ClassNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/ClassNotFoundException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lorg/zbus/rpc/RpcException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method
