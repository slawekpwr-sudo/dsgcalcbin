.class public Lcom/yanhua/femv2/activity/UsbSetWifiActivity;
.super Landroid/app/Activity;
.source "UsbSetWifiActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$OnSerialPortListener;


# static fields
.field private static final CLOSE_WIFI_DATA:[B

.field private static final OPEN_WIFI_DATA:[B

.field private static final RECV_BUFF_SIZE:I = 0x2800

.field private static final TAG:Ljava/lang/String; = "UsbSetWifiActivity"

.field private static final WIFI_CONFIGURED_DATA:[B

.field private static final WIFI_STATUS_DATA:[B


# instance fields
.field configuredWifiName:Landroid/widget/TextView;

.field configuredWifiPassEye:Landroid/widget/ImageView;

.field configuredWifiPassword:Landroid/widget/TextView;

.field private contextMenuItems:[Ljava/lang/String;

.field private count:I

.field currentUsbName:Landroid/widget/TextView;

.field encryptionTypeName:Landroid/widget/TextView;

.field entryType:Landroid/widget/TextView;

.field private isConfiguredWifiPassEyeShow:Z

.field private isPasswordShown:Z

.field private isPeiWanging:Z

.field private isReadWifiProfile:Z

.field private isStopProgress:Z

.field private isTimeout:Z

.field private isUsbConnect:Z

.field private mBackgroundThread:Ljava/lang/Thread;

.field private mHandler:Landroid/os/Handler;

.field private mRecvBuffer:Lbuffer/IoBuffer;

.field progressBar:Landroid/widget/ProgressBar;

.field smartconfig_network_name_field:Landroid/widget/EditText;

.field smartconfig_network_pass_eye:Landroid/widget/ImageView;

.field smartconfig_network_pass_field:Landroid/widget/EditText;

.field startBtn:Landroid/widget/TextView;

.field private stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

.field private tipDialog:Landroid/app/Dialog;

.field title:Landroid/widget/TextView;

.field private wifiKey_mgmt:Ljava/lang/String;

.field private wifiPsk:Ljava/lang/String;

.field private wifiSSid:Ljava/lang/String;

.field private wifiWpaState:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x3

    new-array v1, v0, [B

    .line 56
    fill-array-data v1, :array_0

    sput-object v1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->WIFI_CONFIGURED_DATA:[B

    new-array v1, v0, [B

    .line 57
    fill-array-data v1, :array_1

    sput-object v1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->OPEN_WIFI_DATA:[B

    new-array v1, v0, [B

    .line 58
    fill-array-data v1, :array_2

    sput-object v1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->WIFI_STATUS_DATA:[B

    new-array v0, v0, [B

    .line 59
    fill-array-data v0, :array_3

    sput-object v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->CLOSE_WIFI_DATA:[B

    return-void

    :array_0
    .array-data 1
        -0x40t
        0x7t
        0x0t
    .end array-data

    :array_1
    .array-data 1
        -0x40t
        0x9t
        0x0t
    .end array-data

    :array_2
    .array-data 1
        -0x40t
        0x8t
        0x0t
    .end array-data

    :array_3
    .array-data 1
        -0x40t
        0xat
        0x0t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .line 53
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 99
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isUsbConnect:Z

    .line 100
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isPasswordShown:Z

    .line 102
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isConfiguredWifiPassEyeShow:Z

    .line 104
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isReadWifiProfile:Z

    .line 108
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isPeiWanging:Z

    .line 114
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isStopProgress:Z

    .line 116
    iput v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->count:I

    .line 120
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isTimeout:Z

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->showPopUpwindows()V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)[Ljava/lang/String;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->contextMenuItems:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->cancelProgressBar()V

    return-void
.end method

.method static synthetic access$1100(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Ljava/lang/String;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->wifiSSid:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1102(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->wifiSSid:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1200(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Ljava/lang/String;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->wifiPsk:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1202(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->wifiPsk:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1300(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Ljava/lang/String;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->wifiKey_mgmt:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1302(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->wifiKey_mgmt:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1402(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->wifiWpaState:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Ljava/lang/String;I)V
    .locals 0

    .line 53
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->showTipDialog(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Z
    .locals 0

    .line 53
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isPeiWanging:Z

    return p0
.end method

.method static synthetic access$302(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Z)Z
    .locals 0

    .line 53
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isPeiWanging:Z

    return p1
.end method

.method static synthetic access$402(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Z)Z
    .locals 0

    .line 53
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isTimeout:Z

    return p1
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->runProgressBar()V

    return-void
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Z
    .locals 0

    .line 53
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isStopProgress:Z

    return p0
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)I
    .locals 0

    .line 53
    iget p0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->count:I

    return p0
.end method

.method static synthetic access$702(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;I)I
    .locals 0

    .line 53
    iput p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->count:I

    return p1
.end method

.method static synthetic access$708(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)I
    .locals 2

    .line 53
    iget v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->count:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->count:I

    return v0
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Landroid/os/Handler;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)Landroid/app/Dialog;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->tipDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$902(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->tipDialog:Landroid/app/Dialog;

    return-object p1
.end method

.method private cancelProgressBar()V
    .locals 2

    .line 326
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->mBackgroundThread:Ljava/lang/Thread;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 328
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 329
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->mBackgroundThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    goto :goto_0

    .line 331
    :cond_0
    iput v1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->count:I

    .line 332
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->progressBar:Landroid/widget/ProgressBar;

    iget v1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->count:I

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 335
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    const/4 v0, 0x0

    .line 337
    iput-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->mBackgroundThread:Ljava/lang/Thread;

    goto :goto_1

    .line 339
    :cond_1
    iput v1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->count:I

    .line 340
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->progressBar:Landroid/widget/ProgressBar;

    iget v1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->count:I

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

    .line 753
    aget-byte v2, p0, p1

    and-int/lit16 v2, v2, 0xff

    add-int/2addr v1, v2

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 755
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

    .line 202
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->dismissKeyboard()V

    .line 203
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->smartconfig_network_name_field:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    .line 204
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->smartconfig_network_pass_field:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    .line 205
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->entryType:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->clearFocus()V

    return-void
.end method

.method private dismissKeyboard()V
    .locals 3

    const-string v0, "input_method"

    .line 209
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 210
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->getWindow()Landroid/view/Window;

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

    .line 689
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->smartconfig_network_name_field:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 690
    iget-object v1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->smartconfig_network_pass_field:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 691
    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9

    invoke-static {v1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_3

    .line 696
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 697
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    .line 699
    iget-object v2, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->entryType:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, -0x1

    .line 701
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

    .line 713
    invoke-static {v2}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v3

    .line 714
    invoke-static {v2}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v2

    .line 715
    invoke-virtual {v3, v0}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    const/16 v4, 0x4d

    .line 716
    invoke-static {v4}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v4

    const/16 v5, -0x5b

    .line 717
    invoke-virtual {v4, v5}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/16 v5, 0x5a

    .line 718
    invoke-virtual {v4, v5}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 719
    invoke-virtual {v4, v8}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    const/16 v5, -0x40

    .line 720
    invoke-virtual {v4, v5}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/16 v6, 0x45

    .line 721
    invoke-virtual {v4, v6}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 722
    invoke-virtual {v4, v5}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/4 v5, 0x6

    .line 723
    invoke-virtual {v4, v5}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 724
    array-length v0, v0

    int-to-byte v0, v0

    invoke-virtual {v4, v0}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 725
    invoke-virtual {v3}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    invoke-virtual {v4, v0}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    if-nez v1, :cond_8

    .line 727
    invoke-virtual {v4, v8}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 728
    invoke-virtual {v2}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    invoke-virtual {v4, v0}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    goto :goto_2

    .line 730
    :cond_8
    invoke-virtual {v2, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 731
    array-length v0, v1

    int-to-byte v0, v0

    invoke-virtual {v4, v0}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 732
    invoke-virtual {v2}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    invoke-virtual {v4, v0}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 734
    :goto_2
    invoke-virtual {v4, v7}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 735
    invoke-virtual {v4}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    invoke-virtual {v4}, Lbuffer/IoBuffer;->position()I

    move-result v1

    invoke-static {v0, v8, v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->checksum([BII)B

    move-result v0

    invoke-virtual {v4, v0}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 736
    invoke-virtual {v4}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    .line 737
    invoke-virtual {v4}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    return-object v0

    :cond_9
    :goto_3
    const v0, 0x7f1005c4

    .line 693
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method private initView()V
    .locals 2

    .line 157
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->title:Landroid/widget/TextView;

    const v1, 0x7f10052f

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 158
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->currentUsbName:Landroid/widget/TextView;

    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v1

    iget-object v1, v1, Lcom/yanhua/femv2/device/DeviceManager$Device;->devName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 159
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isUsbConnect:Z

    if-eqz v0, :cond_0

    .line 160
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->currentUsbName:Landroid/widget/TextView;

    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v1

    iget-object v1, v1, Lcom/yanhua/femv2/device/DeviceManager$Device;->devName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 162
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->currentUsbName:Landroid/widget/TextView;

    const v1, 0x7f100531

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 165
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->entryType:Landroid/widget/TextView;

    new-instance v1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$1;-><init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static isSpecialChar(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "[`!#$%^*+=|{}\':;\',\\[\\].<>/?\uff01#\uffe5%\u2026\u2026*\u2014\u2014+|{}\u3010\u3011\u2018\uff1b\uff1a\u201d\u201c\u2019\u3002\uff0c\u3001\uff1f]|\n|\r"

    .line 366
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 367
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 368
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    return p0
.end method

.method private runProgressBar()V
    .locals 2

    .line 279
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->cancelProgressBar()V

    .line 280
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$4;-><init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->mBackgroundThread:Ljava/lang/Thread;

    .line 322
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->mBackgroundThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private showPopUpwindows()V
    .locals 7

    .line 175
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->clearFocus()V

    .line 176
    new-instance v0, Lcom/yanhua/femv2/support/MyPopupMenuView;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/support/MyPopupMenuView;-><init>(Landroid/content/Context;)V

    const/high16 v1, 0x41800000    # 16.0f

    .line 177
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setOptionMenuTextSize(F)V

    .line 178
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 179
    iget-object v2, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->contextMenuItems:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v2, v4

    .line 180
    new-instance v6, Lme/kareluo/ui/OptionMenu;

    invoke-direct {v6, v5}, Lme/kareluo/ui/OptionMenu;-><init>(Ljava/lang/CharSequence;)V

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 182
    :cond_0
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setMenuItems(Ljava/util/List;)V

    const/4 v1, 0x1

    .line 183
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setOrientation(I)V

    const v1, 0x7f090141

    .line 184
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/MyPopupMenuView;->show(Landroid/view/View;)V

    .line 185
    new-instance v1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$2;-><init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setOnMenuClickListener(Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;)V

    return-void
.end method

.method private showTipDialog(Ljava/lang/String;I)V
    .locals 1

    .line 372
    new-instance v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;

    invoke-direct {v0, p0, p1, p2}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$5;-><init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Ljava/lang/String;I)V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public callback([B)V
    .locals 5

    const/4 v0, 0x0

    .line 446
    aget-byte v1, p1, v0

    const/16 v2, -0x5b

    const/4 v3, 0x1

    if-ne v1, v2, :cond_0

    aget-byte v1, p1, v3

    const/16 v4, 0x5a

    if-ne v1, v4, :cond_0

    .line 448
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->receive([B)V

    goto :goto_0

    .line 449
    :cond_0
    aget-byte v0, p1, v0

    if-ne v0, v2, :cond_2

    aget-byte v0, p1, v3

    const/16 v1, 0x6a

    if-ne v0, v1, :cond_2

    const/4 v0, 0x4

    aget-byte p1, p1, v0

    const/16 v0, -0x2f

    if-ne p1, v0, :cond_2

    .line 451
    iput-boolean v3, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isUsbConnect:Z

    .line 452
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isReadWifiProfile:Z

    if-nez p1, :cond_1

    .line 453
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->readWifiConfigure()V

    .line 454
    iput-boolean v3, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isReadWifiProfile:Z

    .line 456
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p1

    iget-boolean p1, p1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    if-nez p1, :cond_2

    .line 457
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->currentUsbName:Landroid/widget/TextView;

    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->devName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public closeWifi()V
    .locals 4

    .line 792
    sget-object v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->CLOSE_WIFI_DATA:[B

    array-length v0, v0

    add-int/lit8 v0, v0, 0x8

    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/16 v1, -0x5b

    .line 793
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/16 v1, 0x5a

    .line 794
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/4 v1, 0x0

    .line 795
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    const/16 v2, -0x40

    .line 796
    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 797
    sget-object v2, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->CLOSE_WIFI_DATA:[B

    array-length v2, v2

    int-to-short v2, v2

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 798
    sget-object v2, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->CLOSE_WIFI_DATA:[B

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 799
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v0}, Lbuffer/IoBuffer;->position()I

    move-result v3

    invoke-static {v2, v1, v3}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->checksum([BII)B

    move-result v1

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 800
    invoke-virtual {v0}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    .line 801
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->send([B)V

    return-void
.end method

.method public configuredPasswordCharactersVisibility()V
    .locals 2

    .line 431
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isConfiguredWifiPassEyeShow:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isConfiguredWifiPassEyeShow:Z

    .line 432
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isConfiguredWifiPassEyeShow:Z

    if-eqz v0, :cond_0

    .line 433
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->configuredWifiPassword:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 434
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->configuredWifiPassEye:Landroid/widget/ImageView;

    const v1, 0x7f0e0023

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 436
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->configuredWifiPassEye:Landroid/widget/ImageView;

    const v1, 0x7f0e0024

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 437
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->configuredWifiPassword:Landroid/widget/TextView;

    new-instance v1, Landroid/text/method/PasswordTransformationMethod;

    invoke-direct {v1}, Landroid/text/method/PasswordTransformationMethod;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    :goto_0
    return-void
.end method

.method public dismissProcessState()V
    .locals 1

    .line 357
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 358
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->dismiss()V

    :cond_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 222
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0900d3

    if-eq p1, v0, :cond_2

    const v0, 0x7f090438

    if-eq p1, v0, :cond_1

    const v0, 0x7f090462

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 224
    :cond_0
    invoke-static {}, Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;->getInstance()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$3;-><init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 269
    :cond_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->passwordCharactersVisibility()V

    goto :goto_0

    .line 273
    :cond_2
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->configuredPasswordCharactersVisibility()V

    :goto_0
    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 215
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/common/AppContext;->popActivity(Landroid/app/Activity;)Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 217
    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 129
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0061

    .line 130
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->setContentView(I)V

    .line 131
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f030001

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->contextMenuItems:[Ljava/lang/String;

    .line 132
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/common/AppContext;->put(Landroid/app/Activity;)V

    const/16 p1, 0x2800

    .line 133
    invoke-static {p1}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lbuffer/IoBuffer;->setAutoExpand(Z)Lbuffer/IoBuffer;

    move-result-object p1

    invoke-virtual {p1, v0}, Lbuffer/IoBuffer;->setAutoShrink(Z)Lbuffer/IoBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->mRecvBuffer:Lbuffer/IoBuffer;

    .line 134
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 135
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->mHandler:Landroid/os/Handler;

    .line 136
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->configuredWifiPassEye:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 137
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->smartconfig_network_pass_eye:Landroid/widget/ImageView;

    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 138
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->startBtn:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 139
    invoke-static {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->getInstance(Landroid/content/Context;)Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->setOnSerialPortListener(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$OnSerialPortListener;)V

    .line 140
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->initView()V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 151
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 152
    invoke-static {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->getInstance(Landroid/content/Context;)Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->setOnSerialPortListener(Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent$OnSerialPortListener;)V

    .line 153
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->finish()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 145
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 146
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->smartconfig_network_name_field:Landroid/widget/EditText;

    invoke-static {p0}, Lcom/yanhua/femv2/utils/NetworkUtil;->getWifiName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public openWifi_09()V
    .locals 4

    .line 763
    sget-object v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->OPEN_WIFI_DATA:[B

    array-length v0, v0

    add-int/lit8 v0, v0, 0x8

    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/16 v1, -0x5b

    .line 764
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/16 v1, 0x5a

    .line 765
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/4 v1, 0x0

    .line 766
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    const/16 v2, -0x40

    .line 767
    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 768
    sget-object v2, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->OPEN_WIFI_DATA:[B

    array-length v2, v2

    int-to-short v2, v2

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 769
    sget-object v2, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->OPEN_WIFI_DATA:[B

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 770
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v0}, Lbuffer/IoBuffer;->position()I

    move-result v3

    invoke-static {v2, v1, v3}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->checksum([BII)B

    move-result v1

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 771
    invoke-virtual {v0}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    .line 772
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->send([B)V

    return-void
.end method

.method public parseData([B)V
    .locals 6

    .line 481
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 482
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    const-string v1, "utf-8"

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_1

    .line 588
    :pswitch_0
    array-length v0, p1

    sub-int/2addr v0, v4

    new-array v0, v0, [B

    .line 589
    array-length v1, p1

    sub-int/2addr v1, v4

    invoke-static {p1, v4, v0, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 591
    aget-byte p1, v0, v3

    goto/16 :goto_1

    .line 508
    :pswitch_1
    array-length v0, p1

    sub-int/2addr v0, v4

    new-array v0, v0, [B

    .line 509
    array-length v1, p1

    sub-int/2addr v1, v4

    invoke-static {p1, v4, v0, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 511
    aget-byte p1, v0, v3

    if-ne p1, v2, :cond_3

    .line 512
    invoke-static {}, Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;->getInstance()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$6;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$6;-><init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto/16 :goto_1

    .line 529
    :pswitch_2
    :try_start_0
    array-length v0, p1

    sub-int/2addr v0, v4

    new-array v0, v0, [B

    .line 530
    array-length v5, p1

    sub-int/2addr v5, v4

    invoke-static {p1, v4, v0, v3, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 531
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 532
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const-string v0, ""

    move-object v1, v0

    const/4 v0, 0x0

    .line 534
    :goto_0
    array-length v4, p1

    if-ge v0, v4, :cond_1

    .line 535
    aget-object v4, p1, v0

    const-string v5, "wpa_state"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 536
    aget-object v1, p1, v0

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0xa

    .line 537
    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const-string p1, "COMPLETED"

    .line 540
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 541
    iput-boolean v3, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isPeiWanging:Z

    .line 542
    iput-boolean v2, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isStopProgress:Z

    .line 543
    invoke-static {}, Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;->getInstance()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$7;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$7;-><init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 556
    new-instance p1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$8;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$8;-><init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)V

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 569
    :cond_2
    invoke-static {}, Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;->getInstance()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$9;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$9;-><init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 583
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 487
    :pswitch_3
    :try_start_1
    array-length v0, p1

    sub-int/2addr v0, v4

    new-array v0, v0, [B

    .line 488
    array-length v2, p1

    sub-int/2addr v2, v4

    invoke-static {p1, v4, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 489
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 490
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->renovateUI(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 493
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 498
    :pswitch_4
    array-length v0, p1

    sub-int/2addr v0, v4

    new-array v0, v0, [B

    .line 499
    array-length v1, p1

    sub-int/2addr v1, v4

    invoke-static {p1, v4, v0, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 501
    aget-byte p1, v0, v3

    if-nez p1, :cond_3

    .line 503
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->openWifi_09()V

    :cond_3
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x6
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public passwordCharactersVisibility()V
    .locals 2

    .line 415
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isPasswordShown:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isPasswordShown:Z

    .line 416
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->isPasswordShown:Z

    if-eqz v0, :cond_0

    .line 417
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->smartconfig_network_pass_field:Landroid/widget/EditText;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 418
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->smartconfig_network_pass_eye:Landroid/widget/ImageView;

    const v1, 0x7f0e0023

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 420
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->smartconfig_network_pass_eye:Landroid/widget/ImageView;

    const v1, 0x7f0e0024

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 421
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->smartconfig_network_pass_field:Landroid/widget/EditText;

    new-instance v1, Landroid/text/method/PasswordTransformationMethod;

    invoke-direct {v1}, Landroid/text/method/PasswordTransformationMethod;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 423
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->smartconfig_network_pass_field:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 424
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 425
    iget-object v1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->smartconfig_network_pass_field:Landroid/widget/EditText;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setSelection(I)V

    :cond_1
    return-void
.end method

.method public profileWifi()V
    .locals 1

    .line 681
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->getSendBytes()[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->send([B)V

    return-void
.end method

.method public profileWifiSuccess()V
    .locals 4

    const v0, 0x7f1005a5

    .line 604
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->showTipDialog(Ljava/lang/String;I)V

    .line 605
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->startBtn:Landroid/widget/TextView;

    new-instance v1, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$10;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$10;-><init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/TextView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public readWifiConfigure()V
    .locals 4

    .line 630
    sget-object v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->WIFI_CONFIGURED_DATA:[B

    array-length v0, v0

    add-int/lit8 v0, v0, 0x8

    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/16 v1, -0x5b

    .line 631
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/16 v1, 0x5a

    .line 632
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/4 v1, 0x0

    .line 633
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    const/16 v2, -0x40

    .line 634
    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 635
    sget-object v2, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->WIFI_CONFIGURED_DATA:[B

    array-length v2, v2

    int-to-short v2, v2

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 636
    sget-object v2, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->WIFI_CONFIGURED_DATA:[B

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 637
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v0}, Lbuffer/IoBuffer;->position()I

    move-result v3

    invoke-static {v2, v1, v3}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->checksum([BII)B

    move-result v1

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 638
    invoke-virtual {v0}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    .line 639
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->send([B)V

    return-void
.end method

.method public readWifiStatus_08()V
    .locals 4

    .line 776
    sget-object v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->WIFI_STATUS_DATA:[B

    array-length v0, v0

    add-int/lit8 v0, v0, 0x8

    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/16 v1, -0x5b

    .line 777
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/16 v1, 0x5a

    .line 778
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/4 v1, 0x0

    .line 779
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    const/16 v2, -0x40

    .line 780
    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 781
    sget-object v2, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->WIFI_STATUS_DATA:[B

    array-length v2, v2

    int-to-short v2, v2

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 782
    sget-object v2, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->WIFI_STATUS_DATA:[B

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 783
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v2

    invoke-virtual {v0}, Lbuffer/IoBuffer;->position()I

    move-result v3

    invoke-static {v2, v1, v3}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->checksum([BII)B

    move-result v1

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 784
    invoke-virtual {v0}, Lbuffer/IoBuffer;->flip()Lbuffer/IoBuffer;

    .line 785
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->send([B)V

    return-void
.end method

.method public receive([B)V
    .locals 3

    .line 467
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->mRecvBuffer:Lbuffer/IoBuffer;

    array-length v1, p1

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2, v1}, Lbuffer/IoBuffer;->put([BII)Lbuffer/IoBuffer;

    .line 468
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->mRecvBuffer:Lbuffer/IoBuffer;

    invoke-static {v0}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->_split(Lbuffer/IoBuffer;)Ljava/util/List;

    move-result-object v0

    .line 469
    invoke-static {v0}, Lcom/yanhua/femv2/device/pkg/Validator;->valid(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 472
    invoke-static {p1}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->parse([B)Lcom/yanhua/femv2/device/pkg/DevicePackage;

    move-result-object p1

    .line 473
    iget-object p1, p1, Lcom/yanhua/femv2/device/pkg/DevicePackage;->buffer:[B

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 474
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->parseData([B)V

    :cond_0
    return-void
.end method

.method public renovateUI(Ljava/lang/String;)V
    .locals 1

    .line 646
    new-instance v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$11;

    invoke-direct {v0, p0, p1}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity$11;-><init>(Lcom/yanhua/femv2/activity/UsbSetWifiActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public send([B)V
    .locals 1

    .line 623
    invoke-static {p0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->getInstance(Landroid/content/Context;)Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->sendDataToSerialPort([B)V

    return-void
.end method

.method public showProcessState(Ljava/lang/String;)V
    .locals 2

    .line 345
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-nez v0, :cond_0

    .line 346
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 347
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setCancelable(Z)V

    .line 348
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    const/16 v1, 0xc8

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setGravity(I)V

    .line 351
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 352
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result p1

    if-nez p1, :cond_1

    .line 353
    iget-object p1, p0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->show()V

    :cond_1
    return-void
.end method
