.class Lio/rong/imkit/activity/FilePreviewActivity$1;
.super Lio/rong/imlib/RongIMClient$ResultCallback;
.source "FilePreviewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/activity/FilePreviewActivity;->getFileMessageStatus()V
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

    .line 108
    iput-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity$1;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    .line 122
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity$1;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    invoke-static {p1}, Lio/rong/imkit/activity/FilePreviewActivity;->access$100(Lio/rong/imkit/activity/FilePreviewActivity;)V

    .line 123
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity$1;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    invoke-static {p1}, Lio/rong/imkit/activity/FilePreviewActivity;->access$200(Lio/rong/imkit/activity/FilePreviewActivity;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/Boolean;)V
    .locals 1

    .line 111
    iget-object v0, p0, Lio/rong/imkit/activity/FilePreviewActivity$1;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->SUPPORT:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    goto :goto_0

    :cond_0
    sget-object p1, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->NOT_SUPPORT:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    :goto_0
    invoke-static {v0, p1}, Lio/rong/imkit/activity/FilePreviewActivity;->access$002(Lio/rong/imkit/activity/FilePreviewActivity;Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;)Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    .line 112
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity$1;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    invoke-static {p1}, Lio/rong/imkit/activity/FilePreviewActivity;->access$000(Lio/rong/imkit/activity/FilePreviewActivity;)Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    move-result-object p1

    sget-object v0, Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;->NOT_SUPPORT:Lio/rong/imkit/activity/FilePreviewActivity$SupportResumeStatus;

    if-ne p1, v0, :cond_1

    .line 113
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity$1;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    invoke-static {p1}, Lio/rong/imkit/activity/FilePreviewActivity;->access$100(Lio/rong/imkit/activity/FilePreviewActivity;)V

    .line 114
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity$1;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    invoke-static {p1}, Lio/rong/imkit/activity/FilePreviewActivity;->access$200(Lio/rong/imkit/activity/FilePreviewActivity;)V

    goto :goto_1

    .line 116
    :cond_1
    iget-object p1, p0, Lio/rong/imkit/activity/FilePreviewActivity$1;->this$0:Lio/rong/imkit/activity/FilePreviewActivity;

    invoke-static {p1}, Lio/rong/imkit/activity/FilePreviewActivity;->access$300(Lio/rong/imkit/activity/FilePreviewActivity;)V

    :goto_1
    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 108
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lio/rong/imkit/activity/FilePreviewActivity$1;->onSuccess(Ljava/lang/Boolean;)V

    return-void
.end method
