.class public Lcom/yanhua/femv2/device/business/FlowBusiness;
.super Lcom/yanhua/femv2/device/business/Flow;
.source "FlowBusiness.java"


# instance fields
.field private SerIndex:S

.field private TAG:Ljava/lang/String;

.field businessId:B

.field private cacheSize:I

.field private count:I

.field hexProcessTv:Landroid/widget/TextView;

.field private isDevApplayHexData:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private isEraseHexData:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private isStart:Z

.field private isUploadfor7109:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mChipIndex:S

.field private mConnectTime:I

.field private mConnectTimer:Ljava/util/Timer;

.field private mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

.field private mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

.field private mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

.field private mDownloading:Z

.field private mFileDownloader:Lcom/yanhua/femv2/net/http/FileDownloader;

.field private mFileType:I

.field private mFilesTransMode:I

.field private mFillHexBuffer:Lbuffer/IoBuffer;

.field private mFunction3Dialog:Landroid/app/Dialog;

.field private mFunction4Dialog:Landroid/app/Dialog;

.field private mFunction9Dialog:Landroid/app/Dialog;

.field private mFunctionbDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

.field private mLoadFileDialog:Landroid/app/Dialog;

.field private mLoadingFileAdapter:Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

.field private mProcessTipDialog:Landroid/app/Dialog;

.field private mScrHexBuffer:Lbuffer/IoBuffer;

.field private mTipDialog:Landroid/app/Dialog;

.field private mVersionDialog:Landroid/app/Dialog;

.field private final maxCount:I

.field processId:B

.field private progressBar:Landroid/widget/ProgressBar;

.field private step:I

.field private tipDialog:Landroid/app/Dialog;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;)V
    .locals 0

    .line 134
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/business/Flow;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;)V

    const/4 p1, 0x0

    .line 83
    iput p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFilesTransMode:I

    .line 87
    sget-object p2, Lcom/yanhua/femv2/device/business/Business$DeviceState;->NONE:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    .line 91
    iput p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFileType:I

    .line 105
    iput-boolean p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDownloading:Z

    const/4 p2, 0x5

    .line 107
    iput p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->maxCount:I

    const/4 p2, -0x1

    .line 108
    iput p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->step:I

    .line 109
    iput p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->count:I

    .line 110
    const-class p2, Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->TAG:Ljava/lang/String;

    .line 111
    iput p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mConnectTime:I

    .line 113
    iput-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    const/4 p2, 0x2

    .line 127
    iput-short p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->SerIndex:S

    const/16 p2, 0xb

    .line 128
    iput-short p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mChipIndex:S

    const/16 p2, 0x2000

    .line 129
    iput p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->cacheSize:I

    .line 131
    iput-boolean p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isStart:Z

    .line 1193
    new-instance p2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p2, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isUploadfor7109:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1194
    new-instance p2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p2, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1195
    new-instance p2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p2, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isDevApplayHexData:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1963
    new-instance p2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p2, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isEraseHexData:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;Lcom/yanhua/femv2/presenter/HexPresenter;)V
    .locals 0

    .line 138
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/business/Flow;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;)V

    const/4 p1, 0x0

    .line 83
    iput p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFilesTransMode:I

    .line 87
    sget-object p2, Lcom/yanhua/femv2/device/business/Business$DeviceState;->NONE:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    .line 91
    iput p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFileType:I

    .line 105
    iput-boolean p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDownloading:Z

    const/4 p2, 0x5

    .line 107
    iput p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->maxCount:I

    const/4 p2, -0x1

    .line 108
    iput p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->step:I

    .line 109
    iput p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->count:I

    .line 110
    const-class p2, Lcom/yanhua/femv2/device/business/FlowBusiness;

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->TAG:Ljava/lang/String;

    .line 111
    iput p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mConnectTime:I

    .line 113
    iput-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    const/4 p2, 0x2

    .line 127
    iput-short p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->SerIndex:S

    const/16 p2, 0xb

    .line 128
    iput-short p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mChipIndex:S

    const/16 p2, 0x2000

    .line 129
    iput p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->cacheSize:I

    .line 131
    iput-boolean p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isStart:Z

    .line 1193
    new-instance p2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p2, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isUploadfor7109:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1194
    new-instance p2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p2, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1195
    new-instance p2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p2, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isDevApplayHexData:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1963
    new-instance p2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p2, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isEraseHexData:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 139
    iput-object p3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/device/business/FlowBusiness;)V
    .locals 0

    .line 78
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->connect()V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/device/business/FlowBusiness;)Lcom/yanhua/femv2/device/business/DeviceFileReader;
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/yanhua/femv2/device/business/FlowBusiness;)V
    .locals 0

    .line 78
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->closeProcessTipDialog()V

    return-void
.end method

.method static synthetic access$1100(Lcom/yanhua/femv2/device/business/FlowBusiness;)V
    .locals 0

    .line 78
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->closeVersionDialog()V

    return-void
.end method

.method static synthetic access$1200(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mVersionDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$1202(Lcom/yanhua/femv2/device/business/FlowBusiness;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mVersionDialog:Landroid/app/Dialog;

    return-object p1
.end method

.method static synthetic access$1300(Lcom/yanhua/femv2/device/business/FlowBusiness;)V
    .locals 0

    .line 78
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->closeFunctionbLoadDialog()V

    return-void
.end method

.method static synthetic access$1400(Lcom/yanhua/femv2/device/business/FlowBusiness;)Lcom/yanhua/femv2/ui/CustomProgressDialog;
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFunctionbDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    return-object p0
.end method

.method static synthetic access$1402(Lcom/yanhua/femv2/device/business/FlowBusiness;Lcom/yanhua/femv2/ui/CustomProgressDialog;)Lcom/yanhua/femv2/ui/CustomProgressDialog;
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFunctionbDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    return-object p1
.end method

.method static synthetic access$1502(Lcom/yanhua/femv2/device/business/FlowBusiness;Lbuffer/IoBuffer;)Lbuffer/IoBuffer;
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mScrHexBuffer:Lbuffer/IoBuffer;

    return-object p1
.end method

.method static synthetic access$1600(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFunction9Dialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$1602(Lcom/yanhua/femv2/device/business/FlowBusiness;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFunction9Dialog:Landroid/app/Dialog;

    return-object p1
.end method

.method static synthetic access$1702(Lcom/yanhua/femv2/device/business/FlowBusiness;Landroid/widget/ProgressBar;)Landroid/widget/ProgressBar;
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->progressBar:Landroid/widget/ProgressBar;

    return-object p1
.end method

.method static synthetic access$1800(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mLoadFileDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$1802(Lcom/yanhua/femv2/device/business/FlowBusiness;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mLoadFileDialog:Landroid/app/Dialog;

    return-object p1
.end method

.method static synthetic access$1900(Lcom/yanhua/femv2/device/business/FlowBusiness;)Lcom/yanhua/femv2/adapter/LoadingFileAdapter;
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mLoadingFileAdapter:Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    return-object p0
.end method

.method static synthetic access$1902(Lcom/yanhua/femv2/device/business/FlowBusiness;Lcom/yanhua/femv2/adapter/LoadingFileAdapter;)Lcom/yanhua/femv2/adapter/LoadingFileAdapter;
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mLoadingFileAdapter:Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    return-object p1
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/device/business/FlowBusiness;[BI)V
    .locals 0

    .line 78
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/business/FlowBusiness;->successResponse([BI)V

    return-void
.end method

.method static synthetic access$2000(Lcom/yanhua/femv2/device/business/FlowBusiness;Ljava/lang/String;Ljava/io/File;)V
    .locals 0

    .line 78
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/business/FlowBusiness;->showSureDialog(Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$2100(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->tipDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$2102(Lcom/yanhua/femv2/device/business/FlowBusiness;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->tipDialog:Landroid/app/Dialog;

    return-object p1
.end method

.method static synthetic access$2200(Lcom/yanhua/femv2/device/business/FlowBusiness;Ljava/lang/String;I)V
    .locals 0

    .line 78
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/business/FlowBusiness;->showFunction9Dialog(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$2300(Lcom/yanhua/femv2/device/business/FlowBusiness;Ljava/io/File;)V
    .locals 0

    .line 78
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->deviceReqData(Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/device/business/FlowBusiness;)V
    .locals 0

    .line 78
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->closeFunction9Dialog()V

    return-void
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/device/business/FlowBusiness;Ljava/lang/String;)V
    .locals 0

    .line 78
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->showProcessTipDialog(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/device/business/FlowBusiness;B)V
    .locals 0

    .line 78
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->setFunction9DialogProcess(B)V

    return-void
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mTipDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$602(Lcom/yanhua/femv2/device/business/FlowBusiness;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mTipDialog:Landroid/app/Dialog;

    return-object p1
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/device/business/FlowBusiness;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isUploadfor7109:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/device/business/FlowBusiness;BB)V
    .locals 0

    .line 78
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/business/FlowBusiness;->rspFor7109(BB)V

    return-void
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/device/business/FlowBusiness;)Landroid/app/Dialog;
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mProcessTipDialog:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$902(Lcom/yanhua/femv2/device/business/FlowBusiness;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mProcessTipDialog:Landroid/app/Dialog;

    return-object p1
.end method

.method private askStart()V
    .locals 2

    const/4 v0, 0x5

    .line 2198
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v1

    new-array v0, v0, [B

    .line 2199
    fill-array-data v0, :array_0

    invoke-virtual {v1, v0}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 2200
    invoke-virtual {v1}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    const/16 v1, -0x40

    invoke-virtual {p0, v1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    return-void

    nop

    :array_0
    .array-data 1
        0x31t
        0x9t
        0x60t
        0x0t
        0x0t
    .end array-data
.end method

.method private closeFunction3Dialog()V
    .locals 1

    .line 2780
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFunction3Dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 2781
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 2782
    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFunction3Dialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method private closeFunction4Dialog()V
    .locals 1

    .line 2797
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFunction4Dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 2798
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 2799
    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFunction4Dialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method private closeFunction9Dialog()V
    .locals 1

    .line 2873
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFunction9Dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 2874
    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    const/4 v0, 0x0

    .line 2875
    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFunction9Dialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method private closeFunctionbLoadDialog()V
    .locals 1

    .line 2822
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFunctionbDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    if-eqz v0, :cond_0

    .line 2823
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/CustomProgressDialog;->dismiss()V

    const/4 v0, 0x0

    .line 2824
    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFunctionbDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

    :cond_0
    return-void
.end method

.method private closeProcessTipDialog()V
    .locals 2

    .line 2697
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowBusiness$13;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/device/business/FlowBusiness$13;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private closeVersionDialog()V
    .locals 1

    .line 2763
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mVersionDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    .line 2764
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    const/4 v0, 0x0

    .line 2765
    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mVersionDialog:Landroid/app/Dialog;

    :cond_0
    return-void
.end method

.method private commandHandler_6107([B)I
    .locals 4

    .line 930
    array-length v0, p1

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 931
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    .line 932
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_1

    .line 946
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->TAG:Ljava/lang/String;

    const-string v0, "6107 \u5b9d\u9a6c\u4e2a\u6027\u8bbe\u7f6e\u8bf7\u6c42\u4e0a\u4f20(PC)\u54cd\u5e94\u6570\u636e\u5931\u8d25"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_1
    const/16 p1, 0xa

    .line 936
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 937
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget v2, v2, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileSize:I

    const/16 v3, 0x400

    if-ge v2, v3, :cond_2

    const/4 p1, 0x6

    new-array p1, p1, [B

    .line 938
    fill-array-data p1, :array_0

    .line 939
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget v2, v2, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileSize:I

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    goto :goto_0

    :cond_2
    new-array p1, p1, [B

    .line 941
    fill-array-data p1, :array_1

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    :goto_0
    const/16 p1, -0x40

    .line 943
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    :goto_1
    return v1

    :array_0
    .array-data 1
        0x22t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data

    nop

    :array_1
    .array-data 1
        0x22t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x4t
        0x0t
    .end array-data
.end method

.method private commandHandler_6108([B)I
    .locals 8

    .line 1092
    array-length v0, p1

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 1093
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    .line 1094
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    const/16 v0, -0x40

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-eq p1, v2, :cond_1

    if-eq p1, v3, :cond_0

    goto/16 :goto_1

    .line 1113
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->TAG:Ljava/lang/String;

    const-string v4, "6108 \u5b9d\u9a6c\u4e2a\u6027\u8bbe\u7f6e\u8bf7\u6c42\u4e0b\u8f7d(PC)\u54cd\u5e94\u5904\u7406\u5931\u8d25"

    invoke-static {p1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1114
    iget p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->count:I

    const/4 v4, 0x3

    if-ge p1, v4, :cond_3

    new-array p1, v3, [B

    .line 1115
    fill-array-data p1, :array_0

    .line 1117
    :try_start_0
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileName:[B

    const/16 v4, 0x3a

    .line 1119
    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 1120
    invoke-virtual {v4, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-wide v5, v3, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    long-to-int v3, v5

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->md5:[B

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 1121
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1122
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    .line 1123
    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    .line 1124
    iget p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->count:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->count:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 1126
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    .line 1099
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-wide v4, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    const-wide/16 v6, 0x400

    cmp-long p1, v4, v6

    if-lez p1, :cond_2

    const/16 p1, 0x400

    new-array p1, p1, [B

    goto :goto_0

    .line 1102
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-wide v4, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    long-to-int p1, v4

    new-array p1, p1, [B

    :goto_0
    new-array v2, v3, [B

    .line 1104
    fill-array-data v2, :array_1

    .line 1105
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1106
    array-length v3, p1

    add-int/lit8 v3, v3, 0xa

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    .line 1107
    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 1108
    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1109
    array-length v2, p1

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 1110
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    :cond_3
    :goto_1
    return v1

    nop

    :array_0
    .array-data 1
        0x21t
        0x8t
    .end array-data

    nop

    :array_1
    .array-data 1
        0x22t
        0x3t
    .end array-data
.end method

.method private commandHandler_6201([B)I
    .locals 9

    .line 961
    array-length v0, p1

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 962
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    .line 963
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-eq v0, v2, :cond_1

    if-eq v0, v3, :cond_0

    goto/16 :goto_1

    .line 1002
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->TAG:Ljava/lang/String;

    const-string v0, "6201 \u5b9d\u9a6c\u4e2a\u6027\u8bbe\u7f6e\u4f20\u8f93\u6570\u636e(PC)\u5e94\u7b54\u6570\u636e\u5904\u7406\u5931\u8d25"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 966
    :cond_1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    .line 967
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    add-int v5, v0, v4

    .line 969
    new-array v6, v4, [B

    .line 970
    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 971
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1, v0, v6, v1, v4}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->write(I[BII)Z

    .line 972
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget p1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileSize:I

    const/16 v0, -0x40

    if-ge v5, p1, :cond_3

    const/16 p1, 0xa

    .line 974
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    new-array v2, v3, [B

    .line 975
    fill-array-data v2, :array_0

    .line 976
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileSize:I

    sub-int/2addr v3, v5

    int-to-long v3, v3

    const-wide/16 v6, 0x400

    cmp-long v8, v3, v6

    if-lez v8, :cond_2

    .line 979
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    const/16 v3, 0x400

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto :goto_0

    .line 982
    :cond_2
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    long-to-int v4, v3

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 984
    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    goto :goto_1

    .line 990
    :cond_3
    :try_start_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v4, v4, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v4, v4, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileName:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5(Ljava/lang/String;)[B

    move-result-object p1

    new-array v4, v3, [B

    const/16 v5, 0x22

    aput-byte v5, v4, v1

    aput-byte v3, v4, v2

    const/16 v2, 0x36

    .line 992
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 993
    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v4, v4, Lcom/yanhua/femv2/device/business/DeviceFileReader;->bFileName:[B

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v3

    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget v4, v4, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileSize:I

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 994
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    const/16 p1, 0x17db

    .line 995
    iput p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->step:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    return v1

    :catch_0
    const/4 p1, -0x1

    return p1

    nop

    :array_0
    .array-data 1
        0x22t
        0x1t
    .end array-data
.end method

.method private commandHandler_6202([B)I
    .locals 7

    .line 1017
    array-length v0, p1

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 1018
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    .line 1019
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    const/16 v0, 0x17db

    const/4 v2, 0x1

    if-eq p1, v2, :cond_2

    const/4 v3, 0x2

    if-eq p1, v3, :cond_0

    goto/16 :goto_0

    .line 1060
    :cond_0
    iget p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->step:I

    const/16 v4, -0x40

    const/16 v5, 0x3a

    const/4 v6, 0x3

    if-ne p1, v0, :cond_1

    .line 1061
    iget p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->count:I

    if-ge p1, v6, :cond_4

    new-array p1, v3, [B

    .line 1062
    fill-array-data p1, :array_0

    .line 1063
    invoke-static {v5}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 1064
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileReader;->bFileName:[B

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileSize:I

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    .line 1065
    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-short v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mEncryptType:S

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-short v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileType:S

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1066
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {p0, v4, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    .line 1067
    iget p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->count:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->count:I

    goto/16 :goto_0

    :cond_1
    const/16 v0, 0x17dc

    if-ne p1, v0, :cond_4

    .line 1070
    iget p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->count:I

    if-ge p1, v6, :cond_4

    new-array p1, v3, [B

    .line 1071
    fill-array-data p1, :array_1

    .line 1072
    invoke-static {v5}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 1073
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileName:[B

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-wide v5, v3, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    long-to-int v3, v5

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->md5:[B

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 1074
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {p0, v4, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    .line 1075
    iget p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->count:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->count:I

    goto :goto_0

    .line 1022
    :cond_2
    iput v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->count:I

    .line 1023
    iget p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->step:I

    if-ne p1, v0, :cond_3

    .line 1027
    :try_start_0
    new-instance p1, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileName:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1028
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v3, "DataType"

    .line 1029
    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-short v4, v4, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileType:S

    invoke-static {v4}, Lcom/yanhua/femv2/utils/ToolsHexString;->IntToHexString4(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "DataPack"

    .line 1030
    invoke-virtual {v0, v3, p1}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/io/File;)V

    const-string p1, "EncryptType"

    .line 1031
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-short v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mEncryptType:S

    .line 1032
    invoke-static {v3}, Lcom/yanhua/femv2/utils/ToolsHexString;->IntToHexString4(I)Ljava/lang/String;

    move-result-object v3

    .line 1031
    invoke-virtual {v0, p1, v3}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1033
    invoke-virtual {v0, v2}, Lcom/loopj/android/http/RequestParams;->setHttpEntityIsRepeatable(Z)V

    .line 1034
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/yanhua/femv2/device/business/FlowBusiness$4;

    invoke-direct {v2, p0, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness$4;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness;Lcom/loopj/android/http/RequestParams;)V

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1053
    invoke-virtual {p1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    goto :goto_0

    :cond_3
    const/4 p1, -0x1

    .line 1056
    iput p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->step:I

    :cond_4
    :goto_0
    return v1

    nop

    :array_0
    .array-data 1
        0x21t
        0x7t
    .end array-data

    nop

    :array_1
    .array-data 1
        0x21t
        0x8t
    .end array-data
.end method

.method private commandHandler_6203([B)I
    .locals 8

    .line 1143
    array-length v0, p1

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 1144
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    .line 1145
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    const/4 v0, 0x1

    const/4 v2, 0x2

    if-eq p1, v0, :cond_1

    if-eq p1, v2, :cond_0

    goto/16 :goto_1

    .line 1178
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->TAG:Ljava/lang/String;

    const-string v0, "6203 \u5b9d\u9a6c\u4e2a\u6027\u8bbe\u7f6e\u4f20\u8f93\u6570\u636e(PC)\u5931\u8d25"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_1

    .line 1148
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object p1, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p1

    int-to-long v3, p1

    .line 1150
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-wide v5, v0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    const/16 v0, -0x40

    cmp-long v7, v3, v5

    if-gez v7, :cond_3

    .line 1153
    iget-object v5, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-wide v5, v5, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    sub-long/2addr v5, v3

    long-to-int v3, v5

    const/16 v4, 0x400

    if-le v3, v4, :cond_2

    new-array v3, v4, [B

    goto :goto_0

    .line 1157
    :cond_2
    new-array v3, v3, [B

    :goto_0
    new-array v2, v2, [B

    .line 1160
    fill-array-data v2, :array_0

    .line 1161
    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v4, v4, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1162
    array-length v4, v3

    add-int/lit8 v4, v4, 0xa

    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 1163
    invoke-virtual {v4, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 1164
    invoke-virtual {v4, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 1165
    array-length p1, v3

    invoke-virtual {v4, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 1166
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    goto :goto_1

    :cond_3
    const/16 p1, 0x17dc

    .line 1170
    iput p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->step:I

    new-array p1, v2, [B

    .line 1171
    fill-array-data p1, :array_1

    const/16 v2, 0x36

    .line 1172
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 1173
    invoke-virtual {v2, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileName:[B

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-wide v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    long-to-int v4, v3

    invoke-virtual {p1, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->md5:[B

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 1174
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    :goto_1
    return v1

    :array_0
    .array-data 1
        0x22t
        0x3t
    .end array-data

    nop

    :array_1
    .array-data 1
        0x22t
        0x2t
    .end array-data
.end method

.method private commandHandler_7109([B)V
    .locals 12

    .line 1970
    invoke-static {p1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object v0

    .line 1971
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "commandHandler_7109:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 1972
    array-length v0, p1

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 1973
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    .line 1974
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    iput-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->businessId:B

    .line 1975
    iget-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->businessId:B

    const/16 v2, 0x60

    if-eq v0, v2, :cond_0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_1

    .line 1981
    :cond_0
    :pswitch_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    if-gtz v0, :cond_1

    return-void

    .line 1984
    :cond_1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    iput-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    .line 1985
    iget-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    add-int/lit8 v2, v0, 0x1

    const/16 v3, 0xff

    const/4 v4, 0x1

    if-le v2, v3, :cond_2

    .line 1986
    iput-byte v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    goto :goto_0

    :cond_2
    add-int/2addr v0, v4

    int-to-byte v0, v0

    .line 1988
    iput-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    .line 1990
    :goto_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    if-gtz v0, :cond_3

    return-void

    .line 1993
    :cond_3
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    const/4 v2, 0x5

    if-ne v0, v2, :cond_b

    .line 1995
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    .line 1996
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    const/16 v2, 0x3ef

    const/16 v3, 0x10

    const-string v5, "upload"

    const-string v6, "US-ASCII"

    const/4 v7, 0x0

    const/16 v8, 0x20

    const/4 v9, 0x2

    packed-switch v0, :pswitch_data_1

    goto/16 :goto_1

    .line 2080
    :pswitch_1
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    sub-int/2addr v0, v8

    add-int/lit8 v0, v0, -0x4

    sub-int/2addr v0, v3

    sub-int/2addr v0, v9

    sub-int/2addr v0, v9

    .line 2082
    new-array v0, v0, [B

    .line 2083
    new-instance v10, Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-direct {v10, v0}, Ljava/lang/String;-><init>([B)V

    .line 2084
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    if-nez v0, :cond_4

    .line 2085
    new-instance v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-direct {v0}, Lcom/yanhua/femv2/device/business/DeviceFileReader;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    :cond_4
    new-array v0, v8, [B

    .line 2088
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 2089
    new-instance v8, Ljava/lang/String;

    invoke-static {v6}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v6

    invoke-direct {v8, v0, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 2091
    iget-object v6, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iput-object v0, v6, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileName:Ljava/lang/String;

    new-array v0, v9, [Ljava/lang/String;

    .line 2092
    invoke-static {v5}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v1

    aput-object v10, v0, v4

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    .line 2093
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileSize:I

    .line 2094
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    new-array v1, v3, [B

    iput-object v1, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    .line 2095
    iget-object v0, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 2096
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    iput-short v1, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mEncryptType:S

    .line 2097
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    iput-short p1, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileType:S

    .line 2098
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->prepare()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 2100
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->businessId:B

    iget-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->rspFor7109(BB)V

    goto/16 :goto_1

    .line 2103
    :cond_5
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v0, 0x7f1000f8

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v2, p1, v7}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 2153
    :pswitch_2
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 2154
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    new-array v0, v8, [B

    .line 2156
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 2157
    new-instance p1, Ljava/lang/String;

    invoke-static {v6}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v3

    invoke-direct {p1, v0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 2158
    new-instance v3, Ljava/io/File;

    new-array v6, v9, [Ljava/lang/String;

    invoke-static {v5}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v6, v1

    aput-object p1, v6, v4

    invoke-static {v6}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2159
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 2160
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5(Ljava/lang/String;)[B

    move-result-object p1

    .line 2161
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    if-nez v2, :cond_6

    .line 2162
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->getDeviceFileWriter()Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    .line 2164
    :cond_6
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    long-to-int v5, v4

    invoke-static {v5}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    iput-object v4, v2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    .line 2165
    invoke-static {v3}, Lcom/yanhua/femv2/utils/FileUtils;->getFileByte(Ljava/io/File;)[B

    move-result-object v2

    .line 2166
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iput-object p1, v3, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->md5:[B

    .line 2167
    iget-object v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 2168
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 2169
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    array-length v3, v2

    int-to-long v3, v3

    iput-wide v3, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    .line 2170
    iput-object v0, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileName:[B

    new-array v1, v9, [B

    .line 2171
    fill-array-data v1, :array_0

    const/16 v3, 0x3a

    const/16 v4, 0x3f

    .line 2173
    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    new-array v5, v9, [B

    .line 2174
    fill-array-data v5, :array_1

    new-array v6, v9, [B

    .line 2175
    fill-array-data v6, :array_2

    .line 2177
    invoke-virtual {v4, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    iget-byte v7, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->businessId:B

    invoke-virtual {v1, v7}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v1

    iget-byte v7, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    invoke-virtual {v1, v7}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v1

    int-to-short v3, v3

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    array-length v1, v2

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/16 p1, -0x40

    .line 2178
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    goto/16 :goto_1

    .line 2181
    :cond_7
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v0, 0x7f100252

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p0, v2, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 2111
    :pswitch_3
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    if-nez v0, :cond_8

    .line 2112
    new-instance v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-direct {v0}, Lcom/yanhua/femv2/device/business/DeviceFileReader;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    :cond_8
    new-array v0, v8, [B

    .line 2115
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 2116
    new-instance v1, Ljava/lang/String;

    invoke-static {v6}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 2117
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iput-object v0, v1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileName:Ljava/lang/String;

    .line 2118
    invoke-static {v5}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    .line 2119
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileSize:I

    .line 2120
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    new-array v1, v3, [B

    iput-object v1, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    .line 2121
    iget-object v0, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 2122
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    iput-short v1, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mEncryptType:S

    .line 2123
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    iput-short p1, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileType:S

    .line 2131
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->prepare()Z

    .line 2132
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->businessId:B

    iget-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->rspFor7109(BB)V

    goto/16 :goto_1

    .line 2137
    :pswitch_4
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto/16 :goto_1

    .line 2009
    :pswitch_5
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    .line 2010
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    .line 2011
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    .line 2012
    new-array v5, v3, [B

    .line 2013
    invoke-virtual {p1, v5}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    add-int p1, v2, v3

    mul-int/lit8 v6, p1, 0x64

    int-to-float v6, v6

    int-to-float v8, v0

    div-float/2addr v6, v8

    .line 2015
    iget-object v8, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    iget-object v9, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v10, 0x7f1005e2

    new-array v11, v4, [Ljava/lang/Object;

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    aput-object v6, v11, v1

    invoke-virtual {v9, v10, v11}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const/16 v9, 0x3ea

    invoke-interface {v8, v9, v6, v7}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 2016
    iget-object v6, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {v6, v2, v5, v1, v3}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->write(I[BII)Z

    if-ge p1, v0, :cond_9

    .line 2019
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->businessId:B

    iget-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->rspFor7109(BB)V

    goto/16 :goto_1

    .line 2021
    :cond_9
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v2, 0x7f10017e

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v9, v0, v7}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 2022
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v2, 0x7f10016a

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    .line 2023
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->getFilePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "/"

    .line 2024
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_a

    .line 2025
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v2, v5, :cond_a

    .line 2026
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 2027
    invoke-virtual {v1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    if-eq v0, v3, :cond_a

    .line 2028
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v4

    if-ge v0, v2, :cond_a

    add-int/2addr v0, v4

    .line 2029
    invoke-virtual {v1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "0001"

    .line 2030
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 2031
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f10016b

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    .line 2032
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->getFilePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2036
    :cond_a
    iget-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->businessId:B

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->showTipDialog(Ljava/lang/String;B)V

    goto :goto_1

    .line 2144
    :pswitch_6
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_b

    .line 2145
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->stop()V

    .line 2146
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->businessId:B

    iget-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->send7109Data2Dev(BB)V

    :cond_b
    :goto_1
    :pswitch_7
    return-void

    :pswitch_data_0
    .packed-switch 0x50
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_7
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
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

.method private commandHandler_7109_Hex([B)V
    .locals 13

    .line 1199
    array-length v0, p1

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 1200
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    .line 1201
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    iput-byte v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->businessId:B

    .line 1202
    iget-byte v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->businessId:B

    const/16 v3, -0x7f

    if-eq v2, v3, :cond_29

    const/16 v3, 0x60

    const/4 v4, 0x2

    const/4 v5, 0x4

    const/4 v6, 0x1

    if-eq v2, v3, :cond_2

    if-eq v2, v6, :cond_1

    if-eq v2, v4, :cond_0

    goto/16 :goto_e

    .line 1220
    :cond_0
    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsHexString;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object p1

    .line 1219
    invoke-virtual {p0, v6, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendDeviceDataToJavascript(ILjava/lang/String;)V

    goto/16 :goto_e

    :cond_1
    new-array p1, v5, [B

    .line 1205
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1206
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->checkPin()V

    .line 1207
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    if-eqz p1, :cond_29

    .line 1208
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {p1, v6}, Lcom/yanhua/femv2/presenter/HexPresenter;->setReadWriteTag(I)V

    goto/16 :goto_e

    .line 1238
    :cond_2
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    iput-byte v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    .line 1239
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    .line 1240
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v3

    const/4 v7, 0x3

    const/4 v8, 0x0

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_e

    .line 1892
    :pswitch_0
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->closeProcessTipDialog()V

    new-array p1, v5, [B

    .line 1909
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1910
    invoke-static {p1, v1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object p1

    .line 1911
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v2}, Lcom/yanhua/femv2/presenter/HexPresenter;->getTipModeMap()Ljava/util/Map;

    move-result-object v2

    .line 1912
    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/mode/TipMode;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/TipMode;->getName()Ljava/lang/String;

    move-result-object p1

    .line 1913
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v4

    if-lez v4, :cond_3

    .line 1917
    new-array v7, v4, [Ljava/lang/String;

    .line 1918
    new-array v9, v4, [Ljava/lang/String;

    const/4 v10, 0x0

    :goto_0
    if-ge v10, v4, :cond_4

    new-array v11, v5, [B

    .line 1921
    invoke-virtual {v0, v11}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1922
    invoke-static {v11, v1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v7, v10

    .line 1923
    aget-object v11, v7, v10

    invoke-interface {v2, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/yanhua/femv2/device/mode/TipMode;

    invoke-virtual {v11}, Lcom/yanhua/femv2/device/mode/TipMode;->getName()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v9, v10

    .line 1924
    aget-object v11, v9, v10

    const-string v12, "Supid"

    invoke-static {v12, v11}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_3
    move-object v9, v8

    .line 1929
    :cond_4
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v7

    .line 1930
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v10

    if-ne v7, v6, :cond_5

    sub-int/2addr v3, v5

    sub-int/2addr v3, v6

    mul-int/lit8 v4, v4, 0x4

    sub-int/2addr v3, v4

    sub-int/2addr v3, v6

    sub-int/2addr v3, v6

    if-lez v3, :cond_5

    .line 1935
    new-array v8, v10, [Ljava/lang/String;

    const/4 v3, 0x0

    .line 1937
    :goto_1
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v4

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v7

    if-ge v4, v7, :cond_5

    new-array v4, v5, [B

    .line 1939
    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1940
    invoke-static {v4, v1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object v4

    .line 1941
    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/yanhua/femv2/device/mode/TipMode;

    invoke-virtual {v4}, Lcom/yanhua/femv2/device/mode/TipMode;->getName()Ljava/lang/String;

    move-result-object v4

    .line 1942
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v7

    .line 1943
    new-array v7, v7, [B

    .line 1944
    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1945
    invoke-static {v7, v1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object v7

    .line 1946
    invoke-static {v7}, Lcom/yanhua/femv2/utils/HexParse;->convertHexToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v10, ""

    .line 1947
    invoke-static {v10, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1948
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v8, v3

    add-int/2addr v3, v6

    goto :goto_1

    .line 1953
    :cond_5
    invoke-direct {p0, p1, v8, v9}, Lcom/yanhua/femv2/device/business/FlowBusiness;->showVersionDialog(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    goto/16 :goto_e

    .line 1776
    :pswitch_1
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->closeProcessTipDialog()V

    .line 1778
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    packed-switch p1, :pswitch_data_1

    goto/16 :goto_e

    .line 1869
    :pswitch_2
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x1

    :goto_2
    const/16 v2, 0x9

    if-ge v1, v2, :cond_7

    .line 1871
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    if-ne v2, v6, :cond_6

    .line 1873
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    invoke-interface {p1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 1877
    :cond_7
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    instance-of v0, v0, Lcom/yanhua/femv2/activity/HexEditorActivity;

    if-eqz v0, :cond_29

    .line 1879
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    const v1, -0xffffffd

    invoke-interface {v0, v1, v8, p1}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    goto/16 :goto_e

    .line 1827
    :pswitch_3
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    .line 1828
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 1829
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v3, v1, 0x64

    .line 1830
    div-int/2addr v3, p1

    .line 1832
    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHandler:Landroid/os/Handler;

    new-instance v5, Lcom/yanhua/femv2/device/business/FlowBusiness$8;

    invoke-direct {v5, p0, v3}, Lcom/yanhua/femv2/device/business/FlowBusiness$8;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness;I)V

    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1843
    new-array v2, v2, [B

    .line 1844
    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1845
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mScrHexBuffer:Lbuffer/IoBuffer;

    invoke-virtual {v0, v2}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    if-ge v1, p1, :cond_8

    .line 1848
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->businessId:B

    iget-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->rspFor7109(BB)V

    goto/16 :goto_e

    .line 1851
    :cond_8
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/yanhua/femv2/device/business/FlowBusiness$9;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/device/business/FlowBusiness$9;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1858
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mScrHexBuffer:Lbuffer/IoBuffer;

    invoke-virtual {p1}, Lbuffer/IoBuffer;->array()[B

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/HexParse;->parseFile([B)Ljava/util/List;

    .line 1859
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    instance-of p1, p1, Lcom/yanhua/femv2/activity/HexEditorActivity;

    goto/16 :goto_e

    .line 1812
    :pswitch_4
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    .line 1813
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f100136

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->showFunction9Dialog(Ljava/lang/String;I)V

    goto/16 :goto_e

    .line 1802
    :pswitch_5
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v0, 0x7f100416

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->showFunction9Dialog(Ljava/lang/String;I)V

    .line 1803
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFillHexBuffer:Lbuffer/IoBuffer;

    if-eqz p1, :cond_29

    .line 1804
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isDevApplayHexData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1805
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFillHexBuffer:Lbuffer/IoBuffer;

    invoke-virtual {p1, v1}, Lbuffer/IoBuffer;->position(I)Lbuffer/IoBuffer;

    .line 1806
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->businessId:B

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendHexData2Dev(B)V

    goto/16 :goto_e

    .line 1782
    :pswitch_6
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isDevApplayHexData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 1783
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->businessId:B

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendHexData2Dev(B)V

    .line 1785
    :cond_9
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isEraseHexData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_29

    .line 1786
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isEraseHexData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1787
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->readHexData()V

    goto/16 :goto_e

    :pswitch_7
    new-array p1, v5, [B

    .line 1763
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1764
    invoke-static {p1, v1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object p1

    .line 1765
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->getTipModeMap()Ljava/util/Map;

    move-result-object v0

    .line 1766
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/mode/TipMode;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/TipMode;->getName()Ljava/lang/String;

    move-result-object p1

    .line 1767
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowBusiness$7;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness$7;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_e

    .line 1711
    :pswitch_8
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->closeProcessTipDialog()V

    .line 1726
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    const/16 v2, 0xff

    and-int/2addr p1, v2

    if-nez p1, :cond_b

    new-array p1, v5, [B

    .line 1730
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1731
    invoke-static {p1, v1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1732
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f100283

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 1733
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v1}, Lcom/yanhua/femv2/presenter/HexPresenter;->getTipModeMap()Ljava/util/Map;

    move-result-object v1

    .line 1734
    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/mode/TipMode;

    if-eqz p1, :cond_a

    .line 1736
    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/TipMode;->getName()Ljava/lang/String;

    move-result-object p1

    .line 1737
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->showFunction9Dialog(Ljava/lang/String;)V

    goto/16 :goto_e

    .line 1739
    :cond_a
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->showFunction9Dialog(Ljava/lang/String;)V

    goto/16 :goto_e

    :cond_b
    if-ne p1, v6, :cond_c

    new-array p1, v5, [B

    .line 1744
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1745
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    .line 1746
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->setFunction9DialogProcess(B)V

    goto/16 :goto_e

    :cond_c
    if-ne p1, v4, :cond_d

    goto/16 :goto_e

    :cond_d
    if-ne p1, v2, :cond_29

    .line 1751
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/yanhua/femv2/device/business/FlowBusiness$6;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/device/business/FlowBusiness$6;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_e

    .line 1700
    :pswitch_9
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->closeProcessTipDialog()V

    .line 1702
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    goto/16 :goto_e

    .line 1588
    :pswitch_a
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->closeProcessTipDialog()V

    new-array p1, v5, [B

    .line 1617
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1618
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    if-lez v2, :cond_e

    .line 1620
    invoke-static {p1, v1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    .line 1621
    new-array p1, v2, [Ljava/lang/String;

    const/4 v8, 0x0

    :goto_3
    if-ge v8, v2, :cond_e

    new-array v9, v5, [B

    .line 1624
    invoke-virtual {v0, v9}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1625
    invoke-static {v9, v1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v9

    aput-object v9, p1, v8

    .line 1626
    iget-object v9, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v9}, Lcom/yanhua/femv2/presenter/HexPresenter;->getTipModeMap()Ljava/util/Map;

    move-result-object v9

    .line 1627
    aget-object v10, p1, v8

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/yanhua/femv2/device/mode/TipMode;

    invoke-virtual {v9}, Lcom/yanhua/femv2/device/mode/TipMode;->getName()Ljava/lang/String;

    move-result-object v9

    .line 1628
    sget-object v10, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v10, v9}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 1632
    :cond_e
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    .line 1633
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v8

    .line 1634
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v9

    if-ne p1, v6, :cond_10

    if-lez v8, :cond_f

    mul-int/lit8 p1, v8, 0x4

    .line 1638
    invoke-static {p1}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object p1

    .line 1639
    invoke-static {v8}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v4

    :goto_4
    if-ge v1, v8, :cond_f

    .line 1641
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v7

    invoke-virtual {p1, v7}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 1642
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v7

    invoke-virtual {v4, v7}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_f
    sub-int/2addr v3, v5

    sub-int/2addr v3, v6

    mul-int/lit8 v2, v2, 0x4

    sub-int/2addr v3, v2

    sub-int/2addr v3, v6

    sub-int/2addr v3, v6

    sub-int/2addr v3, v6

    mul-int/lit8 v8, v8, 0x5

    sub-int/2addr v3, v8

    if-lez v3, :cond_29

    .line 1648
    new-array p1, v3, [B

    .line 1649
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    goto/16 :goto_e

    :cond_10
    if-ne p1, v4, :cond_11

    sub-int/2addr v3, v5

    sub-int/2addr v3, v6

    mul-int/lit8 v2, v2, 0x4

    sub-int/2addr v3, v2

    sub-int/2addr v3, v6

    sub-int/2addr v3, v6

    sub-int/2addr v3, v6

    add-int/lit8 v3, v3, -0x8

    if-lez v3, :cond_29

    .line 1658
    new-array p1, v3, [B

    .line 1659
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    goto/16 :goto_e

    :cond_11
    if-ne p1, v7, :cond_12

    new-array p1, v5, [B

    .line 1665
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    sub-int/2addr v3, v5

    sub-int/2addr v3, v6

    mul-int/lit8 v2, v2, 0x4

    sub-int/2addr v3, v2

    sub-int/2addr v3, v6

    sub-int/2addr v3, v6

    sub-int/2addr v3, v6

    sub-int/2addr v3, v5

    if-lez v3, :cond_29

    .line 1669
    new-array p1, v3, [B

    .line 1670
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    goto/16 :goto_e

    :cond_12
    if-ne p1, v5, :cond_29

    if-lez v8, :cond_13

    mul-int/lit8 p1, v8, 0x4

    .line 1675
    invoke-static {p1}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object p1

    .line 1676
    invoke-static {v8}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v4

    const/4 v7, 0x0

    :goto_5
    if-ge v7, v8, :cond_13

    .line 1678
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v10

    invoke-virtual {p1, v10}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 1679
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v10

    invoke-virtual {v4, v10}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    :cond_13
    if-lez v9, :cond_14

    mul-int/lit8 p1, v9, 0x4

    .line 1684
    invoke-static {p1}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object p1

    :goto_6
    if-ge v1, v9, :cond_14

    .line 1686
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    invoke-virtual {p1, v4}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_14
    sub-int/2addr v3, v5

    sub-int/2addr v3, v6

    mul-int/lit8 v2, v2, 0x4

    sub-int/2addr v3, v2

    sub-int/2addr v3, v6

    sub-int/2addr v3, v6

    sub-int/2addr v3, v6

    mul-int/lit8 v8, v8, 0x5

    sub-int/2addr v3, v8

    mul-int/lit8 v9, v9, 0x4

    sub-int/2addr v3, v9

    if-lez v3, :cond_29

    .line 1692
    new-array p1, v3, [B

    .line 1693
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    goto/16 :goto_e

    .line 1522
    :pswitch_b
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->closeProcessTipDialog()V

    .line 1540
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    if-lez p1, :cond_15

    mul-int/lit8 v2, p1, 0x4

    .line 1542
    invoke-static {v2}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v2

    const/4 v8, 0x0

    :goto_7
    if-ge v8, p1, :cond_15

    .line 1544
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v9

    invoke-virtual {v2, v9}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    add-int/lit8 v8, v8, 0x1

    goto :goto_7

    .line 1549
    :cond_15
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    .line 1550
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v8

    if-ne v2, v6, :cond_17

    if-lez v8, :cond_16

    mul-int/lit8 v2, p1, 0x4

    .line 1553
    invoke-static {v2}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v2

    :goto_8
    if-ge v1, v8, :cond_16

    .line 1555
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v4

    invoke-virtual {v2, v4}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_16
    sub-int/2addr v3, v6

    mul-int/lit8 p1, p1, 0x4

    sub-int/2addr v3, p1

    sub-int/2addr v3, v6

    sub-int/2addr v3, v6

    sub-int/2addr v3, p1

    if-lez v3, :cond_29

    .line 1560
    new-array p1, v3, [B

    .line 1561
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    goto/16 :goto_e

    :cond_17
    if-ne v2, v4, :cond_18

    new-array v1, v5, [B

    new-array v2, v5, [B

    .line 1567
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1568
    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    sub-int/2addr v3, v6

    mul-int/lit8 p1, p1, 0x4

    sub-int/2addr v3, p1

    sub-int/2addr v3, v6

    sub-int/2addr v3, v6

    add-int/lit8 v3, v3, -0x8

    if-lez v3, :cond_29

    .line 1571
    new-array p1, v3, [B

    .line 1572
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    goto/16 :goto_e

    :cond_18
    if-ne v2, v7, :cond_29

    new-array v1, v5, [B

    .line 1576
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    sub-int/2addr v3, v6

    mul-int/lit8 p1, p1, 0x4

    sub-int/2addr v3, p1

    sub-int/2addr v3, v6

    sub-int/2addr v3, v6

    sub-int/2addr v3, v5

    if-lez v3, :cond_29

    .line 1579
    new-array p1, v3, [B

    .line 1580
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    goto/16 :goto_e

    .line 1390
    :pswitch_c
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->closeProcessTipDialog()V

    .line 1392
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    const-string v2, "upload"

    const-string v3, "US-ASCII"

    const/16 v5, 0x20

    packed-switch p1, :pswitch_data_2

    goto/16 :goto_e

    .line 1482
    :pswitch_d
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1483
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    new-array p1, v5, [B

    .line 1485
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1486
    new-instance v0, Ljava/lang/String;

    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v3

    invoke-direct {v0, p1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1487
    new-instance v3, Ljava/io/File;

    new-array v5, v4, [Ljava/lang/String;

    invoke-static {v2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v5, v1

    aput-object v0, v5, v6

    invoke-static {v5}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1489
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 1490
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5(Ljava/lang/String;)[B

    move-result-object v0

    .line 1491
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    if-nez v2, :cond_19

    .line 1492
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->getDeviceFileWriter()Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    .line 1494
    :cond_19
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v5

    long-to-int v6, v5

    invoke-static {v6}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    iput-object v5, v2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    .line 1495
    invoke-static {v3}, Lcom/yanhua/femv2/utils/FileUtils;->getFileByte(Ljava/io/File;)[B

    move-result-object v2

    .line 1496
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iput-object v0, v3, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->md5:[B

    .line 1497
    iget-object v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 1498
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 1499
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    array-length v3, v2

    int-to-long v5, v3

    iput-wide v5, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    .line 1500
    iput-object p1, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileName:[B

    new-array v1, v4, [B

    .line 1501
    fill-array-data v1, :array_0

    const/16 v3, 0x3a

    const/16 v5, 0x3f

    .line 1503
    invoke-static {v5}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    new-array v6, v4, [B

    .line 1504
    fill-array-data v6, :array_1

    new-array v7, v4, [B

    .line 1505
    fill-array-data v7, :array_2

    .line 1507
    invoke-virtual {v5, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    iget-byte v8, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->businessId:B

    invoke-virtual {v1, v8}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v1

    iget-byte v8, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    invoke-virtual {v1, v8}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v1

    int-to-short v3, v3

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    array-length v1, v2

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v7}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/16 p1, -0x40

    .line 1508
    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    goto/16 :goto_e

    :cond_1a
    const/16 p1, 0x3ef

    .line 1511
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f100252

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {p0, p1, v0, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_e

    .line 1458
    :pswitch_e
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    if-nez p1, :cond_1b

    .line 1459
    new-instance p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-direct {p1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    :cond_1b
    new-array p1, v5, [B

    .line 1462
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1463
    new-instance v1, Ljava/lang/String;

    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v3

    invoke-direct {v1, p1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1464
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iput-object p1, v1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileName:Ljava/lang/String;

    .line 1465
    invoke-static {v2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    .line 1466
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    iput v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileSize:I

    .line 1467
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    const/16 v1, 0x10

    new-array v1, v1, [B

    iput-object v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    .line 1468
    iget-object p1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1469
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    iput-short v1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mEncryptType:S

    .line 1470
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    iput-short v0, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileType:S

    .line 1474
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->prepare()Z

    .line 1475
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->businessId:B

    iget-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->rspFor7109(BB)V

    goto/16 :goto_e

    .line 1449
    :pswitch_f
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 1451
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->loadFile()V

    goto/16 :goto_e

    .line 1417
    :pswitch_10
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    .line 1418
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    .line 1419
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    .line 1420
    new-array v4, v3, [B

    .line 1421
    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    add-int v0, v2, v3

    mul-int/lit8 v5, v0, 0x64

    int-to-float v5, v5

    int-to-float v7, p1

    div-float/2addr v5, v7

    .line 1423
    iget-object v7, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    iget-object v9, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v10, 0x7f1005e2

    new-array v11, v6, [Ljava/lang/Object;

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    aput-object v5, v11, v1

    invoke-virtual {v9, v10, v11}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const/16 v9, 0x3ea

    invoke-interface {v7, v9, v5, v8}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 1425
    iget-object v5, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {v5, v2, v4, v1, v3}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->write(I[BII)Z

    if-ge v0, p1, :cond_1c

    .line 1428
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->businessId:B

    iget-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->rspFor7109(BB)V

    goto/16 :goto_e

    .line 1430
    :cond_1c
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v2, 0x7f10017e

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v9, v0, v8}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 1431
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v2, 0x7f10016a

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    .line 1432
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->getFilePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "/"

    .line 1433
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1d

    .line 1434
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_1d

    .line 1435
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 1436
    invoke-virtual {v1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    if-eq v0, v3, :cond_1d

    .line 1437
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v6

    if-ge v0, v2, :cond_1d

    add-int/2addr v0, v6

    .line 1438
    invoke-virtual {v1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "0001"

    .line 1439
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 1440
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f10016b

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    .line 1441
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->getFilePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1445
    :cond_1d
    iget-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->businessId:B

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->showTipDialog(Ljava/lang/String;B)V

    goto/16 :goto_e

    .line 1407
    :pswitch_11
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_29

    .line 1408
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->businessId:B

    iget-byte v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->send7109Data2Dev(BB)V

    goto/16 :goto_e

    .line 1337
    :pswitch_12
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    .line 1338
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    if-ne p1, v6, :cond_22

    if-lez v2, :cond_20

    .line 1343
    new-array p1, v2, [Ljava/lang/String;

    const/4 v4, 0x0

    :goto_9
    if-ge v4, v2, :cond_1f

    new-array v7, v5, [B

    .line 1346
    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1347
    invoke-static {v7, v1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1348
    iget-object v9, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v9}, Lcom/yanhua/femv2/presenter/HexPresenter;->getTipModeMap()Ljava/util/Map;

    move-result-object v9

    invoke-interface {v9, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/yanhua/femv2/device/mode/TipMode;

    if-eqz v7, :cond_1e

    .line 1350
    invoke-virtual {v7}, Lcom/yanhua/femv2/device/mode/TipMode;->getName()Ljava/lang/String;

    move-result-object v7

    .line 1351
    aput-object v7, p1, v4

    :cond_1e
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    :cond_1f
    sub-int/2addr v3, v6

    sub-int/2addr v3, v6

    mul-int/lit8 v2, v2, 0x4

    sub-int/2addr v3, v2

    if-lez v3, :cond_21

    .line 1358
    new-array v2, v3, [B

    .line 1359
    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1360
    invoke-static {v2, v1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object v0

    const-string v2, "00"

    .line 1361
    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 1362
    :goto_a
    array-length v0, v8

    if-ge v1, v0, :cond_21

    .line 1363
    aget-object v0, v8, v1

    invoke-static {v0}, Lcom/yanhua/femv2/utils/HexParse;->convertHexToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v8, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_20
    move-object p1, v8

    .line 1367
    :cond_21
    invoke-direct {p0, p1, v8}, Lcom/yanhua/femv2/device/business/FlowBusiness;->showFunction4Dialog([Ljava/lang/String;[Ljava/lang/String;)V

    goto/16 :goto_e

    :cond_22
    if-ne p1, v4, :cond_23

    new-array p1, v5, [B

    new-array v1, v5, [B

    .line 1371
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1372
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    sub-int/2addr v3, v6

    sub-int/2addr v3, v6

    add-int/lit8 v3, v3, -0x8

    if-lez v3, :cond_29

    .line 1375
    new-array p1, v3, [B

    .line 1376
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    goto/16 :goto_e

    :cond_23
    if-ne p1, v7, :cond_29

    new-array p1, v5, [B

    .line 1380
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    sub-int/2addr v3, v6

    sub-int/2addr v3, v6

    sub-int/2addr v3, v5

    if-lez v3, :cond_29

    .line 1383
    new-array p1, v3, [B

    .line 1384
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    goto/16 :goto_e

    .line 1280
    :pswitch_13
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->closeProcessTipDialog()V

    .line 1292
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result p1

    .line 1293
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    if-ne p1, v6, :cond_25

    if-lez v2, :cond_27

    .line 1297
    new-array p1, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v2, :cond_27

    new-array v4, v5, [B

    .line 1300
    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1301
    invoke-static {v4, v1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1302
    iget-object v6, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v6}, Lcom/yanhua/femv2/presenter/HexPresenter;->getTipModeMap()Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/yanhua/femv2/device/mode/TipMode;

    if-eqz v4, :cond_24

    .line 1304
    invoke-virtual {v4}, Lcom/yanhua/femv2/device/mode/TipMode;->getName()Ljava/lang/String;

    move-result-object v4

    .line 1305
    aput-object v4, p1, v3

    :cond_24
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_25
    if-ne p1, v4, :cond_26

    new-array p1, v5, [B

    new-array v1, v5, [B

    .line 1312
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1313
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    goto :goto_c

    :cond_26
    if-ne p1, v7, :cond_27

    new-array p1, v5, [B

    .line 1316
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1318
    :cond_27
    :goto_c
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->showFunction3Dialog()V

    goto :goto_e

    .line 1250
    :pswitch_14
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->closeProcessTipDialog()V

    new-array p1, v5, [B

    .line 1256
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1257
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->get()B

    move-result v2

    if-lez v2, :cond_29

    .line 1259
    invoke-static {p1, v1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object p1

    .line 1260
    new-array v3, v2, [Ljava/lang/String;

    const/4 v4, 0x0

    :goto_d
    if-ge v4, v2, :cond_28

    new-array v6, v5, [B

    .line 1263
    invoke-virtual {v0, v6}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 1264
    invoke-static {v6, v1}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([BZ)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v4

    .line 1265
    aget-object v6, v3, v4

    const-string v7, "Supid"

    invoke-static {v7, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    .line 1267
    :cond_28
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowBusiness$5;

    invoke-direct {v1, p0, p1, v3}, Lcom/yanhua/femv2/device/business/FlowBusiness$5;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness;Ljava/lang/String;[Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_e

    .line 1243
    :pswitch_15
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->closeProcessTipDialog()V

    .line 1246
    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsHexString;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object p1

    .line 1245
    invoke-virtual {p0, v6, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendDeviceDataToJavascript(ILjava/lang/String;)V

    :cond_29
    :goto_e
    :pswitch_16
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_15
        :pswitch_14
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_6
        :pswitch_16
        :pswitch_16
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_16
        :pswitch_e
        :pswitch_e
        :pswitch_d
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

.method private completed_package([BI)Z
    .locals 2

    .line 2353
    array-length v0, p1

    if-ge v0, p2, :cond_0

    const/16 p2, 0x3ef

    .line 2354
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f100161

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {p0, p2, v0, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    const/16 p2, 0x13

    .line 2356
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/business/FlowBusiness;->failureResponse2([BB)V

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method private connect()V
    .locals 0

    return-void
.end method

.method private deviceReqData(Ljava/io/File;)V
    .locals 9

    .line 3072
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    .line 3073
    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "-"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3074
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5(Ljava/lang/String;)[B

    move-result-object v1

    .line 3075
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->getDeviceFileWriter()Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    move-result-object v2

    .line 3076
    iput-object v1, v2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->md5:[B

    .line 3077
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v3

    long-to-int v4, v3

    invoke-static {v4}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    iput-object v3, v2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    .line 3078
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->getFileByte(Ljava/io/File;)[B

    move-result-object p1

    .line 3079
    iget-object v3, v2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {v3, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 3080
    iget-object v3, v2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 3081
    array-length v3, p1

    int-to-long v5, v3

    iput-wide v5, v2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    new-array v3, v4, [B

    :try_start_0
    const-string v4, "UTF-8"

    .line 3084
    invoke-virtual {v0, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 3086
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    .line 3088
    :goto_0
    iput-object v3, v2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileName:[B

    const/4 v0, 0x2

    new-array v2, v0, [B

    .line 3089
    fill-array-data v2, :array_0

    const/16 v4, 0x3a

    const/16 v5, 0x3f

    .line 3091
    invoke-static {v5}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v5

    new-array v6, v0, [B

    .line 3092
    fill-array-data v6, :array_1

    new-array v7, v0, [B

    .line 3093
    fill-array-data v7, :array_2

    .line 3094
    invoke-virtual {v5, v2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-byte v8, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->businessId:B

    invoke-virtual {v2, v8}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-byte v8, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    invoke-virtual {v2, v8}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    int-to-short v4, v4

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    array-length p1, p1

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v7}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 3095
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object p1

    const/16 v0, -0x40

    invoke-virtual {v5}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V

    return-void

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

.method private downloadFromSrvFinish(Ljava/lang/String;[B)V
    .locals 4

    const/4 v0, 0x0

    .line 591
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDownloading:Z

    const/4 v1, 0x2

    .line 592
    invoke-direct {p0, p2, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->successResponse([BI)V

    const/4 p2, 0x1

    .line 593
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v3, p2, [Ljava/lang/Object;

    aput-object p1, v3, v0

    const p1, 0x7f100214

    invoke-virtual {p0, p1, v3}, Lcom/yanhua/femv2/device/business/FlowBusiness;->text(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppResultToJavascript(Ljava/lang/String;)V

    const/4 p1, 0x3

    new-array p1, p1, [Ljava/lang/Object;

    aput-object v2, p1, v0

    aput-object v2, p1, p2

    .line 594
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, p1, v1

    const p2, 0x7f100215

    invoke-virtual {p0, p2, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->text(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppStatusToJavascript(Ljava/lang/String;)V

    return-void
.end method

.method private failureResponse([B)V
    .locals 2

    const/4 v0, 0x6

    .line 2369
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/16 v1, 0x7f

    .line 2370
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 2371
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 2372
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 p1, 0x1e

    .line 2373
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 2374
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 2376
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    const/16 v0, -0x40

    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    return-void
.end method

.method private failureResponse([BB)V
    .locals 2

    const/4 v0, 0x6

    .line 2387
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/16 v1, 0x7f

    .line 2388
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 2389
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 2390
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 p1, 0x1e

    .line 2391
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 2392
    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 2393
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 2395
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    const/16 p2, -0x40

    invoke-virtual {p0, p2, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    return-void
.end method

.method private failureResponse2([BB)V
    .locals 4

    const/4 v0, 0x6

    .line 2406
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/16 v1, 0x7f

    .line 2407
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    const/4 v3, 0x2

    .line 2408
    invoke-virtual {v0, p1, v2, v3}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 2409
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 p1, 0x1e

    .line 2410
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 2411
    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 2412
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 2414
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    const/16 p2, -0x40

    invoke-virtual {p0, p2, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    return-void
.end method

.method private getTipData()V
    .locals 0

    return-void
.end method

.method private getTipDataFromServer()V
    .locals 4

    .line 2604
    :try_start_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "ServerType"

    const-string v2, "1011"

    .line 2605
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2606
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "key"

    const-string v3, "ANTISTEEL_TIP"

    .line 2607
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "cartype"

    const-string v3, "DBTable/ATmatch/bmw/FEM_BDC"

    .line 2608
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "DataType"

    .line 2609
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2610
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "filename"

    const-string v3, "tips.txt"

    .line 2611
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "DataPack"

    .line 2612
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "UTF-8"

    invoke-virtual {v1, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    const/4 v3, 0x0

    invoke-static {v1, v3}, Lcom/loopj/android/http/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2613
    new-instance v1, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v1, v0}, Lcom/loopj/android/http/RequestParams;-><init>(Ljava/util/Map;)V

    .line 2614
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/yanhua/femv2/device/business/FlowBusiness$12;

    invoke-direct {v2, p0, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness$12;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness;Lcom/loopj/android/http/RequestParams;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2665
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private loadFile()V
    .locals 7

    .line 2915
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mLoadFileDialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 2916
    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    .line 2917
    iput-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mLoadFileDialog:Landroid/app/Dialog;

    .line 2919
    :cond_0
    new-instance v0, Landroid/app/Dialog;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v3, 0x7f1100ca

    invoke-direct {v0, v2, v3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mLoadFileDialog:Landroid/app/Dialog;

    .line 2920
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0c00a3

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f09006f

    .line 2921
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    const v2, 0x7f0900be

    .line 2922
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const v3, 0x7f090156

    .line 2923
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ListView;

    const v4, 0x7f0900ca

    .line 2924
    invoke-virtual {v0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    .line 2925
    new-instance v5, Lcom/yanhua/femv2/device/business/FlowBusiness$18;

    invoke-direct {v5, p0}, Lcom/yanhua/femv2/device/business/FlowBusiness$18;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2932
    new-instance v4, Lcom/yanhua/femv2/device/business/FlowBusiness$19;

    invoke-direct {v4, p0, v2}, Lcom/yanhua/femv2/device/business/FlowBusiness$19;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness;Landroid/widget/TextView;)V

    invoke-virtual {v1, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2968
    new-instance v1, Lcom/yanhua/femv2/device/business/FlowBusiness$20;

    invoke-direct {v1, p0, v2}, Lcom/yanhua/femv2/device/business/FlowBusiness$20;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness;Landroid/widget/TextView;)V

    invoke-virtual {v3, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    const-string v1, "upload"

    .line 3001
    invoke-static {v1}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3002
    invoke-static {v1}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileManageUtil;->lists(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 3003
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 3004
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    .line 3005
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, ".bin"

    .line 3006
    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 3007
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3010
    :cond_2
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mLoadingFileAdapter:Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    if-nez v1, :cond_3

    .line 3011
    new-instance v1, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    invoke-direct {v1, v4}, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mLoadingFileAdapter:Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    .line 3013
    :cond_3
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mLoadingFileAdapter:Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/adapter/LoadingFileAdapter;->setData(Ljava/util/List;)V

    .line 3014
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mLoadingFileAdapter:Lcom/yanhua/femv2/adapter/LoadingFileAdapter;

    invoke-virtual {v3, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 3017
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mLoadFileDialog:Landroid/app/Dialog;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 3018
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mLoadFileDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, -0x1

    .line 3019
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v1, -0x2

    .line 3020
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 3021
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mLoadFileDialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 3022
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mLoadFileDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private processDownload_2108([B)V
    .locals 13

    const/16 v0, 0x3a

    .line 480
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->completed_package([BI)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 484
    :cond_0
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDownloading:Z

    if-eqz v0, :cond_1

    const/16 v0, 0x23

    .line 486
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->failureResponse([BB)V

    .line 487
    sget-object p1, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_FILE_DOWNLOADING:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->device_exception(Lcom/yanhua/femv2/device/business/Business$CommunicationCode;)V

    return-void

    .line 491
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    monitor-enter v0

    .line 492
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    sget-object v2, Lcom/yanhua/femv2/device/business/Business$DeviceState;->TRANS_FILE_DATA:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    if-ne v1, v2, :cond_2

    .line 493
    sget-object p1, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_FILE_TRANSLATING:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->device_exception(Lcom/yanhua/femv2/device/business/Business$CommunicationCode;)V

    .line 494
    monitor-exit v0

    return-void

    .line 496
    :cond_2
    sget-object v1, Lcom/yanhua/femv2/device/business/Business$DeviceState;->TRANS_FILE_INFO:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    iput-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    .line 497
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x3

    .line 499
    iput v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFilesTransMode:I

    .line 502
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x2

    .line 503
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/16 v2, 0x20

    new-array v2, v2, [B

    .line 505
    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 506
    new-instance v3, Ljava/lang/String;

    const-string v4, "US-ASCII"

    invoke-static {v4}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 507
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    const/16 v4, 0x10

    new-array v4, v4, [B

    .line 509
    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 510
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v5

    .line 511
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v0

    const/16 v6, 0x70

    .line 517
    :try_start_1
    invoke-static {}, Lcom/yanhua/femv2/net/http/SaveUserFileMap;->wrap()Lcom/yanhua/femv2/net/http/SaveUserFileMap;

    move-result-object v7

    invoke-virtual {v7, v2}, Lcom/yanhua/femv2/net/http/SaveUserFileMap;->get(Ljava/lang/String;)Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$SaveFileInfo;

    move-result-object v7

    .line 518
    invoke-static {v7}, Lcom/yanhua/femv2/utils/Check;->isNull(Ljava/lang/Object;)Z

    move-result v8

    const/4 v9, 0x0

    if-nez v8, :cond_4

    .line 519
    iget-object v2, v7, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$SaveFileInfo;->filePath:Ljava/lang/String;

    invoke-static {v2}, Lorg/apache/commons/io/FilenameUtils;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 520
    new-instance v8, Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-direct {v8}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;-><init>()V

    iput-object v8, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    .line 521
    iget-object v8, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v7, v7, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$SaveFileInfo;->filePath:Ljava/lang/String;

    iput-object v7, v8, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFilePath:Ljava/lang/String;

    .line 522
    iget-object v7, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {v7}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->prepare()Z

    move-result v7

    if-eqz v7, :cond_3

    int-to-long v7, v3

    .line 524
    iget-object v10, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-wide v10, v10, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    cmp-long v12, v7, v10

    if-nez v12, :cond_4

    .line 525
    iget-object v7, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {v7}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->fileMD5()[B

    move-result-object v7

    .line 526
    invoke-static {v4, v7}, Lcom/yanhua/femv2/utils/ToolsMD5;->compare([B[B)Z

    move-result v4

    goto :goto_0

    .line 529
    :cond_3
    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {v4}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->finish()V

    :cond_4
    const/4 v4, 0x0

    :goto_0
    if-eqz v4, :cond_5

    .line 533
    invoke-direct {p0, v2, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->downloadFromSrvFinish(Ljava/lang/String;[B)V

    goto/16 :goto_1

    :cond_5
    if-eqz v3, :cond_7

    .line 535
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_7

    new-array v4, v1, [Ljava/lang/String;

    const-string v7, "download"

    .line 537
    invoke-static {v7}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v4, v9

    const/4 v7, 0x1

    aput-object v2, v4, v7

    invoke-static {v4}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 538
    new-instance v8, Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-direct {v8}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;-><init>()V

    iput-object v8, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    .line 539
    iget-object v8, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iput-object v4, v8, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFilePath:Ljava/lang/String;

    .line 540
    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {v4}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->prepare()Z

    move-result v4

    if-eqz v4, :cond_6

    .line 542
    invoke-direct {p0, v2, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->downloadFromSrvFinish(Ljava/lang/String;[B)V

    goto :goto_1

    .line 545
    :cond_6
    iput-boolean v7, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDownloading:Z

    const v4, 0x7f100142

    new-array v8, v7, [Ljava/lang/Object;

    aput-object v2, v8, v9

    .line 546
    invoke-virtual {p0, v4, v8}, Lcom/yanhua/femv2/device/business/FlowBusiness;->text(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppResultToJavascript(Ljava/lang/String;)V

    new-array v1, v1, [B

    const/16 v4, 0x21

    aput-byte v4, v1, v9

    const/16 v4, 0x8

    aput-byte v4, v1, v7

    const/16 v4, 0x78

    .line 549
    invoke-direct {p0, v1, v4}, Lcom/yanhua/femv2/device/business/FlowBusiness;->failureResponse([BB)V

    .line 550
    new-instance v1, Lcom/yanhua/femv2/net/http/FileDownloader;

    new-instance v4, Lcom/yanhua/femv2/device/business/FlowBusiness$2;

    invoke-direct {v4, p0}, Lcom/yanhua/femv2/device/business/FlowBusiness$2;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness;)V

    invoke-direct {v1, v4}, Lcom/yanhua/femv2/net/http/FileDownloader;-><init>(Lcom/yanhua/femv2/net/http/FileDownloader$IDownloadCallback;)V

    iput-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFileDownloader:Lcom/yanhua/femv2/net/http/FileDownloader;

    .line 563
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 564
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "|"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 565
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 567
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFileDownloader:Lcom/yanhua/femv2/net/http/FileDownloader;

    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getCCDP2server()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/yanhua/femv2/net/http/FileDownloader;->download(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 573
    :cond_7
    invoke-direct {p0, p1, v6}, Lcom/yanhua/femv2/device/business/FlowBusiness;->failureResponse([BB)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    const v0, 0x7f100144

    .line 578
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->text(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppResultToJavascript(Ljava/lang/String;)V

    .line 582
    invoke-direct {p0, p1, v6}, Lcom/yanhua/femv2/device/business/FlowBusiness;->failureResponse([BB)V

    :goto_1
    return-void

    :catchall_0
    move-exception p1

    .line 497
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method private processDownload_2203([B)V
    .locals 8

    const/16 v0, 0x8

    .line 821
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->completed_package([BI)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 824
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    monitor-enter v0

    .line 825
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    sget-object v2, Lcom/yanhua/femv2/device/business/Business$DeviceState;->TRANS_FILE_DATA:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v1, v2, :cond_1

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    sget-object v2, Lcom/yanhua/femv2/device/business/Business$DeviceState;->TRANS_FILE_INFO:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    if-eq v1, v2, :cond_1

    const p1, 0x7f10017d

    new-array v1, v4, [Ljava/lang/Object;

    .line 828
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    aput-object v2, v1, v3

    invoke-virtual {p0, p1, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->text(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppResultToJavascript(Ljava/lang/String;)V

    .line 829
    monitor-exit v0

    return-void

    .line 831
    :cond_1
    sget-object v1, Lcom/yanhua/femv2/device/business/Business$DeviceState;->TRANS_FILE_DATA:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    iput-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    .line 832
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x3

    .line 834
    iput v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFilesTransMode:I

    .line 835
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    const/4 v1, 0x2

    .line 836
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 837
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    .line 838
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p1

    .line 841
    new-array v5, p1, [B

    .line 842
    iget-object v6, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {v6, v2, v5, p1}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->read(I[BI)I

    move-result v6

    if-lez v6, :cond_2

    new-array v6, v1, [B

    .line 845
    fill-array-data v6, :array_0

    add-int/lit8 v7, p1, 0xa

    .line 846
    invoke-static {v7}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 847
    invoke-virtual {v7, v6}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 848
    invoke-virtual {v7, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 849
    invoke-virtual {v7, p1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 850
    invoke-virtual {v7, v5}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const/16 p1, -0x40

    .line 851
    invoke-virtual {v7}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    invoke-virtual {p0, p1, v2}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    .line 852
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-boolean p1, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->showPercent:Z

    if-eqz p1, :cond_3

    const p1, 0x7f100215

    new-array v0, v0, [Ljava/lang/Object;

    .line 854
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v4

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget v2, v2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->percent:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    aput-object v2, v0, v1

    .line 853
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->text(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppStatusToJavascript(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const p1, 0x7f100216

    .line 857
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->text(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppResultToJavascript(Ljava/lang/String;)V

    .line 858
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowStep;->FINISH_BUSINESS:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V

    :cond_3
    :goto_0
    return-void

    :catchall_0
    move-exception p1

    .line 832
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :array_0
    .array-data 1
        0x62t
        0x3t
    .end array-data
.end method

.method private processFileUpload_2107([B)V
    .locals 7

    const/16 v0, 0x3a

    .line 412
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->completed_package([BI)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x2

    .line 416
    iput v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFilesTransMode:I

    .line 418
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    monitor-enter v1

    .line 419
    :try_start_0
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    sget-object v3, Lcom/yanhua/femv2/device/business/Business$DeviceState;->TRANS_FILE_DATA:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    if-ne v2, v3, :cond_1

    .line 420
    sget-object p1, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_FILE_TRANSLATING:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->device_exception(Lcom/yanhua/femv2/device/business/Business$CommunicationCode;)V

    .line 421
    monitor-exit v1

    return-void

    .line 423
    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 425
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    if-nez v1, :cond_2

    .line 426
    new-instance v1, Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-direct {v1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;-><init>()V

    iput-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    .line 430
    :cond_2
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 431
    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/16 v2, 0x20

    new-array v2, v2, [B

    .line 433
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 434
    new-instance v3, Ljava/lang/String;

    const-string v4, "US-ASCII"

    invoke-static {v4}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 435
    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "yyyyMMddHHmmss"

    invoke-direct {v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 436
    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v6, Ljava/util/Date;

    invoke-direct {v6}, Ljava/util/Date;-><init>()V

    invoke-virtual {v3, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v4, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileName:Ljava/lang/String;

    .line 437
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    const-string v3, "upload"

    invoke-static {v3}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    .line 439
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    iput v3, v2, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileSize:I

    .line 440
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    const/16 v3, 0x10

    new-array v3, v3, [B

    iput-object v3, v2, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    .line 441
    iget-object v2, v2, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 442
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v3

    iput-short v3, v2, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mEncryptType:S

    .line 443
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v1

    iput-short v1, v2, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileType:S

    .line 445
    iget v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFileType:I

    const/4 v2, 0x1

    if-ne v2, v1, :cond_3

    .line 446
    iput v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFilesTransMode:I

    .line 449
    :cond_3
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->prepare()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 451
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    monitor-enter v1

    .line 452
    :try_start_1
    sget-object v3, Lcom/yanhua/femv2/device/business/Business$DeviceState;->TRANS_FILE_DATA:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    iput-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    .line 453
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 456
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->successResponse([BI)V

    const p1, 0x7f1001f9

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    .line 460
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v1, v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v0

    invoke-virtual {p0, p1, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->text(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppResultToJavascript(Ljava/lang/String;)V

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 453
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    :cond_4
    const/16 v0, 0x70

    .line 464
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->failureResponse2([BB)V

    .line 465
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    monitor-enter p1

    .line 466
    :try_start_3
    sget-object v0, Lcom/yanhua/femv2/device/business/Business$DeviceState;->TRANS_FILE_DONE:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    .line 467
    monitor-exit p1

    :goto_0
    return-void

    :catchall_1
    move-exception v0

    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0

    :catchall_2
    move-exception p1

    .line 423
    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    throw p1
.end method

.method private processMD5_2202([B)V
    .locals 7

    const/16 v0, 0x36

    .line 672
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->completed_package([BI)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 676
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    monitor-enter v0

    .line 677
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    sget-object v2, Lcom/yanhua/femv2/device/business/Business$DeviceState;->TRANS_FILE_DATA:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v1, v2, :cond_1

    const p1, 0x7f10017d

    new-array v1, v4, [Ljava/lang/Object;

    .line 679
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/business/Business$DeviceState;->ordinal()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-virtual {p0, p1, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->text(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppResultToJavascript(Ljava/lang/String;)V

    .line 680
    monitor-exit v0

    return-void

    .line 683
    :cond_1
    sget-object v1, Lcom/yanhua/femv2/device/business/Business$DeviceState;->TRANS_FILE_DONE:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    iput-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    .line 684
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v0, 0x10

    new-array v1, v0, [B

    const/16 v2, 0x26

    .line 687
    invoke-static {p1, v2, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v0, 0x0

    .line 691
    iget v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFilesTransMode:I

    const/4 v5, 0x3

    const/4 v6, 0x2

    if-eq v2, v4, :cond_3

    if-eq v2, v6, :cond_3

    if-eq v2, v5, :cond_2

    goto :goto_0

    .line 698
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFilePath:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5(Ljava/lang/String;)[B

    move-result-object v0

    goto :goto_0

    .line 695
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v2, v2, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v2, v2, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5(Ljava/lang/String;)[B

    move-result-object v0

    .line 703
    :goto_0
    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToolsMD5;->compare([B[B)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 708
    iget v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFilesTransMode:I

    if-eq v0, v4, :cond_6

    if-eq v0, v6, :cond_6

    if-eq v0, v5, :cond_4

    goto/16 :goto_1

    :cond_4
    const v0, 0x7f100217

    new-array v1, v4, [Ljava/lang/Object;

    .line 758
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v2, v2, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFilePath:Ljava/lang/String;

    aput-object v2, v1, v3

    invoke-virtual {p0, v0, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->text(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppResultToJavascript(Ljava/lang/String;)V

    .line 760
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFileDownloader:Lcom/yanhua/femv2/net/http/FileDownloader;

    if-eqz v0, :cond_5

    .line 761
    invoke-virtual {v0}, Lcom/yanhua/femv2/net/http/FileDownloader;->deleteFiles()V

    .line 763
    :cond_5
    invoke-direct {p0, p1, v6}, Lcom/yanhua/femv2/device/business/FlowBusiness;->successResponse([BI)V

    goto/16 :goto_1

    :cond_6
    new-array v0, v6, [B

    .line 712
    fill-array-data v0, :array_0

    const/16 v1, 0x78

    .line 713
    invoke-direct {p0, v0, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->failureResponse([BB)V

    .line 714
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowBusiness$3;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness$3;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness;[B)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const p1, 0x7f1001f8

    new-array v0, v4, [Ljava/lang/Object;

    .line 754
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    aput-object v1, v0, v3

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->text(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppResultToJavascript(Ljava/lang/String;)V

    goto :goto_1

    .line 772
    :cond_7
    iget p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFilesTransMode:I

    const v0, 0x7f10016e

    if-eq p1, v4, :cond_a

    const/16 v1, -0x6f

    if-eq p1, v6, :cond_9

    if-eq p1, v5, :cond_8

    goto :goto_1

    :cond_8
    new-array p1, v6, [B

    .line 785
    fill-array-data p1, :array_1

    .line 786
    invoke-direct {p0, p1, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->failureResponse([BB)V

    new-array p1, v4, [Ljava/lang/Object;

    .line 787
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFilePath:Ljava/lang/String;

    aput-object v1, p1, v3

    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->text(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppResultToJavascript(Ljava/lang/String;)V

    goto :goto_1

    :cond_9
    new-array p1, v6, [B

    .line 779
    fill-array-data p1, :array_2

    .line 780
    invoke-direct {p0, p1, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->failureResponse([BB)V

    new-array p1, v4, [Ljava/lang/Object;

    .line 781
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    aput-object v1, p1, v3

    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->text(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppResultToJavascript(Ljava/lang/String;)V

    goto :goto_1

    :cond_a
    new-array p1, v4, [Ljava/lang/Object;

    .line 775
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    aput-object v1, p1, v3

    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->text(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppResultToJavascript(Ljava/lang/String;)V

    .line 795
    :goto_1
    iget p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFilesTransMode:I

    if-eq p1, v4, :cond_c

    if-eq p1, v6, :cond_c

    if-eq p1, v5, :cond_b

    goto :goto_2

    .line 802
    :cond_b
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->finish()V

    goto :goto_2

    .line 798
    :cond_c
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->finish()V

    :goto_2
    return-void

    :catchall_0
    move-exception p1

    .line 684
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :array_0
    .array-data 1
        0x22t
        0x2t
    .end array-data

    nop

    :array_1
    .array-data 1
        0x22t
        0x2t
    .end array-data

    nop

    :array_2
    .array-data 1
        0x22t
        0x2t
    .end array-data
.end method

.method private processNetTest_1301([B)V
    .locals 1

    const/4 v0, 0x2

    .line 605
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->successResponse([BI)V

    return-void
.end method

.method private processQuitOBD_1201([B)V
    .locals 2

    const/4 v0, 0x3

    .line 387
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->completed_package([BI)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x2

    .line 391
    aget-byte p1, p1, v0

    and-int/lit16 p1, p1, 0xff

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    if-eq p1, v1, :cond_3

    if-ne p1, v0, :cond_2

    goto :goto_0

    .line 399
    :cond_2
    sget-object p1, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_INVALID_COMMAND:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->device_exception(Lcom/yanhua/femv2/device/business/Business$CommunicationCode;)V

    .line 401
    :cond_3
    :goto_0
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->quitBusiness()V

    return-void
.end method

.method private processQuit_5101([B)V
    .locals 0

    return-void
.end method

.method private processUpload_2201([B)V
    .locals 7

    const/16 v0, 0xa

    .line 616
    invoke-direct {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->completed_package([BI)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 620
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    monitor-enter v1

    .line 621
    :try_start_0
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    sget-object v3, Lcom/yanhua/femv2/device/business/Business$DeviceState;->TRANS_FILE_DATA:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eq v2, v3, :cond_1

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    sget-object v3, Lcom/yanhua/femv2/device/business/Business$DeviceState;->TRANS_FILE_INFO:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    if-eq v2, v3, :cond_1

    .line 624
    sget-object p1, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->E_NO_FILE_TRANSLATING:Lcom/yanhua/femv2/device/business/Business$CommunicationCode;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->device_exception(Lcom/yanhua/femv2/device/business/Business$CommunicationCode;)V

    const p1, 0x7f10017d

    new-array v0, v5, [Ljava/lang/Object;

    .line 625
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceState:Lcom/yanhua/femv2/device/business/Business$DeviceState;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/business/Business$DeviceState;->ordinal()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v4

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->text(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppResultToJavascript(Ljava/lang/String;)V

    .line 626
    monitor-exit v1

    return-void

    .line 628
    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 630
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    const/4 v2, 0x2

    .line 631
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 632
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v3

    .line 633
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 635
    iget-object v6, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {v6, v3, p1, v0, v1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->write(I[BII)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 638
    invoke-direct {p0, p1, v2}, Lcom/yanhua/femv2/device/business/FlowBusiness;->successResponse([BI)V

    .line 641
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-boolean p1, p1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->showPercent:Z

    if-eqz p1, :cond_5

    .line 642
    iget p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFilesTransMode:I

    const/4 v0, 0x3

    if-eq p1, v5, :cond_3

    if-eq p1, v2, :cond_2

    goto :goto_0

    :cond_2
    const p1, 0x7f1001f9

    new-array v0, v0, [Ljava/lang/Object;

    .line 649
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v5

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->percent:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    aput-object v1, v0, v2

    .line 648
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->text(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppStatusToJavascript(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    const p1, 0x7f1000a7

    new-array v0, v0, [Ljava/lang/Object;

    .line 644
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v5

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileReader;->percent:F

    .line 645
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    aput-object v1, v0, v2

    .line 644
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->text(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppStatusToJavascript(Ljava/lang/String;)V

    goto :goto_0

    .line 657
    :cond_4
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->failureResponse([B)V

    const p1, 0x7f10017f

    .line 658
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->text(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppResultToJavascript(Ljava/lang/String;)V

    .line 659
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowStep;->FINISH_BUSINESS:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V

    :cond_5
    :goto_0
    return-void

    :catchall_0
    move-exception p1

    .line 628
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private quitBusiness()V
    .locals 2

    .line 374
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->FINISH_BUSINESS:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V

    .line 375
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    sget-object v1, Lcom/yanhua/femv2/device/business/FlowStep;->FINISH_BUSINESS:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->saveTaskList(Lcom/yanhua/femv2/device/business/FlowStep;)V

    return-void
.end method

.method private rspFor7109(BB)V
    .locals 2

    const/4 v0, 0x7

    .line 2223
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [B

    .line 2224
    fill-array-data v1, :array_0

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 2225
    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 2226
    invoke-virtual {v0, p2}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/4 p1, 0x1

    .line 2227
    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    const/4 p1, 0x0

    .line 2228
    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 2229
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object p1

    const/16 p2, -0x40

    invoke-virtual {p0, p2, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    return-void

    :array_0
    .array-data 1
        0x31t
        0x9t
    .end array-data
.end method

.method private send7109Data2Dev(BB)V
    .locals 11

    .line 2311
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 2312
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-wide v1, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    long-to-int v2, v1

    int-to-long v3, v0

    .line 2313
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-wide v5, v1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    const/4 v1, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x3ea

    cmp-long v9, v3, v5

    if-gez v9, :cond_1

    .line 2316
    iget-object v5, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-wide v5, v5, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    sub-long/2addr v5, v3

    long-to-int v3, v5

    const/16 v4, 0x2000

    if-le v3, v4, :cond_0

    new-array v3, v4, [B

    goto :goto_0

    .line 2320
    :cond_0
    new-array v3, v3, [B

    .line 2322
    :goto_0
    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-object v4, v4, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    mul-int/lit8 v4, v0, 0x64

    int-to-float v4, v4

    int-to-float v2, v2

    div-float/2addr v4, v2

    .line 2324
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    iget-object v5, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v6, 0x7f1005e3

    const/4 v9, 0x1

    new-array v10, v9, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v10, v1

    invoke-virtual {v5, v6, v10}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v8, v1, v7}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 2325
    array-length v1, v3

    add-int/lit8 v1, v1, 0xd

    add-int/lit8 v2, v1, 0x6

    .line 2326
    invoke-static {v2}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v2

    const/4 v4, 0x2

    new-array v4, v4, [B

    .line 2327
    fill-array-data v4, :array_0

    invoke-virtual {v2, v4}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 2328
    invoke-virtual {v2, p1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 2329
    invoke-virtual {v2, p2}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    int-to-short p1, v1

    .line 2330
    invoke-virtual {v2, p1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 2331
    invoke-virtual {v2, v9}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 2332
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    iget-wide p1, p1, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    long-to-int p2, p1

    invoke-virtual {v2, p2}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 2333
    invoke-virtual {v2, v0}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 2334
    array-length p1, v3

    invoke-virtual {v2, p1}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 2335
    invoke-virtual {v2, v3}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    const/16 p1, -0x40

    .line 2336
    invoke-virtual {v2}, Lbuffer/IoBuffer;->array()[B

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    goto :goto_1

    .line 2338
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v3, 0x7f100178

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v8, v2, v7}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 2339
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isDevApplyData:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 2340
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/business/FlowBusiness;->rspFor7109(BB)V

    .line 2341
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V

    :goto_1
    return-void

    nop

    :array_0
    .array-data 1
        0x31t
        0x9t
    .end array-data
.end method

.method private sendHex110401()V
    .locals 2

    const/4 v0, 0x3

    .line 2899
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v1

    new-array v0, v0, [B

    .line 2900
    fill-array-data v0, :array_0

    invoke-virtual {v1, v0}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 2901
    invoke-virtual {v1}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    const/16 v1, -0x40

    invoke-virtual {p0, v1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    return-void

    nop

    :array_0
    .array-data 1
        0x11t
        0x4t
        0x1t
    .end array-data
.end method

.method private sendHexC09B()V
    .locals 2

    const/4 v0, 0x2

    .line 2906
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v1

    new-array v0, v0, [B

    .line 2907
    fill-array-data v0, :array_0

    invoke-virtual {v1, v0}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 2908
    invoke-virtual {v1}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    const/16 v1, -0x40

    invoke-virtual {p0, v1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    return-void

    nop

    :array_0
    .array-data 1
        -0x40t
        -0x65t
    .end array-data
.end method

.method private sendHexData2Dev(B)V
    .locals 6

    .line 2253
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFillHexBuffer:Lbuffer/IoBuffer;

    if-eqz v0, :cond_2

    .line 2255
    invoke-virtual {v0}, Lbuffer/IoBuffer;->position()I

    move-result v0

    .line 2257
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFillHexBuffer:Lbuffer/IoBuffer;

    invoke-virtual {v1}, Lbuffer/IoBuffer;->capacity()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 2261
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFillHexBuffer:Lbuffer/IoBuffer;

    invoke-virtual {v2}, Lbuffer/IoBuffer;->remaining()I

    move-result v2

    const/16 v3, 0x2000

    if-le v2, v3, :cond_0

    new-array v2, v3, [B

    goto :goto_0

    .line 2265
    :cond_0
    new-array v2, v2, [B

    .line 2267
    :goto_0
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFillHexBuffer:Lbuffer/IoBuffer;

    invoke-virtual {v3, v2}, Lbuffer/IoBuffer;->get([B)Lbuffer/IoBuffer;

    mul-int/lit8 v3, v0, 0x64

    .line 2268
    div-int/2addr v3, v1

    .line 2271
    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHandler:Landroid/os/Handler;

    new-instance v5, Lcom/yanhua/femv2/device/business/FlowBusiness$10;

    invoke-direct {v5, p0, v3}, Lcom/yanhua/femv2/device/business/FlowBusiness$10;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness;I)V

    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2281
    array-length v3, v2

    add-int/lit8 v3, v3, 0xd

    add-int/lit8 v4, v3, 0x6

    .line 2283
    invoke-static {v4}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v4

    const/4 v5, 0x2

    new-array v5, v5, [B

    .line 2284
    fill-array-data v5, :array_0

    invoke-virtual {v4, v5}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 2285
    invoke-virtual {v4, p1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 2286
    iget-byte p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    invoke-virtual {v4, p1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    int-to-short p1, v3

    .line 2287
    invoke-virtual {v4, p1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    const/4 p1, 0x4

    .line 2288
    invoke-virtual {v4, p1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 2289
    invoke-virtual {v4, v1}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 2290
    invoke-virtual {v4, v0}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 2291
    array-length p1, v2

    invoke-virtual {v4, p1}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 2292
    invoke-virtual {v4, v2}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    const/16 p1, -0x40

    .line 2293
    invoke-virtual {v4}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    goto :goto_1

    .line 2295
    :cond_1
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "mFillHexBuffer \u6587\u4ef6\u4e0b\u53d1\u5b8c\u6210"

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 2297
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->closeFunction9Dialog()V

    .line 2298
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    const/16 v0, 0x3ea

    const/4 v1, 0x0

    const-string v2, "\u6587\u4ef6\u4e0b\u53d1\u5b8c\u6210"

    invoke-interface {p1, v0, v2, v1}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 2299
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isDevApplayHexData:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 2301
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    if-eqz p1, :cond_3

    .line 2302
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->check()V

    goto :goto_1

    .line 2306
    :cond_2
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v0, "mFillHexBuffer is null"

    invoke-virtual {p1, v0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_3
    :goto_1
    return-void

    :array_0
    .array-data 1
        0x31t
        0x9t
    .end array-data
.end method

.method private setFunction9DialogProcess(B)V
    .locals 1

    .line 2867
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFunction9Dialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2868
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_0
    return-void
.end method

.method private showFunction3Dialog()V
    .locals 3

    .line 2773
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->closeFunction3Dialog()V

    .line 2774
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v2, 0x7f1100ca

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFunction3Dialog:Landroid/app/Dialog;

    return-void
.end method

.method private showFunction4Dialog([Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1

    .line 2790
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->closeFunction3Dialog()V

    .line 2791
    new-instance p1, Landroid/app/Dialog;

    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v0, 0x7f1100ca

    invoke-direct {p1, p2, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFunction4Dialog:Landroid/app/Dialog;

    return-void
.end method

.method private showFunction9Dialog(Ljava/lang/String;)V
    .locals 2

    .line 2850
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowBusiness$17;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness$17;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private showFunction9Dialog(Ljava/lang/String;I)V
    .locals 2

    .line 2829
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowBusiness$16;

    invoke-direct {v1, p0, p1, p2}, Lcom/yanhua/femv2/device/business/FlowBusiness$16;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private showFunctionbLoadDialog(Ljava/lang/String;I)V
    .locals 2

    .line 2805
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowBusiness$15;

    invoke-direct {v1, p0, p1, p2}, Lcom/yanhua/femv2/device/business/FlowBusiness$15;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private showProcessTipDialog(Ljava/lang/String;)V
    .locals 5

    .line 2678
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mProcessTipDialog:Landroid/app/Dialog;

    if-nez v0, :cond_0

    .line 2679
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c008c

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0901b0

    .line 2680
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    const v2, 0x7f0901b1

    .line 2681
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->hexProcessTv:Landroid/widget/TextView;

    .line 2682
    new-instance v2, Landroid/app/Dialog;

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    const v4, 0x7f1100ca

    invoke-direct {v2, v3, v4}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mProcessTipDialog:Landroid/app/Dialog;

    .line 2683
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->hexProcessTv:Landroid/widget/TextView;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2684
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mProcessTipDialog:Landroid/app/Dialog;

    invoke-virtual {v2, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 2685
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mProcessTipDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 2686
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070496

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-int v2, v2

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 2687
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070b38

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    float-to-int v2, v2

    iput v2, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 2688
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mProcessTipDialog:Landroid/app/Dialog;

    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 2689
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mProcessTipDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 2690
    invoke-virtual {v1}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    .line 2692
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->hexProcessTv:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private showSureDialog(Ljava/lang/String;Ljava/io/File;)V
    .locals 2

    .line 3028
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowBusiness$21;

    invoke-direct {v1, p0, p1, p2}, Lcom/yanhua/femv2/device/business/FlowBusiness$21;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness;Ljava/lang/String;Ljava/io/File;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private showTipDialog(Ljava/lang/String;B)V
    .locals 2

    .line 2463
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowBusiness$11;

    invoke-direct {v1, p0, p1, p2}, Lcom/yanhua/femv2/device/business/FlowBusiness$11;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness;Ljava/lang/String;B)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private showVersionDialog(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 2

    .line 2712
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowBusiness$14;

    invoke-direct {v1, p0, p1, p3, p2}, Lcom/yanhua/femv2/device/business/FlowBusiness$14;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private startBusiness()V
    .locals 3

    .line 357
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    invoke-interface {v0}, Lcom/yanhua/femv2/device/business/IFlowStub;->getType()I

    move-result v0

    .line 358
    iget-boolean v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isStart:Z

    if-nez v1, :cond_0

    const-wide/16 v1, 0x7d0

    .line 360
    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 362
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    const/4 v1, 0x1

    .line 365
    iput-boolean v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isStart:Z

    if-ne v0, v1, :cond_1

    .line 367
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendHexC09B()V

    goto :goto_1

    :cond_1
    const/16 v0, 0x3ed

    const/4 v1, 0x0

    const-string v2, "ServerReady"

    .line 369
    invoke-virtual {p0, v0, v2, v1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method private successResponse([BI)V
    .locals 3

    .line 2427
    new-array v0, p2, [B

    const/4 v1, 0x0

    .line 2428
    aget-byte v2, p1, v1

    add-int/lit8 v2, v2, 0x40

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    const/4 v1, 0x1

    sub-int/2addr p2, v1

    .line 2429
    invoke-static {p1, v1, v0, v1, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 p1, -0x40

    .line 2430
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    return-void
.end method

.method private successResponse2([B)V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 2440
    aget-byte v2, p1, v1

    add-int/lit8 v2, v2, 0x40

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    const/4 v1, 0x1

    aget-byte p1, p1, v1

    aput-byte p1, v0, v1

    const/16 p1, -0x40

    .line 2441
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    return-void
.end method

.method private successResponse2([B[B)V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [B

    const/4 v1, 0x0

    .line 2451
    aget-byte v2, p1, v1

    add-int/lit8 v2, v2, 0x40

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    const/4 v1, 0x1

    aget-byte p1, p1, v1

    aput-byte p1, v0, v1

    const/16 p1, -0x40

    .line 2452
    invoke-virtual {p0, p1, v0, p2}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B[B)V

    return-void
.end method

.method private switchIntoBusiness()V
    .locals 0

    .line 314
    invoke-super {p0}, Lcom/yanhua/femv2/device/business/Flow;->initialization()V

    .line 316
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->startBusiness()V

    return-void
.end method


# virtual methods
.method public checkPin()V
    .locals 2

    const/16 v0, 0xf

    .line 2584
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [B

    .line 2585
    fill-array-data v1, :array_0

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    const/16 v1, 0x60

    .line 2586
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 2587
    iget-byte v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/16 v1, 0x9

    .line 2588
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    const/4 v1, 0x6

    .line 2589
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 2590
    iget-short v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->SerIndex:S

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 2591
    iget-short v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mChipIndex:S

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 2592
    iget v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->cacheSize:I

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 2593
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    const/16 v1, -0x40

    invoke-virtual {p0, v1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    return-void

    nop

    :array_0
    .array-data 1
        0x31t
        0x9t
    .end array-data
.end method

.method public clickTipBtn(I)V
    .locals 6

    const/4 v0, 0x7

    .line 2210
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/4 v1, 0x6

    new-array v1, v1, [B

    const/4 v2, 0x0

    const/16 v3, 0x31

    aput-byte v3, v1, v2

    const/4 v3, 0x1

    const/16 v4, 0x9

    aput-byte v4, v1, v3

    const/4 v4, 0x2

    const/16 v5, 0x60

    aput-byte v5, v1, v4

    .line 2211
    iget-byte v4, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    const/4 v5, 0x3

    aput-byte v4, v1, v5

    const/4 v4, 0x4

    aput-byte v2, v1, v4

    const/4 v2, 0x5

    aput-byte v3, v1, v2

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    int-to-byte p1, p1

    .line 2212
    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 2213
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object p1

    const/16 v0, -0x40

    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    return-void
.end method

.method public commandHandler_7106([B)I
    .locals 9

    .line 871
    array-length v0, p1

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Ljava/nio/ByteBuffer;->wrap([BII)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 874
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    .line 875
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    const/4 v2, -0x1

    const/16 v3, 0x23

    if-eq v0, v3, :cond_0

    return v2

    .line 879
    :cond_0
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eq v0, v4, :cond_3

    if-eq v0, v3, :cond_2

    const/4 p1, 0x3

    if-eq v0, p1, :cond_1

    goto/16 :goto_0

    .line 915
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->TAG:Ljava/lang/String;

    const-string v0, "7106 \u6a21\u5757\u914d\u7f6e\u4fe1\u606f\u6570\u636e\u6821\u9a8c\u9519\u8bef"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 911
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->TAG:Ljava/lang/String;

    const-string v0, "7106 \u8bfb\u53d6\u6a21\u5757\u914d\u7f6e\u4fe1\u606f\u5931\u8d25"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    .line 885
    :cond_3
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    if-nez v0, :cond_4

    .line 886
    new-instance v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-direct {v0}, Lcom/yanhua/femv2/device/business/DeviceFileReader;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    .line 888
    :cond_4
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    const/16 v5, 0x20

    new-array v5, v5, [B

    iput-object v5, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->bFileName:[B

    .line 889
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->bFileName:[B

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 890
    new-instance v0, Ljava/lang/String;

    iget-object v5, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v5, v5, Lcom/yanhua/femv2/device/business/DeviceFileReader;->bFileName:[B

    const-string v6, "US-ASCII"

    invoke-static {v6}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v6

    invoke-direct {v0, v5, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 891
    new-instance v5, Ljava/text/SimpleDateFormat;

    const-string v6, "yyyyMMddHHmmss"

    invoke-direct {v5, v6}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 892
    iget-object v6, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v8, Ljava/util/Date;

    invoke-direct {v8}, Ljava/util/Date;-><init>()V

    invoke-virtual {v5, v8}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "_"

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileName:Ljava/lang/String;

    .line 893
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    const-string v5, "upload"

    invoke-static {v5}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    .line 894
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->prepare()Z

    .line 895
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v5

    iput v5, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileSize:I

    .line 896
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    const/16 v5, 0x10

    new-array v5, v5, [B

    iput-object v5, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    .line 897
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 898
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v5

    iput-short v5, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mEncryptType:S

    .line 899
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    iput-short p1, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileType:S

    const/16 p1, 0x3a

    .line 900
    invoke-static {p1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    new-array v0, v3, [B

    const/16 v3, 0x21

    aput-byte v3, v0, v1

    const/4 v3, 0x7

    aput-byte v3, v0, v4

    .line 902
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileReader;->bFileName:[B

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileSize:I

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    .line 903
    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-short v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mEncryptType:S

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileReader:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-short v3, v3, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileType:S

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    const/16 v0, -0x40

    .line 904
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 907
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v1, -0x1

    :goto_0
    return v1
.end method

.method public deviceLost()V
    .locals 0

    return-void
.end method

.method public deviceRestart()V
    .locals 0

    return-void
.end method

.method public eraseHexData()V
    .locals 2

    .line 2569
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->isEraseHexData:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/16 v0, 0xf

    .line 2570
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [B

    .line 2571
    fill-array-data v1, :array_0

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    const/16 v1, 0x60

    .line 2572
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 2573
    iget-byte v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/16 v1, 0x9

    .line 2574
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    const/4 v1, 0x3

    .line 2575
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 2576
    iget-short v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->SerIndex:S

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 2577
    iget-short v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mChipIndex:S

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 2578
    iget v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->cacheSize:I

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 2579
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    const/16 v1, -0x40

    invoke-virtual {p0, v1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    return-void

    nop

    :array_0
    .array-data 1
        0x31t
        0x9t
    .end array-data
.end method

.method public getDeviceFileWriter()Lcom/yanhua/femv2/device/business/DeviceFileWriter;
    .locals 1

    .line 2456
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    if-nez v0, :cond_0

    .line 2457
    new-instance v0, Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    invoke-direct {v0}, Lcom/yanhua/femv2/device/business/DeviceFileWriter;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    .line 2459
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mDeviceFileWriter:Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    return-object v0
.end method

.method public goon(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public readHexData()V
    .locals 2

    const/16 v0, 0xf

    .line 2530
    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [B

    .line 2531
    fill-array-data v1, :array_0

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    const/16 v1, 0x60

    .line 2532
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 2533
    iget-byte v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/16 v1, 0x9

    .line 2534
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    const/4 v1, 0x1

    .line 2535
    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 2536
    iget-short v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->SerIndex:S

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 2537
    iget-short v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mChipIndex:S

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 2538
    iget v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->cacheSize:I

    invoke-virtual {v0, v1}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    .line 2539
    invoke-virtual {v0}, Lbuffer/IoBuffer;->array()[B

    move-result-object v0

    const/16 v1, -0x40

    invoke-virtual {p0, v1, v0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    return-void

    nop

    :array_0
    .array-data 1
        0x31t
        0x9t
    .end array-data
.end method

.method public start()V
    .locals 0

    .line 144
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBusiness;->switchIntoBusiness()V

    return-void
.end method

.method public startConnect()V
    .locals 4

    .line 321
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mConnectTimer:Ljava/util/Timer;

    if-eqz v0, :cond_0

    .line 322
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    const/4 v0, 0x0

    .line 323
    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mConnectTimer:Ljava/util/Timer;

    .line 325
    :cond_0
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mConnectTimer:Ljava/util/Timer;

    .line 326
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mConnectTimer:Ljava/util/Timer;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowBusiness$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/device/business/FlowBusiness$1;-><init>(Lcom/yanhua/femv2/device/business/FlowBusiness;)V

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    return-void
.end method

.method public stop()V
    .locals 1

    .line 149
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mConnectTimer:Ljava/util/Timer;

    if-eqz v0, :cond_0

    .line 150
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    const/4 v0, 0x0

    .line 151
    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mConnectTimer:Ljava/util/Timer;

    .line 153
    :cond_0
    invoke-super {p0}, Lcom/yanhua/femv2/device/business/Flow;->finalize()V

    return-void
.end method

.method public writeHexData([B)V
    .locals 2

    .line 2546
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFillHexBuffer:Lbuffer/IoBuffer;

    if-eqz v0, :cond_0

    .line 2547
    invoke-virtual {v0}, Lbuffer/IoBuffer;->clear()Lbuffer/IoBuffer;

    const/4 v0, 0x0

    .line 2548
    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFillHexBuffer:Lbuffer/IoBuffer;

    .line 2550
    :cond_0
    array-length v0, p1

    invoke-static {v0}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFillHexBuffer:Lbuffer/IoBuffer;

    .line 2551
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFillHexBuffer:Lbuffer/IoBuffer;

    invoke-virtual {v0, p1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    .line 2552
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mFillHexBuffer:Lbuffer/IoBuffer;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lbuffer/IoBuffer;->position(I)Lbuffer/IoBuffer;

    const/16 p1, 0xf

    .line 2553
    invoke-static {p1}, Lbuffer/IoBuffer;->allocate(I)Lbuffer/IoBuffer;

    move-result-object p1

    const/4 v0, 0x2

    new-array v1, v0, [B

    .line 2554
    fill-array-data v1, :array_0

    invoke-virtual {p1, v1}, Lbuffer/IoBuffer;->put([B)Lbuffer/IoBuffer;

    const/16 v1, 0x60

    .line 2555
    invoke-virtual {p1, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 2556
    iget-byte v1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->processId:B

    invoke-virtual {p1, v1}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    const/16 v1, 0x9

    .line 2557
    invoke-virtual {p1, v1}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 2558
    invoke-virtual {p1, v0}, Lbuffer/IoBuffer;->put(B)Lbuffer/IoBuffer;

    .line 2559
    iget-short v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->SerIndex:S

    invoke-virtual {p1, v0}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 2560
    iget-short v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->mChipIndex:S

    invoke-virtual {p1, v0}, Lbuffer/IoBuffer;->putShort(S)Lbuffer/IoBuffer;

    .line 2561
    iget v0, p0, Lcom/yanhua/femv2/device/business/FlowBusiness;->cacheSize:I

    invoke-virtual {p1, v0}, Lbuffer/IoBuffer;->putInt(I)Lbuffer/IoBuffer;

    const/16 v0, -0x40

    .line 2562
    invoke-virtual {p1}, Lbuffer/IoBuffer;->array()[B

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/device/business/FlowBusiness;->sendToDevice(B[B)V

    return-void

    :array_0
    .array-data 1
        0x31t
        0x9t
    .end array-data
.end method
