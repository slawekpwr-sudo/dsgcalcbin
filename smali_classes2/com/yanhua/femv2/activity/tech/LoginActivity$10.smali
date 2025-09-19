.class Lcom/yanhua/femv2/activity/tech/LoginActivity$10;
.super Landroid/os/CountDownTimer;
.source "LoginActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/LoginActivity;->cutDowm()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/LoginActivity;JJ)V
    .locals 0

    .line 642
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$10;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 2

    .line 650
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$10;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    new-instance v1, Lcom/yanhua/femv2/activity/tech/LoginActivity$10$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity$10$1;-><init>(Lcom/yanhua/femv2/activity/tech/LoginActivity$10;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onTick(J)V
    .locals 4

    .line 645
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$10;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getvcodeBtn:Landroid/widget/Button;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$10;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    const v3, 0x7f1003c4

    invoke-virtual {v2, v3}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v2, 0x3e8

    div-long/2addr p1, v2

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
