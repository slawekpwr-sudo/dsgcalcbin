.class Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$6;
.super Ljava/lang/Object;
.source "ConnectBluetoothActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->showTipDialog(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

.field final synthetic val$type:I


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;I)V
    .locals 0

    .line 593
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$6;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iput p2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$6;->val$type:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 596
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$6;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$2200(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 597
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$6;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$2202(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 598
    iget p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$6;->val$type:I

    const/4 v0, -0x1

    if-ne v0, p1, :cond_0

    .line 599
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$6;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$2300(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    .line 602
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$6;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mStartBtn:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$6;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    const v1, 0x7f10044a

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 603
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$6;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$2400(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    .line 604
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$6;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1002(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Z)Z

    .line 605
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$6;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->dismissProcessState()V

    .line 606
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$6;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothconnectFailTv:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_1
    :goto_0
    return-void
.end method
