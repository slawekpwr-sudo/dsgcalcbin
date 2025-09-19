.class Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$2;
.super Ljava/lang/Object;
.source "ForgetPassworkActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->onClickGetVCode(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;)V
    .locals 0

    .line 237
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 2

    .line 246
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->access$000(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;)V

    .line 247
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->mContext:Landroid/content/Context;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    const v1, 0x7f1001a6

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-static {v0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 2

    .line 240
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->access$000(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;)V

    .line 241
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    const v1, 0x7f1001a7

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
