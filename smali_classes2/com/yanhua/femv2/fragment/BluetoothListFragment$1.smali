.class Lcom/yanhua/femv2/fragment/BluetoothListFragment$1;
.super Landroid/content/BroadcastReceiver;
.source "BluetoothListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/fragment/BluetoothListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/BluetoothListFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/BluetoothListFragment;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment$1;->this$0:Lcom/yanhua/femv2/fragment/BluetoothListFragment;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 57
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.bluetooth.device.action.FOUND"

    .line 58
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "android.bluetooth.device.extra.DEVICE"

    .line 59
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothDevice;

    .line 60
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object p2

    .line 61
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "CDP"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 62
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment$1;->this$0:Lcom/yanhua/femv2/fragment/BluetoothListFragment;

    iget-object p2, p2, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mLeDeviceListAdapter:Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;->addDevice(Landroid/bluetooth/BluetoothDevice;)V

    .line 63
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment$1;->this$0:Lcom/yanhua/femv2/fragment/BluetoothListFragment;

    iget-object p1, p1, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mLeDeviceListAdapter:Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method
