.class Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$1;
.super Ljava/lang/Object;
.source "ConnectBluetoothActivity.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;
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

    .line 180
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$1;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 2

    .line 183
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$1;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$000(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "onServiceConnected"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$1;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$100(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 185
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$1;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    check-cast p2, Lcom/yanhua/ble/Ble$LocalBinder;

    invoke-virtual {p2}, Lcom/yanhua/ble/Ble$LocalBinder;->getService()Lcom/yanhua/ble/Ble;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$202(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Lcom/yanhua/ble/Ble;)Lcom/yanhua/ble/Ble;

    .line 186
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$1;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$200(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Lcom/yanhua/ble/Ble;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$1;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-virtual {p1, p2}, Lcom/yanhua/ble/Ble;->setCallback(Lcom/yanhua/ble/BleCallback;)V

    .line 188
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$1;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$200(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Lcom/yanhua/ble/Ble;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$1;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mDeviceAddress:Ljava/lang/String;

    const-string v0, "0000ffe1-0000-1000-8000-00805f9b34fb"

    const-string v1, "0000ffe0-0000-1000-8000-00805f9b34fb"

    invoke-virtual {p1, p2, v1, v0, v0}, Lcom/yanhua/ble/Ble;->connect(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    .line 193
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$1;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$000(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "onServiceDisconnected"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$1;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$100(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method
