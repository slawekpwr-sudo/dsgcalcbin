.class public Lcom/yanhua/femv2/presenter/HexPresenter;
.super Ljava/lang/Object;
.source "HexPresenter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;
    }
.end annotation


# static fields
.field public static final CLOSE_BSNS_STATE_DLG:I = -0xffffffc

.field public static final CLOSE_PROGRESS_BAR:I = -0xffffffb

.field public static final PIN_CHECK_TYPE_CHECK:I = 0x0

.field public static final PIN_CHECK_TYPE_READ:I = 0x1

.field public static final PIN_CHECK_TYPE_WRITE:I = 0x2

.field public static final SET_PROGRESS_BAR:I = -0xfffffff

.field public static final SHOW_BSNS_STATE_DLG:I = -0xffffffa

.field public static final SHOW_EDITOR_DATA:I = -0xffffff9

.field public static final SHOW_MORE_DLG:I = -0xffffffe

.field public static final SHOW_PIN_STATE:I = -0xffffffd

.field public static final SHOW_PROGRESS_BAR:I = -0x10000000

.field public static final TAG:Ljava/lang/String;


# instance fields
.field private isInbussness:Z

.field private link:Ljava/lang/String;

.field private mAfterBusinessFlow:Lcom/yanhua/femv2/device/business/FlowAfterBusiness;

.field private mBeforeBusinessFlow:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

.field private mBusinessFlow:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

.field private mContext:Landroid/content/Context;

.field private mDevTcpHelper:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

.field private mFlowStub:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

.field private mFunctionUrl:Lcom/yanhua/femv2/device/business/FunctionUrl;

.field private mHandler:Landroid/os/Handler;

.field private mHighVoltage:I

.field private mTimer:Ljava/util/Timer;

.field private mXmlPath:Ljava/lang/String;

.field private modes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/TipMode;",
            ">;"
        }
    .end annotation
.end field

.field private readWriteTag:Ljava/util/concurrent/atomic/AtomicInteger;

.field private tipModeMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/yanhua/femv2/device/mode/TipMode;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 62
    const-class v0, Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/presenter/HexPresenter;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 73
    iput-boolean v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->isInbussness:Z

    .line 78
    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v1, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->readWriteTag:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 88
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "empty.htm#ID=A801&INDEX=1&PROCEDURE=\'\u672c\u7530\u5168\u8f66\u6a21\u5757\u6545\u969c\u626b\u63cf\uff08\u81ea\u52a8\u68c0\u6d4b\u529f\u80fd\uff09\'&TLMAX=5&CARCODE=01&ServerType=-1&CarType=honda&RunMode=offline&FunctionID=CCDP_Web/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const v1, 0x7f100201

    .line 91
    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/BusinessSimpleDiagnostics.html"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->link:Ljava/lang/String;

    .line 94
    iput-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mContext:Landroid/content/Context;

    .line 95
    new-instance p1, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;-><init>(Lcom/yanhua/femv2/presenter/HexPresenter;)V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mFlowStub:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    .line 96
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mHandler:Landroid/os/Handler;

    .line 98
    new-instance p1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mFlowStub:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    invoke-direct {p1, v0, v1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;)V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mBeforeBusinessFlow:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    .line 99
    new-instance p1, Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mFlowStub:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    invoke-direct {p1, v0, v1, p0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;Lcom/yanhua/femv2/presenter/HexPresenter;)V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mBusinessFlow:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    .line 100
    new-instance p1, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;

    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mFlowStub:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    invoke-direct {p1, v0, v1, p0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;Lcom/yanhua/femv2/presenter/HexPresenter;)V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mAfterBusinessFlow:Lcom/yanhua/femv2/device/business/FlowAfterBusiness;

    .line 101
    new-instance p1, Lcom/yanhua/femv2/device/business/FunctionUrl;

    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->link:Ljava/lang/String;

    invoke-direct {p1, v0}, Lcom/yanhua/femv2/device/business/FunctionUrl;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mFunctionUrl:Lcom/yanhua/femv2/device/business/FunctionUrl;

    .line 102
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->tipModeMap:Ljava/util/Map;

    .line 103
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->modes:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mDevTcpHelper:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    return-object p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/presenter/HexPresenter;)Z
    .locals 0

    .line 46
    iget-boolean p0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->isInbussness:Z

    return p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/presenter/HexPresenter;)Landroid/content/Context;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/presenter/HexPresenter;)Landroid/os/Handler;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mBeforeBusinessFlow:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    return-object p0
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/business/FlowHexBuiness;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mBusinessFlow:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    return-object p0
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/business/FlowAfterBusiness;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mAfterBusinessFlow:Lcom/yanhua/femv2/device/business/FlowAfterBusiness;

    return-object p0
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/presenter/HexPresenter;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/yanhua/femv2/presenter/HexPresenter;->endBussiness()V

    return-void
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/business/FunctionUrl;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mFunctionUrl:Lcom/yanhua/femv2/device/business/FunctionUrl;

    return-object p0
.end method

.method private endBussiness()V
    .locals 5

    .line 193
    iget-boolean v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->isInbussness:Z

    if-eqz v0, :cond_1

    .line 195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/yanhua/femv2/presenter/HexPresenter;->TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "---\u7ed3\u675f\u4e1a\u52a1\u3002"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;)V

    .line 196
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mBeforeBusinessFlow:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->stop()V

    .line 197
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mBusinessFlow:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->stop()V

    .line 198
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mAfterBusinessFlow:Lcom/yanhua/femv2/device/business/FlowAfterBusiness;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->stop()V

    .line 199
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->cleanAllTask()V

    .line 200
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 201
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->setBusinessTag(Z)V

    .line 202
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V

    .line 205
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->resetDevState()V

    .line 207
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/presenter/HexPresenter$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/presenter/HexPresenter$1;-><init>(Lcom/yanhua/femv2/presenter/HexPresenter;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 217
    sget-object v1, Lcom/yanhua/femv2/presenter/HexPresenter;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5173\u95ed\u8bbe\u5907TCP\u5f02\u5e38\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    :goto_0
    iput-boolean v2, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->isInbussness:Z

    :cond_1
    return-void
.end method

.method private setTatForIsInBussiness(Z)V
    .locals 0

    .line 164
    iput-boolean p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->isInbussness:Z

    return-void
.end method


# virtual methods
.method public check()V
    .locals 0

    .line 443
    invoke-virtual {p0}, Lcom/yanhua/femv2/presenter/HexPresenter;->readHexData()V

    return-void
.end method

.method public checkPin()V
    .locals 1

    .line 434
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mBusinessFlow:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    if-eqz v0, :cond_0

    .line 438
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->checkPin()V

    :cond_0
    return-void
.end method

.method public createTcp()V
    .locals 4

    .line 111
    new-instance v0, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v1

    iget-object v1, v1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mHost:Ljava/lang/String;

    iget-object v2, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mBeforeBusinessFlow:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    const/16 v3, 0x1772

    invoke-direct {v0, v1, v3, v2}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;-><init>(Ljava/lang/String;ILcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V

    iput-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mDevTcpHelper:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    return-void
.end method

.method public eraseHexData()V
    .locals 1

    .line 425
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mBusinessFlow:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    if-eqz v0, :cond_0

    .line 426
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->eraseHexData()V

    :cond_0
    return-void
.end method

.method public getCarMode()Lcom/yanhua/femv2/xml/xml/XmlCarMode;
    .locals 1

    .line 171
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->getCarMode()Lcom/yanhua/femv2/xml/xml/XmlCarMode;

    move-result-object v0

    return-object v0
.end method

.method public getFlowStub()Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mFlowStub:Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;

    return-object v0
.end method

.method public getHighVoltage()I
    .locals 1

    .line 175
    iget v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mHighVoltage:I

    return v0
.end method

.method public getInBussiness()Z
    .locals 1

    .line 167
    iget-boolean v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->isInbussness:Z

    return v0
.end method

.method public getPinConfig()Lcom/yanhua/femv2/xml/mode/PinConfig;
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->getPinConfig()Lcom/yanhua/femv2/xml/mode/PinConfig;

    move-result-object v0

    return-object v0
.end method

.method public getReadWriteTag()I
    .locals 1

    .line 119
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->readWriteTag:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    return v0
.end method

.method public getTipModeMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/yanhua/femv2/device/mode/TipMode;",
            ">;"
        }
    .end annotation

    .line 143
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->getTipModeMap()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public onMoreDlgClick(I)V
    .locals 1

    .line 399
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mBusinessFlow:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->clickTipBtn(I)V

    return-void
.end method

.method public readHexData()V
    .locals 1

    .line 406
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mBusinessFlow:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    if-eqz v0, :cond_0

    .line 407
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->readHexData()V

    :cond_0
    return-void
.end method

.method public setHighVoltage(I)V
    .locals 0

    .line 179
    iput p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mHighVoltage:I

    return-void
.end method

.method public setReadWriteTag(I)V
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->readWriteTag:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

.method public showHelp(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 123
    iget-object p2, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->modes:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 124
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "CCDP_Web"

    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mContext:Landroid/content/Context;

    const v1, 0x7f100201

    .line 125
    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "DBTable/ATmatch/"

    const-string v1, ""

    .line 126
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 127
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->isFileExist(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 128
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mContext:Landroid/content/Context;

    const p2, 0x7f10054a

    .line 129
    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mContext:Landroid/content/Context;

    const v1, 0x7f100172

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 128
    invoke-static {p1, p2, v0}, Lcom/yanhua/femv2/ui/dlg/PromptDlg;->showPromptDlg(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/PromptDlg;

    return-void

    .line 132
    :cond_0
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 133
    iput-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mXmlPath:Ljava/lang/String;

    .line 135
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mXmlPath:Ljava/lang/String;

    iget-object p2, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->modes:Ljava/util/List;

    invoke-static {p1, p2}, Lcom/yanhua/femv2/xml/XmlManager;->readHelpTxt(Ljava/lang/String;Ljava/util/List;)V

    .line 136
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mContext:Landroid/content/Context;

    instance-of p1, p1, Lcom/yanhua/femv2/activity/HexEditorActivity;

    return-void
.end method

.method public shutDown()V
    .locals 1

    .line 451
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mTimer:Ljava/util/Timer;

    if-eqz v0, :cond_0

    .line 452
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    const/4 v0, 0x0

    .line 453
    iput-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mTimer:Ljava/util/Timer;

    .line 455
    :cond_0
    invoke-direct {p0}, Lcom/yanhua/femv2/presenter/HexPresenter;->endBussiness()V

    return-void
.end method

.method public startBusiness()V
    .locals 2

    .line 153
    iget-boolean v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->isInbussness:Z

    if-nez v0, :cond_0

    .line 154
    invoke-virtual {p0}, Lcom/yanhua/femv2/presenter/HexPresenter;->createTcp()V

    const/4 v0, 0x1

    .line 155
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->setTatForIsInBussiness(Z)V

    .line 156
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mDevTcpHelper:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    iget-object v1, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mBeforeBusinessFlow:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->setListener(Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V

    .line 157
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mBeforeBusinessFlow:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->start()V

    goto :goto_0

    .line 159
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mDevTcpHelper:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    iget-object v1, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mBusinessFlow:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->setListener(Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V

    .line 160
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mBusinessFlow:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->start()V

    :goto_0
    return-void
.end method

.method public writeHexData([B)V
    .locals 1

    .line 416
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter;->mBusinessFlow:Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    if-eqz v0, :cond_0

    .line 417
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->writeHexData([B)V

    :cond_0
    return-void
.end method
