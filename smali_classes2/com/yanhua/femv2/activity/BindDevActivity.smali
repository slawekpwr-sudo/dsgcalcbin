.class public Lcom/yanhua/femv2/activity/BindDevActivity;
.super Landroid/app/Activity;
.source "BindDevActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;


# static fields
.field public static final DEV_MAC:Ljava/lang/String; = "dev_mac"

.field public static final DEV_NAME:Ljava/lang/String; = "dev_name"

.field public static final IS_SETTING_WIFI:Ljava/lang/String; = "is_setting_wifi"

.field private static final TAG:Ljava/lang/String; = "BindDevActivity"


# instance fields
.field private bindDevId:Ljava/lang/String;

.field private bindDevMac:Ljava/lang/String;

.field private bindDevName:Ljava/lang/String;

.field private bindDlg:Landroid/app/Dialog;

.field private handler:Landroid/os/Handler;

.field isActivitylive:Z

.field private isBinded:Z

.field private isFirstIn:Z

.field private isSettingWifi:Z

.field private isjumpmainactivity:Z

.field jumpTv:Landroid/widget/TextView;

.field private lastBindTime:J

.field private mAdapter:Lcom/yanhua/femv2/adapter/DeviceAdapter;

.field private mContext:Landroid/content/Context;

.field mDevNameTv:Landroid/widget/TextView;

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

.field mDevsLv:Landroid/widget/ListView;

.field private mDialog:Landroid/app/Dialog;

.field mReceiver:Landroid/content/BroadcastReceiver;

.field mRefreshImg:Landroid/widget/ImageView;

.field private unbinder:Lbutterknife/Unbinder;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 53
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 73
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->isFirstIn:Z

    const/4 v1, 0x0

    .line 74
    iput-object v1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->bindDlg:Landroid/app/Dialog;

    .line 75
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->isBinded:Z

    .line 79
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->isSettingWifi:Z

    .line 80
    iput-object v1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->bindDevMac:Ljava/lang/String;

    .line 81
    iput-object v1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->bindDevName:Ljava/lang/String;

    .line 83
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->isjumpmainactivity:Z

    .line 84
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->isActivitylive:Z

    const-wide/16 v0, 0x0

    .line 85
    iput-wide v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->lastBindTime:J

    .line 89
    new-instance v0, Lcom/yanhua/femv2/activity/BindDevActivity$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/BindDevActivity$1;-><init>(Lcom/yanhua/femv2/activity/BindDevActivity;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/BindDevActivity;)Z
    .locals 0

    .line 53
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->isBinded:Z

    return p0
.end method

.method static synthetic access$002(Lcom/yanhua/femv2/activity/BindDevActivity;Z)Z
    .locals 0

    .line 53
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->isBinded:Z

    return p1
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/BindDevActivity;)Landroid/app/Dialog;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->bindDlg:Landroid/app/Dialog;

    return-object p0
.end method

.method static synthetic access$102(Lcom/yanhua/femv2/activity/BindDevActivity;Landroid/app/Dialog;)Landroid/app/Dialog;
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->bindDlg:Landroid/app/Dialog;

    return-object p1
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/BindDevActivity;)Z
    .locals 0

    .line 53
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->isFirstIn:Z

    return p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/BindDevActivity;)Z
    .locals 0

    .line 53
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->isSettingWifi:Z

    return p0
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/activity/BindDevActivity;)Z
    .locals 0

    .line 53
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->isjumpmainactivity:Z

    return p0
.end method

.method static synthetic access$402(Lcom/yanhua/femv2/activity/BindDevActivity;Z)Z
    .locals 0

    .line 53
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->isjumpmainactivity:Z

    return p1
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/activity/BindDevActivity;)Landroid/os/Handler;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/activity/BindDevActivity;)Lcom/yanhua/femv2/adapter/DeviceAdapter;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mAdapter:Lcom/yanhua/femv2/adapter/DeviceAdapter;

    return-object p0
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/activity/BindDevActivity;)Ljava/util/List;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDeviceInfos:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/activity/BindDevActivity;)Ljava/util/concurrent/ConcurrentMap;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDeviceInfoMaps:Ljava/util/concurrent/ConcurrentMap;

    return-object p0
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/activity/BindDevActivity;Ljava/util/concurrent/ConcurrentMap;)V
    .locals 0

    .line 53
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/BindDevActivity;->handlerView(Ljava/util/concurrent/ConcurrentMap;)V

    return-void
.end method

.method private declared-synchronized handlerView(Ljava/util/concurrent/ConcurrentMap;)V
    .locals 6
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

    .line 330
    :try_start_0
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 331
    invoke-interface {v0, p1}, Ljava/util/concurrent/ConcurrentMap;->putAll(Ljava/util/Map;)V

    .line 332
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDeviceInfos:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 333
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDeviceInfoMaps:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p1}, Ljava/util/concurrent/ConcurrentMap;->clear()V

    .line 334
    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->size()I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x1

    if-ge p1, v1, :cond_0

    .line 335
    monitor-exit p0

    return-void

    .line 337
    :cond_0
    :try_start_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDeviceInfoMaps:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p1, v0}, Ljava/util/concurrent/ConcurrentMap;->putAll(Ljava/util/Map;)V

    .line 339
    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 340
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/device/mode/DeviceInfo;

    .line 341
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ACDP"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CCDP"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 342
    :cond_2
    iget-object v1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDeviceInfos:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 345
    :cond_3
    iget-boolean v1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->isSettingWifi:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->bindDevMac:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->bindDevMac:Ljava/lang/String;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->bindDevMac:Ljava/lang/String;

    .line 346
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getMac()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    :cond_4
    iget-object v1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->bindDevName:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->bindDevName:Ljava/lang/String;

    .line 347
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 349
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->lastBindTime:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x7d0

    cmp-long v5, v1, v3

    if-lez v5, :cond_1

    .line 350
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/BindDevActivity;->startBindDevPro(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V

    .line 351
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->lastBindTime:J

    goto :goto_0

    .line 356
    :cond_6
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mAdapter:Lcom/yanhua/femv2/adapter/DeviceAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDeviceInfos:Ljava/util/List;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/adapter/DeviceAdapter;->setData(Ljava/util/List;)V

    .line 357
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mAdapter:Lcom/yanhua/femv2/adapter/DeviceAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/DeviceAdapter;->notifyDataSetChanged()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 358
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private startBindDevPro(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V
    .locals 1

    .line 312
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 314
    :cond_0
    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceID()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->bindDevId:Ljava/lang/String;

    .line 315
    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 316
    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/support/LanguageChange;->isNeedChangeLang(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 318
    new-instance p1, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;-><init>(Landroid/content/Context;)V

    const v0, 0x7f10054f

    .line 319
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/BindDevActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 320
    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    .line 321
    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->show()V

    .line 322
    iput-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDialog:Landroid/app/Dialog;

    goto :goto_0

    .line 324
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->bindDev(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 411
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public bindDeviceOk()Landroid/app/Dialog;
    .locals 5

    .line 360
    new-instance v0, Landroid/app/Dialog;

    const v1, 0x7f1100ca

    invoke-direct {v0, p0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 361
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0c017a

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0904a5

    .line 362
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const v3, 0x7f10012f

    .line 363
    invoke-virtual {p0, v3}, Lcom/yanhua/femv2/activity/BindDevActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v2, 0x7f0900df

    .line 364
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    const v3, 0x7f0900aa

    .line 365
    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    const v3, 0x7f100249

    .line 366
    invoke-virtual {p0, v3}, Lcom/yanhua/femv2/activity/BindDevActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 367
    new-instance v3, Lcom/yanhua/femv2/activity/BindDevActivity$2;

    invoke-direct {v3, p0, v0}, Lcom/yanhua/femv2/activity/BindDevActivity$2;-><init>(Lcom/yanhua/femv2/activity/BindDevActivity;Landroid/app/Dialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 382
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    const/4 v1, 0x0

    .line 383
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    return-object v0
.end method

.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 0

    if-eqz p3, :cond_2

    const/16 p1, 0x10

    if-eq p3, p1, :cond_0

    goto :goto_0

    .line 393
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDialog:Landroid/app/Dialog;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 394
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    :cond_1
    if-nez p4, :cond_2

    .line 397
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p1

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->bindDevId:Ljava/lang/String;

    const-string p3, "last_bind_dev_id"

    .line 398
    invoke-virtual {p1, p3, p2}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Ljava/lang/String;)Z

    .line 399
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    sget-object p2, Lcom/yanhua/femv2/support/LanguageChange;->CHANGE_LANGUAGE_CHINA:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/common/AppContext;->setLanguage(Ljava/lang/String;)V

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

    .line 276
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->isBinded:Z

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->isFirstIn:Z

    if-nez p1, :cond_0

    .line 277
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/common/AppContext;->closeActivitis()V

    :cond_0
    const/4 p1, 0x0

    .line 279
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->isActivitylive:Z

    .line 280
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/BindDevActivity;->finish()V

    return-void
.end method

.method public onClickJumpStep(Landroid/view/View;)V
    .locals 2

    .line 266
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 267
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->isFirstIn:Z

    const-string v1, "FIRST_IN"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 268
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/BindDevActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onClickUnbind(Landroid/view/View;)V
    .locals 1

    .line 289
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p1

    iget-object p1, p1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mHost:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 292
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->unBindDev()V

    .line 293
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/device/DeviceManager;->setDeviceInfo(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V

    .line 294
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDevNameTv:Landroid/widget/TextView;

    const v0, 0x7f10056c

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/BindDevActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 187
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 188
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->isActivitylive:Z

    .line 189
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V

    .line 190
    new-instance p1, Landroid/os/Handler;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/BindDevActivity;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->handler:Landroid/os/Handler;

    .line 191
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/BindDevActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 192
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/BindDevActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "FIRST_IN"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->isFirstIn:Z

    .line 193
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/BindDevActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "is_setting_wifi"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->isSettingWifi:Z

    .line 194
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/BindDevActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "dev_mac"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->bindDevMac:Ljava/lang/String;

    .line 195
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/BindDevActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "dev_name"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->bindDevName:Ljava/lang/String;

    :cond_0
    const p1, 0x7f0c0021

    .line 199
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/BindDevActivity;->setContentView(I)V

    .line 200
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->unbinder:Lbutterknife/Unbinder;

    .line 201
    iput-object p0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mContext:Landroid/content/Context;

    .line 202
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDeviceInfos:Ljava/util/List;

    .line 203
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDeviceInfoMaps:Ljava/util/concurrent/ConcurrentMap;

    .line 204
    new-instance p1, Lcom/yanhua/femv2/adapter/DeviceAdapter;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDeviceInfos:Ljava/util/List;

    invoke-direct {p1, p0, v1}, Lcom/yanhua/femv2/adapter/DeviceAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mAdapter:Lcom/yanhua/femv2/adapter/DeviceAdapter;

    .line 205
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDevsLv:Landroid/widget/ListView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mAdapter:Lcom/yanhua/femv2/adapter/DeviceAdapter;

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 206
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDevsLv:Landroid/widget/ListView;

    invoke-virtual {p1, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 207
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mRefreshImg:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/AnimationDrawable;

    .line 208
    invoke-virtual {p1}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    .line 209
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mRefreshImg:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 210
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->isFirstIn:Z

    if-nez p1, :cond_1

    .line 211
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->jumpTv:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 212
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/common/AppContext;->put(Landroid/app/Activity;)V

    .line 213
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->bindDlg:Landroid/app/Dialog;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/app/Dialog;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 214
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->bindDlg:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    :cond_2
    const/4 p1, 0x0

    .line 215
    iput-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->bindDlg:Landroid/app/Dialog;

    .line 218
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "udp_dev_discover_event"

    .line 219
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "udp_dev_bind_event"

    .line 220
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "udp_dev_unbind_event"

    .line 221
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 222
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/activity/BindDevActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 223
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object p1

    const v0, 0x7f10056c

    if-eqz p1, :cond_4

    .line 225
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v1

    iget-boolean v1, v1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    if-eqz v1, :cond_3

    .line 226
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDevNameTv:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 228
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDevNameTv:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/BindDevActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 231
    :cond_4
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDevNameTv:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/BindDevActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 256
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    const/4 v0, 0x0

    .line 257
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->isActivitylive:Z

    .line 258
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 259
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/common/AppContext;->popActivity(Landroid/app/Activity;)Landroid/app/Activity;

    .line 260
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/BindDevActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 261
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->unbinder:Lbutterknife/Unbinder;

    invoke-interface {v0}, Lbutterknife/Unbinder;->unbind()V

    .line 262
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/BindDevActivity;->finish()V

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

    .line 299
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mAdapter:Lcom/yanhua/femv2/adapter/DeviceAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/DeviceAdapter;->getDatas()Ljava/util/List;

    move-result-object p1

    .line 300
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

    .line 301
    invoke-virtual {p2, p4}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->setIsCheck(Z)V

    goto :goto_0

    .line 303
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mAdapter:Lcom/yanhua/femv2/adapter/DeviceAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/DeviceAdapter;->getDatas()Ljava/util/List;

    move-result-object p1

    .line 304
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/mode/DeviceInfo;

    .line 305
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/BindDevActivity;->startBindDevPro(Lcom/yanhua/femv2/device/mode/DeviceInfo;)V

    return-void
.end method

.method protected onPause()V
    .locals 0

    .line 250
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 236
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 237
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDeviceInfoMaps:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->clear()V

    .line 238
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getScanDeviceList()Ljava/util/concurrent/ConcurrentMap;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 239
    invoke-interface {v0}, Ljava/util/concurrent/ConcurrentMap;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 240
    iget-object v1, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDeviceInfoMaps:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1, v0}, Ljava/util/concurrent/ConcurrentMap;->putAll(Ljava/util/Map;)V

    .line 242
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-boolean v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    if-nez v0, :cond_1

    .line 243
    iget-object v0, p0, Lcom/yanhua/femv2/activity/BindDevActivity;->mDeviceInfoMaps:Ljava/util/concurrent/ConcurrentMap;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/BindDevActivity;->handlerView(Ljava/util/concurrent/ConcurrentMap;)V

    :cond_1
    return-void
.end method
