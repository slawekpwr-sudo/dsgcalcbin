.class Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$4;
.super Ljava/lang/Object;
.source "ForgetPassworkActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->onClickOK(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

.field final synthetic val$phone:Ljava/lang/CharSequence;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;Ljava/lang/CharSequence;)V
    .locals 0

    .line 376
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$4;->val$phone:Ljava/lang/CharSequence;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 2

    .line 389
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->access$000(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;)V

    .line 390
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    const v1, 0x7f1003dc

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 2

    .line 379
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->access$000(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;)V

    .line 380
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 381
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$4;->val$phone:Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "user_name"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 382
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->zoneTextView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "zone_code"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 383
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    const/4 v1, -0x1

    invoke-virtual {v0, v1, p1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->setResult(ILandroid/content/Intent;)V

    .line 384
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->finish()V

    return-void
.end method
