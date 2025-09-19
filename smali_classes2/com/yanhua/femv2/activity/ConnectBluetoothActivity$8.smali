.class Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$8;
.super Ljava/lang/Object;
.source "ConnectBluetoothActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->cancelDataToDev()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V
    .locals 0

    .line 653
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 656
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$200(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Lcom/yanhua/ble/Ble;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/ble/Ble;->cancelSend()V

    .line 657
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mPwsEt:Landroid/widget/EditText;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 658
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->jumpTv:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 660
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$302(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Z)Z

    .line 661
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1502(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Z)Z

    .line 662
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothSendCmdedTv:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 663
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothconnectTv:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 664
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothconnectedTv:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 665
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothconnectFailTv:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 666
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$1600(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 667
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothconnectFailTv:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 668
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothSendCmdTv:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 669
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mStartBtn:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    const v3, 0x7f10044a

    invoke-virtual {v1, v3}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 670
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 671
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$8;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->progressBar:Landroid/widget/ProgressBar;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method
