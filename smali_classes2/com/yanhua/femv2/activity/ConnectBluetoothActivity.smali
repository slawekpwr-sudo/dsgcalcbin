.class public Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;
.super Landroid/app/Activity;
.source "ConnectBluetoothActivity.java"

# interfaces
.implements Lcom/yanhua/ble/BleTransCallback;


# static fields
.field public static final EXTRAS_DEVICE_ADDRESS:Ljava/lang/String; = "DEVICE_ADDRESS"

.field public static final EXTRAS_DEVICE_NAME:Ljava/lang/String; = "DEVICE_NAME"

.field public static final RECV_UUID:Ljava/lang/String; = "0000ffe1-0000-1000-8000-00805f9b34fb"

.field public static final SEND_UUID:Ljava/lang/String; = "0000ffe1-0000-1000-8000-00805f9b34fb"

.field public static final SERVER_UUID:Ljava/lang/String; = "0000ffe0-0000-1000-8000-00805f9b34fb"

.field private static final WIFI_CONFIGURED_DATA:[B

.field public static wifiname:Ljava/lang/String;

.field public static wifipassword:Ljava/lang/String;


# instance fields
.field private final DEF_RESEND_DELAY_TIME:I

.field private final MAX_RETRY_COUNT:I

.field private TAG:Ljava/lang/String;

.field private bleStatus:I

.field bluetoothSendCmdTv:Landroid/widget/TextView;

.field bluetoothSendCmdedTv:Landroid/widget/TextView;

.field bluetoothconnectFailTv:Landroid/widget/TextView;

.field bluetoothconnectTv:Landroid/widget/TextView;

.field bluetoothconnectedTv:Landroid/widget/TextView;

.field private bluetoothconnectnotice:Landroid/widget/TextView;

.field private bluetoothconnectnoticetitle:Landroid/widget/TextView;

.field private btBuf:[B

.field private contextMenuItems:[Ljava/lang/String;

.field private count:I

.field entryType:Landroid/widget/TextView;

.field private isBindReceiver:Z

.field private isBindServer:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private isBleConected:Z

.field isDatanotenough:Z

.field private isEndBindDev:Z

.field private isFirstIn:Z

.field private isNeedShowLoading:Z

.field isPasswordShown:Z

.field private isPeiWanging:Z

.field public isReadProfile:Z

.field private isReceiveData:Z

.field private isShowFailureTextView:Z

.field private isStopProgress:Z

.field private isTimeout:Z

.field jumpTv:Landroid/widget/TextView;

.field private loadDialog:Landroid/app/Dialog;

.field private mBackgroundThread:Ljava/lang/Thread;

.field private mBle:Lcom/yanhua/ble/Ble;

.field private mBleServiceConnection:Landroid/content/ServiceConnection;

.field mBluetoothNameTv:Landroid/widget/TextView;

.field private mContext:Landroid/content/Context;

.field mDeviceAddress:Ljava/lang/String;

.field mDeviceName:Ljava/lang/String;

.field mDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

.field mEyeImg:Landroid/widget/ImageView;

.field private mHandler:Landroid/os/Handler;

.field mPwsEt:Landroid/widget/EditText;

.field mReceiver:Landroid/content/BroadcastReceiver;

.field mStartBtn:Landroid/widget/TextView;

.field mTimer:Ljava/util/Timer;

.field mWifiNameEt:Landroid/widget/EditText;

.field progressBar:Landroid/widget/ProgressBar;

.field recvBuff_tmp:[B

.field private retryCount:I

.field private sendData:[B

.field private stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

.field private tipDialog:Landroid/app/Dialog;

.field tmpDataALLLength:S

.field tmpLastCopyIndex:I

.field tmplenbytes:[B

.field private wifiKey_mgmt:Ljava/lang/String;

.field private wifiPsk:Ljava/lang/String;

.field private wifiSSid:Ljava/lang/String;

.field private wifiWpaState:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x3

    new-array v0, v0, [B

    .line 138
    fill-array-data v0, :array_0

    sput-object v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->WIFI_CONFIGURED_DATA:[B

    const-string v0, ""

    .line 170
    sput-object v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->wifiname:Ljava/lang/String;

    .line 171
    sput-object v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->wifipassword:Ljava/lang/String;

    return-void

    nop

    :array_0
    .array-data 1
        -0x40t
        0x7t
        0x0t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 2

    .line 92
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 120
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isPasswordShown:Z

    .line 122
    const-class v1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    .line 150
    iput v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->count:I

    .line 154
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isFirstIn:Z

    .line 156
    iput v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->retryCount:I

    .line 157
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isStopProgress:Z

    .line 158
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isReceiveData:Z

    .line 159
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isPeiWanging:Z

    const/4 v1, 0x3

    .line 160
    iput v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->MAX_RETRY_COUNT:I

    const/16 v1, 0x1770

    .line 161
    iput v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->DEF_RESEND_DELAY_TIME:I

    .line 162
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isEndBindDev:Z

    .line 163
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isTimeout:Z

    .line 164
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isShowFailureTextView:Z

    .line 168
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isBindServer:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 180
    new-instance v1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$1;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mBleServiceConnection:Landroid/content/ServiceConnection;

    .line 198
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isNeedShowLoading:Z

    .line 201
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isBleConected:Z

    .line 202
    new-instance v1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$2;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 776
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isReadProfile:Z

    const/16 v1, 0x100

    new-array v1, v1, [B

    .line 926
    iput-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->recvBuff_tmp:[B

    const/4 v1, 0x2

    new-array v1, v1, [B

    .line 927
    iput-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tmplenbytes:[B

    .line 928
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isDatanotenough:Z

    .line 929
    iput-short v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tmpDataALLLength:S

    .line 930
    iput v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tmpLastCopyIndex:I

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Ljava/lang/String;
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isBindServer:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Z
    .locals 0

    .line 92
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isPeiWanging:Z

    return p0
.end method

.method static synthetic access$1002(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Z)Z
    .locals 0

    .line 92
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isPeiWanging:Z

    return p1
.end method

.method static synthetic access$1100(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Landroid/widget/TextView;
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothconnectnotice:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Landroid/widget/TextView;
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothconnectnoticetitle:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)I
    .locals 0

    .line 92
    iget p0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bleStatus:I

    return p0
.end method

.method static synthetic access$1400(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)I
    .locals 0

    .line 92
    iget p0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->count:I

    return p0
.end method

.method static synthetic access$1402(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;I)I
    .locals 0

    .line 92
    iput p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->count:I

    return p1
.end method

.method static synthetic access$1408(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)I
    .locals 2

    .line 92
    iget v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->count:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->count:I

    return v0
.end method

.method static synthetic access$1500(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Z
    .locals 0

    .line 92
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isStopProgress:Z

    return p0
.end method

.method static synthetic access$1502(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Z)Z
    .locals 0

    .line 92
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isStopProgress:Z

    return p1
.end method

.method static synthetic access$1600(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Z
    .locals 0

    .line 92
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isShowFailureTextView:Z

    return p0
.end method

.method static synthetic access$1602(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Z)Z
    .locals 0

    .line 92
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isShowFailureTextView:Z

    return p1
.end method

.method static synthetic access$1700(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V
    .locals 0

    .line 92
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->runProgressBar()V

    return-void
.end method

.method static synthetic access$1800(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V
    .locals 0

    .line 92
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->sendDataToDev()V

    return-void
.end method

.method static synthetic access$1900(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V
    .locals 0

    .line 92
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->cancelDataToDev()V

    return-void
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Lcom/yanhua/ble/Ble;
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mBle:Lcom/yanhua/ble/Ble;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V
    .locals 0

    .line 92
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->showPopUpwindows()V

    return-void
.end method

.method static synthetic access$202(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Lcom/yanhua/ble/Ble;)Lcom/yanhua/ble/Ble;
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mBle:Lcom/yanhua/ble/Ble;

    return-object p1
.end method

.method static synthetic access$2100(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)[Ljava/lang/String;
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->contextMenuItems:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2200(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Landroid/app/Dialog;
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tipDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$2202(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tipDialog:Landroid/app/Dialog;

    return-object p1
.end method

.method static synthetic access$2300(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V
    .locals 0

    .line 92
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->popThis()V

    return-void
.end method

.method static synthetic access$2400(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V
    .locals 0

    .line 92
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->cancelProgressBar()V

    return-void
.end method

.method static synthetic access$2500(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Z
    .locals 0

    .line 92
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isReceiveData:Z

    return p0
.end method

.method static synthetic access$2502(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Z)Z
    .locals 0

    .line 92
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isReceiveData:Z

    return p1
.end method

.method static synthetic access$2600(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Z
    .locals 0

    .line 92
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isTimeout:Z

    return p0
.end method

.method static synthetic access$2602(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Z)Z
    .locals 0

    .line 92
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isTimeout:Z

    return p1
.end method

.method static synthetic access$2700(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)[B
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->sendData:[B

    return-object p0
.end method

.method static synthetic access$2702(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;[B)[B
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->sendData:[B

    return-object p1
.end method

.method static synthetic access$2800(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)[B
    .locals 0

    .line 92
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getSendBytes()[B

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2900(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Ljava/lang/String;I)V
    .locals 0

    .line 92
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->recvFromBluetooth(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Z
    .locals 0

    .line 92
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isEndBindDev:Z

    return p0
.end method

.method static synthetic access$3000(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Landroid/os/Handler;
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$302(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Z)Z
    .locals 0

    .line 92
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isEndBindDev:Z

    return p1
.end method

.method static synthetic access$3100(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V
    .locals 0

    .line 92
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->closeDialog()V

    return-void
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V
    .locals 0

    .line 92
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->unRegUdpReceiver()V

    return-void
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V
    .locals 0

    .line 92
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->unBindBleServer()V

    return-void
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V
    .locals 0

    .line 92
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->settingWifiOkAndNext()V

    return-void
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Z
    .locals 0

    .line 92
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isBleConected:Z

    return p0
.end method

.method static synthetic access$702(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Z)Z
    .locals 0

    .line 92
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isBleConected:Z

    return p1
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;Ljava/lang/String;I)V
    .locals 0

    .line 92
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->showTipDialog(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)Landroid/content/Context;
    .locals 0

    .line 92
    iget-object p0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method private cancelDataToDev()V
    .locals 2

    .line 653
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$8;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$8;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private cancelProgressBar()V
    .locals 2

    .line 714
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mBackgroundThread:Ljava/lang/Thread;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 716
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 717
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mBackgroundThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    goto :goto_0

    .line 719
    :cond_0
    iput v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->count:I

    .line 720
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->progressBar:Landroid/widget/ProgressBar;

    iget v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->count:I

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 723
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    const/4 v0, 0x0

    .line 725
    iput-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mBackgroundThread:Ljava/lang/Thread;

    goto :goto_1

    .line 727
    :cond_1
    iput v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->count:I

    .line 728
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->progressBar:Landroid/widget/ProgressBar;

    iget v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->count:I

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    :goto_1
    return-void
.end method

.method public static checksum([BII)B
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-ge p1, p2, :cond_1

    .line 567
    aget-byte v2, p0, p1

    and-int/lit16 v2, v2, 0xff

    add-int/2addr v1, v2

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 569
    :cond_1
    new-instance p0, Ljava/lang/Integer;

    invoke-direct {p0, v1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {p0}, Ljava/lang/Integer;->byteValue()B

    move-result p0

    sub-int/2addr v0, p0

    int-to-byte p0, v0

    return p0
.end method

.method private clearFocus()V
    .locals 1

    .line 498
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->dismissKeyboard()V

    .line 499
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mWifiNameEt:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    .line 500
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mPwsEt:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    return-void
.end method

.method private closeDialog()V
    .locals 1

    .line 393
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->loadDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 394
    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    const/4 v0, 0x0

    .line 395
    iput-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->loadDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method private delaySend(I)V
    .locals 4

    .line 797
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$11;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$11;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private dismissKeyboard()V
    .locals 3

    const-string v0, "input_method"

    .line 504
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 505
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    return-void
.end method

.method private getSendBytes()[B
    .locals 9

    .line 510
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mWifiNameEt:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 511
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mPwsEt:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 512
    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9

    invoke-static {v1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_3

    .line 517
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 518
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    .line 520
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->entryType:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, -0x1

    .line 522
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v4

    const v5, 0x14f42

    const/4 v6, 0x1

    const/4 v7, 0x2

    const/4 v8, 0x0

    if-eq v4, v5, :cond_3

    const v5, 0x251e4a

    if-eq v4, v5, :cond_2

    const v5, 0x49c73e01

    if-eq v4, v5, :cond_1

    goto :goto_0

    :cond_1
    const-string v4, "WPA_WPA2"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v3, 0x0

    goto :goto_0

    :cond_2
    const-string v4, "OPEN"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v3, 0x2

    goto :goto_0

    :cond_3
    const-string v4, "WEP"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v3, 0x1

    :cond_4
    :goto_0
    if-eqz v3, :cond_7

    if-eq v3, v6, :cond_6

    if-eq v3, v7, :cond_5

    goto :goto_1

    :cond_5
    const/4 v7, 0x0

    goto :goto_1

    :cond_6
    const/4 v7, 0x1

    :cond_7
    :goto_1
    const/16 v2, 0x20

    .line 534
    invoke-static {v2}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v3

    .line 535
    invoke-static {v2}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v2

    .line 536
    invoke-virtual {v3, v0}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    const/16 v4, 0x4d

    .line 537
    invoke-static {v4}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v4

    const/16 v5, -0x5b

    .line 538
    invoke-virtual {v4, v5}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/16 v5, 0x5a

    .line 539
    invoke-virtual {v4, v5}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 540
    invoke-virtual {v4, v8}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    const/16 v5, -0x40

    .line 541
    invoke-virtual {v4, v5}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/16 v6, 0x45

    .line 542
    invoke-virtual {v4, v6}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 543
    invoke-virtual {v4, v5}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/4 v5, 0x6

    .line 544
    invoke-virtual {v4, v5}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 545
    array-length v0, v0

    int-to-byte v0, v0

    invoke-virtual {v4, v0}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 546
    invoke-virtual {v3}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    invoke-virtual {v4, v0}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    if-nez v1, :cond_8

    .line 548
    invoke-virtual {v4, v8}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 549
    invoke-virtual {v2}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    invoke-virtual {v4, v0}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    goto :goto_2

    .line 551
    :cond_8
    invoke-virtual {v2, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 552
    array-length v0, v1

    int-to-byte v0, v0

    invoke-virtual {v4, v0}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 553
    invoke-virtual {v2}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    invoke-virtual {v4, v0}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 555
    :goto_2
    invoke-virtual {v4, v7}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 556
    invoke-virtual {v4}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    invoke-virtual {v4}, Lbuffer/IoBuffer;->position()I

    move-result v1

    invoke-static {v0, v8, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->checksum([BII)B

    move-result v0

    invoke-virtual {v4, v0}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 557
    invoke-virtual {v4}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    .line 558
    invoke-virtual {v4}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    return-object v0

    :cond_9
    :goto_3
    const v0, 0x7f1005c4

    .line 514
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public static isSpecialChar(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "[`!#$%^*+=|{}\':;\',\\[\\].<>/?\uff01#\uffe5%\u2026\u2026*\u2014\u2014+|{}\u3010\u3011\u2018\uff1b\uff1a\u201d\u201c\u2019\u3002\uff0c\u3001\uff1f]|\n|\r"

    .line 1156
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 1157
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 1158
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    return p0
.end method

.method private popThis()V
    .locals 1

    .line 357
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/common/AppContext;->popActivity(Landroid/app/Activity;)Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 359
    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void
.end method

.method private recvFromBluetooth(Ljava/lang/String;I)V
    .locals 2

    .line 676
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$9;

    invoke-direct {v1, p0, p2, p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$9;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private regUdpReceiver()V
    .locals 2

    .line 335
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "udp_dev_discover_event"

    .line 336
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 337
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 338
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isBindReceiver:Z

    return-void
.end method

.method private runProgressBar()V
    .locals 2

    .line 732
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->cancelProgressBar()V

    .line 733
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$10;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mBackgroundThread:Ljava/lang/Thread;

    .line 773
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mBackgroundThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private sendDataToDev()V
    .locals 2

    .line 627
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$7;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$7;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private setOnclick()V
    .locals 2

    .line 401
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mStartBtn:Landroid/widget/TextView;

    new-instance v1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$3;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 461
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->entryType:Landroid/widget/TextView;

    new-instance v1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$4;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$4;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private settingWifiOkAndNext()V
    .locals 4

    .line 693
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    const-string v1, "settingWifiOkAndNext(): \u914d\u7f51\u6210\u529f"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 694
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isEndBindDev:Z

    if-eqz v0, :cond_0

    return-void

    .line 696
    :cond_0
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->unRegUdpReceiver()V

    .line 697
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->unBindBleServer()V

    const/4 v0, 0x1

    .line 698
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isEndBindDev:Z

    .line 699
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->cancelDataToDev()V

    .line 700
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothconnectedTv:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 701
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 702
    iget-boolean v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isFirstIn:Z

    const-string v3, "FIRST_IN"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v2, "is_setting_wifi"

    .line 703
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 704
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mDeviceAddress:Ljava/lang/String;

    const-string v2, "dev_mac"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 705
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mDeviceName:Ljava/lang/String;

    const-string v2, "dev_name"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 706
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->startActivity(Landroid/content/Intent;)V

    .line 708
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 709
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->dismiss()V

    .line 710
    :cond_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->finish()V

    return-void
.end method

.method private showLoadDialog()V
    .locals 4

    .line 376
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->closeDialog()V

    .line 377
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mContext:Landroid/content/Context;

    const v2, 0x7f1100ca

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->loadDialog:Landroid/app/Dialog;

    .line 378
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c008c

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0901b1

    .line 379
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f0901b0

    .line 380
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    const v3, 0x7f100261

    .line 381
    invoke-virtual {p0, v3}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 382
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->loadDialog:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 383
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->loadDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 384
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f070496

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 385
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x7f070b38

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 386
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->loadDialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 387
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->loadDialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 388
    invoke-virtual {v2}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    .line 389
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->loadDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private showPopUpwindows()V
    .locals 7

    .line 470
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->clearFocus()V

    .line 472
    new-instance v0, Lcom/yanhua/femv2/support/MyPopupMenuView;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/support/MyPopupMenuView;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x41800000    # 16.0f

    .line 473
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setOptionMenuTextSize(F)V

    .line 474
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 475
    iget-object v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->contextMenuItems:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v2, v4

    .line 476
    new-instance v6, Lme/kareluo/ui/OptionMenu;

    invoke-direct {v6, v5}, Lme/kareluo/ui/OptionMenu;-><init>(Ljava/lang/CharSequence;)V

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 478
    :cond_0
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setMenuItems(Ljava/util/List;)V

    const/4 v1, 0x1

    .line 479
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setOrientation(I)V

    const v1, 0x7f090141

    .line 480
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/MyPopupMenuView;->show(Landroid/view/View;)V

    .line 481
    new-instance v1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$5;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$5;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setOnMenuClickListener(Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;)V

    return-void
.end method

.method private showTipDialog(Ljava/lang/String;I)V
    .locals 4

    .line 576
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tipDialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 577
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tipDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    .line 578
    iput-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tipDialog:Landroid/app/Dialog;

    .line 580
    :cond_0
    new-instance v0, Landroid/app/Dialog;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mContext:Landroid/content/Context;

    const v3, 0x7f1100cc

    invoke-direct {v0, v2, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tipDialog:Landroid/app/Dialog;

    .line 581
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0c017a

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0904a5

    .line 582
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f0900df

    .line 583
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 584
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f100539

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f0900aa

    .line 585
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-ne v1, p2, :cond_1

    .line 587
    iput-boolean v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isStopProgress:Z

    .line 588
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->unBindBleServer()V

    goto :goto_0

    .line 590
    :cond_1
    iput-boolean v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isShowFailureTextView:Z

    .line 591
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->cancelDataToDev()V

    .line 593
    :goto_0
    new-instance v1, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$6;

    invoke-direct {v1, p0, p2}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$6;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;I)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 610
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tipDialog:Landroid/app/Dialog;

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 611
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tipDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 612
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f070496

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    float-to-int p2, p2

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 p2, -0x2

    .line 613
    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 614
    iget-object p2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tipDialog:Landroid/app/Dialog;

    invoke-virtual {p2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 615
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tipDialog:Landroid/app/Dialog;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 616
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tipDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 618
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method

.method private unBindBleServer()V
    .locals 2

    .line 317
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mBle:Lcom/yanhua/ble/Ble;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 319
    :try_start_0
    invoke-virtual {v0, v1}, Lcom/yanhua/ble/Ble;->setCallback(Lcom/yanhua/ble/BleCallback;)V

    .line 320
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mBle:Lcom/yanhua/ble/Ble;

    invoke-virtual {v0}, Lcom/yanhua/ble/Ble;->disconnect()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 322
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 325
    :cond_0
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mBleServiceConnection:Landroid/content/ServiceConnection;

    if-eqz v0, :cond_1

    .line 326
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mBleServiceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 329
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 331
    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isBindServer:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method private unRegUdpReceiver()V
    .locals 1

    .line 341
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isBindReceiver:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    .line 342
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_0
    const/4 v0, 0x0

    .line 344
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isBindReceiver:Z

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 813
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public backgroundClick(Landroid/view/View;)V
    .locals 0

    .line 623
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->clearFocus()V

    return-void
.end method

.method public bleRecvData([B)V
    .locals 6

    .line 946
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isDatanotenough:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_2

    .line 947
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tmplenbytes:[B

    const/4 v3, 0x5

    aget-byte v3, p1, v3

    aput-byte v3, v0, v2

    const/4 v3, 0x6

    .line 948
    aget-byte v3, p1, v3

    aput-byte v3, v0, v1

    .line 949
    invoke-static {v0}, Lcom/yanhua/femv2/utils/Utility;->byte2Short([B)S

    move-result v0

    iput-short v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tmpDataALLLength:S

    .line 950
    iget-short v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tmpDataALLLength:S

    add-int/lit8 v3, v0, 0x8

    array-length v4, p1

    if-ne v3, v4, :cond_0

    add-int/lit8 v0, v0, 0x8

    .line 952
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->btBuf:[B

    .line 953
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->btBuf:[B

    array-length v3, v0

    invoke-static {p1, v2, v0, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 954
    iput-short v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tmpDataALLLength:S

    .line 955
    iput v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tmpLastCopyIndex:I

    .line 956
    iput-boolean v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isDatanotenough:Z

    goto :goto_2

    :cond_0
    add-int/lit8 v0, v0, 0x8

    .line 957
    array-length v3, p1

    if-le v0, v3, :cond_4

    .line 958
    iput-boolean v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isDatanotenough:Z

    .line 959
    :goto_0
    array-length v0, p1

    if-ge v2, v0, :cond_1

    .line 960
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->recvBuff_tmp:[B

    aget-byte v1, p1, v2

    aput-byte v1, v0, v2

    .line 961
    iput v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tmpLastCopyIndex:I

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void

    :cond_2
    const/4 v0, 0x0

    .line 966
    :goto_1
    array-length v3, p1

    if-ge v0, v3, :cond_3

    .line 967
    iget-object v3, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->recvBuff_tmp:[B

    iget v4, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tmpLastCopyIndex:I

    add-int/2addr v4, v1

    add-int/2addr v4, v0

    aget-byte v5, p1, v0

    aput-byte v5, v3, v4

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 969
    :cond_3
    iget v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tmpLastCopyIndex:I

    array-length v3, p1

    add-int/2addr v0, v3

    iput v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tmpLastCopyIndex:I

    .line 970
    iget-short v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tmpDataALLLength:S

    add-int/lit8 v3, v0, 0x8

    iget v4, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tmpLastCopyIndex:I

    add-int/2addr v4, v1

    if-ne v3, v4, :cond_7

    add-int/lit8 v0, v0, 0x8

    .line 971
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->btBuf:[B

    .line 972
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->recvBuff_tmp:[B

    iget-object v3, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->btBuf:[B

    array-length v4, v3

    invoke-static {v0, v2, v3, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 973
    iput-short v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tmpDataALLLength:S

    .line 974
    iput v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tmpLastCopyIndex:I

    .line 975
    iput-boolean v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isDatanotenough:Z

    .line 981
    :cond_4
    :goto_2
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->btBuf:[B

    const/16 v3, 0x9

    aget-byte v0, v0, v3

    const/4 v4, 0x0

    if-eq v0, v3, :cond_6

    packed-switch v0, :pswitch_data_0

    .line 1104
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "bleRecvData():\u5176\u4ed6\u9519\u8bef"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1105
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$24;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$24;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const p1, 0x7f100108

    .line 1111
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v2}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->recvFromBluetooth(Ljava/lang/String;I)V

    .line 1112
    iput-object v4, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->btBuf:[B

    goto/16 :goto_3

    .line 1017
    :pswitch_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    const-string v0, "bleRecvData():WIFI\u8fde\u63a5\u5931\u8d25"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1018
    iput-boolean v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isReceiveData:Z

    .line 1019
    iput-boolean v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isPeiWanging:Z

    .line 1020
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$18;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$18;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const p1, 0x7f1005c0

    .line 1026
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 1027
    invoke-static {p0}, Lcom/yanhua/femv2/net/HostPot;->isWifiApOpen(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_5

    const v0, 0x7f1005bf

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v2

    .line 1028
    invoke-virtual {p0, v0, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 1029
    :cond_5
    invoke-direct {p0, p1, v2}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->recvFromBluetooth(Ljava/lang/String;I)V

    .line 1030
    iput-object v4, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->btBuf:[B

    goto/16 :goto_3

    .line 1003
    :pswitch_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    const-string v0, "bleRecvData():WIFI\u8fde\u63a5\u6210\u529f"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1004
    iput-boolean v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isPeiWanging:Z

    .line 1005
    iput-boolean v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isReceiveData:Z

    .line 1007
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$17;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$17;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const p1, 0x7f1005c1

    .line 1013
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->recvFromBluetooth(Ljava/lang/String;I)V

    .line 1014
    iput-object v4, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->btBuf:[B

    goto/16 :goto_3

    .line 983
    :pswitch_2
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    const-string v0, "bleRecvData():\u6b63\u5728\u914d\u7f6eWIFI"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 984
    iput-boolean v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isReceiveData:Z

    .line 985
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$16;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$16;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1000
    iput-object v4, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->btBuf:[B

    goto/16 :goto_3

    .line 1033
    :pswitch_3
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    const-string v0, "bleRecvData():\u62a5\u6587\u9519\u8bef\u683c\u5f0f"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1034
    iput-boolean v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isPeiWanging:Z

    .line 1035
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$19;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$19;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const p1, 0x7f10010d

    .line 1041
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v2}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->recvFromBluetooth(Ljava/lang/String;I)V

    .line 1042
    iput-object v4, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->btBuf:[B

    goto/16 :goto_3

    .line 1045
    :pswitch_4
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    const-string v0, "bleRecvData():\u914d\u7f51\u53c2\u6570\u4e0d\u5bf9"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1046
    iput-boolean v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isPeiWanging:Z

    .line 1047
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$20;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$20;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const p1, 0x7f10010c

    .line 1053
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v2}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->recvFromBluetooth(Ljava/lang/String;I)V

    .line 1054
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    const-string v0, "\u914d\u7f51--\u300bFE\u914d\u7f51\u53c2\u6570\u4e0d\u5bf9"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1055
    iput-object v4, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->btBuf:[B

    goto :goto_3

    .line 1058
    :pswitch_5
    iput-boolean v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isPeiWanging:Z

    .line 1059
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$21;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$21;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const p1, 0x7f10010b

    .line 1065
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v2}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->recvFromBluetooth(Ljava/lang/String;I)V

    .line 1066
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    const-string v0, "\u914d\u7f51--\u300bFD\u6821\u9a8c\u9519\u8bef"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1067
    iput-object v4, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->btBuf:[B

    goto :goto_3

    .line 1084
    :pswitch_6
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    const-string v0, "bleRecvData():\u6709\u7ebf\u5df2\u8fde\u63a5\uff0c\u7981\u6b62\u84dd\u7259\u914d\u7f51"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1085
    iput-boolean v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isPeiWanging:Z

    .line 1086
    iput-boolean v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isReceiveData:Z

    .line 1087
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$23;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$23;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const p1, 0x7f10010a

    .line 1093
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v2}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->recvFromBluetooth(Ljava/lang/String;I)V

    .line 1094
    iput-object v4, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->btBuf:[B

    goto :goto_3

    .line 1071
    :pswitch_7
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    const-string v0, "bleRecvData():\u8bbe\u5907\u5df2\u88ab\u8fde\u63a5\u4e0d\u7ed9\u914d\u7f51"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1072
    iput-boolean v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isPeiWanging:Z

    .line 1073
    iput-boolean v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isReceiveData:Z

    .line 1074
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$22;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$22;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const p1, 0x7f100109

    .line 1080
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v2}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->recvFromBluetooth(Ljava/lang/String;I)V

    .line 1081
    iput-object v4, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->btBuf:[B

    goto :goto_3

    .line 1098
    :cond_6
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    const-string v0, "bleRecvData():\u8bfb\u53d6wifi\u914d\u7f6e\u4fe1\u606f"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1099
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->btBuf:[B

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->handlerReadProfile([B)V

    .line 1100
    iput-object v4, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->btBuf:[B

    :cond_7
    :goto_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch -0x5
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public bleStatusChange(I)V
    .locals 3

    .line 818
    iput p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bleStatus:I

    .line 819
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bleStatus:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bleStatus:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, -0x63

    const/4 v1, 0x0

    if-eq p1, v0, :cond_5

    const/16 v0, 0xf

    const/4 v2, 0x1

    if-eq p1, v0, :cond_4

    const/16 v0, 0x14

    if-eq p1, v0, :cond_4

    const/16 v0, 0x1e

    if-eq p1, v0, :cond_4

    const/16 v0, 0x64

    if-eq p1, v0, :cond_6

    const/4 v0, -0x2

    if-eq p1, v0, :cond_3

    const/4 v0, -0x1

    if-eq p1, v0, :cond_2

    const/16 v0, 0x1770

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    goto/16 :goto_0

    .line 879
    :pswitch_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    const-string v2, "bleStatusChange():\u6570\u636e\u53d1\u9001\u5931\u8d25"

    invoke-static {p1, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 880
    iget p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->retryCount:I

    add-int/lit8 v2, p1, 0x1

    iput v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->retryCount:I

    const/4 v2, 0x3

    if-ge p1, v2, :cond_1

    .line 881
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isReadProfile:Z

    if-eqz p1, :cond_0

    .line 882
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    const-string v0, "bleStatusChange():\u6570\u636e\u53d1\u9001\u5931\u8d25\uff0c\u5904\u4e8e\u8bfb\u53d6\u914d\u7f6e\u4fe1\u606f\u72b6\u6001"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 883
    iput-boolean v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isReadProfile:Z

    goto/16 :goto_0

    .line 885
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    const-string v1, "bleStatusChange():\u6570\u636e\u53d1\u9001\u5931\u8d25\uff0c\u5904\u4e8e\u914d\u7f51\u4fe1\u606f\u72b6\u6001"

    invoke-static {p1, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 886
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->delaySend(I)V

    goto/16 :goto_0

    .line 890
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$14;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$14;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_0

    .line 873
    :pswitch_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    const-string v1, "bleStatusChange():\u6570\u636e\u53d1\u9001\u5b8c\u6210"

    invoke-static {p1, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 874
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isReadProfile:Z

    if-nez p1, :cond_6

    .line 875
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->delaySend(I)V

    goto :goto_0

    .line 862
    :pswitch_2
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    const-string v0, "bleStatusChange():\u84dd\u7259\u5df2\u8fde\u63a5\u5e76\u53ef\u7528"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 863
    iput-boolean v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isBleConected:Z

    .line 864
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$13;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$13;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 846
    :pswitch_3
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    const-string v0, "bleStatusChange():\u84dd\u7259\u5df2\u65ad\u5f00"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 847
    iput-boolean v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isEndBindDev:Z

    .line 848
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$12;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$12;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 859
    :pswitch_4
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    const-string v0, "bleStatusChange():\u84dd\u7259\u5df2\u8fde\u63a5"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 843
    :pswitch_5
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    const-string v0, "bleStatusChange():\u84dd\u7259\u6b63\u5728\u8fde\u63a5"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 830
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    const-string v0, "bleStatusChange():\u84dd\u7259\u672a\u5f00\u542f\uff08\u5927\u591a\u60c5\u51b5\uff09\u6216\u4e0d\u652f\u6301"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 836
    iput-boolean v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isBleConected:Z

    goto :goto_0

    .line 822
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    const-string v0, "bleStatusChange():\u9700\u8981\u7684\u6388\u6743\u672a\u6388\u4e88"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 827
    iput-boolean v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isBleConected:Z

    goto :goto_0

    .line 909
    :cond_4
    :pswitch_6
    iput-boolean v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isEndBindDev:Z

    .line 910
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$15;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity$15;-><init>(Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 839
    :cond_5
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    const-string v0, "bleStatusChange():\u84dd\u7259\u72b6\u6001\u65e0\u6548"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 840
    iput-boolean v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isBleConected:Z

    :cond_6
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_6
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xa
        :pswitch_6
        :pswitch_6
        :pswitch_6
    .end packed-switch
.end method

.method public dismissProcessState()V
    .locals 1

    .line 1204
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1205
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->dismiss()V

    :cond_0
    return-void
.end method

.method public handlerReadProfile([B)V
    .locals 9

    const-string v0, "wifiWpaState:"

    const-string v1, "wifikey_mgmt:"

    const-string v2, "wifiPsk:"

    const-string v3, "ssid:"

    const/4 v4, 0x0

    .line 1123
    iput-boolean v4, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isReadProfile:Z

    .line 1124
    array-length v5, p1

    const/16 v6, 0x9

    sub-int/2addr v5, v6

    new-array v5, v5, [B

    .line 1125
    array-length v7, v5

    invoke-static {p1, v6, v5, v4, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1127
    :try_start_0
    new-instance p1, Ljava/lang/String;

    const-string v7, "utf-8"

    invoke-direct {p1, v5, v7}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 1128
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v5, "\n"

    invoke-virtual {p1, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1129
    :goto_0
    array-length v5, p1

    if-ge v4, v5, :cond_4

    .line 1130
    aget-object v5, p1, v4

    const-string v7, "ssid"

    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 1131
    aget-object v5, p1, v4

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x6

    .line 1132
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    add-int/lit8 v8, v8, -0x1

    invoke-virtual {v5, v7, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->wifiSSid:Ljava/lang/String;

    goto :goto_1

    .line 1133
    :cond_0
    aget-object v5, p1, v4

    const-string v7, "psk"

    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1134
    aget-object v5, p1, v4

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x5

    .line 1135
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v8

    add-int/lit8 v8, v8, -0x1

    invoke-virtual {v5, v7, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->wifiPsk:Ljava/lang/String;

    goto :goto_1

    .line 1136
    :cond_1
    aget-object v5, p1, v4

    const-string v7, "key_mgmt"

    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 1137
    aget-object v5, p1, v4

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 1138
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->wifiKey_mgmt:Ljava/lang/String;

    goto :goto_1

    .line 1139
    :cond_2
    aget-object v5, p1, v4

    const-string v7, "wpa_state"

    invoke-virtual {v5, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1140
    aget-object v5, p1, v4

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    const/16 v7, 0xa

    .line 1141
    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->wifiWpaState:Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1148
    :cond_4
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->wifiSSid:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->wifiPsk:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->wifiKey_mgmt:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->wifiWpaState:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    .line 1146
    :try_start_1
    new-instance v4, Ljava/lang/RuntimeException;

    invoke-direct {v4, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1148
    :goto_2
    iget-object v4, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->wifiSSid:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->wifiPsk:Ljava/lang/String;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->wifiKey_mgmt:Ljava/lang/String;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->wifiWpaState:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1149
    throw p1
.end method

.method public isStateDlgShowing()Z
    .locals 1

    .line 1201
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onBackPressed()V
    .locals 0

    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 353
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->popThis()V

    return-void
.end method

.method public onClickJumpStep(Landroid/view/View;)V
    .locals 2

    .line 347
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 348
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isFirstIn:Z

    const-string v1, "FIRST_IN"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 349
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 236
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    .line 237
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->setResult(I)V

    const v0, 0x7f0c0022

    .line 238
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->setContentView(I)V

    .line 239
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f030001

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->contextMenuItems:[Ljava/lang/String;

    const v0, 0x7f090047

    .line 240
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f10042c

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f09007c

    .line 241
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothconnectnotice:Landroid/widget/TextView;

    const v0, 0x7f09007d

    .line 242
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bluetoothconnectnoticetitle:Landroid/widget/TextView;

    .line 244
    iput-object p0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mContext:Landroid/content/Context;

    .line 245
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 246
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mHandler:Landroid/os/Handler;

    .line 247
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "DEVICE_NAME"

    .line 248
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mDeviceName:Ljava/lang/String;

    const-string v1, "DEVICE_ADDRESS"

    .line 249
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mDeviceAddress:Ljava/lang/String;

    .line 250
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->setOnclick()V

    .line 251
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 252
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "FIRST_IN"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isFirstIn:Z

    .line 253
    :cond_0
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isFirstIn:Z

    if-nez p1, :cond_1

    .line 254
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->jumpTv:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 255
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/common/AppContext;->put(Landroid/app/Activity;)V

    .line 257
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mPwsEt:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 260
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mWifiNameEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 261
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mPwsEt:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 262
    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    const/4 v1, 0x1

    if-nez p1, :cond_3

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    .line 266
    :cond_2
    iput-boolean v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isNeedShowLoading:Z

    .line 269
    :cond_3
    :goto_0
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/ble/Ble;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 270
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mBleServiceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {p0, p1, v0, v1}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 305
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 306
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tipDialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 307
    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    .line 308
    iput-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->tipDialog:Landroid/app/Dialog;

    .line 310
    :cond_0
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->unBindBleServer()V

    .line 311
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->unRegUdpReceiver()V

    .line 312
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->dismissProcessState()V

    .line 313
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected onPause()V
    .locals 0

    .line 299
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 276
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 277
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isNeedShowLoading:Z

    if-eqz v0, :cond_0

    .line 278
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->showLoadDialog()V

    :cond_0
    const/4 v0, 0x0

    .line 279
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isNeedShowLoading:Z

    .line 280
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mBluetoothNameTv:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mDeviceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 282
    invoke-static {p0}, Lcom/yanhua/femv2/net/HostPot;->isWifiApOpen(Landroid/content/Context;)Z

    .line 287
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->isWifiEnable()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 288
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mWifiNameEt:Landroid/widget/EditText;

    invoke-static {p0}, Lcom/yanhua/femv2/utils/NetworkUtil;->getWifiName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method public passwordCharactersVisibility(Landroid/view/View;)V
    .locals 1

    .line 362
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isPasswordShown:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isPasswordShown:Z

    .line 363
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isPasswordShown:Z

    if-eqz p1, :cond_0

    .line 364
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mPwsEt:Landroid/widget/EditText;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 365
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mEyeImg:Landroid/widget/ImageView;

    const v0, 0x7f0e0023

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 367
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mEyeImg:Landroid/widget/ImageView;

    const v0, 0x7f0e0024

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 368
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mPwsEt:Landroid/widget/EditText;

    new-instance v0, Landroid/text/method/PasswordTransformationMethod;

    invoke-direct {v0}, Landroid/text/method/PasswordTransformationMethod;-><init>()V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 370
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mPwsEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    .line 371
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 372
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mPwsEt:Landroid/widget/EditText;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSelection(I)V

    :cond_1
    return-void
.end method

.method public readBtProfile()V
    .locals 4

    const/4 v0, 0x1

    .line 782
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->isReadProfile:Z

    .line 783
    sget-object v0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->WIFI_CONFIGURED_DATA:[B

    array-length v0, v0

    add-int/lit8 v0, v0, 0x8

    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/16 v1, -0x5b

    .line 784
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/16 v1, 0x5a

    .line 785
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/4 v1, 0x0

    .line 786
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    const/16 v2, -0x40

    .line 787
    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 788
    sget-object v2, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->WIFI_CONFIGURED_DATA:[B

    array-length v2, v2

    int-to-short v2, v2

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 789
    sget-object v2, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->WIFI_CONFIGURED_DATA:[B

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 790
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v0}, Lbuffer/IoBuffer;->position()I

    move-result v3

    invoke-static {v2, v1, v3}, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->checksum([BII)B

    move-result v1

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 791
    invoke-virtual {v0}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    .line 792
    iget-object v1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->mBle:Lcom/yanhua/ble/Ble;

    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/yanhua/ble/Ble;->sendData([B)V

    .line 793
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->TAG:Ljava/lang/String;

    const-string v1, "btReadProfile():\u8bfb\u53d6\u84dd\u7259\u914d\u7f6e"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public showProcessState(Ljava/lang/String;)V
    .locals 2

    .line 1190
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-nez v0, :cond_0

    .line 1191
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 1192
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setCancelable(Z)V

    .line 1195
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 1196
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result p1

    if-nez p1, :cond_1

    .line 1197
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectBluetoothActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->show()V

    :cond_1
    return-void
.end method
