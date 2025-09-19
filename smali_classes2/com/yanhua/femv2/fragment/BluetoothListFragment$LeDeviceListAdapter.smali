.class Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;
.super Landroid/widget/BaseAdapter;
.source "BluetoothListFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/fragment/BluetoothListFragment;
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

.field final synthetic this$0:Lcom/yanhua/femv2/fragment/BluetoothListFragment;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/fragment/BluetoothListFragment;)V
    .locals 1

    .line 206
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;->this$0:Lcom/yanhua/femv2/fragment/BluetoothListFragment;

    .line 207
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 208
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;->mLeDevices:Ljava/util/ArrayList;

    .line 209
    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;->mInflator:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public addDevice(Landroid/bluetooth/BluetoothDevice;)V
    .locals 1

    .line 213
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;->mLeDevices:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 214
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;->mLeDevices:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public clear()V
    .locals 1

    .line 223
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;->mLeDevices:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 228
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;->mLeDevices:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getDevice(I)Landroid/bluetooth/BluetoothDevice;
    .locals 1

    .line 219
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;->mLeDevices:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothDevice;

    return-object p1
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 233
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;->mLeDevices:Ljava/util/ArrayList;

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

    .line 246
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;->mInflator:Landroid/view/LayoutInflater;

    const p3, 0x7f0c00d5

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 247
    new-instance p3, Lcom/yanhua/femv2/fragment/BluetoothListFragment$ViewHolder;

    invoke-direct {p3}, Lcom/yanhua/femv2/fragment/BluetoothListFragment$ViewHolder;-><init>()V

    const v0, 0x7f09011e

    .line 248
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/fragment/BluetoothListFragment$ViewHolder;->deviceAddress:Landroid/widget/TextView;

    const v0, 0x7f090120

    .line 249
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/fragment/BluetoothListFragment$ViewHolder;->deviceName:Landroid/widget/TextView;

    .line 250
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 252
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/fragment/BluetoothListFragment$ViewHolder;

    .line 255
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;->mLeDevices:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothDevice;

    .line 256
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 257
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    .line 258
    iget-object v1, p3, Lcom/yanhua/femv2/fragment/BluetoothListFragment$ViewHolder;->deviceName:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 260
    :cond_1
    iget-object v0, p3, Lcom/yanhua/femv2/fragment/BluetoothListFragment$ViewHolder;->deviceName:Landroid/widget/TextView;

    const-string v1, "Unknown device"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 261
    :goto_1
    iget-object p3, p3, Lcom/yanhua/femv2/fragment/BluetoothListFragment$ViewHolder;->deviceAddress:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method
