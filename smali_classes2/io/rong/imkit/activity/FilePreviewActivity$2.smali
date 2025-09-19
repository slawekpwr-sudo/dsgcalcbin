.class Lio/rong/imkit/activity/FilePreviewActivity$2;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "FilePreviewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/activity/FilePreviewActivity;->startToDownload()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imlib/RongIMClient$ResultCallback<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/activity/FilePreviewActivity;


# direct methods
.method constructor <init>(Lio/rong/imkit/activity/FilePreviewActivity;)V
    .locals 0

    .line 255
    iput-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity$2;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 1

    .line 269
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity$2;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    iget-object p1, p1, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    const/4 v0, 0x4

    iput v0, p1, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    .line 270
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity$2;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    invoke-virtual {p1}, Lio/rong/imkit/activity/FilePreviewActivity;->refreshDownloadState()V

    return-void
.end method

.method public onSuccess(Ljava/lang/Boolean;)V
    .locals 2

    .line 258
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity$2;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    iget-object v0, v0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget v0, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity$2;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    iget-object v0, v0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget v0, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity$2;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    iget-object v0, v0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget v0, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity$2;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    iget-object v0, v0, Lio/rong/imkit/activity/FilePreviewActivity;->mFileDownloadInfo:Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;

    iget v0, v0, Lio/rong/imkit/activity/FilePreviewActivity$FileDownloadInfo;->state:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_1

    .line 262
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity$2;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p1}, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->valueOf(I)Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    move-result-object p1

    invoke-static {v0, p1}, Lio/rong/imkit/activity/FilePreviewActivity;->access$002(Lio/rong/imkit/activity/FilePreviewActivity;Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;)Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    .line 263
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity$2;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    invoke-static {p1}, Lio/rong/imkit/activity/FilePreviewActivity;->access$400(Lio/rong/imkit/activity/FilePreviewActivity;)V

    :cond_1
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 255
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/FilePreviewActivity$2;->onSuccess(Ljava/lang/Boolean;)V

    return-void
.end method
