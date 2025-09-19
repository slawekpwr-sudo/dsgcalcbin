.class public Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;
.super Landroid/support/v4/app/Fragment;
.source "BluetoothBindDevFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field private devList:Landroid/widget/ListView;

.field private devNameTv:Landroid/widget/TextView;

.field private jumpTv:Landroid/widget/TextView;

.field private mAdapter:Lcom/yanhua/femv2/adapter/DeviceAdapter;

.field private mContext:Landroid/content/Context;

.field private mDeviceInfoMaps:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Lcom/yanhua/femv2/device/mode/DeviceInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mDeviceInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/DeviceInfo;",
            ">;"
        }
    .end annotation
.end field

.field mReceiver:Landroid/content/BroadcastReceiver;

.field private mRefreshImg:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    .line 50
    new-instance v0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment$1;-><init>(Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;)V

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;)Landroid/widget/TextView;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->devNameTv:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;)Landroid/widget/ImageView;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mRefreshImg:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;Ljava/util/concurrent/ConcurrentMap;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->handlerView(Ljava/util/concurrent/ConcurrentMap;)V

    return-void
.end method

.method private declared-synchronized handlerView(Ljava/util/concurrent/ConcurrentMap;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Lcom/yanhua/femv2/device/mode/DeviceInfo;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    .line 158
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mDeviceInfos:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 159
    invoke-interface {p1}, Ljava/util/concurrent/ConcurrentMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 160
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/device/mode/DeviceInfo;

    .line 161
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getTime()J

    .line 162
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceID()Ljava/lang/String;

    move-result-object v1

    .line 163
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object v2

    const-string v3, ""

    if-eqz v2, :cond_1

    .line 166
    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceID()Ljava/lang/String;

    move-result-object v3

    .line 168
    :cond_1
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 169
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mDeviceInfos:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 170
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mDeviceInfoMaps:Ljava/util/concurrent/ConcurrentMap;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceID()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 171
    :cond_2
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 172
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mDeviceInfos:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 173
    iget-object v1, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mDeviceInfoMaps:Ljava/util/concurrent/ConcurrentMap;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceID()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/concurrent/ConcurrentMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 176
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mAdapter:Lcom/yanhua/femv2/adapter/DeviceAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mDeviceInfos:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/adapter/DeviceAdapter;->setData(Ljava/util/List;)V

    .line 177
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mAdapter:Lcom/yanhua/femv2/adapter/DeviceAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/DeviceAdapter;->notifyDataSetChanged()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 178
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 94
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 95
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V

    .line 96
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mContext:Landroid/content/Context;

    .line 97
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mDeviceInfos:Ljava/util/List;

    .line 98
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mDeviceInfoMaps:Ljava/util/concurrent/ConcurrentMap;

    .line 99
    new-instance p1, Lcom/yanhua/femv2/adapter/DeviceAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mDeviceInfos:Ljava/util/List;

    invoke-direct {p1, v0, v1}, Lcom/yanhua/femv2/adapter/DeviceAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mAdapter:Lcom/yanhua/femv2/adapter/DeviceAdapter;

    .line 100
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "udp_dev_discover_event"

    .line 101
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "udp_dev_bind_event"

    .line 102
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 103
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1, p1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    const p2, 0x7f0c00a6

    const/4 p3, 0x0

    .line 126
    invoke-virtual {p1, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f090115

    .line 127
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ListView;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->devList:Landroid/widget/ListView;

    .line 128
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->devList:Landroid/widget/ListView;

    invoke-virtual {p2, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 129
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->devList:Landroid/widget/ListView;

    iget-object p3, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mAdapter:Lcom/yanhua/femv2/adapter/DeviceAdapter;

    invoke-virtual {p2, p3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const p2, 0x7f090117

    .line 130
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->devNameTv:Landroid/widget/TextView;

    const p2, 0x7f090210

    .line 131
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->jumpTv:Landroid/widget/TextView;

    .line 132
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->jumpTv:Landroid/widget/TextView;

    new-instance p3, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment$2;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment$2;-><init>(Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f090166

    .line 142
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment$3;

    invoke-direct {p3, p0}, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment$3;-><init>(Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f090243

    .line 151
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mRefreshImg:Landroid/widget/ImageView;

    .line 152
    iget-object p2, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mRefreshImg:Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    check-cast p2, Landroid/graphics/drawable/AnimationDrawable;

    .line 153
    invoke-virtual {p2}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    return-object p1
.end method

.method public onDestroy()V
    .locals 0

    .line 108
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onDestroy()V

    return-void
.end method

.method public onHiddenChanged(Z)V
    .locals 2

    if-eqz p1, :cond_0

    .line 114
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    goto :goto_0

    .line 116
    :cond_0
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "udp_dev_discover_event"

    .line 117
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "udp_dev_bind_event"

    .line 118
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 119
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1, p1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :goto_0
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

    .line 182
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mAdapter:Lcom/yanhua/femv2/adapter/DeviceAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/DeviceAdapter;->getDatas()Ljava/util/List;

    move-result-object p1

    .line 183
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/yanhua/femv2/device/mode/DeviceInfo;

    const/4 p4, 0x0

    .line 184
    invoke-virtual {p2, p4}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->setIsCheck(Z)V

    goto :goto_0

    .line 186
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/BluetoothBindDevFragment;->mAdapter:Lcom/yanhua/femv2/adapter/DeviceAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/DeviceAdapter;->getDatas()Ljava/util/List;

    move-result-object p1

    .line 187
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/mode/DeviceInfo;

    .line 188
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->bindDev(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V

    return-void
.end method
