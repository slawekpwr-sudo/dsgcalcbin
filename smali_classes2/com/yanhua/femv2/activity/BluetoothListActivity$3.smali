.class Lcom/yanhua/femv2/activity/BluetoothListActivity$3;
.super Ljava/lang/Object;
.source "BluetoothListActivity.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/activity/BluetoothListActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/BluetoothListActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/BluetoothListActivity;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$3;->this$0:Lcom/yanhua/femv2/activity/BluetoothListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 1

    const-string p1, "BluetoothListActivity"

    const-string v0, "onServiceConnected"

    .line 127
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$3;->this$0:Lcom/yanhua/femv2/activity/BluetoothListActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->access$202(Lcom/yanhua/femv2/activity/BluetoothListActivity;Z)Z

    .line 129
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$3;->this$0:Lcom/yanhua/femv2/activity/BluetoothListActivity;

    check-cast p2, Lcom/yanhua/ble/Ble$LocalBinder;

    invoke-virtual {p2}, Lcom/yanhua/ble/Ble$LocalBinder;->getService()Lcom/yanhua/ble/Ble;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->access$302(Lcom/yanhua/femv2/activity/BluetoothListActivity;Lcom/yanhua/ble/Ble;)Lcom/yanhua/ble/Ble;

    .line 130
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$3;->this$0:Lcom/yanhua/femv2/activity/BluetoothListActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->access$300(Lcom/yanhua/femv2/activity/BluetoothListActivity;)Lcom/yanhua/ble/Ble;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$3;->this$0:Lcom/yanhua/femv2/activity/BluetoothListActivity;

    invoke-virtual {p1, p2}, Lcom/yanhua/ble/Ble;->setCallback(Lcom/yanhua/ble/BleCallback;)V

    .line 131
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$3;->this$0:Lcom/yanhua/femv2/activity/BluetoothListActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->access$400(Lcom/yanhua/femv2/activity/BluetoothListActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 132
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$3;->this$0:Lcom/yanhua/femv2/activity/BluetoothListActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->access$100(Lcom/yanhua/femv2/activity/BluetoothListActivity;)V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    const-string p1, "BluetoothListActivity"

    const-string v0, "onServiceDisconnected"

    .line 137
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$3;->this$0:Lcom/yanhua/femv2/activity/BluetoothListActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->access$202(Lcom/yanhua/femv2/activity/BluetoothListActivity;Z)Z

    return-void
.end method
