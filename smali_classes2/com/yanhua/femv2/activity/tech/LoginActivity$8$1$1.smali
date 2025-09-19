.class Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1$1;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;)V
    .locals 0

    .line 542
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1$1;->this$2:Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 545
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1$1;->this$2:Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$8;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->access$700(Lcom/yanhua/femv2/activity/tech/LoginActivity;)V

    .line 546
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isLogin()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 547
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "result"

    const-string v2, "ok"

    .line 548
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 549
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1$1;->this$2:Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$8;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/LoginActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    const/16 v2, 0x2713

    invoke-virtual {v1, v2, v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->setResult(ILandroid/content/Intent;)V

    .line 550
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1$1;->this$2:Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$8;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->action:Ljava/lang/String;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 551
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1$1;->this$2:Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$8;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->finish()V

    goto :goto_0

    .line 554
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1$1;->this$2:Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$8;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1$1;->this$2:Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$8;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/LoginActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/LoginActivity;->action:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->access$800(Lcom/yanhua/femv2/activity/tech/LoginActivity;Ljava/lang/String;)V

    goto :goto_0

    .line 557
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1$1;->this$2:Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$8;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1$1;->this$2:Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/LoginActivity$8$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$8;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/LoginActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    const v2, 0x7f100221

    .line 558
    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 557
    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
