.class public Lcom/yanhua/femv2/activity/HexEditorActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "HexEditorActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;
.implements Lcom/yanhua/femv2/acdp2tcp/Controller$CurrentConnectModeListener;


# static fields
.field public static final IS_JS_REQ:Ljava/lang/String; = "is_js_req"

.field public static final TAG:Ljava/lang/String;


# instance fields
.field bsDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

.field private carMode:Lcom/yanhua/femv2/xml/xml/XmlCarMode;

.field private countDownLatch:Ljava/util/concurrent/CountDownLatch;

.field private fragmentManager:Landroid/support/v4/app/FragmentManager;

.field private fragmentTags:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mCurrentFragmentClsName:Ljava/lang/String;

.field private mDialog:Landroid/app/Dialog;

.field private mHexCarArg:Lcom/yanhua/femv2/support/HexCarArg;

.field private mPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

.field private mainFragment:Lcom/yanhua/femv2/fragment/HexMainFragment;

.field moreBtnDlg:Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;

.field private pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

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

    .line 73
    const-class v0, Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/HexEditorActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 71
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    const/4 v0, 0x0

    .line 80
    iput-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

    .line 82
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->fragmentTags:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/HexEditorActivity;)Lcom/yanhua/femv2/xml/xml/XmlCarMode;
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->carMode:Lcom/yanhua/femv2/xml/xml/XmlCarMode;

    return-object p0
.end method

.method static synthetic access$002(Lcom/yanhua/femv2/activity/HexEditorActivity;Lcom/yanhua/femv2/xml/xml/XmlCarMode;)Lcom/yanhua/femv2/xml/xml/XmlCarMode;
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->carMode:Lcom/yanhua/femv2/xml/xml/XmlCarMode;

    return-object p1
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/HexEditorActivity;)Lcom/yanhua/femv2/support/HexCarArg;
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mHexCarArg:Lcom/yanhua/femv2/support/HexCarArg;

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/HexEditorActivity;Lcom/yanhua/femv2/support/HexCarArg;Lcom/yanhua/femv2/xml/xml/XmlCarMode;)Z
    .locals 0

    .line 71
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/activity/HexEditorActivity;->initTipModeMapAndPinConf(Lcom/yanhua/femv2/support/HexCarArg;Lcom/yanhua/femv2/xml/xml/XmlCarMode;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/HexEditorActivity;)Lcom/yanhua/femv2/presenter/HexPresenter;
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    return-object p0
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/activity/HexEditorActivity;)Ljava/util/Map;
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->tipModeMap:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/activity/HexEditorActivity;)Lcom/yanhua/femv2/xml/mode/PinConfig;
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

    return-object p0
.end method

.method static synthetic access$502(Lcom/yanhua/femv2/activity/HexEditorActivity;Lcom/yanhua/femv2/xml/mode/PinConfig;)Lcom/yanhua/femv2/xml/mode/PinConfig;
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

    return-object p1
.end method

.method private dismissDlg(Landroid/app/Dialog;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 198
    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 199
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method

.method private initTipModeMapAndPinConf(Lcom/yanhua/femv2/support/HexCarArg;Lcom/yanhua/femv2/xml/xml/XmlCarMode;)Z
    .locals 6

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    goto/16 :goto_0

    .line 499
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->tipModeMap:Ljava/util/Map;

    if-nez v1, :cond_1

    .line 500
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->tipModeMap:Ljava/util/Map;

    .line 501
    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->tipModeMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "ICProg"

    .line 503
    invoke-static {v3}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v0

    .line 504
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/HexCarArg;->getEcu()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/yanhua/femv2/support/HexCarArg;->getEcu()Ljava/lang/String;

    move-result-object p1

    const-string v4, "Eeprom"

    invoke-virtual {p1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v3, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x1

    aput-object p1, v2, v3

    .line 503
    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 505
    invoke-virtual {p2}, Lcom/yanhua/femv2/xml/xml/XmlCarMode;->getN()Ljava/lang/String;

    move-result-object p2

    const-string v2, "\\s+"

    const-string v4, ""

    invoke-virtual {p2, v2, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    const-string v2, ","

    invoke-virtual {p2, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 506
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-array p1, v1, [Ljava/lang/String;

    .line 508
    invoke-virtual {v2}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v4

    aput-object v4, p1, v0

    aget-object v4, p2, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    aput-object v4, p1, v3

    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-array v4, v1, [Ljava/lang/String;

    .line 509
    invoke-virtual {v2}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v0

    aget-object v5, p2, v1

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v3

    invoke-static {v4}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-array v5, v1, [Ljava/lang/String;

    .line 510
    invoke-virtual {v2}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v5, v0

    const/4 v2, 0x3

    aget-object p2, p2, v2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    aput-object p2, v5, v3

    invoke-static {v5}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-array v2, v2, [Ljava/lang/String;

    .line 511
    invoke-static {p1}, Lcom/yanhua/femv2/support/LocalResManager;->getRelationPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v0

    .line 512
    invoke-static {v4}, Lcom/yanhua/femv2/support/LocalResManager;->getRelationPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v3

    .line 513
    invoke-static {p2}, Lcom/yanhua/femv2/support/LocalResManager;->getRelationPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v1

    .line 511
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 514
    invoke-static {}, Lcom/yanhua/femv2/support/LocalResManager;->getInstance()Lcom/yanhua/femv2/support/LocalResManager;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/activity/HexEditorActivity$6;

    invoke-direct {v2, p0, p1, v4, p2}, Lcom/yanhua/femv2/activity/HexEditorActivity$6;-><init>(Lcom/yanhua/femv2/activity/HexEditorActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v0, v2}, Lcom/yanhua/femv2/support/LocalResManager;->checkLocalResource(Ljava/util/List;Lcom/yanhua/femv2/support/LocalResManager$Handler;)V

    return v3

    :cond_2
    :goto_0
    return v0
.end method

.method private showBsDlg()V
    .locals 2

    .line 461
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->bsDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-nez v0, :cond_0

    .line 462
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    iget-object v1, v1, Lcom/yanhua/femv2/common/AppContext;->currentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->bsDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 463
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->bsDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 464
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->bsDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->show()V

    :cond_1
    return-void
.end method

.method private showBussinessStateDlg()V
    .locals 1

    .line 468
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showBsDlg()V

    .line 469
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->bsDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->showCircleBar()V

    return-void
.end method

.method private startBussiness()V
    .locals 2

    .line 391
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object v0

    if-nez v0, :cond_0

    const v0, 0x7f100072

    .line 392
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 396
    :cond_0
    invoke-static {p0}, Lcom/yanhua/femv2/net/HostPot;->isWifiApOpen(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 397
    new-instance v0, Lcom/yanhua/femv2/activity/HexEditorActivity$3;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/HexEditorActivity$3;-><init>(Lcom/yanhua/femv2/activity/HexEditorActivity;)V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showHostPotHintDlg(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 409
    :cond_1
    sget v0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine;->CURRENT_VERSION_NUMBER:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 410
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->startBusiness()V

    goto :goto_0

    .line 412
    :cond_2
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->checkDevLoadStatus()V

    :goto_0
    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 599
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public bussinessExcption(Ljava/lang/String;)V
    .locals 2

    const-wide/16 v0, 0x0

    .line 485
    invoke-virtual {p0, v0, v1, p1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showAlertDlg(JLjava/lang/String;)V

    .line 486
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->dismissBussinessStateDlg()V

    return-void
.end method

.method public changeSuccess(Ljava/util/concurrent/LinkedBlockingQueue;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Lcom/yanhua/femv2/acdp2tcp/SendDataObject;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public checkDevLoadStatus()V
    .locals 4

    .line 420
    sget v0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine;->LOAD_DEV_STATUE:I

    if-eqz v0, :cond_4

    sget v0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine;->LOAD_DEV_STATUE:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 424
    :cond_0
    sget v0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine;->LOAD_DEV_STATUE:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    .line 426
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    iget-boolean v0, v0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mIsStartBusiness:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    iget-boolean v0, v0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mIsBeforeBusiness:Z

    if-nez v0, :cond_1

    .line 427
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->startBusiness()V

    goto :goto_1

    .line 429
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/utils/DialogUtils;->getInstance()Lcom/yanhua/femv2/utils/DialogUtils;

    move-result-object v0

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    iget-object v1, v1, Lcom/yanhua/femv2/common/AppContext;->currentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    const v2, 0x7f10052c

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/activity/HexEditorActivity$4;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/HexEditorActivity$4;-><init>(Lcom/yanhua/femv2/activity/HexEditorActivity;)V

    const/4 v3, 0x0

    invoke-virtual {v0, p0, v1, v2, v3}, Lcom/yanhua/femv2/utils/DialogUtils;->showTip(Landroid/content/Context;Ljava/lang/String;Lcom/yanhua/femv2/utils/DialogUtils$CallBack;Z)V

    goto :goto_1

    .line 442
    :cond_2
    sget v0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine;->LOAD_DEV_STATUE:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    .line 443
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->startBusiness()V

    goto :goto_1

    .line 445
    :cond_3
    sget v0, Lcom/yanhua/femv2/acdp2tcp/ConstDefine;->LOAD_DEV_STATUE:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_5

    .line 446
    invoke-static {}, Lcom/yanhua/femv2/utils/DialogUtils;->getInstance()Lcom/yanhua/femv2/utils/DialogUtils;

    move-result-object v0

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    iget-object v1, v1, Lcom/yanhua/femv2/common/AppContext;->currentActivity:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    const v2, 0x7f100516

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/activity/HexEditorActivity$5;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/HexEditorActivity$5;-><init>(Lcom/yanhua/femv2/activity/HexEditorActivity;)V

    invoke-virtual {v0, p0, v1, v2}, Lcom/yanhua/femv2/utils/DialogUtils;->showTip(Landroid/content/Context;Ljava/lang/String;Lcom/yanhua/femv2/utils/DialogUtils$CallBack;)V

    goto :goto_1

    .line 422
    :cond_4
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->startBusiness()V

    :cond_5
    :goto_1
    return-void
.end method

.method public checkPinInfo()V
    .locals 2

    .line 267
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object v0

    if-nez v0, :cond_0

    const v0, 0x7f100072

    .line 268
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 271
    :cond_0
    const-class v0, Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showFragment(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 272
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->startBussiness()V

    return-void
.end method

.method public currentMode(I)V
    .locals 0

    .line 613
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->dismissBussinessStateDlg()V

    return-void
.end method

.method public dismissBussinessStateDlg()V
    .locals 1

    .line 472
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->bsDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 473
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->bsDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->dismiss()V

    :cond_0
    return-void
.end method

.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 0

    if-eqz p3, :cond_4

    const/16 p1, 0x10

    if-eq p3, p1, :cond_2

    const/16 p1, 0x12

    if-eq p3, p1, :cond_0

    goto :goto_0

    .line 587
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->moreBtnDlg:Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->dismissDlg(Landroid/app/Dialog;)V

    .line 588
    sget-object p1, Lcom/yanhua/femv2/activity/HexEditorActivity;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "btnIndex:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 589
    iget-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    if-nez p1, :cond_1

    return-void

    .line 591
    :cond_1
    invoke-virtual {p1, p4}, Lcom/yanhua/femv2/presenter/HexPresenter;->onMoreDlgClick(I)V

    goto :goto_0

    :cond_2
    if-nez p4, :cond_3

    .line 579
    iget-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->shutDown()V

    .line 580
    iget-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mDialog:Landroid/app/Dialog;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->dismissDlg(Landroid/app/Dialog;)V

    .line 581
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->finish()V

    goto :goto_0

    .line 583
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mDialog:Landroid/app/Dialog;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->dismissDlg(Landroid/app/Dialog;)V

    goto :goto_0

    .line 573
    :cond_4
    iget-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mDialog:Landroid/app/Dialog;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->dismissDlg(Landroid/app/Dialog;)V

    :goto_0
    return-void
.end method

.method public endBusiness()V
    .locals 1

    .line 263
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    if-eqz v0, :cond_0

    .line 264
    invoke-virtual {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->shutDown()V

    :cond_0
    return-void
.end method

.method public endBussinessState()V
    .locals 2

    .line 480
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->dismissBussinessStateDlg()V

    .line 481
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mainFragment:Lcom/yanhua/femv2/fragment/HexMainFragment;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->setCheckDevData(Z)V

    return-void
.end method

.method public exeCheckPin(I)V
    .locals 1

    .line 386
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->setReadWriteTag(I)V

    .line 387
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->checkPinInfo()V

    return-void
.end method

.method public getCarMode()Lcom/yanhua/femv2/xml/xml/XmlCarMode;
    .locals 1

    .line 382
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->carMode:Lcom/yanhua/femv2/xml/xml/XmlCarMode;

    return-object v0
.end method

.method public getHexCarArg()Lcom/yanhua/femv2/support/HexCarArg;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mHexCarArg:Lcom/yanhua/femv2/support/HexCarArg;

    return-object v0
.end method

.method public getPinConfig()Lcom/yanhua/femv2/xml/mode/PinConfig;
    .locals 1

    .line 603
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

    return-object v0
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

    .line 563
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->tipModeMap:Ljava/util/Map;

    return-object v0
.end method

.method public initCarMode(Lcom/yanhua/femv2/support/HexCarArg;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "ICProg"

    .line 353
    invoke-static {v2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    .line 354
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/HexCarArg;->getEcu()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/yanhua/femv2/support/HexCarArg;->getEcu()Ljava/lang/String;

    move-result-object p1

    const-string v3, "Eeprom"

    invoke-virtual {p1, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    .line 353
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 355
    invoke-static {p1}, Lcom/yanhua/femv2/support/LocalResManager;->getRelationPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 357
    sget-object p1, Lcom/yanhua/femv2/activity/HexEditorActivity;->TAG:Ljava/lang/String;

    const-string v0, "initCarMode, relationPath is null"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 358
    sget-object p1, Lcom/yanhua/femv2/activity/HexEditorActivity;->TAG:Ljava/lang/String;

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 362
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/support/LocalResManager;->getInstance()Lcom/yanhua/femv2/support/LocalResManager;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/activity/HexEditorActivity$2;

    invoke-direct {v2, p0, p1}, Lcom/yanhua/femv2/activity/HexEditorActivity$2;-><init>(Lcom/yanhua/femv2/activity/HexEditorActivity;Ljava/lang/String;)V

    invoke-virtual {v1, v0, v2}, Lcom/yanhua/femv2/support/LocalResManager;->checkLocalResource(Ljava/lang/String;Lcom/yanhua/femv2/support/LocalResManager$Handler;)V

    return-void
.end method

.method public isInBussiness()Z
    .locals 1

    .line 239
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->getInBussiness()Z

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

    .line 347
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showExitActivityDlg()V

    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 607
    iget-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->shutDown()V

    .line 608
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 103
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 105
    sget-object p1, Lcom/yanhua/femv2/activity/HexEditorActivity;->TAG:Ljava/lang/String;

    const-string v0, "onCreate"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, -0x3

    invoke-virtual {p1, v0}, Landroid/view/Window;->setFormat(I)V

    .line 107
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->fragmentManager:Landroid/support/v4/app/FragmentManager;

    .line 108
    new-instance p1, Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/presenter/HexPresenter;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    .line 111
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const v0, 0x7f0c003f

    .line 138
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->setContentView(I)V

    const/4 v0, 0x0

    .line 139
    iput-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mCurrentFragmentClsName:Ljava/lang/String;

    .line 141
    const-class v0, Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showFragment(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 143
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 144
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    const-string v0, "HexEditorActivity"

    invoke-virtual {p1, v0, p0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->registerCurrentConnectModeListener(Ljava/lang/String;Lcom/yanhua/femv2/acdp2tcp/Controller$CurrentConnectModeListener;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 254
    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onDestroy()V

    .line 255
    sget-object v0, Lcom/yanhua/femv2/activity/HexEditorActivity;->TAG:Ljava/lang/String;

    const-string v1, "onDestroy"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 256
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    .line 257
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    if-eqz v0, :cond_0

    .line 258
    invoke-virtual {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->shutDown()V

    .line 259
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mDialog:Landroid/app/Dialog;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->dismissDlg(Landroid/app/Dialog;)V

    return-void
.end method

.method public onMainThread(Lcom/yanhua/femv2/fragment/HexPinStateFragment;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 317
    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->isBtnOk()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    .line 318
    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->isPinConnectOK()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 319
    const-class p1, Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showFragment(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 320
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showBussinessStateDlg()V

    .line 323
    iget-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->getReadWriteTag()I

    move-result p1

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 331
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mainFragment:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/HexMainFragment;->getWriteDevData()[B

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->writeHexData([B)V

    goto :goto_0

    .line 328
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->readHexData()V

    goto :goto_0

    .line 325
    :cond_2
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->dismissBussinessStateDlg()V

    goto :goto_0

    :cond_3
    const p1, 0x7f100277

    .line 336
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 338
    :cond_4
    const-class p1, Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showFragment(Ljava/lang/String;Landroid/os/Bundle;)V

    :goto_0
    return-void
.end method

.method public onMainThread(Lcom/yanhua/femv2/model/hex/ConnTypeResult;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 304
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/yanhua/femv2/acdp2tcp/Controller;->isExecutionOfBusiness:Z

    .line 305
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/hex/ConnTypeResult;->isCancel()Z

    move-result v0

    if-nez v0, :cond_0

    .line 307
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/presenter/HexPresenter;->setReadWriteTag(I)V

    .line 308
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/hex/ConnTypeResult;->getIndex()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->setHighVoltage(I)V

    .line 309
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->checkPinInfo()V

    goto :goto_0

    .line 311
    :cond_0
    const-class p1, Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showFragment(Ljava/lang/String;Landroid/os/Bundle;)V

    :goto_0
    return-void
.end method

.method public onMainThread(Lcom/yanhua/femv2/model/hex/KeyPress;)V
    .locals 0
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 343
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showExitActivityDlg()V

    return-void
.end method

.method public onMainThread(Lcom/yanhua/femv2/support/HexCarArg;)V
    .locals 0
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 281
    iput-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mHexCarArg:Lcom/yanhua/femv2/support/HexCarArg;

    .line 284
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->initCarMode(Lcom/yanhua/femv2/support/HexCarArg;)V

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public setProgressPercent(I)V
    .locals 1

    .line 188
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showBsDlg()V

    .line 189
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->bsDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setProgressBarPercent(I)V

    return-void
.end method

.method public showAlertDlg(JLjava/lang/String;)V
    .locals 2

    .line 229
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mDialog:Landroid/app/Dialog;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->dismissDlg(Landroid/app/Dialog;)V

    .line 230
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;-><init>(Landroid/content/Context;)V

    const v1, 0x7f10054a

    .line 231
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    move-result-object v1

    .line 232
    invoke-virtual {v1, p3}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    move-result-object p3

    .line 233
    invoke-virtual {p3}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->show()V

    .line 234
    invoke-virtual {v0, p1, p2}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setId(J)V

    .line 235
    iput-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method public showCheckPinState(Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Byte;",
            ">;)V"
        }
    .end annotation

    .line 490
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 491
    iget-object v1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->pinConfig:Lcom/yanhua/femv2/xml/mode/PinConfig;

    const-string v2, "pin_config_key"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 492
    check-cast p1, Ljava/util/HashMap;

    const-string v1, "pin_dev_ret_key"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 493
    const-class p1, Lcom/yanhua/femv2/fragment/HexPinStateFragment;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showFragment(Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method public showEditorData(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/HexMode;",
            ">;)V"
        }
    .end annotation

    .line 243
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mainFragment:Lcom/yanhua/femv2/fragment/HexMainFragment;

    if-eqz v0, :cond_0

    .line 244
    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->openHexEditor(Ljava/util/List;)V

    .line 245
    iget-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mainFragment:Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/HexMainFragment;->invalidateLoadPath()V

    :cond_0
    return-void
.end method

.method public showExitActivityDlg()V
    .locals 4

    .line 217
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mDialog:Landroid/app/Dialog;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->dismissDlg(Landroid/app/Dialog;)V

    .line 218
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;-><init>(Landroid/content/Context;)V

    const v1, 0x7f10054a

    .line 219
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    move-result-object v1

    const v2, 0x7f10029b

    .line 220
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/HexEditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    move-result-object v1

    const v2, 0x7f100539

    .line 221
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/HexEditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f1000a4

    invoke-virtual {p0, v3}, Lcom/yanhua/femv2/activity/HexEditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setBtnTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    move-result-object v1

    .line 222
    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->show()V

    .line 223
    iput-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method public showFragment(Ljava/lang/String;Landroid/os/Bundle;)V
    .locals 5

    if-eqz p1, :cond_6

    .line 148
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mCurrentFragmentClsName:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 149
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 151
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->fragmentManager:Landroid/support/v4/app/FragmentManager;

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    .line 152
    iget-object v1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->fragmentManager:Landroid/support/v4/app/FragmentManager;

    invoke-virtual {v1, p1}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v1

    const/4 v2, 0x0

    .line 154
    :goto_0
    iget-object v3, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->fragmentTags:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 155
    iget-object v3, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->fragmentManager:Landroid/support/v4/app/FragmentManager;

    iget-object v4, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->fragmentTags:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 156
    invoke-virtual {v3}, Landroid/support/v4/app/Fragment;->isAdded()Z

    move-result v4

    if-eqz v4, :cond_1

    iget-object v4, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->fragmentTags:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 157
    invoke-virtual {v0, v3}, Landroid/support/v4/app/FragmentTransaction;->hide(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    if-nez v1, :cond_3

    .line 162
    invoke-static {p0, p1, p2}, Landroid/support/v4/app/Fragment;->instantiate(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;)Landroid/support/v4/app/Fragment;

    move-result-object v1

    const p2, 0x7f090181

    .line 163
    invoke-virtual {v0, p2, v1, p1}, Landroid/support/v4/app/FragmentTransaction;->add(ILandroid/support/v4/app/Fragment;Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 164
    invoke-virtual {v0, p1}, Landroid/support/v4/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 165
    iget-object p2, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->fragmentTags:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    .line 166
    iget-object p2, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->fragmentTags:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 169
    :cond_3
    const-class v2, Lcom/yanhua/femv2/fragment/HexPinStateFragment;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 170
    move-object v2, v1

    check-cast v2, Lcom/yanhua/femv2/fragment/HexPinStateFragment;

    invoke-virtual {v2, p2}, Lcom/yanhua/femv2/fragment/HexPinStateFragment;->setView(Landroid/os/Bundle;)V

    .line 174
    :cond_4
    :goto_1
    iget-object p2, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mainFragment:Lcom/yanhua/femv2/fragment/HexMainFragment;

    if-nez p2, :cond_5

    const-class p2, Lcom/yanhua/femv2/fragment/HexMainFragment;

    invoke-virtual {p2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    .line 175
    move-object p2, v1

    check-cast p2, Lcom/yanhua/femv2/fragment/HexMainFragment;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mainFragment:Lcom/yanhua/femv2/fragment/HexMainFragment;

    .line 176
    :cond_5
    iput-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->mCurrentFragmentClsName:Ljava/lang/String;

    .line 178
    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentTransaction;->show(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentTransaction;->commitAllowingStateLoss()I

    :cond_6
    :goto_2
    return-void
.end method

.method public showHostPotHintDlg(Ljava/lang/Runnable;)V
    .locals 2

    .line 202
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;-><init>(Landroid/content/Context;)V

    const v1, 0x7f1001d1

    .line 203
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    .line 204
    new-instance v1, Lcom/yanhua/femv2/activity/HexEditorActivity$1;

    invoke-direct {v1, p0, v0, p1}, Lcom/yanhua/femv2/activity/HexEditorActivity$1;-><init>(Lcom/yanhua/femv2/activity/HexEditorActivity;Lcom/yanhua/femv2/ui/dlg/AlertDlg;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    .line 211
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->show()V

    return-void
.end method

.method public showMoreDlg(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 193
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;

    check-cast p2, Landroid/util/SparseArray;

    invoke-direct {v0, p0, p1, p2}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/util/SparseArray;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->moreBtnDlg:Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;

    .line 194
    iget-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->moreBtnDlg:Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->show()V

    return-void
.end method

.method public showProgress(Ljava/lang/String;)V
    .locals 1

    .line 182
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showBsDlg()V

    .line 183
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->bsDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 184
    iget-object p1, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->bsDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->showProgressBar()V

    return-void
.end method

.method public updateBussinessState(Ljava/lang/String;)V
    .locals 1

    .line 476
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showBussinessStateDlg()V

    .line 477
    iget-object v0, p0, Lcom/yanhua/femv2/activity/HexEditorActivity;->bsDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    return-void
.end method
