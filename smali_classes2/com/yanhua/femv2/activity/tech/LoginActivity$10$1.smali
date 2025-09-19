.class Lcom/yanhua/femv2/activity/tech/LoginActivity$10$1;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/LoginActivity$10;->onFinish()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$10;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/LoginActivity$10;)V
    .locals 0

    .line 650
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$10$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 653
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$10$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$10;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity$10;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getvcodeBtn:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 654
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$10$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$10;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity$10;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getvcodeBtn:Landroid/widget/Button;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$10$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$10;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/LoginActivity$10;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    const v2, 0x7f100197

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
