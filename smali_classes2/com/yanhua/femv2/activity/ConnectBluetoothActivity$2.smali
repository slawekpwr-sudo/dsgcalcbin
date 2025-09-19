.class Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$2;
.super Landroid/content/BroadcastReceiver;
.source "ConnectBluetoothActivity.java"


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

    .line 202
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$2;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .line 205
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    .line 206
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    if-eqz p1, :cond_3

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "udp_dev_discover_event"

    .line 209
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    const-string p2, "udp_dev_discover_key"

    .line 210
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 211
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$2;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$300(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 212
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$2;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$400(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    return-void

    .line 215
    :cond_1
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/mode/DeviceInfos;

    .line 216
    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfos;->getMaps()Ljava/util/concurrent/ConcurrentMap;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 217
    invoke-interface {p1}, Ljava/util/concurrent/ConcurrentMap;->size()I

    move-result p2

    if-lez p2, :cond_3

    .line 218
    invoke-interface {p1}, Ljava/util/concurrent/ConcurrentMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 219
    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 220
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    .line 221
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/yanhua/femv2/device/mode/DeviceInfo;

    invoke-virtual {p2}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$2;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mDeviceName:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 223
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$2;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$400(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    .line 224
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$2;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$500(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    .line 225
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$2;->this$0:Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->access$600(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    :cond_3
    :goto_0
    return-void
.end method
