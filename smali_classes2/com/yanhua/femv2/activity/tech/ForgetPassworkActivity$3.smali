.class Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;
.super Ljava/lang/Object;
.source "ForgetPassworkActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$account:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;Ljava/lang/String;)V
    .locals 0

    .line 260
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;->val$account:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 263
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;->val$account:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/support/DeviceAccessor;->getDevEncInfo(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 265
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    new-instance v2, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$1;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$1;-><init>(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;)V

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 272
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    new-instance v2, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;

    invoke-direct {v2, p0, v0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$2;-><init>(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 311
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    new-instance v1, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$3;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3$3;-><init>(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 318
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    const v1, 0x7f1001a6

    .line 319
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 318
    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
