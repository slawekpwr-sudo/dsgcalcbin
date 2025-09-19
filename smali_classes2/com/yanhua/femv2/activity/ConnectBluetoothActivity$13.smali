.class Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$13;
.super Ljava/lang/Object;
.source "ConnectBluetoothActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bleStatusChange(I)V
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

    .line 864
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$13;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 867
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$13;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$900(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$13;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    const v2, 0x7f100085

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x1f40

    invoke-static {v0, v1, v2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;I)V

    .line 868
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$13;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$3100(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    return-void
.end method
