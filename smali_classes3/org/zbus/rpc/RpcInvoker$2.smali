.class Lorg/zbus/rpc/RpcInvoker$2;
.super Ljava/lang/Object;
.source "RpcInvoker.java"

# interfaces
.implements Lorg/zbus/net/Sync$ResultCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/zbus/rpc/RpcInvoker;->invokeAsync(Lorg/zbus/rpc/RpcCodec$Request;Lorg/zbus/net/Sync$ResultCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/zbus/net/Sync$ResultCallback<",
        "Lorg/zbus/net/http/Message;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zbus/rpc/RpcInvoker;

.field final synthetic val$callback:Lorg/zbus/net/Sync$ResultCallback;

.field final synthetic val$start:J


# direct methods
.method constructor <init>(Lorg/zbus/rpc/RpcInvoker;JLorg/zbus/net/Sync$ResultCallback;)V
    .locals 0

    .line 173
    iput-object p1, p0, Lorg/zbus/rpc/RpcInvoker$2;->this$0:Lorg/zbus/rpc/RpcInvoker;

    iput-wide p2, p0, Lorg/zbus/rpc/RpcInvoker$2;->val$start:J

    iput-object p4, p0, Lorg/zbus/rpc/RpcInvoker$2;->val$callback:Lorg/zbus/net/Sync$ResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onReturn(Ljava/lang/Object;)V
    .locals 0

    .line 173
    check-cast p1, Lorg/zbus/net/http/Message;

    invoke-virtual {p0, p1}, Lorg/zbus/rpc/RpcInvoker$2;->onReturn(Lorg/zbus/net/http/Message;)V

    return-void
.end method

.method public onReturn(Lorg/zbus/net/http/Message;)V
    .locals 7

    .line 176
    iget-object v0, p0, Lorg/zbus/rpc/RpcInvoker$2;->this$0:Lorg/zbus/rpc/RpcInvoker;

    invoke-virtual {v0}, Lorg/zbus/rpc/RpcInvoker;->isVerbose()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 177
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 178
    invoke-static {}, Lorg/zbus/rpc/RpcInvoker;->access$200()Lorg/zbus/kit/log/Logger;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    iget-wide v5, p0, Lorg/zbus/rpc/RpcInvoker$2;->val$start:J

    sub-long/2addr v0, v5

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object p1, v3, v0

    const-string v0, "[REP]: Time cost=%dms\n%s"

    invoke-virtual {v2, v0, v3}, Lorg/zbus/kit/log/Logger;->info(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 180
    :cond_0
    iget-object v0, p0, Lorg/zbus/rpc/RpcInvoker$2;->this$0:Lorg/zbus/rpc/RpcInvoker;

    invoke-static {v0}, Lorg/zbus/rpc/RpcInvoker;->access$100(Lorg/zbus/rpc/RpcInvoker;)Lorg/zbus/rpc/RpcCodec;

    move-result-object v0

    invoke-interface {v0, p1}, Lorg/zbus/rpc/RpcCodec;->decodeResponse(Lorg/zbus/net/http/Message;)Lorg/zbus/rpc/RpcCodec$Response;

    move-result-object p1

    .line 181
    iget-object v0, p0, Lorg/zbus/rpc/RpcInvoker$2;->val$callback:Lorg/zbus/net/Sync$ResultCallback;

    if-eqz v0, :cond_1

    .line 182
    invoke-interface {v0, p1}, Lorg/zbus/net/Sync$ResultCallback;->onReturn(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method
