.class public Lcom/yanhua/femv2/fragment/BluetoothListFragment;
.super Landroid/support/v4/app/Fragment;
.source "BluetoothListFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/fragment/BluetoothListFragment$ViewHolder;,
        Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;
    }
.end annotation


# static fields
.field static final REQUEST_ENABLE_BT:I = 0x1


# instance fields
.field filter:Landroid/content/IntentFilter;

.field isShowed:Z

.field loadDialog:Landroid/app/Dialog;

.field mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

.field mContext:Landroid/content/Context;

.field mHandler:Landroid/os/Handler;

.field mLeDeviceListAdapter:Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;

.field mListLv:Landroid/widget/ListView;

.field private mReceiver:Landroid/content/BroadcastReceiver;

.field rfleshImg:Landroid/widget/ImageView;

.field tipDialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    const/4 v0, 0x0

    .line 51
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->isShowed:Z

    .line 53
    new-instance v0, Lcom/yanhua/femv2/fragment/BluetoothListFragment$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/BluetoothListFragment$1;-><init>(Lcom/yanhua/femv2/fragment/BluetoothListFragment;)V

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/fragment/BluetoothListFragment;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->closeDialog()V

    return-void
.end method

.method private closeDialog()V
    .locals 1

    .line 195
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->loadDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 196
    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    const/4 v0, 0x0

    .line 197
    iput-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->loadDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method private showLoadDialog()V
    .locals 4

    .line 179
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->closeDialog()V

    .line 180
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mContext:Landroid/content/Context;

    const v2, 0x7f1100ca

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->loadDialog:Landroid/app/Dialog;

    .line 181
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c008c

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0901b1

    .line 182
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f0901b0

    .line 183
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    const v3, 0x7f1003f0

    .line 184
    invoke-virtual {p0, v3}, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 185
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->loadDialog:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 186
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->loadDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 187
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f070496

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 188
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f070b38

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 189
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->loadDialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 190
    invoke-virtual {v2}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    .line 191
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->loadDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private showTipDialog()V
    .locals 4

    .line 274
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->tipDialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 275
    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    .line 276
    iput-object v1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->tipDialog:Landroid/app/Dialog;

    .line 278
    :cond_0
    iget-boolean v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->isShowed:Z

    if-eqz v0, :cond_1

    return-void

    .line 281
    :cond_1
    new-instance v0, Landroid/app/Dialog;

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mContext:Landroid/content/Context;

    const v3, 0x7f1100ca

    invoke-direct {v0, v2, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->tipDialog:Landroid/app/Dialog;

    .line 282
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0c017a

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0904a5

    .line 283
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f1003fe

    .line 284
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f0900df

    .line 285
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    const v2, 0x7f0900aa

    .line 286
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 287
    new-instance v3, Lcom/yanhua/femv2/fragment/BluetoothListFragment$5;

    invoke-direct {v3, p0}, Lcom/yanhua/femv2/fragment/BluetoothListFragment$5;-><init>(Lcom/yanhua/femv2/fragment/BluetoothListFragment;)V

    invoke-virtual {v1, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 v1, 0x8

    .line 294
    invoke-virtual {v2, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 295
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->tipDialog:Landroid/app/Dialog;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 296
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->tipDialog:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 297
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->tipDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    const/4 v0, 0x1

    .line 298
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->isShowed:Z

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 166
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mLeDeviceListAdapter:Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;->clear()V

    .line 167
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mLeDeviceListAdapter:Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;->notifyDataSetChanged()V

    .line 168
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothAdapter;->startDiscovery()Z

    .line 169
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->showLoadDialog()V

    .line 170
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/yanhua/femv2/fragment/BluetoothListFragment$4;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/BluetoothListFragment$4;-><init>(Lcom/yanhua/femv2/fragment/BluetoothListFragment;)V

    const-wide/16 v1, 0x1388

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 71
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 72
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mContext:Landroid/content/Context;

    .line 73
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mHandler:Landroid/os/Handler;

    .line 74
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    const-string v0, "bluetooth"

    invoke-virtual {p1, v0}, Landroid/support/v4/app/FragmentActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothManager;

    .line 75
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 76
    new-instance p1, Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;-><init>(Lcom/yanhua/femv2/fragment/BluetoothListFragment;)V

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mLeDeviceListAdapter:Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;

    .line 78
    new-instance p1, Landroid/content/IntentFilter;

    const-string v0, "android.bluetooth.device.action.FOUND"

    invoke-direct {p1, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->filter:Landroid/content/IntentFilter;

    .line 79
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->filter:Landroid/content/IntentFilter;

    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 80
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->filter:Landroid/content/IntentFilter;

    const-string v0, "android.bluetooth.adapter.action.DISCOVERY_FINISHED"

    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    const p2, 0x7f0c00a7

    const/4 p3, 0x0

    .line 86
    invoke-virtual {p1, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f09005e

    .line 87
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->rfleshImg:Landroid/widget/ImageView;

    .line 88
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->rfleshImg:Landroid/widget/ImageView;

    invoke-virtual {p2, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f090265

    .line 89
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ListView;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mListLv:Landroid/widget/ListView;

    .line 90
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mListLv:Landroid/widget/ListView;

    invoke-virtual {p2, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 91
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mListLv:Landroid/widget/ListView;

    iget-object p3, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mLeDeviceListAdapter:Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;

    invoke-virtual {p2, p3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const p2, 0x7f09041d

    .line 92
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/yanhua/femv2/fragment/BluetoothListFragment$2;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/fragment/BluetoothListFragment$2;-><init>(Lcom/yanhua/femv2/fragment/BluetoothListFragment;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f090166

    .line 101
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/yanhua/femv2/fragment/BluetoothListFragment$3;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/fragment/BluetoothListFragment$3;-><init>(Lcom/yanhua/femv2/fragment/BluetoothListFragment;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method public onHiddenChanged(Z)V
    .locals 0

    if-nez p1, :cond_0

    .line 139
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothAdapter;->startDiscovery()Z

    :cond_0
    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 145
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mLeDeviceListAdapter:Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothDevice;

    .line 146
    new-instance p2, Landroid/content/Intent;

    iget-object p3, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mContext:Landroid/content/Context;

    const-class p4, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-direct {p2, p3, p4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 147
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object p3

    .line 148
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object p1

    const-string p4, "DEVICE_NAME"

    .line 149
    invoke-virtual {p2, p4, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p3, "DEVICE_ADDRESS"

    .line 150
    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "FROM"

    const/4 p3, 0x1

    .line 151
    invoke-virtual {p2, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    return-void
.end method

.method public onPause()V
    .locals 2

    .line 130
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onPause()V

    .line 131
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->closeDialog()V

    .line 132
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->cancelDiscovery()Z

    .line 133
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public onResume()V
    .locals 3

    .line 115
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onResume()V

    .line 116
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mLeDeviceListAdapter:Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;->clear()V

    .line 117
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mLeDeviceListAdapter:Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/BluetoothListFragment$LeDeviceListAdapter;->notifyDataSetChanged()V

    .line 118
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->filter:Landroid/content/IntentFilter;

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 119
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 120
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 121
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.bluetooth.adapter.action.REQUEST_ENABLE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 122
    invoke-virtual {p0, v0, v1}, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->startActivityForResult(Landroid/content/Intent;I)V

    .line 125
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothListFragment;->mBluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->startDiscovery()Z

    return-void
.end method
