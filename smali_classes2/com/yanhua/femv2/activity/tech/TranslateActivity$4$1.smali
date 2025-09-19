.class Lcom/yanhua/femv2/activity/tech/TranslateActivity$4$1;
.super Lio/rong/imlib/RongIMClient$SendImageMessageCallback;
.source "TranslateActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/TranslateActivity$4;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/tech/TranslateActivity$4;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/TranslateActivity$4;)V
    .locals 0

    .line 300
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/tech/TranslateActivity$4;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$SendImageMessageCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttached(Lio/rong/imlib/model/Message;)V
    .locals 0

    return-void
.end method

.method public onError(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    .line 310
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/tech/TranslateActivity$4;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->access$200(Lcom/yanhua/femv2/activity/tech/TranslateActivity;)V

    return-void
.end method

.method public onProgress(Lio/rong/imlib/model/Message;I)V
    .locals 0

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 0

    .line 316
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/tech/TranslateActivity$4;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->access$200(Lcom/yanhua/femv2/activity/tech/TranslateActivity;)V

    return-void
.end method
