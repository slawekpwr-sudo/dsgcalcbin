.class Lcom/yanhua/femv2/activity/tech/TranslateActivity$2$1;
.super Lio/rong/imlib/RongIMClient$SendImageMessageCallback;
.source "TranslateActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;)V
    .locals 0

    .line 231
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;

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

    .line 241
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    iget p2, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->sendCount:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->sendCount:I

    .line 242
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    iget p1, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->sendCount:I

    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;->val$infos:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-ne p1, p2, :cond_0

    .line 243
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->access$100(Lcom/yanhua/femv2/activity/tech/TranslateActivity;)V

    .line 244
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->access$200(Lcom/yanhua/femv2/activity/tech/TranslateActivity;)V

    :cond_0
    return-void
.end method

.method public onProgress(Lio/rong/imlib/model/Message;I)V
    .locals 0

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 1

    .line 251
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    iget v0, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->sendCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->sendCount:I

    .line 252
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    iget p1, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->sendCount:I

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;->val$infos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ne p1, v0, :cond_0

    .line 253
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->access$100(Lcom/yanhua/femv2/activity/tech/TranslateActivity;)V

    .line 254
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TranslateActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/TranslateActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/TranslateActivity;->access$200(Lcom/yanhua/femv2/activity/tech/TranslateActivity;)V

    :cond_0
    return-void
.end method
