.class Lio/rong/imlib/RongIMClient$127$2$5;
.super Ljava/lang/Object;
.source "RongIMClient.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient$127$2;->onCanceled(Lio/rong/imlib/model/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lio/rong/imlib/RongIMClient$127$2;

.field final synthetic val$message:Lio/rong/imlib/model/Message;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$127$2;Lio/rong/imlib/model/Message;)V
    .locals 0

    .line 9105
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$127$2$5;->this$2:Lio/rong/imlib/RongIMClient$127$2;

    iput-object p2, p0, Lio/rong/imlib/RongIMClient$127$2$5;->val$message:Lio/rong/imlib/model/Message;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 9108
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$127$2$5;->this$2:Lio/rong/imlib/RongIMClient$127$2;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$127$2;->this$1:Lio/rong/imlib/RongIMClient$127;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$127;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    iget-object v0, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    check-cast v0, Lio/rong/imlib/IRongCallback$ISendMediaMessageCallback;

    iget-object v1, p0, Lio/rong/imlib/RongIMClient$127$2$5;->val$message:Lio/rong/imlib/model/Message;

    invoke-interface {v0, v1}, Lio/rong/imlib/IRongCallback$ISendMediaMessageCallback;->onCanceled(Lio/rong/imlib/model/Message;)V

    .line 9109
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$127$2$5;->this$2:Lio/rong/imlib/RongIMClient$127$2;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$127$2;->this$1:Lio/rong/imlib/RongIMClient$127;

    iget-object v0, v0, Lio/rong/imlib/RongIMClient$127;->val$ipcCallbackProxy:Lio/rong/imlib/ipc/IpcCallbackProxy;

    const/4 v1, 0x0

    iput-object v1, v0, Lio/rong/imlib/ipc/IpcCallbackProxy;->callback:Ljava/lang/Object;

    return-void
.end method
