.class Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$9;
.super Ljava/lang/Object;
.source "ConnectBluetoothActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->recvFromBluetooth(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

.field final synthetic val$tip:Ljava/lang/String;

.field final synthetic val$type:I


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;ILjava/lang/String;)V
    .locals 0

    .line 676
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$9;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iput p2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$9;->val$type:I

    iput-object p3, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$9;->val$tip:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 679
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$9;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mTimer:Ljava/util/Timer;

    if-eqz v0, :cond_0

    .line 680
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$9;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mTimer:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 681
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$9;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mTimer:Ljava/util/Timer;

    .line 683
    :cond_0
    iget v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$9;->val$type:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 684
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$9;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$600(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    goto :goto_0

    .line 686
    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$9;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$9;->val$tip:Ljava/lang/String;

    invoke-static {v1, v2, v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$800(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Ljava/lang/String;I)V

    :goto_0
    return-void
.end method
