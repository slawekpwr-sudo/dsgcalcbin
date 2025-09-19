.class Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;
.super Landroid/widget/BaseAdapter;
.source "BluetoothListActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/activity/BluetoothListActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LeDeviceListAdapter"
.end annotation


# instance fields
.field private mInflator:Landroid/view/LayoutInflater;

.field private mLeDevices:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/bluetooth/BluetoothDevice;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/yanhua/femv2/activity/BluetoothListActivity;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/activity/BluetoothListActivity;)V
    .locals 1

    .line 460
    iput-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;->this$0:Lcom/yanhua/femv2/activity/BluetoothListActivity;

    .line 461
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 462
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;->mLeDevices:Ljava/util/ArrayList;

    .line 463
    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;->mInflator:Landroid/view/LayoutInflater;

    return-void
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;)Ljava/util/ArrayList;
    .locals 0

    .line 456
    iget-object p0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;->mLeDevices:Ljava/util/ArrayList;

    return-object p0
.end method


# virtual methods
.method public addDevice(Landroid/bluetooth/BluetoothDevice;)V
    .locals 2

    .line 467
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;->mLeDevices:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ACDP"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CCDP"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 468
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;->this$0:Lcom/yanhua/femv2/activity/BluetoothListActivity;

    new-instance v1, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter$1;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter$1;-><init>(Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;Landroid/bluetooth/BluetoothDevice;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

.method public clear()V
    .locals 1

    .line 489
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;->mLeDevices:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 494
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;->mLeDevices:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getDevice(I)Landroid/bluetooth/BluetoothDevice;
    .locals 1

    .line 485
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;->mLeDevices:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothDevice;

    return-object p1
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 499
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;->mLeDevices:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    if-nez p2, :cond_0

    .line 511
    iget-object p2, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;->mInflator:Landroid/view/LayoutInflater;

    const p3, 0x7f0c00d5

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 512
    new-instance p3, Lcom/yanhua/femv2/activity/BluetoothListActivity$ViewHolder;

    invoke-direct {p3}, Lcom/yanhua/femv2/activity/BluetoothListActivity$ViewHolder;-><init>()V

    const v0, 0x7f09011e

    .line 513
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/activity/BluetoothListActivity$ViewHolder;->deviceAddress:Landroid/widget/TextView;

    const v0, 0x7f090120

    .line 514
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/activity/BluetoothListActivity$ViewHolder;->deviceName:Landroid/widget/TextView;

    .line 515
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 517
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/activity/BluetoothListActivity$ViewHolder;

    .line 520
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;->mLeDevices:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothDevice;

    .line 521
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 522
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    .line 523
    iget-object v1, p3, Lcom/yanhua/femv2/activity/BluetoothListActivity$ViewHolder;->deviceName:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 525
    :cond_1
    iget-object v0, p3, Lcom/yanhua/femv2/activity/BluetoothListActivity$ViewHolder;->deviceName:Landroid/widget/TextView;

    const-string v1, "Unknown device"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 526
    :goto_1
    iget-object p3, p3, Lcom/yanhua/femv2/activity/BluetoothListActivity$ViewHolder;->deviceAddress:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method

.method public setData(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/bluetooth/BluetoothDevice;",
            ">;)V"
        }
    .end annotation

    .line 480
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;->mLeDevices:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 481
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;->mLeDevices:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void
.end method
