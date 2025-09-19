.class Lio/rong/imlib/RongIMClient$5$1;
.super Lio/rong/imlib/RongIMClient$ConnectCallback;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/RongIMClient$5;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$5;)V
    .locals 0

    .line 796
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$5$1;->this$1:Lio/rong/imlib/RongIMClient$5;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ConnectCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 5

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 815
    invoke-static {p1}, Lio/rong/imlib/RongIMClient$ErrorCode;->access$1800(Lio/rong/imlib/RongIMClient$ErrorCode;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x2

    const-string v3, "A-reconnect-R"

    const-string v4, "code"

    invoke-static {v2, v0, v3, v4, v1}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 816
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$5$1;->this$1:Lio/rong/imlib/RongIMClient$5;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$5;->val$callback:Lio/rong/imlib/RongIMClient$ConnectCallback;

    if-eqz v0, :cond_0

    .line 817
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$5$1;->this$1:Lio/rong/imlib/RongIMClient$5;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$5;->val$callback:Lio/rong/imlib/RongIMClient$ConnectCallback;

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$ConnectCallback;->onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 796
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lio/rong/imlib/RongIMClient$5$1;->onSuccess(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;)V
    .locals 5

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 807
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    aput-object p1, v0, v1

    const/4 v2, 0x4

    const-string v3, "A-reconnect-R"

    const-string v4, "code|user_id"

    invoke-static {v2, v1, v3, v4, v0}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 808
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$5$1;->this$1:Lio/rong/imlib/RongIMClient$5;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$5;->val$callback:Lio/rong/imlib/RongIMClient$ConnectCallback;

    if-eqz v0, :cond_0

    .line 809
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$5$1;->this$1:Lio/rong/imlib/RongIMClient$5;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$5;->val$callback:Lio/rong/imlib/RongIMClient$ConnectCallback;

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$ConnectCallback;->onSuccess(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public onTokenIncorrect()V
    .locals 5

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/16 v2, -0x3e9

    .line 799
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x2

    const-string v3, "A-reconnect-R"

    const-string v4, "code"

    invoke-static {v2, v0, v3, v4, v1}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 800
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$5$1;->this$1:Lio/rong/imlib/RongIMClient$5;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$5;->val$callback:Lio/rong/imlib/RongIMClient$ConnectCallback;

    if-eqz v0, :cond_0

    .line 801
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$5$1;->this$1:Lio/rong/imlib/RongIMClient$5;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$5;->val$callback:Lio/rong/imlib/RongIMClient$ConnectCallback;

    invoke-virtual {v0}, Lio/rong/imlib/RongIMClient$ConnectCallback;->onTokenIncorrect()V

    :cond_0
    return-void
.end method
