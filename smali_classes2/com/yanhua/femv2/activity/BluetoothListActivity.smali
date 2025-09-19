.class public Lcom/yanhua/femv2/activity/BluetoothListActivity;
.super Landroid/app/Activity;
.source "BluetoothListActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Lcom/yanhua/ble/BleScanCallback;
.implements Lcom/my/timer/MyTimer$TimeoutCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/activity/BluetoothListActivity$ViewHolder;,
        Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;
    }
.end annotation


# static fields
.field private static final REQUEST_CONNECT_BT:I = 0x3f2

.field private static final REQUEST_ENABLE_BT:I = 0x1

.field private static final REQUEST_PERMISSION:I = 0x2

.field private static final TAG:Ljava/lang/String; = "BluetoothListActivity"


# instance fields
.field private final SCAN_INTERVAL:I

.field private final SCAN_PERIOD:I

.field private animationDrawable:Landroid/graphics/drawable/AnimationDrawable;

.field bluetoothlist_help:Landroid/widget/TextView;

.field bluetoothlist_help_layout:Landroid/widget/LinearLayout;

.field private devices:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/bluetooth/BluetoothDevice;",
            ">;"
        }
    .end annotation
.end field

.field imageViewIndicator:Landroid/widget/ImageView;

.field private isAutoScan:Z

.field private isFirstIn:Z

.field private isNeedScan:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private isPermissionDlgShowing:Z

.field private isScanning:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private isTheEnd:Z

.field jumpTv:Landroid/widget/TextView;

.field private mBind:Z

.field private mBle:Lcom/yanhua/ble/Ble;

.field private mBleServiceConnection:Landroid/content/ServiceConnection;

.field private mContext:Landroid/content/Context;

.field private mHandler:Landroid/os/Handler;

.field private mLeDeviceListAdapter:Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;

.field mListLv:Landroid/widget/ListView;

.field private final mNameFilterReg:Ljava/lang/String;

.field private myTimer:Lcom/my/timer/MyTimer;

.field private startScanRunnable:Ljava/lang/Runnable;

.field private stopScanRunnable:Ljava/lang/Runnable;

.field private timerId:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 67
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const v0, 0xea60

    .line 80
    iput v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->SCAN_PERIOD:I

    const/16 v0, 0x3e8

    .line 81
    iput v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->SCAN_INTERVAL:I

    const-string v0, ".*[A|C]CDP.*"

    .line 82
    iput-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mNameFilterReg:Ljava/lang/String;

    const/4 v0, 0x1

    .line 83
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isAutoScan:Z

    const/4 v0, 0x0

    .line 93
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isFirstIn:Z

    .line 94
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isPermissionDlgShowing:Z

    const/4 v1, 0x0

    .line 95
    iput-object v1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mContext:Landroid/content/Context;

    .line 99
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isTheEnd:Z

    .line 108
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mBind:Z

    .line 109
    new-instance v0, Lcom/yanhua/femv2/activity/BluetoothListActivity$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity$1;-><init>(Lcom/yanhua/femv2/activity/BluetoothListActivity;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->stopScanRunnable:Ljava/lang/Runnable;

    .line 116
    new-instance v0, Lcom/yanhua/femv2/activity/BluetoothListActivity$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity$2;-><init>(Lcom/yanhua/femv2/activity/BluetoothListActivity;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->startScanRunnable:Ljava/lang/Runnable;

    .line 124
    new-instance v0, Lcom/yanhua/femv2/activity/BluetoothListActivity$3;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity$3;-><init>(Lcom/yanhua/femv2/activity/BluetoothListActivity;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mBleServiceConnection:Landroid/content/ServiceConnection;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/BluetoothListActivity;Z)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->stopScan(Z)V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/BluetoothListActivity;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->startScan()V

    return-void
.end method

.method static synthetic access$202(Lcom/yanhua/femv2/activity/BluetoothListActivity;Z)Z
    .locals 0

    .line 67
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mBind:Z

    return p1
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/BluetoothListActivity;)Lcom/yanhua/ble/Ble;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mBle:Lcom/yanhua/ble/Ble;

    return-object p0
.end method

.method static synthetic access$302(Lcom/yanhua/femv2/activity/BluetoothListActivity;Lcom/yanhua/ble/Ble;)Lcom/yanhua/ble/Ble;
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mBle:Lcom/yanhua/ble/Ble;

    return-object p1
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/activity/BluetoothListActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isNeedScan:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/activity/BluetoothListActivity;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->showDialogForHelp()V

    return-void
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/activity/BluetoothListActivity;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->startAppSettings()V

    return-void
.end method

.method static synthetic access$702(Lcom/yanhua/femv2/activity/BluetoothListActivity;Z)Z
    .locals 0

    .line 67
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isPermissionDlgShowing:Z

    return p1
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/activity/BluetoothListActivity;)Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mLeDeviceListAdapter:Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;

    return-object p0
.end method

.method private foundNewDevice(Landroid/bluetooth/BluetoothDevice;)V
    .locals 2

    .line 370
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "found new device:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothListActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 371
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".*[A|C]CDP.*"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 372
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mLeDeviceListAdapter:Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;->addDevice(Landroid/bluetooth/BluetoothDevice;)V

    :cond_0
    return-void
.end method

.method private showDialogForHelp()V
    .locals 4

    .line 557
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;-><init>(Landroid/content/Context;)V

    .line 558
    iget-object v1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f100066

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 559
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->show()V

    .line 560
    iget-object v1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f100096

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 561
    iget-object v1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f100539

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f1000a4

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setBtnTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 562
    new-instance v1, Lcom/yanhua/femv2/activity/BluetoothListActivity$8;

    invoke-direct {v1, p0, v0}, Lcom/yanhua/femv2/activity/BluetoothListActivity$8;-><init>(Lcom/yanhua/femv2/activity/BluetoothListActivity;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    return-void
.end method

.method private showTipsDialog()V
    .locals 3

    .line 285
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isPermissionDlgShowing:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 287
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isPermissionDlgShowing:Z

    .line 288
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f10054a

    .line 289
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f100268

    .line 290
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f1000a4

    .line 291
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/activity/BluetoothListActivity$7;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity$7;-><init>(Lcom/yanhua/femv2/activity/BluetoothListActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f100539

    new-instance v2, Lcom/yanhua/femv2/activity/BluetoothListActivity$6;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity$6;-><init>(Lcom/yanhua/femv2/activity/BluetoothListActivity;)V

    .line 297
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 303
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private startAppSettings()V
    .locals 3

    .line 309
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 310
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "package:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 311
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private startIndicator()V
    .locals 2

    .line 538
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->animationDrawable:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    .line 539
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->imageViewIndicator:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method private startScan()V
    .locals 4

    const-string v0, "BluetoothListActivity"

    const-string v1, "startScan"

    .line 314
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 315
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mBind:Z

    if-eqz v0, :cond_2

    .line 316
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isNeedScan:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isScanning:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    .line 318
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mLeDeviceListAdapter:Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;->clear()V

    .line 323
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mLeDeviceListAdapter:Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;->notifyDataSetChanged()V

    .line 324
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->stopScanRunnable:Ljava/lang/Runnable;

    const-wide/32 v2, 0xea60

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 326
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_1

    .line 327
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 328
    new-instance v1, Landroid/bluetooth/le/ScanFilter$Builder;

    invoke-direct {v1}, Landroid/bluetooth/le/ScanFilter$Builder;-><init>()V

    const-string v2, "0000ffe0-0000-1000-8000-00805f9b34fb"

    .line 329
    invoke-static {v2}, Landroid/os/ParcelUuid;->fromString(Ljava/lang/String;)Landroid/os/ParcelUuid;

    move-result-object v2

    .line 328
    invoke-virtual {v1, v2}, Landroid/bluetooth/le/ScanFilter$Builder;->setServiceUuid(Landroid/os/ParcelUuid;)Landroid/bluetooth/le/ScanFilter$Builder;

    move-result-object v1

    .line 329
    invoke-virtual {v1}, Landroid/bluetooth/le/ScanFilter$Builder;->build()Landroid/bluetooth/le/ScanFilter;

    move-result-object v1

    .line 330
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 331
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    const/4 v3, 0x0

    if-lt v1, v2, :cond_0

    .line 332
    new-instance v1, Landroid/bluetooth/le/ScanSettings$Builder;

    invoke-direct {v1}, Landroid/bluetooth/le/ScanSettings$Builder;-><init>()V

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/bluetooth/le/ScanSettings$Builder;->setScanMode(I)Landroid/bluetooth/le/ScanSettings$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/bluetooth/le/ScanSettings$Builder;->build()Landroid/bluetooth/le/ScanSettings;

    move-result-object v1

    .line 333
    iget-object v2, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mBle:Lcom/yanhua/ble/Ble;

    invoke-virtual {v2, v0, v1, v3}, Lcom/yanhua/ble/Ble;->startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V

    goto :goto_0

    .line 335
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mBle:Lcom/yanhua/ble/Ble;

    invoke-virtual {v1, v0, v3, v3}, Lcom/yanhua/ble/Ble;->startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V

    goto :goto_0

    .line 338
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mBle:Lcom/yanhua/ble/Ble;

    invoke-virtual {v0}, Lcom/yanhua/ble/Ble;->startScan()V

    :cond_2
    :goto_0
    return-void
.end method

.method private stopIndicator()V
    .locals 2

    .line 542
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->animationDrawable:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    .line 543
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->imageViewIndicator:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method private stopScan(Z)V
    .locals 3

    const-string v0, "BluetoothListActivity"

    const-string v1, "stopScan"

    .line 344
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->stopScanRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 346
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->startScanRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 348
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mBind:Z

    if-eqz v0, :cond_1

    .line 349
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mBle:Lcom/yanhua/ble/Ble;

    invoke-virtual {v0}, Lcom/yanhua/ble/Ble;->stopScan()V

    .line 350
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isScanning:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 351
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isNeedScan:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    .line 353
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->startScan()V

    goto :goto_0

    .line 354
    :cond_0
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isAutoScan:Z

    if-eqz p1, :cond_1

    .line 355
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->startScanRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method

.method private verifyPermissions([I)Z
    .locals 4

    .line 277
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget v3, p1, v2

    if-eqz v3, :cond_0

    return v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 553
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public bleScanResult(ILandroid/bluetooth/le/ScanResult;)V
    .locals 0

    .line 401
    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->foundNewDevice(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method public bleScanResult(Landroid/bluetooth/BluetoothDevice;I[B)V
    .locals 0

    .line 407
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->foundNewDevice(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method public bleStatusChange(I)V
    .locals 2

    .line 412
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ble-bleStatusChange:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BluetoothListActivity"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 432
    :pswitch_0
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->stopIndicator()V

    .line 433
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isScanning:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto :goto_0

    .line 436
    :pswitch_1
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->startIndicator()V

    .line 437
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isScanning:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto :goto_0

    .line 425
    :pswitch_2
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->stopScanRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 426
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->startScanRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 427
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->stopIndicator()V

    .line 428
    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.bluetooth.adapter.action.REQUEST_ENABLE"

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 429
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 415
    :pswitch_3
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->stopScanRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 416
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->startScanRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 417
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->stopIndicator()V

    .line 419
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mBle:Lcom/yanhua/ble/Ble;

    invoke-virtual {p1}, Lcom/yanhua/ble/Ble;->getUnHasPermList()Ljava/util/List;

    move-result-object p1

    .line 420
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 421
    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    const/4 v0, 0x2

    .line 422
    invoke-static {p0, p1, v0}, Landroid/support/v4/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    goto :goto_0

    .line 443
    :pswitch_4
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->stopIndicator()V

    const p1, 0x7f10007b

    .line 444
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch -0x3
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_4
        :pswitch_4
    .end packed-switch
.end method

.method public myTimeoutCallback(J)V
    .locals 0

    const/4 p1, 0x1

    .line 452
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isTheEnd:Z

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 248
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 p3, -0x1

    if-ne p3, p2, :cond_0

    const/16 v0, 0x3f2

    if-ne v0, p1, :cond_0

    .line 251
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->startActivity(Landroid/content/Intent;)V

    .line 252
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->finish()V

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    if-ne p3, p2, :cond_1

    goto :goto_0

    .line 260
    :cond_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->finish()V

    :cond_2
    :goto_0
    return-void
.end method

.method public onBackPressed()V
    .locals 0

    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 360
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->finish()V

    return-void
.end method

.method public onClickJumpStep(Landroid/view/View;)V
    .locals 2

    .line 102
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 103
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isFirstIn:Z

    const-string v1, "FIRST_IN"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 104
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onClickRightImgView(Landroid/view/View;)V
    .locals 1

    .line 364
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mBind:Z

    if-eqz p1, :cond_0

    .line 365
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isNeedScan:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 366
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->stopScan(Z)V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 144
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0023

    .line 145
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->setContentView(I)V

    .line 146
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 147
    iput-object p0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mContext:Landroid/content/Context;

    .line 148
    new-instance p1, Lcom/yanhua/femv2/activity/BluetoothListActivity$4;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity$4;-><init>(Lcom/yanhua/femv2/activity/BluetoothListActivity;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mHandler:Landroid/os/Handler;

    .line 163
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->bluetoothlist_help_layout:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 164
    new-instance p1, Lcom/my/timer/MyTimer;

    const/16 v1, 0x1e

    invoke-direct {p1, p0, v1}, Lcom/my/timer/MyTimer;-><init>(Ljava/lang/Object;I)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->myTimer:Lcom/my/timer/MyTimer;

    .line 165
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->myTimer:Lcom/my/timer/MyTimer;

    invoke-virtual {p1}, Lcom/my/timer/MyTimer;->start()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->timerId:J

    .line 167
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isScanning:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 168
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isNeedScan:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 169
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->devices:Ljava/util/ArrayList;

    .line 170
    new-instance p1, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;-><init>(Lcom/yanhua/femv2/activity/BluetoothListActivity;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mLeDeviceListAdapter:Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;

    .line 171
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mListLv:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mLeDeviceListAdapter:Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 172
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mListLv:Landroid/widget/ListView;

    invoke-virtual {p1, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 174
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->imageViewIndicator:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/AnimationDrawable;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->animationDrawable:Landroid/graphics/drawable/AnimationDrawable;

    .line 175
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->startIndicator()V

    const-string p1, "BluetoothListActivity"

    const-string v1, "onCreate"

    .line 176
    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 179
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 180
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "FIRST_IN"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isFirstIn:Z

    .line 181
    :cond_0
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isFirstIn:Z

    if-nez p1, :cond_1

    .line 182
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->jumpTv:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 184
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/common/AppContext;->put(Landroid/app/Activity;)V

    .line 186
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->bluetoothlist_help:Landroid/widget/TextView;

    new-instance v0, Lcom/yanhua/femv2/activity/BluetoothListActivity$5;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity$5;-><init>(Lcom/yanhua/femv2/activity/BluetoothListActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 194
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/ble/Ble;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 195
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mBleServiceConnection:Landroid/content/ServiceConnection;

    const/4 v1, 0x1

    invoke-virtual {p0, p1, v0, v1}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-void
.end method

.method protected onDestroy()V
    .locals 3

    .line 235
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 236
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 237
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 238
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 240
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->myTimer:Lcom/my/timer/MyTimer;

    if-eqz v0, :cond_1

    .line 241
    iget-wide v1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->timerId:J

    invoke-virtual {v0, v1, v2}, Lcom/my/timer/MyTimer;->cancel(J)V

    :cond_1
    const-string v0, "BluetoothListActivity"

    const-string v1, "onDestroy"

    .line 243
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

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

    .line 377
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mBind:Z

    if-eqz p1, :cond_0

    .line 378
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isNeedScan:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 379
    invoke-direct {p0, p2}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->stopScan(Z)V

    .line 381
    :cond_0
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->stopIndicator()V

    .line 382
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mLeDeviceListAdapter:Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/activity/BluetoothListActivity$LeDeviceListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/bluetooth/BluetoothDevice;

    .line 383
    new-instance p2, Landroid/content/Intent;

    const-class p3, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-direct {p2, p0, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 384
    iget-boolean p3, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isFirstIn:Z

    const-string p4, "FIRST_IN"

    invoke-virtual {p2, p4, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 385
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object p3

    .line 393
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object p1

    const-string p4, "DEVICE_NAME"

    .line 394
    invoke-virtual {p2, p4, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p3, "DEVICE_ADDRESS"

    .line 395
    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/16 p1, 0x3f2

    .line 396
    invoke-virtual {p0, p2, p1}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method protected onPause()V
    .locals 3

    .line 218
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    const-string v0, "BluetoothListActivity"

    const-string v1, "onPause"

    .line 219
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isNeedScan:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 221
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isNeedScan:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 223
    :cond_0
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mBind:Z

    if-eqz v0, :cond_1

    .line 224
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mBle:Lcom/yanhua/ble/Ble;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/yanhua/ble/Ble;->setCallback(Lcom/yanhua/ble/BleCallback;)V

    .line 225
    :cond_1
    invoke-direct {p0, v1}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->stopScan(Z)V

    .line 226
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mBind:Z

    if-eqz v0, :cond_2

    .line 228
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mBleServiceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 230
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_0
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 266
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/4 p2, 0x2

    if-ne p1, p2, :cond_1

    .line 268
    invoke-direct {p0, p3}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->verifyPermissions([I)Z

    move-result p1

    const-string p2, "BluetoothListActivity"

    if-eqz p1, :cond_0

    const-string p1, "\u83b7\u53d6\u6743\u9650\u6210\u529f"

    .line 269
    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    const-string p1, "\u83b7\u53d6\u6743\u9650\u5931\u8d25"

    .line 271
    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/BluetoothListActivity;->showTipsDialog()V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onResume()V
    .locals 4

    .line 200
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const-string v0, "BluetoothListActivity"

    const-string v1, "onResume"

    .line 201
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 202
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mBind:Z

    if-eqz v0, :cond_0

    .line 203
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mBle:Lcom/yanhua/ble/Ble;

    invoke-virtual {v0, p0}, Lcom/yanhua/ble/Ble;->setCallback(Lcom/yanhua/ble/BleCallback;)V

    .line 204
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 206
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->mBind:Z

    if-eqz v0, :cond_1

    .line 207
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/BluetoothListActivity;->isPermissionDlgShowing:Z

    if-nez v0, :cond_1

    :cond_1
    return-void
.end method
