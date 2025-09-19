.class Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter$1;
.super Ljava/lang/Object;
.source "BluetoothListActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;->addDevice(Landroid/bluetooth/BluetoothDevice;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;

.field final synthetic val$device:Landroid/bluetooth/BluetoothDevice;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;Landroid/bluetooth/BluetoothDevice;)V
    .locals 0

    .line 468
    iput-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter$1;->this$1:Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter$1;->val$device:Landroid/bluetooth/BluetoothDevice;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 472
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter$1;->this$1:Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;->access$800(Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter$1;->val$device:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 473
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter$1;->this$1:Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;->this$0:Lcom/yanhua/femv2/activity/BluetoothListActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->access$900(Lcom/yanhua/femv2/activity/BluetoothListActivity;)Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;->notifyDataSetChanged()V

    return-void
.end method
