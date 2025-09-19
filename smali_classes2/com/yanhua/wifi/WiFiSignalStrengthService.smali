.class public Lcom/yanhua/wifi/WiFiSignalStrengthService;
.super Landroid/app/Service;
.source "WiFiSignalStrengthService.java"


# static fields
.field private static final AVG_FLOW_INVALIDATE_VALUE:I = 0x270f

.field public static final CHANNEL_ID_STRING:Ljava/lang/String; = "ACDP_01"

.field private static final DEF_AVG_FLOW_LENGTH:I = 0xa

.field private static final DEF_BROADCAST_INTERVAL:I = 0x3e8

.field private static final DEF_CHECK_INTERVAL:I = 0x1f4

.field private static final DEF_IS_AVG_FLOW_MODEL:Z = false

.field public static final WIFI_SIGNAL_STRENGTH_ACTION:Ljava/lang/String; = "wifi_signal_trength_action"

.field public static final WIFI_SIGNAL_STRENGTH_LEVEL:Ljava/lang/String; = "wifi_signal_trength_level"

.field private static final WIFI_SIGNAL_STRENGTH_LEVEL_BAD:I = 0x3

.field private static final WIFI_SIGNAL_STRENGTH_LEVEL_BEST:I = 0x0

.field private static final WIFI_SIGNAL_STRENGTH_LEVEL_BETTER:I = 0x1

.field private static final WIFI_SIGNAL_STRENGTH_LEVEL_FIFTH:I = -0x64

.field private static final WIFI_SIGNAL_STRENGTH_LEVEL_FIRST:I = 0x0

.field private static final WIFI_SIGNAL_STRENGTH_LEVEL_FOURTH:I = -0x50

.field private static final WIFI_SIGNAL_STRENGTH_LEVEL_LOST:I = 0x4

.field private static final WIFI_SIGNAL_STRENGTH_LEVEL_MIDDLE:I = 0x2

.field private static final WIFI_SIGNAL_STRENGTH_LEVEL_SECOND:I = -0x32

.field private static final WIFI_SIGNAL_STRENGTH_LEVEL_THIRD:I = -0x46

.field private static final WIFI_SIGNAL_STRENGTH_MAX:I = 0x0

.field private static final WIFI_SIGNAL_STRENGTH_MIN:I = -0x64

.field public static final WIFI_SIGNAL_STRENGTH_PERMISSION_ACTION:Ljava/lang/String; = "wifi_signal_trength_permision_action"

.field private static isInit:Ljava/util/concurrent/atomic/AtomicBoolean;


# instance fields
.field private mAvgFlowArr:[I

.field private mAvgFlowArrIndex:I

.field private mBroadcastIntent:Landroid/content/Intent;

.field private mBroadcastInterval:I

.field private mBroadcastTimer:Ljava/util/Timer;

.field private mBroadcastTimerTask:Ljava/util/TimerTask;

.field private mCheckInterval:I

.field private mCurrentSignalLevel:I

.field private mIsAvgModel:Z

.field private mIsWorking:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mWorkThread:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 56
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->isInit:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 79
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput-boolean v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mIsAvgModel:Z

    .line 55
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mIsWorking:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 57
    new-instance v1, Lcom/yanhua/wifi/WiFiSignalStrengthService$1;

    invoke-direct {v1, p0}, Lcom/yanhua/wifi/WiFiSignalStrengthService$1;-><init>(Lcom/yanhua/wifi/WiFiSignalStrengthService;)V

    iput-object v1, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mBroadcastTimerTask:Ljava/util/TimerTask;

    const/16 v1, 0x1f4

    const/16 v2, 0x3e8

    const/16 v3, 0xa

    .line 80
    invoke-direct {p0, v1, v2, v0, v3}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->init(IIZI)V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 3

    .line 74
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput-boolean v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mIsAvgModel:Z

    .line 55
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mIsWorking:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 57
    new-instance v1, Lcom/yanhua/wifi/WiFiSignalStrengthService$1;

    invoke-direct {v1, p0}, Lcom/yanhua/wifi/WiFiSignalStrengthService$1;-><init>(Lcom/yanhua/wifi/WiFiSignalStrengthService;)V

    iput-object v1, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mBroadcastTimerTask:Ljava/util/TimerTask;

    const/16 v1, 0xa

    .line 75
    invoke-direct {p0, p1, p2, v0, v1}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->init(IIZI)V

    return-void
.end method

.method public constructor <init>(IIZI)V
    .locals 2

    .line 70
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const/4 v0, 0x0

    .line 48
    iput-boolean v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mIsAvgModel:Z

    .line 55
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mIsWorking:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 57
    new-instance v0, Lcom/yanhua/wifi/WiFiSignalStrengthService$1;

    invoke-direct {v0, p0}, Lcom/yanhua/wifi/WiFiSignalStrengthService$1;-><init>(Lcom/yanhua/wifi/WiFiSignalStrengthService;)V

    iput-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mBroadcastTimerTask:Ljava/util/TimerTask;

    .line 71
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->init(IIZI)V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/wifi/WiFiSignalStrengthService;)I
    .locals 0

    .line 24
    iget p0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mCurrentSignalLevel:I

    return p0
.end method

.method static synthetic access$002(Lcom/yanhua/wifi/WiFiSignalStrengthService;I)I
    .locals 0

    .line 24
    iput p1, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mCurrentSignalLevel:I

    return p1
.end method

.method static synthetic access$100(Lcom/yanhua/wifi/WiFiSignalStrengthService;I)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->sendBroadcast(I)V

    return-void
.end method

.method static synthetic access$1000(Lcom/yanhua/wifi/WiFiSignalStrengthService;)Ljava/util/TimerTask;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mBroadcastTimerTask:Ljava/util/TimerTask;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/yanhua/wifi/WiFiSignalStrengthService;)I
    .locals 0

    .line 24
    iget p0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mCheckInterval:I

    return p0
.end method

.method static synthetic access$200(Lcom/yanhua/wifi/WiFiSignalStrengthService;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mIsWorking:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$300(Lcom/yanhua/wifi/WiFiSignalStrengthService;)Z
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->checkPermission()Z

    move-result p0

    return p0
.end method

.method static synthetic access$400(Lcom/yanhua/wifi/WiFiSignalStrengthService;)V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->sendPermissionBroadcast()V

    return-void
.end method

.method static synthetic access$500(Lcom/yanhua/wifi/WiFiSignalStrengthService;)I
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->getCurrentWifiSignalStrength()I

    move-result p0

    return p0
.end method

.method static synthetic access$600(Lcom/yanhua/wifi/WiFiSignalStrengthService;I)I
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->calculateSignalStrength(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$700(Lcom/yanhua/wifi/WiFiSignalStrengthService;I)I
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->getWifiSignalStrengthLevel(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$800(Lcom/yanhua/wifi/WiFiSignalStrengthService;)Ljava/util/Timer;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mBroadcastTimer:Ljava/util/Timer;

    return-object p0
.end method

.method static synthetic access$802(Lcom/yanhua/wifi/WiFiSignalStrengthService;Ljava/util/Timer;)Ljava/util/Timer;
    .locals 0

    .line 24
    iput-object p1, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mBroadcastTimer:Ljava/util/Timer;

    return-object p1
.end method

.method static synthetic access$900(Lcom/yanhua/wifi/WiFiSignalStrengthService;)I
    .locals 0

    .line 24
    iget p0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mBroadcastInterval:I

    return p0
.end method

.method private calculateSignalStrength(I)I
    .locals 4

    .line 147
    iget-boolean v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mIsAvgModel:Z

    if-eqz v0, :cond_3

    .line 148
    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mAvgFlowArr:[I

    iget v1, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mAvgFlowArrIndex:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mAvgFlowArrIndex:I

    aput p1, v0, v1

    .line 149
    :goto_0
    iget p1, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mAvgFlowArrIndex:I

    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mAvgFlowArr:[I

    array-length v1, v0

    if-lt p1, v1, :cond_0

    .line 150
    array-length v0, v0

    sub-int/2addr p1, v0

    iput p1, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mAvgFlowArrIndex:I

    goto :goto_0

    :cond_0
    const/high16 p1, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    .line 153
    :goto_1
    iget-object v1, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mAvgFlowArr:[I

    array-length v2, v1

    if-ge v0, v2, :cond_2

    const/16 v2, 0x270f

    .line 154
    aget v3, v1, v0

    if-ne v2, v3, :cond_1

    goto :goto_2

    .line 156
    :cond_1
    aget v1, v1, v0

    int-to-float v1, v1

    add-float/2addr p1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    int-to-float v0, v0

    div-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    :cond_3
    return p1
.end method

.method private checkPermission()Z
    .locals 2

    .line 206
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_1

    const-string v0, "android.permission.ACCESS_WIFI_STATE"

    .line 207
    invoke-virtual {p0, v0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private getCurrentWifiSignalStrength()I
    .locals 3

    .line 164
    invoke-virtual {p0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "wifi"

    .line 165
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    const/16 v1, -0x64

    if-eqz v0, :cond_0

    .line 166
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v0

    goto :goto_0

    :cond_0
    const/16 v0, -0x64

    :goto_0
    const/4 v2, 0x0

    .line 168
    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private getWifiSignalStrengthLevel(I)I
    .locals 1

    const/16 v0, -0x32

    if-le p1, v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/16 v0, -0x46

    if-le p1, v0, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/16 v0, -0x50

    if-le p1, v0, :cond_2

    const/4 p1, 0x2

    return p1

    :cond_2
    const/16 v0, -0x64

    if-le p1, v0, :cond_3

    const/4 p1, 0x3

    return p1

    :cond_3
    const/4 p1, 0x4

    return p1
.end method

.method private init(IIZI)V
    .locals 2

    .line 83
    sget-object v0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->isInit:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-lez p1, :cond_1

    goto :goto_0

    :cond_1
    const/16 p1, 0x1f4

    .line 85
    :goto_0
    iput p1, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mCheckInterval:I

    if-lez p2, :cond_2

    goto :goto_1

    :cond_2
    const/16 p2, 0x3e8

    .line 86
    :goto_1
    iput p2, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mBroadcastInterval:I

    .line 87
    iput-boolean p3, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mIsAvgModel:Z

    const/4 p1, 0x0

    .line 88
    iput p1, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mAvgFlowArrIndex:I

    .line 89
    iget-boolean p2, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mIsAvgModel:Z

    if-eqz p2, :cond_3

    .line 90
    new-array p2, p4, [I

    iput-object p2, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mAvgFlowArr:[I

    .line 91
    :goto_2
    iget-object p2, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mAvgFlowArr:[I

    array-length p3, p2

    if-ge p1, p3, :cond_3

    const/16 p3, 0x270f

    .line 92
    aput p3, p2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    .line 94
    :cond_3
    invoke-direct {p0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->initWorkThread()V

    return-void
.end method

.method private initWorkThread()V
    .locals 2

    .line 97
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/yanhua/wifi/WiFiSignalStrengthService$2;

    invoke-direct {v1, p0}, Lcom/yanhua/wifi/WiFiSignalStrengthService$2;-><init>(Lcom/yanhua/wifi/WiFiSignalStrengthService;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mWorkThread:Ljava/lang/Thread;

    .line 120
    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mWorkThread:Ljava/lang/Thread;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    return-void
.end method

.method private sendBroadcast(I)V
    .locals 2

    .line 134
    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mBroadcastIntent:Landroid/content/Intent;

    const-string v1, "wifi_signal_trength_action"

    if-nez v0, :cond_0

    .line 135
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mBroadcastIntent:Landroid/content/Intent;

    .line 136
    :cond_0
    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mBroadcastIntent:Landroid/content/Intent;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 137
    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mBroadcastIntent:Landroid/content/Intent;

    const-string v1, "wifi_signal_trength_level"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 138
    iget-object p1, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mBroadcastIntent:Landroid/content/Intent;

    invoke-virtual {p0, p1}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private sendPermissionBroadcast()V
    .locals 2

    .line 141
    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mBroadcastIntent:Landroid/content/Intent;

    const-string v1, "wifi_signal_trength_permision_action"

    if-nez v0, :cond_0

    .line 142
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mBroadcastIntent:Landroid/content/Intent;

    .line 143
    :cond_0
    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mBroadcastIntent:Landroid/content/Intent;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 144
    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mBroadcastIntent:Landroid/content/Intent;

    invoke-virtual {p0, v0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 5

    .line 174
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    const-string v0, "notification"

    .line 175
    invoke-virtual {p0, v0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 177
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_0

    .line 178
    new-instance v1, Landroid/app/NotificationChannel;

    const/4 v2, 0x2

    const-string v3, "ACDP_01"

    const-string v4, "ACDP"

    invoke-direct {v1, v3, v4, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 180
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 181
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-virtual {p0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    const/4 v1, 0x1

    .line 182
    invoke-virtual {p0, v1, v0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->startForeground(ILandroid/app/Notification;)V

    :cond_0
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 198
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 200
    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mBroadcastTimer:Ljava/util/Timer;

    if-eqz v0, :cond_0

    .line 201
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 202
    :cond_0
    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mIsWorking:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 2

    .line 188
    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mWorkThread:Ljava/lang/Thread;

    if-nez v0, :cond_0

    .line 189
    invoke-direct {p0}, Lcom/yanhua/wifi/WiFiSignalStrengthService;->initWorkThread()V

    .line 190
    :cond_0
    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mIsWorking:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 191
    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mWorkThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_1

    .line 192
    iget-object v0, p0, Lcom/yanhua/wifi/WiFiSignalStrengthService;->mWorkThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 193
    :cond_1
    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p1

    return p1
.end method
