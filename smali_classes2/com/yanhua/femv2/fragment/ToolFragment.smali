.class public Lcom/yanhua/femv2/fragment/ToolFragment;
.super Landroid/support/v4/app/Fragment;
.source "ToolFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field public static final HEX_EDITOR:Ljava/lang/String; = "\u5b58\u50a8\u5668\u7f16\u7a0b"

.field public static MAIN_PAGE:Ljava/lang/String; = null

.field private static final TAG:Ljava/lang/String;

.field public static final WEBTYPE_APP:Ljava/lang/String; = "app"

.field public static final WEBTYPE_BUSINESS:Ljava/lang/String; = "business"

.field public static final WEBTYPE_MAIN:Ljava/lang/String; = "main"

.field public static final WEBTYPE_STATIC:Ljava/lang/String; = "static"

.field public static final WEBTYPE_YHSTORE:Ljava/lang/String; = "yhstore"

.field static isLoadShopweb:Z

.field private static mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

.field public static serialPortDataCilent:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;


# instance fields
.field private RelationPath:Ljava/lang/String;

.field private volatile beforeLoadState:I

.field private errorLoadLayout:Landroid/widget/LinearLayout;

.field private functionAdapter:Lcom/yanhua/femv2/adapter/FunctionAdapter;

.field private gridView:Landroid/widget/GridView;

.field private isAlreadyShow:Z

.field private isFront:Z

.field private isLoadFailed:Z

.field private lastBindTime:J

.field private mConnectTv:Landroid/widget/TextView;

.field private mContext:Landroid/content/Context;

.field mReceiver:Landroid/content/BroadcastReceiver;

.field private mScaningImg:Landroid/widget/ImageView;

.field private mSettingImg:Landroid/widget/ImageView;

.field private mSignalTv:Landroid/widget/TextView;

.field private uITitle:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 78
    const-class v0, Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/fragment/ToolFragment;->TAG:Ljava/lang/String;

    const-string v0, "index-bmw-fem.html"

    .line 86
    sput-object v0, Lcom/yanhua/femv2/fragment/ToolFragment;->MAIN_PAGE:Ljava/lang/String;

    const/4 v0, 0x0

    .line 101
    sput-boolean v0, Lcom/yanhua/femv2/fragment/ToolFragment;->isLoadShopweb:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 76
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    const/4 v0, -0x1

    .line 96
    iput v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->beforeLoadState:I

    const/4 v0, 0x1

    .line 99
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->isLoadFailed:Z

    const-string v0, ""

    .line 100
    iput-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->RelationPath:Ljava/lang/String;

    const/4 v0, 0x0

    .line 104
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->isAlreadyShow:Z

    const-wide/16 v0, 0x0

    .line 107
    iput-wide v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->lastBindTime:J

    .line 109
    new-instance v0, Lcom/yanhua/femv2/fragment/ToolFragment$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/ToolFragment$1;-><init>(Lcom/yanhua/femv2/fragment/ToolFragment;)V

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 76
    sget-object v0, Lcom/yanhua/femv2/fragment/ToolFragment;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/fragment/ToolFragment;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 76
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/fragment/ToolFragment;->setDevBindInfo(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/yanhua/femv2/fragment/ToolFragment;)Landroid/content/Context;
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/fragment/ToolFragment;)Landroid/widget/TextView;
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->uITitle:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$300()Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;
    .locals 1

    .line 76
    sget-object v0, Lcom/yanhua/femv2/fragment/ToolFragment;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    return-object v0
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/fragment/ToolFragment;Ljava/lang/String;)V
    .locals 0

    .line 76
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/ToolFragment;->refreshTitle(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/fragment/ToolFragment;)Landroid/widget/LinearLayout;
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->errorLoadLayout:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/fragment/ToolFragment;)Lcom/yanhua/femv2/adapter/FunctionAdapter;
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->functionAdapter:Lcom/yanhua/femv2/adapter/FunctionAdapter;

    return-object p0
.end method

.method static synthetic access$602(Lcom/yanhua/femv2/fragment/ToolFragment;Lcom/yanhua/femv2/adapter/FunctionAdapter;)Lcom/yanhua/femv2/adapter/FunctionAdapter;
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->functionAdapter:Lcom/yanhua/femv2/adapter/FunctionAdapter;

    return-object p1
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/fragment/ToolFragment;)Landroid/widget/GridView;
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->gridView:Landroid/widget/GridView;

    return-object p0
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/fragment/ToolFragment;Lcom/yanhua/femv2/model/other/FunctionItem;)V
    .locals 0

    .line 76
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/ToolFragment;->handItemEvent(Lcom/yanhua/femv2/model/other/FunctionItem;)V

    return-void
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/fragment/ToolFragment;)Ljava/lang/String;
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->RelationPath:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$902(Lcom/yanhua/femv2/fragment/ToolFragment;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->RelationPath:Ljava/lang/String;

    return-object p1
.end method

.method public static getInstance()Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;
    .locals 1

    .line 296
    sget-object v0, Lcom/yanhua/femv2/fragment/ToolFragment;->serialPortDataCilent:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    return-object v0
.end method

.method private handItemEvent(Lcom/yanhua/femv2/model/other/FunctionItem;)V
    .locals 3

    .line 520
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getKey()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "business"

    .line 524
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "static"

    .line 525
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "app"

    .line 587
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 589
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mContext:Landroid/content/Context;

    const-class v1, Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 590
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/fragment/ToolFragment;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    :cond_2
    const-string v1, "yhstore"

    .line 591
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 592
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getRelationPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 593
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mContext:Landroid/content/Context;

    const-class v2, Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 594
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/other/FunctionItem;->getRelationPath()Ljava/lang/String;

    move-result-object p1

    const-string v1, "load_url_key"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 595
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 526
    :cond_3
    :goto_0
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/fragment/ToolFragment$4;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/fragment/ToolFragment$4;-><init>(Lcom/yanhua/femv2/fragment/ToolFragment;Lcom/yanhua/femv2/model/other/FunctionItem;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_4
    :goto_1
    return-void
.end method

.method private declared-synchronized initDataForView(Z)V
    .locals 1

    monitor-enter p0

    if-nez p1, :cond_0

    .line 385
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/ToolFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/activity/MainActivity;

    const v0, 0x7f100218

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/MainActivity;->showProcessState(Ljava/lang/String;)V

    .line 387
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/fragment/ToolFragment$3;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/ToolFragment$3;-><init>(Lcom/yanhua/femv2/fragment/ToolFragment;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 517
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private initView(Landroid/view/View;)V
    .locals 2

    .line 260
    sget-object v0, Lcom/yanhua/femv2/fragment/ToolFragment;->TAG:Ljava/lang/String;

    const-string v1, "initView"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const v0, 0x7f0903d6

    .line 261
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090142

    .line 262
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->errorLoadLayout:Landroid/widget/LinearLayout;

    const v0, 0x7f0904ae

    .line 263
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->uITitle:Landroid/widget/TextView;

    const v0, 0x7f09041e

    .line 264
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mSettingImg:Landroid/widget/ImageView;

    const v0, 0x7f0903eb

    .line 265
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mScaningImg:Landroid/widget/ImageView;

    .line 266
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mSettingImg:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 267
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mScaningImg:Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0900d6

    .line 268
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mConnectTv:Landroid/widget/TextView;

    const v0, 0x7f090430

    .line 269
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mSignalTv:Landroid/widget/TextView;

    const v0, 0x7f090197

    .line 270
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/GridView;

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->gridView:Landroid/widget/GridView;

    const/4 p1, 0x0

    .line 272
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/ToolFragment;->initDataForView(Z)V

    const/4 p1, 0x1

    .line 273
    iput-boolean p1, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->isAlreadyShow:Z

    return-void
.end method

.method private refreshTitle(Ljava/lang/String;)V
    .locals 2

    .line 374
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/ToolFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/fragment/ToolFragment$2;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/fragment/ToolFragment$2;-><init>(Lcom/yanhua/femv2/fragment/ToolFragment;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private reloadView()V
    .locals 2

    .line 249
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/ToolFragment;->loadHtmlIndex()V

    .line 250
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-boolean v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    if-eqz v0, :cond_0

    .line 251
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->devName:Ljava/lang/String;

    .line 252
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v1

    iget-byte v1, v1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mSignal:B

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 251
    invoke-direct {p0, v0, v1}, Lcom/yanhua/femv2/fragment/ToolFragment;->setDevBindInfo(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 254
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mSignalTv:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 255
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mConnectTv:Landroid/widget/TextView;

    const v1, 0x7f100576

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/fragment/ToolFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method private setDevBindInfo(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 326
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 327
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mConnectTv:Landroid/widget/TextView;

    const v1, 0x7f100576

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/fragment/ToolFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 329
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mConnectTv:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 331
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mSignalTv:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p2, ""

    :cond_1
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 333
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/ToolFragment;->reSetView()V

    return-void
.end method

.method private showDialogForAutoGoShop()V
    .locals 5

    .line 601
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/GetImgUtils;->getLatestPhoto(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 602
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v1, 0x0

    .line 603
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/utils/GetImgUtils$ImgBean;

    .line 604
    iget-object v0, v0, Lcom/yanhua/femv2/utils/GetImgUtils$ImgBean;->imgUrl:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/QRCodeParseUtils;->syncDecodeQRCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "www.acdpmaster.com"

    .line 605
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 606
    new-instance v1, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    iget-object v2, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;-><init>(Landroid/content/Context;)V

    .line 607
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f100066

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 608
    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->show()V

    .line 609
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f10013c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 610
    iget-object v2, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f10013b

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f10013a

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setBtnTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 611
    new-instance v2, Lcom/yanhua/femv2/fragment/ToolFragment$5;

    invoke-direct {v2, p0, v0, v1}, Lcom/yanhua/femv2/fragment/ToolFragment$5;-><init>(Lcom/yanhua/femv2/fragment/ToolFragment;Ljava/lang/String;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;)V

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public initSerialPort()V
    .locals 1

    .line 290
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->getInstance(Landroid/content/Context;)Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/fragment/ToolFragment;->serialPortDataCilent:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    .line 291
    sget-object v0, Lcom/yanhua/femv2/fragment/ToolFragment;->serialPortDataCilent:Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->init()V

    return-void
.end method

.method public loadHtmlIndex()V
    .locals 2

    .line 278
    sget-object v0, Lcom/yanhua/femv2/fragment/ToolFragment;->TAG:Ljava/lang/String;

    const-string v1, "loadHtmlIndex"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 279
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->isLoadFailed:Z

    .line 280
    sget-object v0, Lcom/yanhua/femv2/common/AppFolderDef;->storagePath:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 281
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->init()Z

    .line 283
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/ToolFragment;->reSetView()V

    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 1

    .line 172
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 173
    sget-object p1, Lcom/yanhua/femv2/fragment/ToolFragment;->TAG:Ljava/lang/String;

    const-string v0, "onActivityCreated"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 301
    sget-object v0, Lcom/yanhua/femv2/fragment/ToolFragment;->TAG:Ljava/lang/String;

    const-string v1, "onClick"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 302
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0903d6

    if-eq p1, v0, :cond_2

    const v0, 0x7f0903eb

    if-eq p1, v0, :cond_1

    const v0, 0x7f09041e

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 304
    :cond_0
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mContext:Landroid/content/Context;

    const-class v1, Lcom/yanhua/femv2/activity/SettingActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 305
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 308
    :cond_1
    new-instance p1, Lcom/google/zxing/integration/android/IntentIntegrator;

    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/ToolFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/google/zxing/integration/android/IntentIntegrator;-><init>(Landroid/app/Activity;)V

    const-string v0, "isfromshop"

    const-string v1, "1"

    .line 309
    invoke-virtual {p1, v0, v1}, Lcom/google/zxing/integration/android/IntentIntegrator;->addExtra(Ljava/lang/String;Ljava/lang/Object;)Lcom/google/zxing/integration/android/IntentIntegrator;

    const/4 v0, 0x1

    .line 310
    invoke-virtual {p1, v0}, Lcom/google/zxing/integration/android/IntentIntegrator;->setBeepEnabled(Z)Lcom/google/zxing/integration/android/IntentIntegrator;

    .line 312
    const-class v0, Lcom/yanhua/femv2/activity/ScanActivity;

    invoke-virtual {p1, v0}, Lcom/google/zxing/integration/android/IntentIntegrator;->setCaptureActivity(Ljava/lang/Class;)Lcom/google/zxing/integration/android/IntentIntegrator;

    .line 313
    invoke-virtual {p1}, Lcom/google/zxing/integration/android/IntentIntegrator;->initiateScan()V

    goto :goto_0

    .line 316
    :cond_2
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getNetWorkStatus()I

    move-result p1

    if-lez p1, :cond_3

    .line 317
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/ToolFragment;->loadHtmlIndex()V

    :cond_3
    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 147
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 148
    sget-object p1, Lcom/yanhua/femv2/fragment/ToolFragment;->TAG:Ljava/lang/String;

    const-string v0, "onCreate"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/ToolFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mContext:Landroid/content/Context;

    .line 150
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 151
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mContext:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    sput-object p1, Lcom/yanhua/femv2/fragment/ToolFragment;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    .line 152
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "udp_dev_bind_event"

    .line 153
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "udp_dev_unbind_event"

    .line 154
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 155
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1, p1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 156
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/ToolFragment;->initSerialPort()V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    .line 163
    sget-object p1, Lcom/yanhua/femv2/fragment/ToolFragment;->TAG:Ljava/lang/String;

    const-string p2, "onCreateView"

    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/ToolFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const p2, 0x7f0c00b3

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x1

    .line 165
    iput-boolean p2, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->isLoadFailed:Z

    .line 166
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/ToolFragment;->initView(Landroid/view/View;)V

    return-object p1
.end method

.method public onDestroy()V
    .locals 2

    .line 217
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onDestroy()V

    .line 218
    sget-object v0, Lcom/yanhua/femv2/fragment/ToolFragment;->TAG:Ljava/lang/String;

    const-string v1, "onDestroy"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 220
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    .line 221
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 224
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 226
    :cond_0
    :goto_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method public onDestroyView()V
    .locals 0

    .line 212
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onDestroyView()V

    return-void
.end method

.method public onDetach()V
    .locals 2

    .line 231
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onDetach()V

    .line 232
    sget-object v0, Lcom/yanhua/femv2/fragment/ToolFragment;->TAG:Ljava/lang/String;

    const-string v1, "onDetach"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onHiddenChanged(Z)V
    .locals 0

    .line 236
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onHiddenChanged(Z)V

    if-nez p1, :cond_0

    .line 238
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/ToolFragment;->reloadView()V

    :cond_0
    return-void
.end method

.method public onMainThread(Lcom/yanhua/femv2/support/RefreshWebView;)V
    .locals 0
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const/4 p1, 0x1

    .line 243
    iput-boolean p1, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->isLoadFailed:Z

    .line 244
    iget-boolean p1, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->isFront:Z

    if-eqz p1, :cond_0

    .line 245
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/ToolFragment;->reloadView()V

    :cond_0
    return-void
.end method

.method public onPause()V
    .locals 2

    .line 199
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onPause()V

    .line 200
    sget-object v0, Lcom/yanhua/femv2/fragment/ToolFragment;->TAG:Ljava/lang/String;

    const-string v1, "onPause"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 201
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->isFront:Z

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 184
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onResume()V

    .line 185
    sget-object v0, Lcom/yanhua/femv2/fragment/ToolFragment;->TAG:Ljava/lang/String;

    const-string v1, "onResume 865"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    .line 186
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->isFront:Z

    .line 187
    sget-boolean v1, Lcom/yanhua/femv2/fragment/ToolFragment;->isLoadShopweb:Z

    if-nez v1, :cond_0

    .line 188
    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/ToolFragment;->showDialogForAutoGoShop()V

    .line 190
    :cond_0
    iget-boolean v1, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->isAlreadyShow:Z

    if-eqz v1, :cond_1

    const/4 v0, 0x0

    .line 191
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->isAlreadyShow:Z

    return-void

    .line 194
    :cond_1
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->initDataForView(Z)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 178
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onStart()V

    .line 179
    sget-object v0, Lcom/yanhua/femv2/fragment/ToolFragment;->TAG:Ljava/lang/String;

    const-string v1, "onStart"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStop()V
    .locals 2

    .line 206
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onStop()V

    .line 207
    sget-object v0, Lcom/yanhua/femv2/fragment/ToolFragment;->TAG:Ljava/lang/String;

    const-string v1, "onStop"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public reSetView()V
    .locals 7

    .line 337
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->lastBindTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    cmp-long v4, v0, v2

    if-lez v4, :cond_5

    .line 339
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-boolean v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    const-string v1, "ACDP-II"

    const-string v2, "Mini ACDP"

    const/4 v3, -0x1

    const/4 v4, 0x2

    const/4 v5, 0x1

    const-string v6, "current_version_number"

    if-eqz v0, :cond_2

    .line 340
    sget-object v0, Lcom/yanhua/femv2/fragment/ToolFragment;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    invoke-virtual {v0, v6, v3}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;I)I

    move-result v0

    .line 341
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object v3

    if-nez v3, :cond_0

    return-void

    .line 344
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v3

    invoke-virtual {v3}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceVersionType()I

    move-result v3

    if-eq v3, v0, :cond_4

    .line 345
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceVersionType()I

    move-result v0

    if-ne v0, v4, :cond_1

    .line 346
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->uITitle:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 347
    sget-object v0, Lcom/yanhua/femv2/fragment/ToolFragment;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    invoke-virtual {v0, v6, v4}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;I)V

    .line 348
    invoke-direct {p0, v5}, Lcom/yanhua/femv2/fragment/ToolFragment;->initDataForView(Z)V

    goto :goto_0

    .line 350
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->uITitle:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 351
    sget-object v0, Lcom/yanhua/femv2/fragment/ToolFragment;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    invoke-virtual {v0, v6, v5}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;I)V

    .line 352
    invoke-direct {p0, v5}, Lcom/yanhua/femv2/fragment/ToolFragment;->initDataForView(Z)V

    goto :goto_0

    .line 356
    :cond_2
    sget-object v0, Lcom/yanhua/femv2/fragment/ToolFragment;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    invoke-virtual {v0, v6, v3}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v4, :cond_3

    .line 358
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->uITitle:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 359
    sget-object v0, Lcom/yanhua/femv2/fragment/ToolFragment;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    invoke-virtual {v0, v6, v4}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;I)V

    .line 360
    invoke-direct {p0, v5}, Lcom/yanhua/femv2/fragment/ToolFragment;->initDataForView(Z)V

    goto :goto_0

    .line 362
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->uITitle:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 363
    sget-object v0, Lcom/yanhua/femv2/fragment/ToolFragment;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    invoke-virtual {v0, v6, v5}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;I)V

    .line 364
    invoke-direct {p0, v5}, Lcom/yanhua/femv2/fragment/ToolFragment;->initDataForView(Z)V

    .line 368
    :cond_4
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/yanhua/femv2/fragment/ToolFragment;->lastBindTime:J

    :cond_5
    return-void
.end method
