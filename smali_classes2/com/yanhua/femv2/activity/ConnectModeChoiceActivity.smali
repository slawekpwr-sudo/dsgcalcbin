.class public Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;
.super Landroid/app/Activity;
.source "ConnectModeChoiceActivity.java"

# interfaces
.implements Lcom/yanhua/ble/BleScanCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;
    }
.end annotation


# static fields
.field private static final REQUEST_CONNECT_BT:I = 0x3f2

.field private static final REQUEST_ENABLE_BT:I = 0x1

.field private static final REQUEST_PERMISSION:I = 0x2

.field public static final REQ_PERMISSION:I = 0x64

.field public static TAG:Ljava/lang/String; = "ConnectModeChoiceActivity"

.field private static mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;


# instance fields
.field ACTION_STATE_CHANGED:Ljava/lang/String;

.field private GPS_ACTION:Ljava/lang/String;

.field private final SCAN_INTERVAL:I

.field private final SCAN_PERIOD:I

.field private activity_conncetmodechoice_btn_back:Landroid/widget/ImageView;

.field private activity_conncetmodechoice_btn_connect_fast:Landroid/widget/Button;

.field private activity_conncetmodechoice_btn_jump:Landroid/widget/TextView;

.field private activity_conncetmodechoice_btn_new:Landroid/widget/Button;

.field private activity_conncetmodechoice_btn_old:Landroid/widget/Button;

.field private activity_conncetmodechoice_text7:Landroid/widget/TextView;

.field private activity_conncetmodechoice_txt_lystate:Landroid/widget/TextView;

.field private activity_conncetmodechoice_txt_wzstate:Landroid/widget/TextView;

.field private currentVersion:I

.field private devices:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/bluetooth/BluetoothDevice;",
            ">;"
        }
    .end annotation
.end field

.field private isAutoScan:Z

.field private isFirstIn:Z

.field private isNeedScan:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private isScanning:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private iv_conncetDeviceMode:Landroid/widget/ImageView;

.field private mBind:Z

.field private mBle:Lcom/yanhua/ble/Ble;

.field private mBleServiceConnection:Landroid/content/ServiceConnection;

.field private mContent:Landroid/content/Context;

.field private mHandler:Landroid/os/Handler;

.field private mHandlerfordismiss:Landroid/os/Handler;

.field private final mNameFilterReg:Ljava/lang/String;

.field private mReceiver:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;

.field private srcScanResult:Ljava/lang/String;

.field private startScanRunnable:Ljava/lang/Runnable;

.field private stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

.field private stopScanRunnable:Ljava/lang/Runnable;

.field private tv_confirmTip:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 57
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const-string v0, ".*[A|C]CDP.*"

    .line 70
    iput-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mNameFilterReg:Ljava/lang/String;

    const/16 v0, 0x2710

    .line 71
    iput v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->SCAN_PERIOD:I

    .line 72
    iput v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->SCAN_INTERVAL:I

    const/4 v0, 0x1

    .line 73
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isAutoScan:Z

    const/4 v0, 0x0

    .line 74
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isFirstIn:Z

    const-string v1, ""

    .line 75
    iput-object v1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->srcScanResult:Ljava/lang/String;

    const-string v1, "android.location.PROVIDERS_CHANGED"

    .line 77
    iput-object v1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->GPS_ACTION:Ljava/lang/String;

    const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"

    .line 78
    iput-object v1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->ACTION_STATE_CHANGED:Ljava/lang/String;

    const/4 v1, -0x1

    .line 85
    iput v1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->currentVersion:I

    .line 298
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBind:Z

    .line 299
    new-instance v0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$6;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$6;-><init>(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->stopScanRunnable:Ljava/lang/Runnable;

    .line 306
    new-instance v0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$7;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$7;-><init>(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->startScanRunnable:Ljava/lang/Runnable;

    .line 330
    new-instance v0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$8;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$8;-><init>(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBleServiceConnection:Landroid/content/ServiceConnection;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)I
    .locals 0

    .line 57
    iget p0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->currentVersion:I

    return p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Z
    .locals 0

    .line 57
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isFirstIn:Z

    return p0
.end method

.method static synthetic access$1000(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Landroid/widget/TextView;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_txt_lystate:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Landroid/content/Context;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mContent:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;Z)V
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->stopScan(Z)V

    return-void
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->startScan()V

    return-void
.end method

.method static synthetic access$502(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;Z)Z
    .locals 0

    .line 57
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBind:Z

    return p1
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Lcom/yanhua/ble/Ble;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBle:Lcom/yanhua/ble/Ble;

    return-object p0
.end method

.method static synthetic access$602(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;Lcom/yanhua/ble/Ble;)Lcom/yanhua/ble/Ble;
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBle:Lcom/yanhua/ble/Ble;

    return-object p1
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Ljava/lang/String;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->GPS_ACTION:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Landroid/widget/TextView;
    .locals 0

    .line 57
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_txt_wzstate:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Z
    .locals 0

    .line 57
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->checkblstate()Z

    move-result p0

    return p0
.end method

.method private checkblstate()Z
    .locals 3

    .line 530
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    goto :goto_0

    .line 533
    :cond_0
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    .line 535
    :cond_1
    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v0

    :goto_0
    return v1
.end method

.method private checkresult()V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 475
    :goto_0
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->devices:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 476
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->devices:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v2}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "-"

    .line 477
    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 478
    iget-object v3, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->srcScanResult:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 479
    iget-boolean v2, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBind:Z

    if-eqz v2, :cond_0

    .line 480
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isNeedScan:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 481
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->stopScan(Z)V

    :cond_0
    const-string v0, ""

    .line 483
    sput-object v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->wifiname:Ljava/lang/String;

    .line 484
    sput-object v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->wifipassword:Ljava/lang/String;

    .line 485
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->devices:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothDevice;

    .line 486
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 487
    iget-boolean v3, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isFirstIn:Z

    const-string v4, "FIRST_IN"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 488
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v3

    .line 489
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v1

    const-string v4, "DEVICE_NAME"

    .line 490
    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v3, "DEVICE_ADDRESS"

    .line 491
    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/16 v1, 0x3f2

    .line 492
    invoke-virtual {p0, v2, v1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 494
    iput-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->srcScanResult:Ljava/lang/String;

    .line 495
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->devices:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 496
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->dismissProcessState()V

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method private descString()Ljava/lang/String;
    .locals 3

    .line 603
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mContent:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1000df

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "<img src=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v1, 0x7f0e0009

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\'/>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mContent:Landroid/content/Context;

    .line 604
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f1000e0

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private foundNewDevice(Landroid/bluetooth/BluetoothDevice;)V
    .locals 3

    .line 437
    sget-object v0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "found new device:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 438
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

    .line 439
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->devices:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 441
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->devices:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 442
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->srcScanResult:Ljava/lang/String;

    const-string v0, ""

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 443
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->checkresult()V

    :cond_0
    return-void
.end method

.method private requstPermission()V
    .locals 13

    .line 564
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_4

    const-string v2, "android.permission.ACCESS_COARSE_LOCATION"

    const-string v3, "android.permission.READ_CONTACTS"

    const-string v4, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v5, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v6, "android.permission.WRITE_SETTINGS"

    const-string v7, "android.permission.READ_PHONE_STATE"

    const-string v8, "android.permission.ACCESS_FINE_LOCATION"

    const-string v9, "android.permission.CAMERA"

    const-string v10, "android.permission.REQUEST_INSTALL_PACKAGES"

    const-string v11, "android.permission.BLUETOOTH_SCAN"

    const-string v12, "android.permission.BLUETOOTH_CONNECT"

    .line 565
    filled-new-array/range {v2 .. v12}, [Ljava/lang/String;

    move-result-object v0

    .line 578
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 579
    :goto_0
    array-length v4, v0

    if-ge v3, v4, :cond_2

    .line 580
    aget-object v4, v0, v3

    .line 581
    invoke-virtual {p0, v4}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v5

    if-nez v5, :cond_0

    const/4 v5, 0x1

    goto :goto_1

    :cond_0
    const/4 v5, 0x0

    :goto_1
    if-nez v5, :cond_1

    .line 584
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 585
    invoke-virtual {p0, v4}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    const v4, 0x7f1005be

    .line 586
    invoke-virtual {p0, v4}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/Toast;->show()V

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 590
    :cond_2
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_4

    .line 591
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 592
    :goto_2
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 593
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_3
    const/16 v1, 0x64

    .line 596
    invoke-static {p0, v0, v1}, Landroid/support/v4/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    :cond_4
    return-void
.end method

.method private startScan()V
    .locals 4

    .line 449
    sget-object v0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->TAG:Ljava/lang/String;

    const-string v1, "startScan"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 450
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBle:Lcom/yanhua/ble/Ble;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBind:Z

    if-eqz v0, :cond_2

    .line 451
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isNeedScan:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isScanning:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    .line 452
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->devices:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 453
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->stopScanRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x2710

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 455
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_1

    .line 456
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 457
    new-instance v1, Landroid/bluetooth/le/ScanFilter$Builder;

    invoke-direct {v1}, Landroid/bluetooth/le/ScanFilter$Builder;-><init>()V

    const-string v2, "0000ffe0-0000-1000-8000-00805f9b34fb"

    .line 458
    invoke-static {v2}, Landroid/os/ParcelUuid;->fromString(Ljava/lang/String;)Landroid/os/ParcelUuid;

    move-result-object v2

    .line 457
    invoke-virtual {v1, v2}, Landroid/bluetooth/le/ScanFilter$Builder;->setServiceUuid(Landroid/os/ParcelUuid;)Landroid/bluetooth/le/ScanFilter$Builder;

    move-result-object v1

    .line 458
    invoke-virtual {v1}, Landroid/bluetooth/le/ScanFilter$Builder;->build()Landroid/bluetooth/le/ScanFilter;

    move-result-object v1

    .line 459
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 460
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    const/4 v3, 0x0

    if-lt v1, v2, :cond_0

    .line 461
    new-instance v1, Landroid/bluetooth/le/ScanSettings$Builder;

    invoke-direct {v1}, Landroid/bluetooth/le/ScanSettings$Builder;-><init>()V

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/bluetooth/le/ScanSettings$Builder;->setScanMode(I)Landroid/bluetooth/le/ScanSettings$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/bluetooth/le/ScanSettings$Builder;->build()Landroid/bluetooth/le/ScanSettings;

    move-result-object v1

    .line 462
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBle:Lcom/yanhua/ble/Ble;

    invoke-virtual {v2, v0, v1, v3}, Lcom/yanhua/ble/Ble;->startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V

    goto :goto_0

    .line 464
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBle:Lcom/yanhua/ble/Ble;

    invoke-virtual {v1, v0, v3, v3}, Lcom/yanhua/ble/Ble;->startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V

    goto :goto_0

    .line 467
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBle:Lcom/yanhua/ble/Ble;

    invoke-virtual {v0}, Lcom/yanhua/ble/Ble;->startScan()V

    :cond_2
    :goto_0
    return-void
.end method

.method private stopScan(Z)V
    .locals 3

    .line 314
    sget-object v0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->TAG:Ljava/lang/String;

    const-string v1, "stopScan"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 315
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->stopScanRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 316
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->startScanRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 318
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBle:Lcom/yanhua/ble/Ble;

    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBind:Z

    if-eqz v1, :cond_1

    .line 319
    invoke-virtual {v0}, Lcom/yanhua/ble/Ble;->stopScan()V

    .line 320
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isScanning:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 321
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isNeedScan:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    .line 323
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->startScan()V

    goto :goto_0

    .line 324
    :cond_0
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isAutoScan:Z

    if-eqz p1, :cond_1

    .line 325
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->startScanRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x2710

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public bleScanResult(ILandroid/bluetooth/le/ScanResult;)V
    .locals 0

    .line 389
    invoke-virtual {p2}, Landroid/bluetooth/le/ScanResult;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->foundNewDevice(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method public bleScanResult(Landroid/bluetooth/BluetoothDevice;I[B)V
    .locals 0

    .line 394
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->foundNewDevice(Landroid/bluetooth/BluetoothDevice;)V

    return-void
.end method

.method public bleStatusChange(I)V
    .locals 3

    .line 399
    sget-object v0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ble-bleStatusChange:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 420
    :pswitch_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isScanning:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto :goto_0

    .line 424
    :pswitch_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isScanning:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto :goto_0

    .line 412
    :pswitch_2
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->stopScanRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 413
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->startScanRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 415
    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.bluetooth.adapter.action.REQUEST_ENABLE"

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 416
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 402
    :pswitch_3
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->stopScanRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 403
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->startScanRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 406
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBle:Lcom/yanhua/ble/Ble;

    invoke-virtual {p1}, Lcom/yanhua/ble/Ble;->getUnHasPermList()Ljava/util/List;

    move-result-object p1

    .line 407
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 408
    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    const/4 v0, 0x2

    .line 409
    invoke-static {p0, p1, v0}, Landroid/support/v4/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    goto :goto_0

    :pswitch_4
    const p1, 0x7f10007b

    .line 431
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void

    nop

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

.method public dismissProcessState()V
    .locals 1

    .line 524
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 525
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->dismiss()V

    :cond_0
    return-void
.end method

.method public getImageGetterInstance()Landroid/text/Html$ImageGetter;
    .locals 1

    .line 608
    new-instance v0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$9;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$9;-><init>(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)V

    return-object v0
.end method

.method public final isGPSOPen()Z
    .locals 2

    const-string v0, "location"

    .line 507
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    const-string v1, "gps"

    .line 508
    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 244
    invoke-static {p1, p2, p3}, Lcom/google/zxing/integration/android/IntentIntegrator;->parseActivityResult(IILandroid/content/Intent;)Lcom/google/zxing/integration/android/IntentResult;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 246
    invoke-virtual {v0}, Lcom/google/zxing/integration/android/IntentResult;->getContents()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 249
    :cond_0
    invoke-virtual {v0}, Lcom/google/zxing/integration/android/IntentResult;->getContents()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->srcScanResult:Ljava/lang/String;

    .line 250
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isGPSOPen()Z

    move-result p1

    if-nez p1, :cond_1

    const p1, 0x7f1000e4

    .line 251
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showLongMessage(Landroid/content/Context;Ljava/lang/String;)V

    :cond_1
    const/4 p1, 0x0

    const/4 p2, 0x0

    .line 258
    :goto_0
    iget-object p3, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->devices:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p3

    const/4 v0, 0x1

    if-ge p2, p3, :cond_4

    .line 259
    iget-object p3, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->devices:Ljava/util/ArrayList;

    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {p3}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object p3

    const-string v1, "-"

    .line 260
    invoke-virtual {p3, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p3, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    .line 261
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->srcScanResult:Ljava/lang/String;

    invoke-virtual {v1, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 262
    iget-boolean p3, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBind:Z

    if-eqz p3, :cond_2

    .line 263
    iget-object p3, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isNeedScan:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p3, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 264
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->stopScan(Z)V

    :cond_2
    const-string p1, ""

    .line 266
    sput-object p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->wifiname:Ljava/lang/String;

    .line 267
    sput-object p1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->wifipassword:Ljava/lang/String;

    .line 268
    iget-object p3, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->devices:Ljava/util/ArrayList;

    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/bluetooth/BluetoothDevice;

    .line 269
    new-instance p3, Landroid/content/Intent;

    const-class v1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-direct {p3, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 270
    iget-boolean v1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isFirstIn:Z

    const-string v2, "FIRST_IN"

    invoke-virtual {p3, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 271
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v1

    .line 272
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object p2

    const-string v2, "DEVICE_NAME"

    .line 273
    invoke-virtual {p3, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "DEVICE_ADDRESS"

    .line 274
    invoke-virtual {p3, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/16 p2, 0x3f2

    .line 275
    invoke-virtual {p0, p3, p2}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 277
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->srcScanResult:Ljava/lang/String;

    .line 278
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->devices:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    const/4 p1, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    if-nez p1, :cond_6

    .line 285
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mContent:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f1000d8

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->showProcessState(Ljava/lang/String;)V

    .line 286
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mHandlerfordismiss:Landroid/os/Handler;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 287
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mHandlerfordismiss:Landroid/os/Handler;

    const-wide/16 p2, 0x7530

    invoke-virtual {p1, v0, p2, p3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_2

    .line 294
    :cond_5
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    :cond_6
    :goto_2
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 92
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0026

    .line 93
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->setContentView(I)V

    .line 94
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    sput-object p1, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    .line 95
    sget-object p1, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    const-string v0, "current_version_number"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->currentVersion:I

    .line 96
    iput-object p0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mContent:Landroid/content/Context;

    .line 97
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 98
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "FIRST_IN"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isFirstIn:Z

    .line 101
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/common/AppContext;->put(Landroid/app/Activity;)V

    .line 103
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mHandler:Landroid/os/Handler;

    const p1, 0x7f09003c

    .line 104
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_txt_lystate:Landroid/widget/TextView;

    const p1, 0x7f09003d

    .line 105
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_txt_wzstate:Landroid/widget/TextView;

    const p1, 0x7f090034

    .line 107
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_btn_old:Landroid/widget/Button;

    .line 109
    iget p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->currentVersion:I

    const/4 v1, 0x2

    if-ne p1, v1, :cond_1

    .line 110
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_btn_old:Landroid/widget/Button;

    const v2, 0x7f10051d

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setText(I)V

    goto :goto_0

    .line 112
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_btn_old:Landroid/widget/Button;

    const v2, 0x7f10009c

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setText(I)V

    :goto_0
    const p1, 0x7f090035

    .line 115
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->iv_conncetDeviceMode:Landroid/widget/ImageView;

    .line 118
    iget p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->currentVersion:I

    if-ne p1, v1, :cond_2

    .line 120
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->iv_conncetDeviceMode:Landroid/widget/ImageView;

    const v2, 0x7f0e0036

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    .line 124
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->iv_conncetDeviceMode:Landroid/widget/ImageView;

    const v2, 0x7f0e0008

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 126
    :goto_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_btn_old:Landroid/widget/Button;

    new-instance v2, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$1;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$1;-><init>(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)V

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090033

    .line 144
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_btn_new:Landroid/widget/Button;

    .line 145
    iget p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->currentVersion:I

    if-ne p1, v1, :cond_3

    .line 146
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_btn_new:Landroid/widget/Button;

    const v2, 0x7f100524

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setText(I)V

    goto :goto_2

    .line 148
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_btn_new:Landroid/widget/Button;

    const v2, 0x7f10009d

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setText(I)V

    .line 150
    :goto_2
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_btn_new:Landroid/widget/Button;

    new-instance v2, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$2;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$2;-><init>(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)V

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09003a

    .line 165
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_btn_jump:Landroid/widget/TextView;

    .line 166
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_btn_jump:Landroid/widget/TextView;

    new-instance v2, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$3;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$3;-><init>(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)V

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090032

    .line 174
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_btn_back:Landroid/widget/ImageView;

    .line 175
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_btn_back:Landroid/widget/ImageView;

    new-instance v2, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$4;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$4;-><init>(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)V

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 182
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isScanning:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 183
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isNeedScan:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 184
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->devices:Ljava/util/ArrayList;

    .line 185
    new-instance p1, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$5;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$5;-><init>(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mHandlerfordismiss:Landroid/os/Handler;

    .line 194
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->requstPermission()V

    .line 195
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    .line 196
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->GPS_ACTION:Ljava/lang/String;

    invoke-virtual {p1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 197
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->ACTION_STATE_CHANGED:Ljava/lang/String;

    invoke-virtual {p1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 198
    new-instance v2, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;-><init>(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)V

    iput-object v2, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mReceiver:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;

    .line 199
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mContent:Landroid/content/Context;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mReceiver:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;

    invoke-virtual {v2, v3, p1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const p1, 0x7f0904c6

    .line 200
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->tv_confirmTip:Landroid/widget/TextView;

    .line 201
    iget p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->currentVersion:I

    if-ne p1, v1, :cond_4

    .line 202
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->tv_confirmTip:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_3

    .line 204
    :cond_4
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->tv_confirmTip:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 206
    :goto_3
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->tv_confirmTip:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->descString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->getImageGetterInstance()Landroid/text/Html$ImageGetter;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;Landroid/text/Html$ImageGetter;Landroid/text/Html$TagHandler;)Landroid/text/Spanned;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 3

    .line 373
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 374
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mHandlerfordismiss:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 375
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->dismissProcessState()V

    .line 376
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mReceiver:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$Receiver;

    if-eqz v0, :cond_0

    .line 377
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mContent:Landroid/content/Context;

    invoke-virtual {v2, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 379
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mContent:Landroid/content/Context;

    if-eqz v0, :cond_1

    .line 380
    iput-object v1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mContent:Landroid/content/Context;

    :cond_1
    const/4 v0, 0x0

    .line 382
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->stopScan(Z)V

    .line 383
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBle:Lcom/yanhua/ble/Ble;

    invoke-virtual {v0, v1}, Lcom/yanhua/ble/Ble;->setCallback(Lcom/yanhua/ble/BleCallback;)V

    return-void
.end method

.method protected onPause()V
    .locals 3

    .line 348
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 349
    sget-object v0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->TAG:Ljava/lang/String;

    const-string v1, "onPause"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 350
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isNeedScan:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 351
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isNeedScan:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 353
    :cond_0
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBind:Z

    if-eqz v0, :cond_1

    .line 354
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBle:Lcom/yanhua/ble/Ble;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/yanhua/ble/Ble;->setCallback(Lcom/yanhua/ble/BleCallback;)V

    .line 355
    :cond_1
    invoke-direct {p0, v1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->stopScan(Z)V

    .line 356
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBind:Z

    if-eqz v0, :cond_2

    .line 358
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBleServiceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 360
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_0
    return-void
.end method

.method protected onResume()V
    .locals 7

    .line 211
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 218
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/yanhua/ble/Ble;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 219
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBleServiceConnection:Landroid/content/ServiceConnection;

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    .line 220
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isGPSOPen()Z

    move-result v0

    const v1, 0x7f1000e7

    const v3, -0xffff01

    const v4, 0x7f1000e6

    const/high16 v5, -0x10000

    if-eqz v0, :cond_0

    .line 221
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_txt_wzstate:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 222
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_txt_wzstate:Landroid/widget/TextView;

    iget-object v6, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mContent:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 224
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_txt_wzstate:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 225
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_txt_wzstate:Landroid/widget/TextView;

    iget-object v6, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mContent:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 227
    :goto_0
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBind:Z

    if-eqz v0, :cond_1

    .line 228
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBle:Lcom/yanhua/ble/Ble;

    invoke-virtual {v0, p0}, Lcom/yanhua/ble/Ble;->setCallback(Lcom/yanhua/ble/BleCallback;)V

    .line 229
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isNeedScan:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 230
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mBind:Z

    if-eqz v0, :cond_2

    .line 231
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->startScan()V

    .line 233
    :cond_2
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->checkblstate()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 234
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_txt_lystate:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 235
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_txt_lystate:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mContent:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 237
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_txt_lystate:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 238
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->activity_conncetmodechoice_txt_lystate:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mContent:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    return-void
.end method

.method protected onStop()V
    .locals 2

    .line 366
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    .line 367
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->mHandlerfordismiss:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 368
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->dismissProcessState()V

    return-void
.end method

.method public showProcessState(Ljava/lang/String;)V
    .locals 1

    .line 516
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-nez v0, :cond_0

    .line 517
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 519
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 520
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result p1

    if-nez p1, :cond_1

    .line 521
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->show()V

    :cond_1
    return-void
.end method
