.class Lio/rong/imlib/RongIMClient$38;
.super Ljava/lang/Object;
.source "RongIMClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient;->subscribeUserOnlineStatus(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/RongIMClient;

.field final synthetic val$userIdList:Ljava/util/List;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient;Ljava/util/List;)V
    .locals 0

    .line 2367
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$38;->this$0:Lio/rong/imlib/RongIMClient;

    iput-object p2, p0, Lio/rong/imlib/RongIMClient$38;->val$userIdList:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 2371
    :try_start_0
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$38;->this$0:Lio/rong/imlib/RongIMClient;

    invoke-static {v0}, Lio/rong/imlib/RongIMClient;->access$700(Lio/rong/imlib/RongIMClient;)Lio/rong/imlib/IHandler;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$38;->val$userIdList:Ljava/util/List;

    new-instance v2, Lio/rong/imlib/RongIMClient$38$1;

    invoke-direct {v2, p0}, Lio/rong/imlib/RongIMClient$38$1;-><init>(Lio/rong/imlib/RongIMClient$38;)V

    invoke-interface {v0, v1, v2}, Lio/rong/imlib/IHandler;->subscribeStatus(Ljava/util/List;Lio/rong/imlib/IIntegerCallback;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2383
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    :goto_0
    return-void
.end method
