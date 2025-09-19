.class Lcom/yanhua/femv2/activity/tech/RegisterActivity$8;
.super Landroid/os/CountDownTimer;
.source "RegisterActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/RegisterActivity;->cutDowmForDev()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity;JJ)V
    .locals 0

    .line 653
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 3

    .line 661
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getvcodeTv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    const v2, 0x7f100197

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 662
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getvcodeTv:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    return-void
.end method

.method public onTick(J)V
    .locals 4

    .line 656
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getvcodeTv:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$8;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    const v3, 0x7f1003c4

    invoke-virtual {v2, v3}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v2, 0x3e8

    div-long/2addr p1, v2

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
