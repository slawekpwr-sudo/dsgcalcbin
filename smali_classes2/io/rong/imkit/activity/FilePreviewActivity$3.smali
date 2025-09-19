.class Lio/rong/imkit/activity/FilePreviewActivity$3;
.super Ljava/lang/Object;
.source "FilePreviewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/activity/FilePreviewActivity;->getFileDownloadInfoInSubThread()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/activity/FilePreviewActivity;


# direct methods
.method constructor <init>(Lio/rong/imkit/activity/FilePreviewActivity;)V
    .locals 0

    .line 569
    iput-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity$3;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 572
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity$3;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    invoke-static {v0}, Lio/rong/imkit/activity/FilePreviewActivity;->access$900(Lio/rong/imkit/activity/FilePreviewActivity;)Lio/rong/imlib/model/FileInfo;

    move-result-object v1

    invoke-static {v0, v1}, Lio/rong/imkit/activity/FilePreviewActivity;->access$802(Lio/rong/imkit/activity/FilePreviewActivity;Lio/rong/imlib/model/FileInfo;)Lio/rong/imlib/model/FileInfo;

    .line 573
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity$3;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    new-instance v1, Lio/rong/imkit/activity/FilePreviewActivity$3$1;

    invoke-direct {v1, p0}, Lio/rong/imkit/activity/FilePreviewActivity$3$1;-><init>(Lio/rong/imkit/activity/FilePreviewActivity$3;)V

    invoke-virtual {v0, v1}, Lio/rong/imkit/activity/FilePreviewActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
