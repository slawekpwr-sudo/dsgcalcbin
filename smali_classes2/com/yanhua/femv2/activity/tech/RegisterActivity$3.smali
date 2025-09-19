.class Lcom/yanhua/femv2/activity/tech/RegisterActivity$3;
.super Ljava/lang/Object;
.source "RegisterActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/RegisterActivity;->onClickGetVCode(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

.field final synthetic val$reqPhone:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity;Ljava/lang/String;)V
    .locals 0

    .line 367
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3;->val$reqPhone:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 370
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3;->val$reqPhone:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/support/DeviceAccessor;->getDevEncInfo(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 372
    invoke-static {}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->access$000()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 373
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    new-instance v2, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$1;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$1;-><init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity$3;)V

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 380
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    new-instance v2, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2;

    invoke-direct {v2, p0, v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2;-><init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity$3;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 418
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    new-instance v1, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$3;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$3;-><init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity$3;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 425
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    const v1, 0x7f1001a6

    .line 426
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 425
    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
