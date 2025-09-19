.class Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;
.super Landroid/content/BroadcastReceiver;
.source "ConnectModeChoiceActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Receiver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)V
    .locals 0

    .line 540
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .line 544
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$700(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    const v0, 0x7f1000e7

    const v1, -0xffff01

    const v2, 0x7f1000e6

    const/high16 v3, -0x10000

    if-eqz p1, :cond_1

    .line 545
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isGPSOPen()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 546
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$800(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 547
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$800(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$200(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    .line 549
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$800(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 550
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$800(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$200(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 552
    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->ACTION_STATE_CHANGED:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 553
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$900(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 554
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$1000(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 555
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$1000(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$200(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 557
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$1000(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 558
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$1000(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$200(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    :goto_0
    return-void
.end method
