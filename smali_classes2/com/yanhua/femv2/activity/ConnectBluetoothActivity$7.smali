.class Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$7;
.super Ljava/lang/Object;
.source "ConnectBluetoothActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->sendDataToDev()V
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

    .line 627
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$7;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 630
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$7;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$300(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 632
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$7;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$2502(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Z)Z

    .line 633
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$7;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$2602(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Z)Z

    .line 634
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$7;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mPwsEt:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    .line 635
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$7;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mPwsEt:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 636
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$7;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->jumpTv:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 639
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$7;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 640
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$7;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothSendCmdedTv:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 641
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$7;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothconnectTv:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 642
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$7;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothconnectedTv:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 643
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$7;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothconnectFailTv:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 644
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$7;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothSendCmdTv:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 645
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$7;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$2800(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)[B

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$2702(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;[B)[B

    .line 646
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$7;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$2700(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)[B

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 648
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$7;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$200(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Lcom/yanhua/ble/Ble;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$7;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$2700(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/ble/Ble;->sendData([B)V

    return-void
.end method
