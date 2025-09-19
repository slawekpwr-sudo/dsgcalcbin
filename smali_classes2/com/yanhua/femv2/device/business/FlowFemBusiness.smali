.class public Lcom/yanhua/femv2/device/business/FlowFemBusiness;
.super Lcom/yanhua/femv2/device/business/Flow;
.source "FlowFemBusiness.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/FileSelectDlg$FSDListener;
.implements Lcom/yanhua/femv2/ui/dlg/FileSaveDlg$FSDListener;
.implements Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;


# static fields
.field protected static TAG:Ljava/lang/String;


# instance fields
.field protected final FILETRANSLATE:B

.field protected businessId:B

.field protected fileAdapter:Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

.field private fileTransferType:Ljava/lang/String;

.field private fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

.field protected isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final lockObject:Ljava/lang/Object;

.field mACDP2_PerPackageLen:S

.field mACDP2_allDataLen:I

.field mACDP2_allDataPageLen:I

.field mACDP2_allDataPageMd5:[B

.field mACDP2_allDatacount:I

.field protected mConnectTimer:Ljava/util/Timer;

.field protected mCreateDirDialog:Landroid/app/Dialog;

.field protected mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

.field protected mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

.field private mDevversionHandler:Landroid/os/Handler;

.field protected mFileSaveDialog:Landroid/app/Dialog;

.field protected mHandler:Landroid/os/Handler;

.field protected mTipDialog:Landroid/app/Dialog;

.field protected mTipDialogforReSendcountnull:Landroid/app/Dialog;

.field protected processId:B

.field private stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 65
    const-class v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;)V
    .locals 0

    .line 86
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/business/Flow;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;)V

    const/4 p1, 0x5

    .line 66
    iput-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->FILETRANSLATE:B

    .line 68
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 83
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    const/4 p1, 0x0

    .line 84
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    .line 958
    iput p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_allDataLen:I

    .line 959
    iput p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_allDatacount:I

    .line 960
    iput p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_allDataPageLen:I

    const/16 p1, 0x1c00

    .line 961
    iput-short p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_PerPackageLen:S

    const/16 p1, 0x20

    new-array p1, p1, [B

    .line 962
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_allDataPageMd5:[B

    .line 87
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mHandler:Landroid/os/Handler;

    .line 88
    new-instance p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-direct {p1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    .line 89
    new-instance p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-direct {p1}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;Landroid/os/Handler;)V
    .locals 0

    .line 93
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/business/Flow;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;)V

    const/4 p1, 0x5

    .line 66
    iput-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->FILETRANSLATE:B

    .line 68
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 83
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    const/4 p1, 0x0

    .line 84
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    .line 958
    iput p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_allDataLen:I

    .line 959
    iput p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_allDatacount:I

    .line 960
    iput p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_allDataPageLen:I

    const/16 p1, 0x1c00

    .line 961
    iput-short p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_PerPackageLen:S

    const/16 p1, 0x20

    new-array p1, p1, [B

    .line 962
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_allDataPageMd5:[B

    .line 94
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mHandler:Landroid/os/Handler;

    .line 95
    new-instance p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-direct {p1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    .line 96
    new-instance p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-direct {p1}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    .line 97
    iput-object p3, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDevversionHandler:Landroid/os/Handler;

    .line 98
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->TAG:Ljava/lang/String;

    const-string p2, "FlowFemBusiness()"

    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)Lcom/yanhua/femv2/device/mode/FileInfoStruct;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    return-object p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Ljava/lang/String;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->showCreateDirDialog(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->closeTipDialogForReSendCount()V

    return-void
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->showTipDialog(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->closeFileSaveDialog()V

    return-void
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->closeCreateDirDialog()V

    return-void
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->closeTipDialog()V

    return-void
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Ljava/lang/String;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->showErrorDialog(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)Ljava/lang/String;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fileTransferType:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Ljava/io/File;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->sendFile2device(Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    return-object p0
.end method

.method static synthetic access$902(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    return-object p1
.end method

.method private closeCreateDirDialog()V
    .locals 1

    .line 1555
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mCreateDirDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 1556
    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    const/4 v0, 0x0

    .line 1557
    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mCreateDirDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method private closeFileSaveDialog()V
    .locals 1

    .line 1508
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mFileSaveDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 1509
    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    const/4 v0, 0x0

    .line 1510
    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mFileSaveDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method private closeTipDialog()V
    .locals 1

    .line 1606
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mTipDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 1607
    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    const/4 v0, 0x0

    .line 1608
    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mTipDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method private closeTipDialogForReSendCount()V
    .locals 1

    .line 2056
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mTipDialogforReSendcountnull:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 2057
    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    const/4 v0, 0x0

    .line 2058
    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mTipDialogforReSendcountnull:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method private commandHandler_7109(Ljava/nio/ByteBuffer;)Z
    .locals 14

    .line 209
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object v0

    const-string v1, "710902"

    .line 210
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 211
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->TAG:Ljava/lang/String;

    const-string v1, "\u6267\u884c\u5b8c\u4e00\u6b21\u4e1a\u52a1"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->cleanAlreadySendArray()V

    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    return v0

    .line 218
    :cond_1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    iput-byte v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->businessId:B

    .line 219
    iget-byte v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->businessId:B

    const/16 v2, 0x60

    const/4 v3, 0x1

    if-ne v1, v2, :cond_39

    .line 221
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    iput-byte v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->processId:B

    .line 222
    iget-byte v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->processId:B

    add-int/lit8 v2, v1, 0x1

    const/16 v4, 0xff

    if-le v2, v4, :cond_2

    .line 223
    iput-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->processId:B

    goto :goto_0

    :cond_2
    add-int/2addr v1, v3

    int-to-byte v1, v1

    .line 225
    iput-byte v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->processId:B

    .line 227
    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    if-gtz v1, :cond_3

    return v0

    .line 230
    :cond_3
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    const/4 v2, 0x5

    if-ne v1, v2, :cond_39

    .line 233
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    .line 234
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    if-le v1, v3, :cond_4

    .line 236
    new-instance v2, Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-direct {v2, p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;-><init>(Ljava/nio/ByteBuffer;)V

    iput-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    :cond_4
    const/16 v2, 0x3ef

    const/4 v4, 0x3

    const/16 v5, 0xbdc

    const/4 v6, 0x2

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_1d

    :pswitch_0
    const-string v1, "large"

    .line 872
    iput-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fileTransferType:Ljava/lang/String;

    .line 875
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/netty/util/internal/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    :goto_1
    const/4 v1, 0x1

    goto :goto_2

    .line 878
    :cond_5
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v1, v3, :cond_6

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_1

    :cond_6
    const/4 v1, 0x0

    :goto_2
    if-eqz v1, :cond_7

    .line 886
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    instance-of v1, v1, Lcom/yanhua/femv2/activity/FlowControl;

    if-eqz v1, :cond_7

    .line 887
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/yanhua/femv2/activity/FlowControl;

    invoke-virtual {v1}, Lcom/yanhua/femv2/activity/FlowControl;->getPresenter()Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    move-result-object v1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v5, ""

    const-string v7, ""

    invoke-virtual {v1, v2, v5, v7}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 889
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 890
    :try_start_1
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V

    .line 891
    monitor-exit v1

    goto :goto_3

    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v2
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception v1

    .line 893
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 898
    :cond_7
    :goto_3
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 901
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 903
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_8

    .line 904
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->setRelativePath(Ljava/lang/String;)V

    .line 906
    :cond_8
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    .line 907
    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getType()S

    move-result v5

    int-to-long v7, v5

    invoke-virtual {v2, v7, v8, v6}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->toHexString(JI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFilePath:Ljava/lang/String;

    .line 909
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getNameBytes()[B

    move-result-object v1

    iput-object v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileName:[B

    .line 910
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getCount()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->setCount(I)V

    .line 911
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getIndex()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->setIndex(I)V

    .line 912
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFilePath:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 913
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 914
    new-instance p1, Ljava/io/File;

    new-array v2, v4, [Ljava/lang/String;

    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v0

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    .line 915
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v3

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getName()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v6

    .line 914
    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 917
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 918
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->handlerDeviceFileWriter_7109_0B(Ljava/io/File;)V

    .line 919
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspFor7109_0A_E001()V

    goto/16 :goto_1e

    .line 921
    :cond_9
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 922
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->handlerDeviceFileWriter_7109_0B(Ljava/io/File;)V

    .line 923
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspFor7109_0A_E001()V

    goto/16 :goto_1e

    .line 927
    :cond_a
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getName()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getNameBytes()[B

    move-result-object v2

    invoke-direct {p0, p1, v0, v2, v1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->downloadFemBin(Ljava/lang/String;Ljava/lang/String;[BLjava/io/File;)V

    goto/16 :goto_1e

    :pswitch_1
    const-string p1, "large"

    .line 636
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fileTransferType:Ljava/lang/String;

    .line 645
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/netty/util/internal/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_b

    :goto_4
    const/4 p1, 0x1

    goto :goto_5

    .line 648
    :cond_b
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-ne p1, v3, :cond_c

    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_c

    goto :goto_4

    :cond_c
    const/4 p1, 0x0

    :goto_5
    if-eqz p1, :cond_d

    .line 656
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    instance-of p1, p1, Lcom/yanhua/femv2/activity/FlowControl;

    if-eqz p1, :cond_d

    .line 657
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/yanhua/femv2/activity/FlowControl;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/FlowControl;->getPresenter()Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    move-result-object p1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, ""

    const-string v5, ""

    invoke-virtual {p1, v1, v2, v5}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 659
    :try_start_3
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    monitor-enter p1
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_1

    .line 660
    :try_start_4
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V

    .line 661
    monitor-exit p1

    goto :goto_6

    :catchall_1
    move-exception v1

    monitor-exit p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    throw v1
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_1

    :catch_1
    move-exception p1

    .line 663
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_d
    :goto_6
    new-array p1, v4, [Ljava/lang/String;

    .line 669
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v0

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    .line 670
    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v3

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getType()S

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3, v6}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->toHexString(JI)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v6

    .line 669
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 671
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    .line 672
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/yanhua/femv2/device/business/FlowFemBusiness$3;

    invoke-direct {v2, p0, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness$3;-><init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 692
    :try_start_6
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    monitor-enter p1
    :try_end_6
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_6} :catch_2

    .line 693
    :try_start_7
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V

    .line 694
    monitor-exit p1

    goto/16 :goto_1d

    :catchall_2
    move-exception v1

    monitor-exit p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :try_start_8
    throw v1
    :try_end_8
    .catch Ljava/lang/InterruptedException; {:try_start_8 .. :try_end_8} :catch_2

    :catch_2
    move-exception p1

    .line 696
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto/16 :goto_1d

    :pswitch_2
    const-string p1, "large"

    .line 549
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fileTransferType:Ljava/lang/String;

    .line 551
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/netty/util/internal/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_e

    :goto_7
    const/4 v0, 0x1

    goto :goto_8

    .line 554
    :cond_e
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-ne p1, v3, :cond_f

    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_f

    goto :goto_7

    :cond_f
    :goto_8
    if-eqz v0, :cond_10

    .line 562
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    instance-of p1, p1, Lcom/yanhua/femv2/activity/FlowControl;

    if-eqz p1, :cond_11

    .line 563
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/yanhua/femv2/activity/FlowControl;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/FlowControl;->getPresenter()Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    move-result-object p1

    .line 564
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, ""

    const-string v2, ""

    .line 563
    invoke-virtual {p1, v0, v1, v2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 566
    :try_start_9
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    monitor-enter p1
    :try_end_9
    .catch Ljava/lang/InterruptedException; {:try_start_9 .. :try_end_9} :catch_3

    .line 567
    :try_start_a
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V

    .line 568
    monitor-exit p1

    goto :goto_9

    :catchall_3
    move-exception v0

    monitor-exit p1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    :try_start_b
    throw v0
    :try_end_b
    .catch Ljava/lang/InterruptedException; {:try_start_b .. :try_end_b} :catch_3

    :catch_3
    move-exception p1

    .line 570
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_9

    .line 576
    :cond_10
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_11

    .line 577
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->setRelativePath(Ljava/lang/String;)V

    .line 580
    :cond_11
    :goto_9
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    .line 581
    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getType()S

    move-result v2

    int-to-long v4, v2

    invoke-virtual {v1, v4, v5, v6}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->toHexString(JI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 580
    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->setRelativePath(Ljava/lang/String;)V

    .line 582
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    .line 583
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 582
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    .line 586
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    .line 587
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 589
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 591
    :try_start_c
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 592
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v1

    if-nez v1, :cond_12

    .line 594
    sget-object v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "--\u5220\u9664\u6587\u4ef6\u5931\u8d25\uff1a"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 597
    :cond_12
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    move-result v1

    if-nez v1, :cond_13

    .line 599
    sget-object v2, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "--\u521b\u5efa\u6587\u4ef6\u5931\u8d25\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    :cond_13
    if-eqz v1, :cond_17

    .line 602
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->setRelativePath(Ljava/lang/String;)V

    .line 603
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->setName(Ljava/lang/String;)V

    .line 604
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getSize()I

    move-result v1

    iput v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileSize:I

    .line 605
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getMd5()[B

    move-result-object v1

    iput-object v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    .line 607
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getEncType()S

    move-result v1

    iput-short v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mEncryptType:S

    .line 608
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getType()S

    move-result v1

    iput-short v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileType:S

    .line 609
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileName:Ljava/lang/String;

    .line 610
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    .line 611
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_14

    .line 612
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v2, v1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    .line 613
    :cond_14
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getCount()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->setCount(I)V

    .line 614
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getIndex()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->setIndex(I)V

    .line 615
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result p1

    if-ne p1, v3, :cond_15

    .line 616
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->businessId:B

    iget-byte v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->processId:B

    invoke-virtual {p0, p1, v1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspFor7109(BB)V

    goto :goto_a

    .line 617
    :cond_15
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result p1

    const/16 v1, 0x15

    if-eq p1, v1, :cond_16

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result p1

    const/16 v1, 0x16

    if-ne p1, v1, :cond_18

    .line 622
    :cond_16
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspFor710908E004()V

    goto :goto_a

    :cond_17
    if-nez v1, :cond_18

    .line 625
    sget-object v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "--\u521b\u5efa\u6587\u4ef6\u5931\u8d25\uff1a"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_4

    goto :goto_a

    :catch_4
    move-exception p1

    .line 628
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 630
    :cond_18
    :goto_a
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->setRelativePath(Ljava/lang/String;)V

    .line 631
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->setName(Ljava/lang/String;)V

    goto/16 :goto_1e

    :pswitch_3
    const-string p1, "large"

    .line 485
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fileTransferType:Ljava/lang/String;

    .line 492
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/netty/util/internal/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_19

    :goto_b
    const/4 v0, 0x1

    goto :goto_c

    .line 495
    :cond_19
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-ne p1, v3, :cond_1a

    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1a

    goto :goto_b

    :cond_1a
    :goto_c
    if-eqz v0, :cond_1b

    .line 502
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    instance-of p1, p1, Lcom/yanhua/femv2/activity/FlowControl;

    if-eqz p1, :cond_1c

    .line 503
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/yanhua/femv2/activity/FlowControl;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/FlowControl;->getPresenter()Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    move-result-object p1

    .line 504
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, ""

    const-string v2, ""

    .line 503
    invoke-virtual {p1, v0, v1, v2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 506
    :try_start_d
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    monitor-enter p1
    :try_end_d
    .catch Ljava/lang/InterruptedException; {:try_start_d .. :try_end_d} :catch_5

    .line 507
    :try_start_e
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V

    .line 508
    monitor-exit p1

    goto :goto_d

    :catchall_4
    move-exception v0

    monitor-exit p1
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    :try_start_f
    throw v0
    :try_end_f
    .catch Ljava/lang/InterruptedException; {:try_start_f .. :try_end_f} :catch_5

    :catch_5
    move-exception p1

    .line 510
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_d

    .line 516
    :cond_1b
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1c

    .line 517
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->setRelativePath(Ljava/lang/String;)V

    .line 520
    :cond_1c
    :goto_d
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    .line 521
    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getType()S

    move-result v2

    int-to-long v4, v2

    invoke-virtual {v1, v4, v5, v6}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->toHexString(JI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 520
    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->setRelativePath(Ljava/lang/String;)V

    .line 522
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    .line 523
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 522
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    .line 524
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness$2;-><init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 538
    :try_start_10
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    monitor-enter p1
    :try_end_10
    .catch Ljava/lang/InterruptedException; {:try_start_10 .. :try_end_10} :catch_6

    .line 539
    :try_start_11
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V

    .line 540
    monitor-exit p1

    goto/16 :goto_1e

    :catchall_5
    move-exception v0

    monitor-exit p1
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_5

    :try_start_12
    throw v0
    :try_end_12
    .catch Ljava/lang/InterruptedException; {:try_start_12 .. :try_end_12} :catch_6

    :catch_6
    move-exception p1

    .line 542
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto/16 :goto_1e

    :pswitch_4
    const-string p1, "small"

    .line 815
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fileTransferType:Ljava/lang/String;

    .line 821
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/netty/util/internal/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1d

    :goto_e
    const/4 p1, 0x1

    goto :goto_f

    .line 824
    :cond_1d
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-ne p1, v3, :cond_1e

    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1e

    goto :goto_e

    :cond_1e
    const/4 p1, 0x0

    :goto_f
    if-eqz p1, :cond_1f

    .line 832
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    instance-of p1, p1, Lcom/yanhua/femv2/activity/FlowControl;

    if-eqz p1, :cond_1f

    .line 833
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/yanhua/femv2/activity/FlowControl;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/FlowControl;->getPresenter()Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    move-result-object p1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, ""

    const-string v5, ""

    invoke-virtual {p1, v1, v2, v5}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 835
    :try_start_13
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    monitor-enter p1
    :try_end_13
    .catch Ljava/lang/InterruptedException; {:try_start_13 .. :try_end_13} :catch_7

    .line 836
    :try_start_14
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V

    .line 837
    monitor-exit p1

    goto :goto_10

    :catchall_6
    move-exception v1

    monitor-exit p1
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_6

    :try_start_15
    throw v1
    :try_end_15
    .catch Ljava/lang/InterruptedException; {:try_start_15 .. :try_end_15} :catch_7

    :catch_7
    move-exception p1

    .line 839
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 845
    :cond_1f
    :goto_10
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 846
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    .line 847
    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getType()S

    move-result v5

    int-to-long v7, v5

    invoke-virtual {v2, v7, v8, v6}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->toHexString(JI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFilePath:Ljava/lang/String;

    .line 849
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getNameBytes()[B

    move-result-object v1

    iput-object v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileName:[B

    .line 850
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getCount()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->setCount(I)V

    .line 851
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getIndex()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->setIndex(I)V

    .line 857
    new-instance p1, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v2, v2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFilePath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 858
    new-instance v1, Ljava/io/File;

    new-array v2, v4, [Ljava/lang/String;

    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v0

    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    .line 859
    invoke-virtual {v4}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v3}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v6

    .line 858
    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 860
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_20

    .line 861
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->sendFile2device(Ljava/io/File;)V

    goto/16 :goto_1d

    .line 862
    :cond_20
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_21

    .line 863
    invoke-direct {p0, v1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->sendFile2device(Ljava/io/File;)V

    goto/16 :goto_1d

    .line 866
    :cond_21
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v3}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getNameBytes()[B

    move-result-object v3

    invoke-direct {p0, v1, v2, v3, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->downloadFemBin(Ljava/lang/String;Ljava/lang/String;[BLjava/io/File;)V

    goto/16 :goto_1d

    :pswitch_5
    const-string v1, "small"

    .line 760
    iput-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fileTransferType:Ljava/lang/String;

    .line 763
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lio/netty/util/internal/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_22

    goto :goto_11

    .line 766
    :cond_22
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ne v1, v3, :cond_23

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_23

    goto :goto_11

    :cond_23
    const/4 v3, 0x0

    :goto_11
    if-eqz v3, :cond_24

    .line 774
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    instance-of v1, v1, Lcom/yanhua/femv2/activity/FlowControl;

    if-eqz v1, :cond_24

    .line 775
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    check-cast v1, Lcom/yanhua/femv2/activity/FlowControl;

    invoke-virtual {v1}, Lcom/yanhua/femv2/activity/FlowControl;->getPresenter()Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    move-result-object v1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, ""

    const-string v4, ""

    invoke-virtual {v1, v2, v3, v4}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 777
    :try_start_16
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    monitor-enter v1
    :try_end_16
    .catch Ljava/lang/InterruptedException; {:try_start_16 .. :try_end_16} :catch_8

    .line 778
    :try_start_17
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V

    .line 779
    monitor-exit v1

    goto :goto_12

    :catchall_7
    move-exception v2

    monitor-exit v1
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_7

    :try_start_18
    throw v2
    :try_end_18
    .catch Ljava/lang/InterruptedException; {:try_start_18 .. :try_end_18} :catch_8

    :catch_8
    move-exception v1

    .line 781
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 786
    :cond_24
    :goto_12
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    :pswitch_6
    const-string p1, "small"

    .line 793
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fileTransferType:Ljava/lang/String;

    .line 795
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    if-nez p1, :cond_25

    .line 796
    new-instance p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-direct {p1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    .line 798
    :cond_25
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_26

    .line 799
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->setRelativePath(Ljava/lang/String;)V

    .line 801
    :cond_26
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    .line 802
    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getType()S

    move-result v3

    int-to-long v3, v3

    invoke-virtual {v2, v3, v4, v6}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->toHexString(JI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    .line 803
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileName:Ljava/lang/String;

    .line 804
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getSize()I

    move-result v1

    iput v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileSize:I

    .line 805
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getMd5()[B

    move-result-object v1

    iput-object v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    .line 806
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getEncType()S

    move-result v1

    iput-short v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mEncryptType:S

    .line 807
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getType()S

    move-result v1

    iput-short v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileType:S

    .line 808
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getCount()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->setCount(I)V

    .line 809
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getIndex()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->setIndex(I)V

    .line 810
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->prepare()Z

    .line 811
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->businessId:B

    iget-byte v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->processId:B

    invoke-virtual {p0, p1, v1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspFor7109(BB)V

    goto/16 :goto_1d

    :pswitch_7
    const-string p1, "small"

    .line 701
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fileTransferType:Ljava/lang/String;

    .line 704
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/netty/util/internal/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_27

    goto :goto_13

    .line 707
    :cond_27
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-ne p1, v3, :cond_28

    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_28

    goto :goto_13

    :cond_28
    const/4 v3, 0x0

    :goto_13
    if-eqz v3, :cond_29

    .line 715
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    instance-of p1, p1, Lcom/yanhua/femv2/activity/FlowControl;

    if-eqz p1, :cond_2a

    .line 716
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/yanhua/femv2/activity/FlowControl;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/FlowControl;->getPresenter()Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    move-result-object p1

    .line 717
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, ""

    const-string v3, ""

    .line 716
    invoke-virtual {p1, v1, v2, v3}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 719
    :try_start_19
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    monitor-enter p1
    :try_end_19
    .catch Ljava/lang/InterruptedException; {:try_start_19 .. :try_end_19} :catch_9

    .line 720
    :try_start_1a
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V

    .line 721
    monitor-exit p1

    goto :goto_14

    :catchall_8
    move-exception v1

    monitor-exit p1
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_8

    :try_start_1b
    throw v1
    :try_end_1b
    .catch Ljava/lang/InterruptedException; {:try_start_1b .. :try_end_1b} :catch_9

    :catch_9
    move-exception p1

    .line 723
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_14

    .line 729
    :cond_29
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2a

    .line 730
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->setRelativePath(Ljava/lang/String;)V

    .line 733
    :cond_2a
    :goto_14
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    .line 734
    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getType()S

    move-result v3

    int-to-long v3, v3

    invoke-virtual {v2, v3, v4, v6}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->toHexString(JI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 733
    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->setRelativePath(Ljava/lang/String;)V

    .line 735
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    .line 736
    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 735
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    .line 737
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$4;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness$4;-><init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 751
    :try_start_1c
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    monitor-enter p1
    :try_end_1c
    .catch Ljava/lang/InterruptedException; {:try_start_1c .. :try_end_1c} :catch_a

    .line 752
    :try_start_1d
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V

    .line 753
    monitor-exit p1

    goto/16 :goto_1d

    :catchall_9
    move-exception v1

    monitor-exit p1
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_9

    :try_start_1e
    throw v1
    :try_end_1e
    .catch Ljava/lang/InterruptedException; {:try_start_1e .. :try_end_1e} :catch_a

    :catch_a
    move-exception p1

    .line 755
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto/16 :goto_1d

    :pswitch_8
    const-string p1, "small"

    .line 428
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fileTransferType:Ljava/lang/String;

    .line 432
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/netty/util/internal/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2b

    :goto_15
    const/4 p1, 0x1

    goto :goto_16

    .line 435
    :cond_2b
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-ne p1, v3, :cond_2c

    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2c

    goto :goto_15

    :cond_2c
    const/4 p1, 0x0

    :goto_16
    if-eqz p1, :cond_2d

    .line 443
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    instance-of p1, p1, Lcom/yanhua/femv2/activity/FlowControl;

    if-eqz p1, :cond_2d

    .line 444
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/yanhua/femv2/activity/FlowControl;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/FlowControl;->getPresenter()Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    move-result-object p1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, ""

    const-string v4, ""

    invoke-virtual {p1, v1, v2, v4}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 446
    :try_start_1f
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    monitor-enter p1
    :try_end_1f
    .catch Ljava/lang/InterruptedException; {:try_start_1f .. :try_end_1f} :catch_b

    .line 447
    :try_start_20
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V

    .line 448
    monitor-exit p1

    goto :goto_17

    :catchall_a
    move-exception v1

    monitor-exit p1
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_a

    :try_start_21
    throw v1
    :try_end_21
    .catch Ljava/lang/InterruptedException; {:try_start_21 .. :try_end_21} :catch_b

    :catch_b
    move-exception p1

    .line 450
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 456
    :cond_2d
    :goto_17
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 457
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    .line 458
    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getType()S

    move-result v3

    int-to-long v3, v3

    invoke-virtual {v2, v3, v4, v6}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->toHexString(JI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFilePath:Ljava/lang/String;

    .line 460
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getNameBytes()[B

    move-result-object v1

    iput-object v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileName:[B

    .line 461
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getCount()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->setCount(I)V

    .line 462
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getIndex()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->setIndex(I)V

    .line 465
    new-instance p1, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v2, v2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFilePath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 467
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 468
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->sendFile2device(Ljava/io/File;)V

    goto/16 :goto_1d

    .line 470
    :cond_2e
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v3}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getNameBytes()[B

    move-result-object v3

    invoke-direct {p0, v1, v2, v3, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->downloadFemBin(Ljava/lang/String;Ljava/lang/String;[BLjava/io/File;)V

    goto/16 :goto_1d

    :pswitch_9
    const-string p1, "small"

    .line 323
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fileTransferType:Ljava/lang/String;

    .line 330
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/netty/util/internal/StringUtil;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2f

    :goto_18
    const/4 p1, 0x1

    goto :goto_19

    .line 333
    :cond_2f
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-ne p1, v3, :cond_30

    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_30

    goto :goto_18

    :cond_30
    const/4 p1, 0x0

    :goto_19
    if-eqz p1, :cond_31

    .line 341
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    instance-of p1, p1, Lcom/yanhua/femv2/activity/FlowControl;

    if-eqz p1, :cond_31

    .line 342
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/yanhua/femv2/activity/FlowControl;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/FlowControl;->getPresenter()Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    move-result-object p1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, ""

    const-string v5, ""

    invoke-virtual {p1, v1, v2, v5}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 344
    :try_start_22
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    monitor-enter p1
    :try_end_22
    .catch Ljava/lang/InterruptedException; {:try_start_22 .. :try_end_22} :catch_c

    .line 345
    :try_start_23
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V

    .line 346
    monitor-exit p1

    goto :goto_1a

    :catchall_b
    move-exception v1

    monitor-exit p1
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_b

    :try_start_24
    throw v1
    :try_end_24
    .catch Ljava/lang/InterruptedException; {:try_start_24 .. :try_end_24} :catch_c

    :catch_c
    move-exception p1

    .line 348
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_31
    :goto_1a
    new-array p1, v4, [Ljava/lang/String;

    .line 354
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v0

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    .line 355
    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v3

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getType()S

    move-result v2

    int-to-long v4, v2

    invoke-virtual {v1, v4, v5, v6}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->toHexString(JI)Ljava/lang/String;

    move-result-object v1

    aput-object v1, p1, v6

    .line 354
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 356
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    .line 357
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/yanhua/femv2/device/business/FlowFemBusiness$1;

    invoke-direct {v2, p0, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness$1;-><init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 377
    :try_start_25
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    monitor-enter p1
    :try_end_25
    .catch Ljava/lang/InterruptedException; {:try_start_25 .. :try_end_25} :catch_d

    .line 378
    :try_start_26
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V

    .line 379
    monitor-exit p1

    goto :goto_1b

    :catchall_c
    move-exception v1

    monitor-exit p1
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_c

    :try_start_27
    throw v1
    :try_end_27
    .catch Ljava/lang/InterruptedException; {:try_start_27 .. :try_end_27} :catch_d

    :catch_d
    move-exception p1

    .line 381
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 383
    :goto_1b
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 385
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_32

    .line 386
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->setRelativePath(Ljava/lang/String;)V

    .line 388
    :cond_32
    new-instance p1, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    .line 389
    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 390
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v4

    long-to-int v2, v4

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    iput-object v2, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    .line 391
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->getFileByte(Ljava/io/File;)[B

    move-result-object v1

    if-eqz v1, :cond_34

    .line 392
    array-length v2, v1

    if-ge v2, v3, :cond_33

    goto/16 :goto_1c

    .line 397
    :cond_33
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, v2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->md5:[B

    .line 398
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 399
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 400
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    array-length v2, v1

    int-to-long v2, v2

    iput-wide v2, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    .line 401
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getCount()I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->setCount(I)V

    .line 402
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getIndex()I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->setIndex(I)V

    .line 403
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getNameBytes()[B

    move-result-object v2

    iput-object v2, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileName:[B

    new-array p1, v6, [B

    .line 409
    fill-array-data p1, :array_0

    const/16 v2, 0x39

    const/16 v3, 0x3f

    .line 412
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    new-array v4, v6, [B

    .line 413
    fill-array-data v4, :array_1

    new-array v5, v6, [B

    .line 414
    fill-array-data v5, :array_2

    .line 417
    :try_start_28
    invoke-virtual {v3, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-byte v7, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->businessId:B

    invoke-virtual {p1, v7}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-byte v7, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->processId:B

    invoke-virtual {p1, v7}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object p1

    int-to-short v2, v2

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 418
    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v2, v2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileName:[B

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    array-length v1, v1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->md5:[B

    .line 419
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/16 p1, -0x40

    .line 420
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->sendToDevice(B[B)V
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_28} :catch_e

    goto/16 :goto_1d

    :catch_e
    move-exception p1

    .line 422
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_1d

    :cond_34
    :goto_1c
    return v0

    :pswitch_a
    const-string v1, "small"

    .line 248
    iput-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fileTransferType:Ljava/lang/String;

    .line 255
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 256
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v5

    .line 257
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v7

    .line 258
    new-array v8, v7, [B

    .line 259
    invoke-virtual {p1, v8}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    add-int p1, v5, v7

    mul-int/lit8 v9, p1, 0x64

    int-to-float v9, v9

    int-to-float v10, v1

    div-float/2addr v9, v10

    .line 268
    iget-object v10, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    iget-object v11, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v12, 0x7f1005e2

    new-array v4, v4, [Ljava/lang/Object;

    iget-object v13, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    .line 269
    invoke-virtual {v13}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->getIndex()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v4, v0

    iget-object v13, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {v13}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->getCount()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v4, v3

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    aput-object v9, v4, v6

    .line 268
    invoke-virtual {v11, v12, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    const/16 v9, 0x3ea

    invoke-interface {v10, v9, v4, v6}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 275
    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {v4, v5, v8, v0, v7}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->write(I[BII)Z

    move-result v4

    if-nez v4, :cond_35

    .line 282
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v3, 0x7f100513

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v3, ""

    invoke-interface {p1, v2, v1, v3}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    return v0

    :cond_35
    if-ge p1, v1, :cond_36

    .line 287
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->businessId:B

    iget-byte v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->processId:B

    invoke-virtual {p0, p1, v1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspFor7109(BB)V

    goto/16 :goto_1d

    .line 291
    :cond_36
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->finish()V

    .line 292
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v2, 0x7f10017e

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v9, v1, v6}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 293
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v2, 0x7f10016a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    .line 294
    invoke-virtual {v1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->getFilePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "/"

    .line 295
    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_37

    .line 296
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v1, v4, :cond_37

    .line 297
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const-string v4, "/"

    .line 298
    invoke-virtual {v1, v4}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v4

    if-eq v4, v2, :cond_37

    .line 299
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v3

    if-ge v4, v2, :cond_37

    add-int/2addr v4, v3

    .line 300
    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "0001"

    .line 301
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_37

    .line 302
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v2, 0x7f10016b

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    .line 303
    invoke-virtual {v1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->getFilePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 307
    :cond_37
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->getFilePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5(Ljava/lang/String;)[B

    move-result-object v1

    .line 309
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v2, v2, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    if-eqz v2, :cond_39

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v2, v2, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    array-length v2, v2

    if-lez v2, :cond_39

    .line 310
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v2, v2, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/ToolsMD5;->compare([B[B)Z

    move-result v1

    if-eqz v1, :cond_38

    .line 312
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->showTipDialog(Ljava/lang/String;)V

    goto :goto_1d

    .line 315
    :cond_38
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->businessId:B

    iget-byte v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->processId:B

    invoke-virtual {p0, p1, v1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspFor7109FF(BB)V

    .line 316
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->deleteFile()V

    goto :goto_1d

    .line 242
    :pswitch_b
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_39

    .line 243
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->businessId:B

    iget-byte v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->processId:B

    invoke-virtual {p0, p1, v1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->sendData2Dev(BB)V

    goto :goto_1d

    .line 935
    :pswitch_c
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f100161

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, ""

    invoke-virtual {p0, v2, p1, v1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    :cond_39
    :goto_1d
    const/4 v3, 0x0

    :goto_1e
    return v3

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_5
        :pswitch_4
        :pswitch_6
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :array_0
    .array-data 1
        0x31t
        0x9t
    .end array-data

    nop

    :array_1
    .array-data 1
        0x0t
        0x0t
    .end array-data

    nop

    :array_2
    .array-data 1
        0x0t
        0x0t
    .end array-data
.end method

.method private commandHandler_E001(Ljava/nio/ByteBuffer;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 992
    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    if-nez p1, :cond_1

    .line 995
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspFor71090A_E002(S)V

    :cond_1
    return v0
.end method

.method private commandHandler_E002(Ljava/nio/ByteBuffer;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 1009
    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    if-ltz p1, :cond_1

    .line 1011
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspFor71090A_E002(S)V

    :cond_1
    return v0
.end method

.method private commandHandler_E003(Ljava/nio/ByteBuffer;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 1023
    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    if-nez p1, :cond_1

    .line 1026
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->businessId:B

    iget-byte v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->processId:B

    invoke-virtual {p0, p1, v1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspFor0A_E003Finished(BB)V

    goto :goto_0

    .line 1029
    :cond_1
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->businessId:B

    iget-byte v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->processId:B

    invoke-virtual {p0, p1, v1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspForE005FF(BB)V

    :goto_0
    return v0
.end method

.method private commandHandler_E004(Ljava/nio/ByteBuffer;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 971
    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_allDataLen:I

    .line 972
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    iput v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_allDatacount:I

    .line 973
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    iput v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_allDataPageLen:I

    .line 974
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_allDataPageMd5:[B

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 976
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspFor710908E005(S)V

    return v0
.end method

.method private commandHandler_E005(Ljava/nio/ByteBuffer;I)Z
    .locals 10

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 1041
    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    .line 1044
    new-array v2, p2, [B

    .line 1045
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    mul-int/lit8 p1, v1, 0x64

    int-to-float p1, p1

    .line 1046
    iget v3, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_allDatacount:I

    int-to-float v3, v3

    div-float/2addr p1, v3

    .line 1048
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    const/16 v4, 0x3ea

    iget-object v5, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v6, 0x7f1005e2

    const/4 v7, 0x3

    new-array v7, v7, [Ljava/lang/Object;

    iget-object v8, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    .line 1049
    invoke-virtual {v8}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->getIndex()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v0

    iget-object v8, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {v8}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->getCount()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v9, 0x1

    aput-object v8, v7, v9

    const/4 v8, 0x2

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    aput-object p1, v7, v8

    .line 1048
    invoke-virtual {v5, v6, v7}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 v5, 0x0

    invoke-interface {v3, v4, p1, v5}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 1055
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-short v3, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_PerPackageLen:S

    mul-int v3, v3, v1

    invoke-virtual {p1, v3, v2, v0, p2}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->write(I[BII)Z

    move-result p1

    if-nez p1, :cond_1

    .line 1061
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    const/16 p2, 0x3ef

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v2, 0x7f100513

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-interface {p1, p2, v1, v2}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    return v0

    .line 1064
    :cond_1
    iget-short p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_PerPackageLen:S

    mul-int p1, p1, v1

    add-int/2addr p1, p2

    iget p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_allDataLen:I

    if-ge p1, p2, :cond_2

    add-int/2addr v1, v9

    int-to-short p1, v1

    .line 1066
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspFor710908E005(S)V

    goto/16 :goto_0

    .line 1071
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->finish()V

    .line 1074
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f10016a

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    .line 1075
    invoke-virtual {p2}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->getFilePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "/"

    .line 1076
    invoke-virtual {p1, p2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_3

    .line 1077
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_3

    .line 1078
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 1079
    invoke-virtual {v1, p2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p2

    if-eq p2, v2, :cond_3

    .line 1080
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v9

    if-ge p2, v2, :cond_3

    add-int/2addr p2, v9

    .line 1081
    invoke-virtual {v1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    const-string v1, "0001"

    .line 1082
    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    .line 1083
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f10016b

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    .line 1084
    invoke-virtual {p2}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->getFilePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1088
    :cond_3
    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p2}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->getFilePath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5(Ljava/lang/String;)[B

    move-result-object p2

    .line 1090
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    array-length v1, v1

    if-lez v1, :cond_5

    .line 1091
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    invoke-static {p2, v1}, Lcom/yanhua/femv2/utils/ToolsMD5;->compare([B[B)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 1093
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->showTipDialog_ACDP26002(Ljava/lang/String;)V

    goto :goto_0

    .line 1098
    :cond_4
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->businessId:B

    iget-byte p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->processId:B

    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspForE005FF(BB)V

    .line 1099
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->deleteFile()V

    :cond_5
    :goto_0
    return v0
.end method

.method private completed_package([BI)Z
    .locals 1

    .line 172
    array-length p1, p1

    if-ge p1, p2, :cond_0

    const/16 p1, 0x3ef

    .line 173
    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v0, 0x7f100161

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    const-string v0, ""

    invoke-virtual {p0, p1, p2, v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method private downloadFemBin(Ljava/lang/String;Ljava/lang/String;[BLjava/io/File;)V
    .locals 1

    .line 1720
    sget-object p3, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->TAG:Ljava/lang/String;

    const-string v0, "\u4e0b\u8f7dFEM Bin\u6587\u4ef6"

    invoke-static {p3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1722
    iget-object p3, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v0, 0x7f100149

    invoke-virtual {p3, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->showProcessState(Ljava/lang/String;)V

    .line 1723
    iget-object p3, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;

    invoke-direct {v0, p0, p1, p2, p4}, Lcom/yanhua/femv2/device/business/FlowFemBusiness$17;-><init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V

    invoke-virtual {p3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private sendFile2device(Ljava/io/File;)V
    .locals 7

    .line 1108
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5(Ljava/lang/String;)[B

    move-result-object v0

    .line 1109
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v2

    long-to-int v3, v2

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    iput-object v2, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    .line 1110
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->getFileByte(Ljava/io/File;)[B

    move-result-object p1

    .line 1111
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iput-object v0, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->md5:[B

    .line 1112
    iget-object v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 1113
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 1114
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    array-length v2, p1

    int-to-long v2, v2

    iput-wide v2, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    const/4 v1, 0x2

    new-array v2, v1, [B

    .line 1115
    fill-array-data v2, :array_0

    const/16 v3, 0x3f

    .line 1117
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    new-array v4, v1, [B

    .line 1118
    fill-array-data v4, :array_1

    new-array v5, v1, [B

    .line 1119
    fill-array-data v5, :array_2

    .line 1121
    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-byte v6, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->businessId:B

    invoke-virtual {v2, v6}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-byte v6, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->processId:B

    invoke-virtual {v2, v6}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    const/16 v6, 0x39

    int-to-short v6, v6

    invoke-virtual {v2, v6}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 1122
    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getNameBytes()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    array-length p1, p1

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 1123
    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 1124
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    const/16 v0, -0x40

    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->sendToDevice(B[B)V

    return-void

    nop

    :array_0
    .array-data 1
        0x31t
        0x9t
    .end array-data

    nop

    :array_1
    .array-data 1
        0x0t
        0x0t
    .end array-data

    nop

    :array_2
    .array-data 1
        0x0t
        0x0t
    .end array-data
.end method

.method private showCreateDirDialog(Ljava/lang/String;)V
    .locals 5

    .line 1516
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->closeCreateDirDialog()V

    .line 1517
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v2, 0x7f1100ca

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mCreateDirDialog:Landroid/app/Dialog;

    .line 1518
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c0084

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090157

    .line 1519
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    const v2, 0x7f090473

    .line 1520
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    const v3, 0x7f0900ca

    .line 1521
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    .line 1522
    new-instance v4, Lcom/yanhua/femv2/device/business/FlowFemBusiness$10;

    invoke-direct {v4, p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness$10;-><init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)V

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1528
    new-instance v3, Lcom/yanhua/femv2/device/business/FlowFemBusiness$11;

    invoke-direct {v3, p0, v1, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness$11;-><init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Landroid/widget/EditText;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1549
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mCreateDirDialog:Landroid/app/Dialog;

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1550
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mCreateDirDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private showErrorDialog(Ljava/lang/String;)V
    .locals 2

    .line 1686
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$16;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness$16;-><init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private showTipDialog(Ljava/lang/String;)V
    .locals 2

    .line 1620
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$14;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness$14;-><init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private showTipDialog(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 1565
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->closeTipDialog()V

    .line 1566
    new-instance p2, Landroid/app/Dialog;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f1100ca

    invoke-direct {p2, v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mTipDialog:Landroid/app/Dialog;

    .line 1567
    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c017a

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    const v0, 0x7f0904a5

    .line 1568
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 1569
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f0900df

    .line 1570
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 1571
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f1000eb

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0900aa

    .line 1572
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 1573
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v2, 0x7f1000a4

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f100539

    .line 1574
    invoke-virtual {p1, v1}, Landroid/widget/Button;->setText(I)V

    .line 1575
    new-instance v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$12;

    invoke-direct {v1, p0, p3, p4}, Lcom/yanhua/femv2/device/business/FlowFemBusiness$12;-><init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1589
    new-instance p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$13;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness$13;-><init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1595
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mTipDialog:Landroid/app/Dialog;

    invoke-virtual {p1, p2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1596
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mTipDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    .line 1597
    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f070175

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    float-to-int p2, p2

    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 p2, -0x2

    .line 1598
    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 1599
    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mTipDialog:Landroid/app/Dialog;

    invoke-virtual {p2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 1600
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mTipDialog:Landroid/app/Dialog;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 1601
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mTipDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private showTipDialog_ACDP26002(Ljava/lang/String;)V
    .locals 2

    .line 1650
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$15;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness$15;-><init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private showTipDialogforReSendCount(Ljava/lang/String;Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V
    .locals 2

    .line 2063
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;

    invoke-direct {v1, p0, p1, p2}, Lcom/yanhua/femv2/device/business/FlowFemBusiness$20;-><init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Ljava/lang/String;Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private startBusiness()V
    .locals 3

    .line 145
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->TAG:Ljava/lang/String;

    const-string v1, "startBusiness()"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v0, 0x7d0

    .line 147
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 149
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 151
    :goto_0
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->setBusinessTag(Z)V

    .line 152
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    if-ne v0, v1, :cond_0

    .line 153
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->TAG:Ljava/lang/String;

    const-string v1, "startBusiness()1"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V

    :cond_0
    const/16 v0, 0x3ed

    const/4 v1, 0x0

    const-string v2, "ServerReady"

    .line 156
    invoke-virtual {p0, v0, v2, v1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public dismissProcessState()V
    .locals 2

    .line 2047
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$19;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness$19;-><init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public getDeviceFileWriter()Lcom/yanhua/femv2/device/business/DeviceFileWriter;
    .locals 1

    .line 1613
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    if-nez v0, :cond_0

    .line 1614
    new-instance v0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-direct {v0}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    .line 1616
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    return-object v0
.end method

.method public goon(Ljava/lang/String;)V
    .locals 3

    .line 129
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "goon()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_0

    .line 132
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 133
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 135
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->setRelativePath(Ljava/lang/String;)V

    .line 136
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    monitor-enter p1

    .line 137
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    .line 138
    monitor-exit p1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public handlerDeviceFileWriter_7109_0B(Ljava/io/File;)V
    .locals 3

    .line 947
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v1

    long-to-int v2, v1

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    iput-object v1, v0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    .line 948
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->getFileByte(Ljava/io/File;)[B

    move-result-object v0

    .line 949
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5(Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->md5:[B

    .line 950
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 951
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 952
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    array-length v0, v0

    int-to-long v0, v0

    iput-wide v0, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    return-void
.end method

.method public idle()V
    .locals 2

    .line 2015
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 2016
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V

    :cond_0
    return-void
.end method

.method public isStateDlgShowing()Z
    .locals 1

    .line 2043
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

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

.method protected processQuitOBD_1201([B)V
    .locals 2

    const/4 v0, 0x3

    .line 188
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->completed_package([BI)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x2

    .line 193
    aget-byte p1, p1, v0

    and-int/lit16 p1, p1, 0xff

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    if-eq p1, v1, :cond_3

    if-ne p1, v0, :cond_2

    goto :goto_0

    .line 201
    :cond_2
    sget-object p1, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_INVALID_COMMAND:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->device_exception(Lcom/yanhua/femv2/device/business/Business$CommunicationCode;)V

    .line 203
    :cond_3
    :goto_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->quitBusiness()V

    return-void
.end method

.method protected quitBusiness()V
    .locals 1

    .line 160
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->FINISH_BUSINESS:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V

    return-void
.end method

.method public resendcountnull(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V
    .locals 2

    .line 2023
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f100007

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->showTipDialogforReSendCount(Ljava/lang/String;Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V

    return-void
.end method

.method protected rspFor0A_E003Finished(BB)V
    .locals 7

    .line 1198
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1199
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->setRelativePath(Ljava/lang/String;)V

    .line 1200
    :cond_0
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v2, v2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFilePath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1202
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->finish()V

    .line 1203
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    long-to-int v3, v2

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    iput-object v2, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    .line 1204
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->getFileByte(Ljava/io/File;)[B

    move-result-object v1

    if-eqz v1, :cond_2

    .line 1205
    array-length v2, v1

    const/4 v3, 0x1

    if-ge v2, v3, :cond_1

    goto/16 :goto_2

    .line 1213
    :cond_1
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5(Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, v2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->md5:[B

    .line 1214
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 1215
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 1216
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    array-length v2, v1

    int-to-long v2, v2

    iput-wide v2, v0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    .line 1217
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getCount()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->setCount(I)V

    .line 1218
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getIndex()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->setIndex(I)V

    .line 1219
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getNameBytes()[B

    move-result-object v2

    iput-object v2, v0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileName:[B

    const/4 v0, 0x2

    new-array v2, v0, [B

    .line 1225
    fill-array-data v2, :array_0

    const/16 v3, 0x39

    const/16 v4, 0x3f

    .line 1228
    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    new-array v5, v0, [B

    .line 1229
    fill-array-data v5, :array_1

    new-array v0, v0, [B

    .line 1230
    fill-array-data v0, :array_2

    const/4 v6, 0x0

    .line 1233
    :try_start_0
    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object p1

    int-to-short p2, v3

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object p1

    const/4 p2, 0x3

    .line 1234
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object p2, p2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileName:[B

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    array-length p2, v1

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object p2, p2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->md5:[B

    .line 1235
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/16 p1, -0x40

    .line 1236
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->sendToDevice(B[B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 1238
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1240
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->finish()V

    .line 1241
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 1242
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iput-object v6, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    return-void

    .line 1240
    :goto_1
    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {p2}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->finish()V

    .line 1241
    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object p2, p2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {p2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 1242
    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iput-object v6, p2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    .line 1243
    throw p1

    .line 1207
    :cond_2
    :goto_2
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    const/16 p2, 0x3ef

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f100513

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-interface {p1, p2, v0, v1}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    return-void

    nop

    :array_0
    .array-data 1
        0x31t
        0x9t
    .end array-data

    nop

    :array_1
    .array-data 1
        0x0t
        0x0t
    .end array-data

    nop

    :array_2
    .array-data 1
        0x0t
        0x0t
    .end array-data
.end method

.method protected rspFor7109(BB)V
    .locals 2

    const/4 v0, 0x7

    .line 1145
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [B

    .line 1146
    fill-array-data v1, :array_0

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 1147
    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 1148
    invoke-virtual {v0, p2}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/4 p1, 0x1

    .line 1149
    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    const/4 p1, 0x0

    .line 1150
    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 1152
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object p1

    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object p2

    const/16 v0, -0x40

    invoke-virtual {p1, v0, p2}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V

    return-void

    :array_0
    .array-data 1
        0x31t
        0x9t
    .end array-data
.end method

.method protected rspFor710908E004()V
    .locals 3

    const/4 v0, 0x4

    .line 1189
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [B

    .line 1190
    fill-array-data v1, :array_0

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 1191
    iget-short v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_PerPackageLen:S

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 1192
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v1

    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    const/16 v2, -0x20

    invoke-virtual {v1, v2, v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send_foracdp2_6002(B[B)V

    return-void

    nop

    :array_0
    .array-data 1
        -0x20t
        0x4t
    .end array-data
.end method

.method protected rspFor710908E005(S)V
    .locals 2

    const/4 v0, 0x4

    .line 1289
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [B

    .line 1290
    fill-array-data v1, :array_0

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 1291
    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 1292
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object p1

    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    const/16 v1, -0x20

    invoke-virtual {p1, v1, v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send_foracdp2_6002(B[B)V

    return-void

    nop

    :array_0
    .array-data 1
        -0x20t
        0x5t
    .end array-data
.end method

.method protected rspFor71090A_E002(S)V
    .locals 10

    .line 1246
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 1247
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-wide v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    long-to-int v2, v1

    int-to-long v3, v0

    .line 1248
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-wide v5, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    const/4 v1, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x3ea

    cmp-long v9, v3, v5

    if-gez v9, :cond_1

    .line 1251
    iget-object v5, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-wide v5, v5, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    sub-long/2addr v5, v3

    long-to-int v3, v5

    .line 1252
    iget-short v4, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_PerPackageLen:S

    if-le v3, v4, :cond_0

    .line 1253
    new-array v3, v4, [B

    goto :goto_0

    .line 1255
    :cond_0
    new-array v3, v3, [B

    .line 1257
    :goto_0
    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v4, v4, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    mul-int/lit8 v0, v0, 0x64

    int-to-float v0, v0

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 1260
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v5, 0x7f1005e3

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Object;

    iget-object v9, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    .line 1261
    invoke-virtual {v9}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->getCount()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v6, v1

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->getIndex()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v9, 0x1

    aput-object v1, v6, v9

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const/4 v1, 0x2

    aput-object v0, v6, v1

    .line 1260
    invoke-virtual {v4, v5, v6}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v8, v0, v7}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 1262
    array-length v0, v3

    add-int/lit8 v0, v0, 0x4

    int-to-short v0, v0

    .line 1264
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    new-array v1, v1, [B

    .line 1265
    fill-array-data v1, :array_0

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 1267
    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 1268
    invoke-virtual {v0, v3}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 1269
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object p1

    const/16 v1, -0x20

    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p1, v1, v0, v9}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send_foracdp2_6002(B[BZ)V

    goto :goto_1

    .line 1271
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v2, 0x7f100178

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v8, v0, v7}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 1272
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1273
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspFor71090A_E003()V

    :goto_1
    return-void

    nop

    :array_0
    .array-data 1
        -0x20t
        0x2t
    .end array-data
.end method

.method protected rspFor71090A_E003()V
    .locals 3

    const/16 v0, 0x26

    .line 1280
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [B

    .line 1282
    fill-array-data v1, :array_0

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 1283
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-wide v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    long-to-int v2, v1

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 1284
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->md5:[B

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 1285
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v1

    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    const/16 v2, -0x20

    invoke-virtual {v1, v2, v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send_foracdp2_6002(B[B)V

    return-void

    :array_0
    .array-data 1
        -0x20t
        0x3t
    .end array-data
.end method

.method protected rspFor7109FF(BB)V
    .locals 2

    const/4 v0, 0x7

    .line 1162
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [B

    .line 1163
    fill-array-data v1, :array_0

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 1164
    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 1165
    invoke-virtual {v0, p2}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/4 p1, 0x1

    .line 1166
    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    const/4 p1, -0x1

    .line 1167
    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 1168
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object p1

    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object p2

    const/16 v0, -0x40

    invoke-virtual {p1, v0, p2}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V

    return-void

    :array_0
    .array-data 1
        0x31t
        0x9t
    .end array-data
.end method

.method protected rspFor7109_0A_E001()V
    .locals 6

    const/16 v0, 0xa

    .line 1175
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [B

    .line 1176
    fill-array-data v1, :array_0

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 1177
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-wide v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    long-to-int v2, v1

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 1178
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-wide v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    iget-short v3, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_PerPackageLen:S

    int-to-long v3, v3

    div-long/2addr v1, v3

    long-to-int v2, v1

    iput v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_allDatacount:I

    .line 1179
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-wide v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    iget-short v3, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_PerPackageLen:S

    int-to-long v3, v3

    rem-long/2addr v1, v3

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    .line 1180
    iget v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_allDatacount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_allDatacount:I

    .line 1182
    :cond_0
    iget v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_allDatacount:I

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 1183
    iget-short v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mACDP2_PerPackageLen:S

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 1184
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v1

    const/16 v2, -0x20

    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send_foracdp2_6002(B[B)V

    return-void

    nop

    :array_0
    .array-data 1
        -0x20t
        0x1t
    .end array-data
.end method

.method protected rspForE005FF(BB)V
    .locals 2

    const/4 v0, 0x7

    .line 1328
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [B

    .line 1329
    fill-array-data v1, :array_0

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 1330
    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 1331
    invoke-virtual {v0, p2}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/4 p1, 0x1

    .line 1332
    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    const/4 p1, -0x1

    .line 1333
    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 1334
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object p1

    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object p2

    const/16 v0, -0x40

    invoke-virtual {p1, v0, p2}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V

    return-void

    :array_0
    .array-data 1
        0x31t
        0x9t
    .end array-data
.end method

.method protected rspForE005Finished(BB)V
    .locals 7

    .line 1298
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    .line 1299
    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1301
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->getFileByte(Ljava/io/File;)[B

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1302
    array-length v2, v1

    const/4 v3, 0x1

    if-ge v2, v3, :cond_0

    goto :goto_1

    :cond_0
    const/4 v2, 0x2

    new-array v3, v2, [B

    .line 1305
    fill-array-data v3, :array_0

    const/16 v4, 0x39

    const/16 v5, 0x3f

    .line 1308
    invoke-static {v5}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    new-array v6, v2, [B

    .line 1309
    fill-array-data v6, :array_1

    new-array v2, v2, [B

    .line 1310
    fill-array-data v2, :array_2

    .line 1313
    :try_start_0
    invoke-virtual {v5, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object p1

    int-to-short p2, v4

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object p1

    const/4 p2, 0x3

    .line 1314
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p2}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getNameBytes()[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    array-length p2, v1

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 1315
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 1316
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object p1

    const/16 p2, -0x40

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 1320
    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {p2}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->finish()V

    .line 1321
    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p2}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->finish()V

    .line 1322
    throw p1

    .line 1320
    :catch_0
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->finish()V

    .line 1321
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->finish()V

    :cond_1
    :goto_1
    return-void

    nop

    :array_0
    .array-data 1
        0x31t
        0x9t
    .end array-data

    nop

    :array_1
    .array-data 1
        0x0t
        0x0t
    .end array-data

    nop

    :array_2
    .array-data 1
        0x0t
        0x0t
    .end array-data
.end method

.method protected sendData2Dev(BB)V
    .locals 11

    .line 1339
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 1340
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-wide v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    long-to-int v2, v1

    int-to-long v3, v0

    .line 1341
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-wide v5, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    const/4 v1, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x3ea

    cmp-long v9, v3, v5

    if-gez v9, :cond_1

    .line 1344
    iget-object v5, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-wide v5, v5, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    sub-long/2addr v5, v3

    long-to-int v3, v5

    const/16 v4, 0xc00

    if-le v3, v4, :cond_0

    new-array v3, v4, [B

    goto :goto_0

    .line 1348
    :cond_0
    new-array v3, v3, [B

    .line 1350
    :goto_0
    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v4, v4, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    mul-int/lit8 v4, v0, 0x64

    int-to-float v4, v4

    int-to-float v2, v2

    div-float/2addr v4, v2

    .line 1353
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    iget-object v5, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v6, 0x7f1005e3

    const/4 v9, 0x3

    new-array v9, v9, [Ljava/lang/Object;

    iget-object v10, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    .line 1354
    invoke-virtual {v10}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->getCount()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v9, v1

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->getIndex()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v10, 0x1

    aput-object v1, v9, v10

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/4 v4, 0x2

    aput-object v1, v9, v4

    .line 1353
    invoke-virtual {v5, v6, v9}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v8, v1, v7}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 1355
    array-length v1, v3

    add-int/lit8 v1, v1, 0xd

    add-int/lit8 v2, v1, 0x6

    .line 1356
    invoke-static {v2}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v2

    new-array v4, v4, [B

    .line 1357
    fill-array-data v4, :array_0

    invoke-virtual {v2, v4}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 1358
    invoke-virtual {v2, p1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 1359
    invoke-virtual {v2, p2}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    int-to-short p1, v1

    .line 1360
    invoke-virtual {v2, p1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 1361
    invoke-virtual {v2, v10}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 1362
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-wide p1, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    long-to-int p2, p1

    invoke-virtual {v2, p2}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 1363
    invoke-virtual {v2, v0}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 1364
    array-length p1, v3

    invoke-virtual {v2, p1}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 1365
    invoke-virtual {v2, v3}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 1366
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object p1

    const/16 p2, -0x40

    invoke-virtual {v2}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p1, p2, v0, v10}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[BZ)V

    goto :goto_1

    .line 1368
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v3, 0x7f100178

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v8, v2, v7}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 1369
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1370
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspFor7109(BB)V

    :goto_1
    return-void

    nop

    :array_0
    .array-data 1
        0x31t
        0x9t
    .end array-data
.end method

.method public sendToDevice(B[B)V
    .locals 1

    .line 1130
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V

    return-void
.end method

.method public sendToDevice(B[B[B)V
    .locals 1

    .line 1135
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B[B)V

    return-void
.end method

.method public showFileSaveDialog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    .line 1378
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->closeFileSaveDialog()V

    .line 1379
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v2, 0x7f1100ca

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mFileSaveDialog:Landroid/app/Dialog;

    .line 1380
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c009a

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f090157

    .line 1381
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 1382
    invoke-virtual {v1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const p2, 0x7f0900be

    .line 1383
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 1384
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    .line 1385
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v2, 0x7f090127

    .line 1386
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ListView;

    .line 1387
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fileAdapter:Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    if-nez v3, :cond_0

    .line 1388
    new-instance v3, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    invoke-direct {v3, v4}, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fileAdapter:Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    .line 1390
    :cond_0
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fileAdapter:Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    invoke-virtual {v3}, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;->clear()V

    .line 1391
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1392
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileManageUtil;->lists(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    const/4 v4, 0x0

    .line 1393
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_1

    .line 1394
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/io/File;

    .line 1395
    sget-object v6, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "FileName:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1396
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1398
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fileAdapter:Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    invoke-virtual {p1, v3}, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;->setData(Ljava/util/List;)V

    .line 1399
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fileAdapter:Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    invoke-virtual {v2, p1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1400
    new-instance p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$5;

    invoke-direct {p1, p0, p2, v1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness$5;-><init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Landroid/widget/TextView;Landroid/widget/EditText;)V

    invoke-virtual {v2, p1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    const p1, 0x7f09021a

    .line 1422
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 1423
    new-instance v2, Lcom/yanhua/femv2/device/business/FlowFemBusiness$6;

    invoke-direct {v2, p0, p2}, Lcom/yanhua/femv2/device/business/FlowFemBusiness$6;-><init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Landroid/widget/TextView;)V

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900e8

    .line 1454
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 1455
    new-instance v2, Lcom/yanhua/femv2/device/business/FlowFemBusiness$7;

    invoke-direct {v2, p0, p2}, Lcom/yanhua/femv2/device/business/FlowFemBusiness$7;-><init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Landroid/widget/TextView;)V

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090473

    .line 1462
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 1463
    new-instance v2, Lcom/yanhua/femv2/device/business/FlowFemBusiness$8;

    invoke-direct {v2, p0, v1, p2}, Lcom/yanhua/femv2/device/business/FlowFemBusiness$8;-><init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Landroid/widget/EditText;Landroid/widget/TextView;)V

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900ca

    .line 1492
    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 1493
    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mFileSaveDialog:Landroid/app/Dialog;

    invoke-virtual {p2, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1494
    new-instance p2, Lcom/yanhua/femv2/device/business/FlowFemBusiness$9;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness$9;-><init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;)V

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1500
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mFileSaveDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p1

    const/4 p2, -0x1

    .line 1501
    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 p2, -0x2

    .line 1502
    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 1503
    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mFileSaveDialog:Landroid/app/Dialog;

    invoke-virtual {p2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 1504
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mFileSaveDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public showProcessState(Ljava/lang/String;)V
    .locals 2

    .line 2028
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowFemBusiness$18;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness$18;-><init>(Lcom/yanhua/femv2/device/business/FlowFemBusiness;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public start()V
    .locals 3

    .line 102
    invoke-super {p0}, Lcom/yanhua/femv2/device/business/Flow;->initialization()V

    .line 103
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mIsStartBusiness:Z

    .line 104
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->TAG:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "start()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    invoke-static {}, Lcom/yanhua/femv2/utils/AppBuildUtils;->isHardWareDbg()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 107
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->startBusiness()V

    goto :goto_0

    .line 109
    :cond_0
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->startBusiness()V

    :goto_0
    return-void
.end method

.method public stop()V
    .locals 2

    .line 114
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mIsStartBusiness:Z

    .line 115
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->TAG:Ljava/lang/String;

    const-string v1, "stop()"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mConnectTimer:Ljava/util/Timer;

    if-eqz v0, :cond_0

    .line 117
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    const/4 v0, 0x0

    .line 118
    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mConnectTimer:Ljava/util/Timer;

    .line 120
    :cond_0
    invoke-super {p0}, Lcom/yanhua/femv2/device/business/Flow;->finalize()V

    .line 122
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mFileSaveDialog:Landroid/app/Dialog;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->closeDialog(Landroid/app/Dialog;)V

    .line 123
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mCreateDirDialog:Landroid/app/Dialog;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->closeDialog(Landroid/app/Dialog;)V

    .line 124
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mTipDialog:Landroid/app/Dialog;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->closeDialog(Landroid/app/Dialog;)V

    return-void
.end method

.method public tcpConnected()V
    .locals 0

    return-void
.end method

.method public tcpDisconnected()V
    .locals 0

    return-void
.end method

.method public tcpError(ILjava/lang/String;)V
    .locals 0

    return-void
.end method

.method public tcpReceive([BI)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    .line 1918
    :cond_0
    invoke-static {p1}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->parse([B)Lcom/yanhua/femv2/device/pkg/DevicePackage;

    move-result-object p2

    if-nez p2, :cond_1

    return-void

    .line 1924
    :cond_1
    iget-object v0, p2, Lcom/yanhua/femv2/device/pkg/DevicePackage;->buffer:[B

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 1925
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    const/16 v2, 0x9b

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eq v1, v2, :cond_7

    const/16 p1, 0x1201

    if-eq v1, p1, :cond_6

    const/16 p1, 0x5201

    if-eq v1, p1, :cond_5

    const/16 p1, 0x7109

    if-eq v1, p1, :cond_3

    packed-switch v1, :pswitch_data_0

    .line 1987
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object p1

    const-string p2, "510401"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1988
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->TAG:Ljava/lang/String;

    const-string p2, "tcpReceive_default_510401"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1990
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    iput-boolean v4, p1, Lcom/yanhua/femv2/acdp2tcp/Controller;->isSuccessDev2Js:Z

    .line 1993
    :cond_2
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsHexString;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object p1

    .line 1992
    invoke-virtual {p0, v4, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->sendDeviceDataToJavascript(ILjava/lang/String;)V

    goto/16 :goto_0

    .line 1972
    :pswitch_0
    iget p1, p2, Lcom/yanhua/femv2/device/pkg/DevicePackage;->length:I

    add-int/lit8 p1, p1, -0x4

    invoke-direct {p0, v0, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->commandHandler_E005(Ljava/nio/ByteBuffer;I)Z

    goto/16 :goto_0

    .line 1968
    :pswitch_1
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->commandHandler_E004(Ljava/nio/ByteBuffer;)Z

    goto/16 :goto_0

    .line 1984
    :pswitch_2
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->commandHandler_E003(Ljava/nio/ByteBuffer;)Z

    goto/16 :goto_0

    .line 1980
    :pswitch_3
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->commandHandler_E002(Ljava/nio/ByteBuffer;)Z

    goto/16 :goto_0

    .line 1976
    :pswitch_4
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->commandHandler_E001(Ljava/nio/ByteBuffer;)Z

    goto/16 :goto_0

    .line 1941
    :cond_3
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->commandHandler_7109(Ljava/nio/ByteBuffer;)Z

    move-result p1

    .line 1943
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p2

    invoke-virtual {p2}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result p2

    if-ne p2, v4, :cond_4

    .line 1944
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsHexString;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v4, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->sendDeviceDataToJavascript(ILjava/lang/String;)V

    goto :goto_0

    :cond_4
    if-nez p1, :cond_9

    .line 1947
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsHexString;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v4, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->sendDeviceDataToJavascript(ILjava/lang/String;)V

    goto :goto_0

    .line 1937
    :cond_5
    sput v3, Lcom/yanhua/femv2/acdp2tcp/ConstDefine;->LOAD_DEV_STATUE:I

    goto :goto_0

    .line 1932
    :cond_6
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->TAG:Ljava/lang/String;

    const-string p2, "tcpReceive_CMD_OVER"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1933
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->processQuitOBD_1201([B)V

    goto :goto_0

    .line 1952
    :cond_7
    sget-object p2, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->TAG:Ljava/lang/String;

    const-string v1, "tcpReceive_CMD_009B"

    invoke-static {p2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1954
    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDevversionHandler:Landroid/os/Handler;

    if-eqz p2, :cond_8

    .line 1955
    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringConverter;->toHexString([B)Ljava/lang/String;

    move-result-object p1

    const-string p2, "009B"

    .line 1956
    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    add-int/lit8 p2, p2, 0x20

    add-int/lit8 p2, p2, 0x4

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v3

    invoke-virtual {p1, p2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 1957
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p2

    .line 1958
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "log"

    .line 1959
    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1960
    invoke-virtual {p2, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 1961
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDevversionHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x0

    invoke-virtual {p1, p2, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1964
    :cond_8
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsHexString;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object p1

    .line 1963
    invoke-virtual {p0, v4, p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->sendDeviceDataToJavascript(ILjava/lang/String;)V

    :cond_9
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch -0x1fff
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public tcpSendOk()V
    .locals 0

    return-void
.end method

.method public tcpTimeout()V
    .locals 0

    return-void
.end method

.method public usrSavePath(Ljava/lang/String;)V
    .locals 3

    .line 1850
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->TAG:Ljava/lang/String;

    const-string v1, "usrSelectedPath()"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1851
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1853
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1854
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 1859
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 1864
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->setRelativePath(Ljava/lang/String;)V

    .line 1865
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->setName(Ljava/lang/String;)V

    .line 1866
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getSize()I

    move-result v1

    iput v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileSize:I

    .line 1867
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getMd5()[B

    move-result-object v1

    iput-object v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    .line 1869
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getEncType()S

    move-result v1

    iput-short v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mEncryptType:S

    .line 1870
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getType()S

    move-result v1

    iput-short v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileType:S

    .line 1871
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileName:Ljava/lang/String;

    .line 1872
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    .line 1873
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 1874
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v2, v1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    .line 1875
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getCount()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->setCount(I)V

    .line 1876
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getIndex()I

    move-result v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->setIndex(I)V

    const-string p1, "small"

    .line 1877
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fileTransferType:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1879
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->businessId:B

    iget-byte v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->processId:B

    invoke-virtual {p0, p1, v1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspFor7109(BB)V

    goto :goto_0

    .line 1882
    :cond_2
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspFor710908E004()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1889
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 1891
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->setRelativePath(Ljava/lang/String;)V

    .line 1892
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->setName(Ljava/lang/String;)V

    .line 1893
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    monitor-enter p1

    .line 1894
    :try_start_1
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    .line 1895
    monitor-exit p1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public usrSelectedPath(Ljava/lang/String;)V
    .locals 5

    .line 1787
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->TAG:Ljava/lang/String;

    const-string v1, "usrSelectedPath()"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_0

    .line 1790
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->TAG:Ljava/lang/String;

    const-string v2, "usrSelectedPath()-->\u672a\u9009\u62e9\u6587\u4ef6"

    invoke-static {p1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1792
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    monitor-enter v2

    .line 1793
    :try_start_0
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->notify()V

    .line 1794
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x2

    :try_start_1
    new-array p1, p1, [B

    const/16 v2, 0x31

    aput-byte v2, p1, v0

    const/16 v0, 0x9

    aput-byte v0, p1, v1

    const/4 v0, 0x7

    .line 1799
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 1800
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-byte v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->businessId:B

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-byte v2, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->processId:B

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object p1

    int-to-short v1, v1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object p1

    const/4 v1, -0x2

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 p1, -0x40

    .line 1802
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->sendToDevice(B[B)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_1

    :catch_0
    move-exception p1

    .line 1805
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_1

    :catchall_0
    move-exception p1

    .line 1794
    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    .line 1809
    :cond_0
    sget-object v2, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->TAG:Ljava/lang/String;

    const-string v3, "usrSelectedPath()-else"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1810
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1811
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->setRelativePath(Ljava/lang/String;)V

    .line 1812
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->setName(Ljava/lang/String;)V

    .line 1813
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    monitor-enter p1

    .line 1814
    :try_start_3
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->lockObject:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->notify()V

    .line 1815
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1816
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fileTransferType:Ljava/lang/String;

    const-string v3, "large"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 1817
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1818
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 1819
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v4}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getRelativePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->setRelativePath(Ljava/lang/String;)V

    .line 1821
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    long-to-int v4, v3

    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    iput-object v3, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    .line 1822
    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->getFileByte(Ljava/io/File;)[B

    move-result-object p1

    if-eqz p1, :cond_3

    .line 1823
    array-length v3, p1

    if-ge v3, v1, :cond_2

    goto :goto_0

    .line 1830
    :cond_2
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFilePath:Ljava/lang/String;

    .line 1831
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5(Ljava/lang/String;)[B

    move-result-object v2

    iput-object v2, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->md5:[B

    .line 1832
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 1833
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 1834
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    array-length p1, p1

    int-to-long v1, p1

    iput-wide v1, v0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    .line 1835
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getCount()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->setCount(I)V

    .line 1836
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getIndex()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->setIndex(I)V

    .line 1837
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->fis:Lcom/yanhua/femv2/device/mode/FileInfoStruct;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/FileInfoStruct;->getNameBytes()[B

    move-result-object v0

    iput-object v0, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileName:[B

    .line 1842
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->rspFor7109_0A_E001()V

    goto :goto_1

    .line 1827
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    const/16 v0, 0x3ef

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->mContext:Landroid/content/Context;

    const v2, 0x7f100513

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-interface {p1, v0, v1, v2}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    :cond_4
    :goto_1
    return-void

    :catchall_1
    move-exception v0

    .line 1815
    :try_start_4
    monitor-exit p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0
.end method
