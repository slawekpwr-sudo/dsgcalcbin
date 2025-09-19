.class Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1$1$1;
.super Ljava/lang/Object;
.source "RegisterActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$4:Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1$1;

.field final synthetic val$devCaptcha:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1$1;Ljava/lang/String;)V
    .locals 0

    .line 392
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1$1$1;->this$4:Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1$1;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1$1$1;->val$devCaptcha:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 395
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1$1$1;->this$4:Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1$1;->this$3:Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1;->this$2:Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2;->this$1:Lcom/yanhua/femv2/activity/tech/RegisterActivity$3;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->access$200(Lcom/yanhua/femv2/activity/tech/RegisterActivity;)V

    .line 396
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1$1$1;->val$devCaptcha:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 397
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1$1$1;->this$4:Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1$1;->this$3:Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1;->this$2:Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2;->this$1:Lcom/yanhua/femv2/activity/tech/RegisterActivity$3;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->vCodeEt:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1$1$1;->val$devCaptcha:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 399
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1$1$1;->this$4:Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1$1;->this$3:Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1;->this$2:Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2;->this$1:Lcom/yanhua/femv2/activity/tech/RegisterActivity$3;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1$1$1;->this$4:Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1$1;->this$3:Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2$1;->this$2:Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3$2;->this$1:Lcom/yanhua/femv2/activity/tech/RegisterActivity$3;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/RegisterActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    const v2, 0x7f1001a6

    .line 400
    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 399
    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
