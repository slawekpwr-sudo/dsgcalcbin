.class Lio/rong/imlib/RongIMClient$UploadImageStatusListener$1;
.super Lio/rong/imlib/RongIMClient$SendImageMessageCallback;
.source "RongIMClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->success(Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imlib/RongIMClient$UploadImageStatusListener;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongIMClient$UploadImageStatusListener;)V
    .locals 0

    .line 7781
    iput-object p1, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener$1;->this$1:Lio/rong/imlib/RongIMClient$UploadImageStatusListener;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$SendImageMessageCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttached(Lio/rong/imlib/model/Message;)V
    .locals 0

    return-void
.end method

.method public onError(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 1

    .line 7805
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener$1;->this$1:Lio/rong/imlib/RongIMClient$UploadImageStatusListener;

    invoke-static {v0}, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->access$3900(Lio/rong/imlib/RongIMClient$UploadImageStatusListener;)Lio/rong/imlib/RongIMClient$SendImageMessageWithUploadListenerCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 7806
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener$1;->this$1:Lio/rong/imlib/RongIMClient$UploadImageStatusListener;

    invoke-static {v0}, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->access$3900(Lio/rong/imlib/RongIMClient$UploadImageStatusListener;)Lio/rong/imlib/RongIMClient$SendImageMessageWithUploadListenerCallback;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lio/rong/imlib/RongIMClient$SendImageMessageWithUploadListenerCallback;->onError(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V

    :cond_0
    return-void
.end method

.method onFail(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    return-void
.end method

.method public onProgress(Lio/rong/imlib/model/Message;I)V
    .locals 0

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 1

    .line 7789
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener$1;->this$1:Lio/rong/imlib/RongIMClient$UploadImageStatusListener;

    invoke-static {v0}, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->access$3900(Lio/rong/imlib/RongIMClient$UploadImageStatusListener;)Lio/rong/imlib/RongIMClient$SendImageMessageWithUploadListenerCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 7790
    iget-object v0, p0, Lio/rong/imlib/RongIMClient$UploadImageStatusListener$1;->this$1:Lio/rong/imlib/RongIMClient$UploadImageStatusListener;

    invoke-static {v0}, Lio/rong/imlib/RongIMClient$UploadImageStatusListener;->access$3900(Lio/rong/imlib/RongIMClient$UploadImageStatusListener;)Lio/rong/imlib/RongIMClient$SendImageMessageWithUploadListenerCallback;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/rong/imlib/RongIMClient$SendImageMessageWithUploadListenerCallback;->onSuccess(Lio/rong/imlib/model/Message;)V

    :cond_0
    return-void
.end method
