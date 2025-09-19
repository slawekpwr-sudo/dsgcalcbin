.class Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment$1;
.super Landroid/content/BroadcastReceiver;
.source "BluetoothBindDevFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment$1;->this$0:Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .line 53
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    .line 54
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_0

    return-void

    :cond_0
    const-string v0, "udp_dev_bind_event"

    .line 57
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_3

    if-eqz p1, :cond_1

    const-string p2, "udp_dev_bind_state_key"

    .line 60
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    :cond_1
    if-eqz v0, :cond_2

    .line 62
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 64
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment$1;->this$0:Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;

    invoke-static {p2}, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->access$000(Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 67
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment$1;->this$0:Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->access$000(Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;)Landroid/widget/TextView;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment$1;->this$0:Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;

    const v0, 0x7f10056c

    invoke-virtual {p2, v0}, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_3
    if-nez p1, :cond_4

    .line 71
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment$1;->this$0:Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->access$100(Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    :cond_4
    const-string p2, "udp_dev_discover_key"

    .line 74
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 75
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/mode/DeviceInfos;

    if-nez p1, :cond_5

    .line 77
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment$1;->this$0:Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->access$100(Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    .line 80
    :cond_5
    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfos;->getMaps()Ljava/util/concurrent/ConcurrentMap;

    move-result-object p1

    .line 81
    invoke-interface {p1}, Ljava/util/concurrent/ConcurrentMap;->size()I

    move-result p2

    if-nez p2, :cond_6

    .line 82
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment$1;->this$0:Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;

    invoke-static {p2}, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->access$100(Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;)Landroid/widget/ImageView;

    move-result-object p2

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 84
    :cond_6
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment$1;->this$0:Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;

    invoke-static {p2}, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->access$100(Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;)Landroid/widget/ImageView;

    move-result-object p2

    const/4 v0, 0x4

    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 86
    :goto_0
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment$1;->this$0:Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;

    invoke-static {p2, p1}, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->access$200(Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;Ljava/util/concurrent/ConcurrentMap;)V

    :cond_7
    :goto_1
    return-void
.end method
