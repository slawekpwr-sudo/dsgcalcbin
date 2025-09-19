.class public Lcom/yanhua/femv2/common/AppContext;
.super Landroid/app/Application;
.source "AppContext.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/common/AppContext$MyRYReceiveListener;,
        Lcom/yanhua/femv2/common/AppContext$MySendMessageListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static activities:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static app:Lcom/yanhua/femv2/common/AppContext;

.field private static mExecutorService:Ljava/util/concurrent/ExecutorService;

.field public static mHandler:Landroid/os/Handler;

.field public static mainActivity:Landroid/app/Activity;

.field private static netStateListener:Lcom/yanhua/femv2/common/NetworkStatusListener;

.field public static userInfoProvider:Lcom/yanhua/femv2/rongcloud/provider/UserInfoProvider;


# instance fields
.field public currentActivity:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 118
    const-class v0, Lcom/yanhua/femv2/common/AppContext;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/common/AppContext;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 116
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 116
    sget-object v0, Lcom/yanhua/femv2/common/AppContext;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method public static addNetStateListener(Lcom/yanhua/femv2/common/INetStateInterface;)V
    .locals 1

    .line 557
    sget-object v0, Lcom/yanhua/femv2/common/AppContext;->netStateListener:Lcom/yanhua/femv2/common/NetworkStatusListener;

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/common/NetworkStatusListener;->addListener(Lcom/yanhua/femv2/common/INetStateInterface;)V

    return-void
.end method

.method public static getCurProcessName(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 475
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    const-string v1, "activity"

    .line 477
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    .line 479
    invoke-virtual {p0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object p0

    .line 478
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 480
    iget v2, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    if-ne v2, v0, :cond_0

    .line 481
    iget-object p0, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getExecutorService()Ljava/util/concurrent/ExecutorService;
    .locals 1

    .line 564
    sget-object v0, Lcom/yanhua/femv2/common/AppContext;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method public static declared-synchronized getInstance()Lcom/yanhua/femv2/common/AppContext;
    .locals 2

    const-class v0, Lcom/yanhua/femv2/common/AppContext;

    monitor-enter v0

    .line 163
    :try_start_0
    sget-object v1, Lcom/yanhua/femv2/common/AppContext;->app:Lcom/yanhua/femv2/common/AppContext;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static getNetWorkStatus()I
    .locals 3

    .line 536
    sget-object v0, Lcom/yanhua/femv2/common/AppContext;->app:Lcom/yanhua/femv2/common/AppContext;

    const-string v1, "connectivity"

    .line 537
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/common/AppContext;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 538
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 539
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 540
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->getType()I

    move-result v0

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    if-nez v0, :cond_1

    const/4 v1, 0x2

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private initRongCloud()V
    .locals 2

    const-string v0, "z3v5yqkbvhj70"

    .line 383
    invoke-static {p0, v0}, Lio/rong/imkit/RongIM;->init(Landroid/app/Application;Ljava/lang/String;)V

    .line 390
    invoke-virtual {p0}, Lcom/yanhua/femv2/common/AppContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/common/AppContext;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.yanhua.femv2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 395
    :try_start_0
    new-instance v0, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;

    invoke-direct {v0}, Lcom/yanhua/femv2/rongcloud/provider/FileMessageProvider;-><init>()V

    invoke-static {v0}, Lio/rong/imkit/RongIM;->registerMessageTemplate(Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;)V

    .line 396
    new-instance v0, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;

    invoke-direct {v0}, Lcom/yanhua/femv2/rongcloud/provider/TextMessageProvider;-><init>()V

    invoke-static {v0}, Lio/rong/imkit/RongIM;->registerMessageTemplate(Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;)V

    .line 397
    new-instance v0, Lcom/yanhua/femv2/rongcloud/provider/TransTextMessageProvider;

    invoke-direct {v0}, Lcom/yanhua/femv2/rongcloud/provider/TransTextMessageProvider;-><init>()V

    invoke-static {v0}, Lio/rong/imkit/RongIM;->registerMessageTemplate(Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;)V

    .line 398
    new-instance v0, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider;

    invoke-direct {v0}, Lcom/yanhua/femv2/rongcloud/provider/GroupEventMsgProvider;-><init>()V

    invoke-static {v0}, Lio/rong/imkit/RongIM;->registerMessageTemplate(Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;)V

    .line 399
    new-instance v0, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider;

    invoke-direct {v0}, Lcom/yanhua/femv2/rongcloud/provider/ImageMessgeProvider;-><init>()V

    invoke-static {v0}, Lio/rong/imkit/RongIM;->registerMessageTemplate(Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;)V

    .line 400
    new-instance v0, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider;

    invoke-direct {v0}, Lcom/yanhua/femv2/rongcloud/provider/OrderInformationMessageProvider;-><init>()V

    invoke-static {v0}, Lio/rong/imkit/RongIM;->registerMessageTemplate(Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;)V

    .line 401
    new-instance v0, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider;

    invoke-direct {v0}, Lcom/yanhua/femv2/rongcloud/provider/BargainingOrderMessageProvider;-><init>()V

    invoke-static {v0}, Lio/rong/imkit/RongIM;->registerMessageTemplate(Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;)V

    .line 402
    new-instance v0, Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider;

    invoke-direct {v0}, Lcom/yanhua/femv2/rongcloud/provider/OrderDetailMessageProvider;-><init>()V

    invoke-static {v0}, Lio/rong/imkit/RongIM;->registerMessageTemplate(Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;)V

    .line 403
    new-instance v0, Lcom/yanhua/femv2/rongcloud/provider/ShareTextACDPMessageProvider;

    invoke-direct {v0}, Lcom/yanhua/femv2/rongcloud/provider/ShareTextACDPMessageProvider;-><init>()V

    invoke-static {v0}, Lio/rong/imkit/RongIM;->registerMessageTemplate(Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;)V

    .line 410
    const-class v0, Lcom/yanhua/femv2/rongcloud/message/TransTextMessage;

    invoke-static {v0}, Lio/rong/imkit/RongIM;->registerMessageType(Ljava/lang/Class;)V

    .line 411
    const-class v0, Lcom/yanhua/femv2/rongcloud/message/GroupMemberEventMessage;

    invoke-static {v0}, Lio/rong/imkit/RongIM;->registerMessageType(Ljava/lang/Class;)V

    .line 412
    const-class v0, Lcom/yanhua/femv2/rongcloud/message/OrderInformationMessage;

    invoke-static {v0}, Lio/rong/imkit/RongIM;->registerMessageType(Ljava/lang/Class;)V

    .line 413
    const-class v0, Lcom/yanhua/femv2/rongcloud/message/BargainingOrderMessage;

    invoke-static {v0}, Lio/rong/imkit/RongIM;->registerMessageType(Ljava/lang/Class;)V

    .line 414
    const-class v0, Lcom/yanhua/femv2/rongcloud/message/OrderDetailMessage;

    invoke-static {v0}, Lio/rong/imkit/RongIM;->registerMessageType(Ljava/lang/Class;)V

    .line 415
    const-class v0, Lcom/yanhua/femv2/rongcloud/message/ShareTextToACDPMessage;

    invoke-static {v0}, Lio/rong/imkit/RongIM;->registerMessageType(Ljava/lang/Class;)V

    .line 416
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongIM;->setMessageAttachedUserInfo(Z)V

    .line 420
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/common/AppContext$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/common/AppContext$1;-><init>(Lcom/yanhua/femv2/common/AppContext;)V

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongIM;->setGroupMembersProvider(Lio/rong/imkit/RongIM$IGroupMembersProvider;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 452
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private initUmengSDK()V
    .locals 3

    const/4 v0, 0x1

    .line 679
    invoke-static {v0}, Lcom/umeng/commonsdk/UMConfigure;->setLogEnabled(Z)V

    .line 681
    invoke-static {p0}, Lcom/yanhua/femv2/helper/PushHelper;->preInit(Landroid/content/Context;)V

    .line 683
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    const-string v1, "agreement_accepted"

    const/4 v2, 0x0

    .line 684
    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 688
    :cond_0
    invoke-static {p0}, Lcom/umeng/commonsdk/utils/UMUtils;->isMainProgress(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 692
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/common/AppContext$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/common/AppContext$2;-><init>(Lcom/yanhua/femv2/common/AppContext;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 706
    :cond_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/common/AppContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/helper/PushHelper;->init(Landroid/content/Context;)V

    :goto_0
    return-void
.end method

.method private isAssetsFileExist(Ljava/lang/String;)Z
    .locals 1

    .line 369
    :try_start_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/common/AppContext;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 371
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception p1

    .line 375
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public static isWifiEnable()Z
    .locals 2

    .line 553
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getNetWorkStatus()I

    move-result v0

    const/4 v1, 0x1

    if-ne v1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private registerActivityLifecycleCallback()V
    .locals 1

    .line 712
    new-instance v0, Lcom/yanhua/femv2/common/AppContext$3;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/common/AppContext$3;-><init>(Lcom/yanhua/femv2/common/AppContext;)V

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/common/AppContext;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method

.method private registerUncaughtExceptionHandler()V
    .locals 1

    .line 489
    invoke-static {}, Lcom/yanhua/femv2/common/AppException;->getInstance()Lcom/yanhua/femv2/common/AppException;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/common/AppException;->init(Landroid/content/Context;)V

    .line 490
    invoke-static {}, Lcom/yanhua/femv2/common/AppException;->getInstance()Lcom/yanhua/femv2/common/AppException;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    return-void
.end method

.method public static removeNetStateListener(Lcom/yanhua/femv2/common/INetStateInterface;)V
    .locals 1

    .line 560
    sget-object v0, Lcom/yanhua/femv2/common/AppContext;->netStateListener:Lcom/yanhua/femv2/common/NetworkStatusListener;

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/common/NetworkStatusListener;->removeListener(Lcom/yanhua/femv2/common/INetStateInterface;)V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    .line 507
    invoke-super {p0, p1}, Landroid/app/Application;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public clear()V
    .locals 1

    .line 154
    sget-object v0, Lcom/yanhua/femv2/common/AppContext;->activities:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public closeActivitis()V
    .locals 2

    const/4 v0, 0x0

    .line 148
    :goto_0
    sget-object v1, Lcom/yanhua/femv2/common/AppContext;->activities:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 149
    sget-object v1, Lcom/yanhua/femv2/common/AppContext;->activities:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->finish()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public initRongYun()V
    .locals 3

    .line 462
    invoke-direct {p0}, Lcom/yanhua/femv2/common/AppContext;->initRongCloud()V

    .line 463
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/common/AppContext$MySendMessageListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/yanhua/femv2/common/AppContext$MySendMessageListener;-><init>(Lcom/yanhua/femv2/common/AppContext;Lcom/yanhua/femv2/common/AppContext$1;)V

    invoke-virtual {v0, v1}, Lio/rong/imkit/RongIM;->setSendMessageListener(Lio/rong/imkit/RongIM$OnSendMessageListener;)V

    .line 464
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/common/AppContext$MyRYReceiveListener;

    invoke-direct {v1, p0, v2}, Lcom/yanhua/femv2/common/AppContext$MyRYReceiveListener;-><init>(Lcom/yanhua/femv2/common/AppContext;Lcom/yanhua/femv2/common/AppContext$1;)V

    const/4 v2, 0x0

    new-array v2, v2, [Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v0, v1, v2}, Lio/rong/imkit/RongIM;->setOnReceiveUnreadCountChangedListener(Lio/rong/imkit/RongIM$OnReceiveUnreadCountChangedListener;[Lio/rong/imlib/model/Conversation$ConversationType;)V

    return-void
.end method

.method public onCreate()V
    .locals 3

    .line 169
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 171
    invoke-static {p0}, Lcom/yanhua/femv2/common/AppContext;->getCurProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 173
    invoke-virtual {p0}, Lcom/yanhua/femv2/common/AppContext;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 175
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 176
    sput-object p0, Lcom/yanhua/femv2/common/AppContext;->app:Lcom/yanhua/femv2/common/AppContext;

    .line 177
    invoke-static {p0}, Lcom/yanhua/femv2/support/LanguageChange;->init(Landroid/content/Context;)Z

    .line 178
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/yanhua/femv2/common/AppContext;->mHandler:Landroid/os/Handler;

    .line 179
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/common/AppContext;->activities:Ljava/util/List;

    .line 181
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/common/AppContext;->initRongYun()V

    .line 184
    invoke-static {p0}, Lcom/mob/MobSDK;->init(Landroid/content/Context;)V

    .line 187
    new-instance v0, Lcom/yanhua/femv2/common/NetworkStatusListener;

    invoke-direct {v0}, Lcom/yanhua/femv2/common/NetworkStatusListener;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/common/AppContext;->netStateListener:Lcom/yanhua/femv2/common/NetworkStatusListener;

    .line 188
    sget-object v0, Lcom/yanhua/femv2/common/AppContext;->netStateListener:Lcom/yanhua/femv2/common/NetworkStatusListener;

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/common/NetworkStatusListener;->regBroadcastReceiver(Landroid/content/Context;)V

    .line 190
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/common/AppContext;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 194
    invoke-static {p0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->init(Landroid/content/Context;)V

    .line 195
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    .line 196
    invoke-virtual {v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->creatPushMsgTable()V

    .line 198
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    const/4 v1, 0x1

    const-string v2, "switch_server"

    invoke-virtual {v0, v2, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "112.124.26.243"

    const-string v2, "8090"

    .line 200
    invoke-static {v0, v2}, Lcom/yanhua/http/HttpServerReq;->init(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string v0, "192.168.1.37"

    const-string v2, "8091"

    .line 203
    invoke-static {v0, v2}, Lcom/yanhua/http/HttpServerReq;->init(Ljava/lang/String;Ljava/lang/String;)V

    .line 208
    :goto_0
    invoke-static {v1}, Lcom/yanhua/femv2/support/LocalResManager;->init(Z)V

    .line 211
    invoke-direct {p0}, Lcom/yanhua/femv2/common/AppContext;->registerUncaughtExceptionHandler()V

    .line 212
    invoke-static {v1}, Landroid/webkit/WebView;->setWebContentsDebuggingEnabled(Z)V

    .line 213
    invoke-virtual {p0}, Lcom/yanhua/femv2/common/AppContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "c679e5b545"

    invoke-static {v0, v2, v1}, Lcom/tencent/bugly/crashreport/CrashReport;->initCrashReport(Landroid/content/Context;Ljava/lang/String;Z)V

    const-string v0, "2d4b88cf40af38f4"

    .line 217
    invoke-static {p0, v0}, Lcom/youdao/sdk/app/YouDaoApplication;->init(Landroid/content/Context;Ljava/lang/String;)V

    .line 220
    invoke-virtual {p0}, Lcom/yanhua/femv2/common/AppContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f030031

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/support/TranslateLanguage;->setLanguageList([Ljava/lang/String;)V

    .line 223
    new-instance v0, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;

    invoke-direct {v0}, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;-><init>()V

    const-string v2, "www.iccdp.com"

    .line 224
    invoke-virtual {v0, v2}, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->setHost(Ljava/lang/String;)V

    const-string v2, "20080"

    .line 225
    invoke-virtual {v0, v2}, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->setPort(Ljava/lang/String;)V

    .line 227
    invoke-virtual {v0, v1}, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->setDbgServer(Z)V

    .line 228
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerUpdateResLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/rong_yun_server/RSHttpConnectParam;->setLanguage(Ljava/lang/String;)V

    .line 230
    :try_start_0
    invoke-static {v0}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->init(Lcom/yanhua/rong_yun_server/RSConnectParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 232
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 233
    sget-object v0, Lcom/yanhua/femv2/common/AppContext;->TAG:Ljava/lang/String;

    const-string v1, "\u521d\u59cb\u5316\u878d\u4e91\u670d\u52a1\u5668\u4ea4\u4e92\u6a21\u5757\u5931\u8d25"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 234
    sget-object v0, Lcom/yanhua/femv2/common/AppContext;->TAG:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 238
    :goto_1
    invoke-static {p0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->autoLogin(Landroid/content/Context;)V

    .line 240
    :cond_1
    invoke-direct {p0}, Lcom/yanhua/femv2/common/AppContext;->registerActivityLifecycleCallback()V

    .line 243
    :cond_2
    invoke-direct {p0}, Lcom/yanhua/femv2/common/AppContext;->initUmengSDK()V

    return-void
.end method

.method public onTerminate()V
    .locals 2

    .line 513
    invoke-super {p0}, Landroid/app/Application;->onTerminate()V

    .line 517
    sget-object v0, Lcom/yanhua/femv2/common/AppContext;->netStateListener:Lcom/yanhua/femv2/common/NetworkStatusListener;

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/common/NetworkStatusListener;->unregBroadcastReceiver(Landroid/content/Context;)V

    .line 518
    sget-object v0, Lcom/yanhua/femv2/common/AppContext;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    sget-object v0, Lcom/yanhua/femv2/common/AppContext;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->isTerminated()Z

    move-result v0

    if-nez v0, :cond_0

    .line 519
    sget-object v0, Lcom/yanhua/femv2/common/AppContext;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 520
    sput-object v1, Lcom/yanhua/femv2/common/AppContext;->mExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 522
    :cond_0
    sget-object v0, Lcom/yanhua/femv2/common/AppContext;->activities:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 523
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 524
    sput-object v1, Lcom/yanhua/femv2/common/AppContext;->activities:Ljava/util/List;

    .line 527
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->close()V

    .line 529
    invoke-static {}, Lcom/yanhua/localserver/YHLocalServer;->shutdownServer()V

    return-void
.end method

.method public popActivity(Landroid/app/Activity;)Landroid/app/Activity;
    .locals 5

    .line 135
    sget-object v0, Lcom/yanhua/femv2/common/AppContext;->activities:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    .line 136
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_1
    move-object v1, v2

    :goto_0
    if-eqz v1, :cond_2

    .line 142
    sget-object p1, Lcom/yanhua/femv2/common/AppContext;->activities:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-object v1

    :cond_2
    return-object v2
.end method

.method public put(Landroid/app/Activity;)V
    .locals 1

    .line 131
    sget-object v0, Lcom/yanhua/femv2/common/AppContext;->activities:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public restartApp()V
    .locals 2

    .line 352
    invoke-virtual {p0}, Lcom/yanhua/femv2/common/AppContext;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 353
    invoke-virtual {p0}, Lcom/yanhua/femv2/common/AppContext;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v1, 0x0

    .line 355
    invoke-static {v1}, Ljava/lang/System;->exit(I)V

    :cond_0
    const/high16 v1, 0x14000000

    .line 358
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 362
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/common/AppContext;->startActivity(Landroid/content/Intent;)V

    .line 363
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method

.method public setLanguage(Ljava/lang/String;)V
    .locals 1

    .line 348
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/yanhua/femv2/support/LanguageChange;->setLanguage(Landroid/content/Context;Ljava/lang/String;)Z

    .line 349
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/common/AppContext;->restartApp()V

    return-void
.end method
