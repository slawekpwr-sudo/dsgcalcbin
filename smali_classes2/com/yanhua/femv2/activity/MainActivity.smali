.class public Lcom/yanhua/femv2/activity/MainActivity;
.super Lcom/yanhua/femv2/activity/UpdateActivity;
.source "MainActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/rongcloud/IRongCloudListener;
.implements Lcom/yanhua/femv2/common/INetStateInterface;
.implements Lcom/my/timer/MyTimer$TimeoutCallback;


# static fields
.field public static final AT_MATCH:Ljava/lang/String; = "ATmatch"

.field private static final BIND_HOST_KEY:Ljava/lang/String; = "host"

.field private static final BIND_PORT_KEY:Ljava/lang/String; = "port"

.field private static final CMD_CONNECT:Ljava/lang/String; = "ftpConnect"

.field private static final CMD_KEY:Ljava/lang/String; = "cmd"

.field private static final CMD_SEARCH:Ljava/lang/String; = "search"

.field private static final CURR_INDEX:Ljava/lang/String; = "currIndex"

.field private static final DATA_KEY:Ljava/lang/String; = "data"

.field private static final EXIT_TIMEOUT:I = 0x2

.field private static final HOST_NAME_KEY:Ljava/lang/String; = "hostName"

.field public static final IC:Ljava/lang/String; = "ic"

.field public static final ISN:Ljava/lang/String; = "isn"

.field private static final LISTENER_PORT:I = 0x1773

.field private static final PATH_KEY:Ljava/lang/String; = "path"

.field private static final REQUEST_ID_KEY:Ljava/lang/String; = "requestId"

.field private static final RESPONSE_ID_KEY:Ljava/lang/String; = "responseId"

.field private static final RESULT_KEY:Ljava/lang/String; = "result"

.field private static final RONGYUN_LOGIN_REQUEST_CODE:I = 0x2714

.field private static final RONGYUN_LOGIN_RESULT_CODE:I = 0x2713

.field private static final TAG:Ljava/lang/String;

.field public static final TOOL:I = 0x0

.field private static final WIFI_REPORT_SIGNAL_LEVEL:I = 0x2

.field private static currIndex:I

.field private static final exitTimeId:J

.field private static mediaPlayer:Landroid/media/MediaPlayer;

.field private static mediaUri:Landroid/net/Uri;

.field private static tapCount:I


# instance fields
.field private final FORCE_OFFLINE_BTN_ID:J

.field private final LEARNING:I

.field private final MESSAGE:I

.field private final TECH_CIRCLE:I

.field private final USER_INFO:I

.field apptypename:Ljava/lang/String;

.field private bottomTextColorSelected:I

.field private bottomTextColorUnselected:I

.field private currentLanguage:Ljava/lang/String;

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

.field private isCanUpdate:Z

.field private isFront:Z

.field isHasLangtag:Z

.field isHasappVersiontag:Z

.field isHasbuildVersiontag:Z

.field isHasplatformtag:Z

.field isHasresourceVersiontag:Z

.field isHasuseridtag:Z

.field private isNeedResponseUdpForFtp:Z

.field private isNeedShowForcedOfflineDlg:Z

.field private isUdpForFtpServiceBind:Z

.field private isUpdating:Z

.field langtag:Ljava/lang/String;

.field learning_img:Landroid/widget/ImageView;

.field learning_red_point:Landroid/view/View;

.field learning_tv:Landroid/widget/TextView;

.field private mContext:Landroid/content/Context;

.field private mForceOfflineReceiver:Landroid/content/BroadcastReceiver;

.field private mFragment:Landroid/support/v4/app/Fragment;

.field private mIsWifiEnable:Z

.field mPushAgent:Lcom/umeng/message/PushAgent;

.field private mUserLoginStatueFilter:Landroid/content/IntentFilter;

.field private mWiFiSignalFilter:Landroid/content/IntentFilter;

.field private mWiFiSignalStrengthBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private mWifiCheckTimer:Ljava/util/Timer;

.field private mWifiCheckTimerTask:Ljava/util/TimerTask;

.field private mWifiServiceIntent:Landroid/content/Intent;

.field private mWifiSignalLevel:I

.field message_img:Landroid/widget/ImageView;

.field message_layout:Landroid/widget/LinearLayout;

.field message_tv:Landroid/widget/TextView;

.field private myTimer:Lcom/my/timer/MyTimer;

.field new_friend_unread_tv:Landroid/widget/TextView;

.field resultremoutn:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private sqliteHelper:Lcom/yanhua/femv2/sqlite/SqliteHelper;

.field private stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

.field private systemReceiver:Landroid/content/BroadcastReceiver;

.field tech_circle_img:Landroid/widget/ImageView;

.field tech_circle_layout:Landroid/widget/LinearLayout;

.field tech_circle_tv:Landroid/widget/TextView;

.field tool_img:Landroid/widget/ImageView;

.field tool_layout:Landroid/widget/LinearLayout;

.field tool_tv:Landroid/widget/TextView;

.field tt:Ljava/lang/String;

.field private udpForFtpService:Lcom/yanhua/femv2/support/UdpForFtp;

.field private udpForFtpServiceConnection:Landroid/content/ServiceConnection;

.field private udpFtpClientAddress:Ljava/net/InetAddress;

.field private udpFtpClientPort:I

.field private udpFtpReqCmd:Ljava/lang/String;

.field private udpFtpReqId:I

.field unread_tv:Landroid/widget/TextView;

.field user_info_img:Landroid/widget/ImageView;

.field user_info_layout:Landroid/widget/LinearLayout;

.field user_info_red_point:Landroid/view/View;

.field user_info_tv:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 176
    const-class v0, Lcom/yanhua/femv2/activity/MainActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/MainActivity;->TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 178
    sput v0, Lcom/yanhua/femv2/activity/MainActivity;->currIndex:I

    const/4 v1, 0x2

    .line 185
    invoke-static {v1}, Landroid/media/RingtoneManager;->getDefaultUri(I)Landroid/net/Uri;

    move-result-object v1

    sput-object v1, Lcom/yanhua/femv2/activity/MainActivity;->mediaUri:Landroid/net/Uri;

    .line 194
    sput v0, Lcom/yanhua/femv2/activity/MainActivity;->tapCount:I

    .line 196
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/yanhua/femv2/activity/MainActivity;->exitTimeId:J

    return-void
.end method

.method public constructor <init>()V
    .locals 5

    .line 128
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;-><init>()V

    const/4 v0, 0x1

    .line 171
    iput v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->TECH_CIRCLE:I

    .line 172
    iput v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->MESSAGE:I

    const/4 v1, 0x2

    .line 173
    iput v1, p0, Lcom/yanhua/femv2/activity/MainActivity;->LEARNING:I

    const/4 v2, 0x3

    .line 174
    iput v2, p0, Lcom/yanhua/femv2/activity/MainActivity;->USER_INFO:I

    const/4 v2, 0x0

    .line 182
    iput-object v2, p0, Lcom/yanhua/femv2/activity/MainActivity;->mFragment:Landroid/support/v4/app/Fragment;

    .line 187
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getNetWorkStatus()I

    move-result v3

    const/4 v4, 0x0

    if-lez v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->mIsWifiEnable:Z

    .line 189
    iput v1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mWifiSignalLevel:I

    .line 190
    iput-object v2, p0, Lcom/yanhua/femv2/activity/MainActivity;->mWifiCheckTimer:Ljava/util/Timer;

    .line 191
    iput-object v2, p0, Lcom/yanhua/femv2/activity/MainActivity;->mWifiCheckTimerTask:Ljava/util/TimerTask;

    .line 203
    iput-boolean v4, p0, Lcom/yanhua/femv2/activity/MainActivity;->isFront:Z

    .line 204
    iput-boolean v4, p0, Lcom/yanhua/femv2/activity/MainActivity;->isNeedShowForcedOfflineDlg:Z

    .line 205
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->FORCE_OFFLINE_BTN_ID:J

    .line 333
    new-instance v0, Lcom/yanhua/femv2/activity/MainActivity$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/MainActivity$2;-><init>(Lcom/yanhua/femv2/activity/MainActivity;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->mForceOfflineReceiver:Landroid/content/BroadcastReceiver;

    .line 359
    new-instance v0, Lcom/yanhua/femv2/activity/MainActivity$3;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/MainActivity$3;-><init>(Lcom/yanhua/femv2/activity/MainActivity;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->mWiFiSignalStrengthBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 385
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->mWiFiSignalFilter:Landroid/content/IntentFilter;

    .line 386
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->mUserLoginStatueFilter:Landroid/content/IntentFilter;

    .line 404
    iput-object v2, p0, Lcom/yanhua/femv2/activity/MainActivity;->udpForFtpService:Lcom/yanhua/femv2/support/UdpForFtp;

    .line 405
    iput-boolean v4, p0, Lcom/yanhua/femv2/activity/MainActivity;->isUdpForFtpServiceBind:Z

    .line 413
    new-instance v0, Lcom/yanhua/femv2/activity/MainActivity$4;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/MainActivity$4;-><init>(Lcom/yanhua/femv2/activity/MainActivity;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->udpForFtpServiceConnection:Landroid/content/ServiceConnection;

    .line 591
    iput-object v2, p0, Lcom/yanhua/femv2/activity/MainActivity;->resultremoutn:Ljava/util/List;

    .line 594
    iput-boolean v4, p0, Lcom/yanhua/femv2/activity/MainActivity;->isHasLangtag:Z

    .line 595
    iput-boolean v4, p0, Lcom/yanhua/femv2/activity/MainActivity;->isHasuseridtag:Z

    .line 596
    iput-boolean v4, p0, Lcom/yanhua/femv2/activity/MainActivity;->isHasbuildVersiontag:Z

    .line 597
    iput-boolean v4, p0, Lcom/yanhua/femv2/activity/MainActivity;->isHasappVersiontag:Z

    .line 598
    iput-boolean v4, p0, Lcom/yanhua/femv2/activity/MainActivity;->isHasplatformtag:Z

    .line 599
    iput-boolean v4, p0, Lcom/yanhua/femv2/activity/MainActivity;->isHasresourceVersiontag:Z

    .line 1349
    new-instance v0, Lcom/yanhua/femv2/activity/MainActivity$9;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/MainActivity$9;-><init>(Lcom/yanhua/femv2/activity/MainActivity;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->systemReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/MainActivity;)Z
    .locals 0

    .line 128
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/MainActivity;->mIsWifiEnable:Z

    return p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/MainActivity;)I
    .locals 0

    .line 128
    iget p0, p0, Lcom/yanhua/femv2/activity/MainActivity;->mWifiSignalLevel:I

    return p0
.end method

.method static synthetic access$1002(Lcom/yanhua/femv2/activity/MainActivity;Z)Z
    .locals 0

    .line 128
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->isUdpForFtpServiceBind:Z

    return p1
.end method

.method static synthetic access$102(Lcom/yanhua/femv2/activity/MainActivity;I)I
    .locals 0

    .line 128
    iput p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mWifiSignalLevel:I

    return p1
.end method

.method static synthetic access$1100(Lcom/yanhua/femv2/activity/MainActivity;)Lcom/yanhua/femv2/support/UdpForFtp;
    .locals 0

    .line 128
    iget-object p0, p0, Lcom/yanhua/femv2/activity/MainActivity;->udpForFtpService:Lcom/yanhua/femv2/support/UdpForFtp;

    return-object p0
.end method

.method static synthetic access$1102(Lcom/yanhua/femv2/activity/MainActivity;Lcom/yanhua/femv2/support/UdpForFtp;)Lcom/yanhua/femv2/support/UdpForFtp;
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->udpForFtpService:Lcom/yanhua/femv2/support/UdpForFtp;

    return-object p1
.end method

.method static synthetic access$1200()Ljava/lang/String;
    .locals 1

    .line 128
    sget-object v0, Lcom/yanhua/femv2/activity/MainActivity;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1302(Lcom/yanhua/femv2/activity/MainActivity;Z)Z
    .locals 0

    .line 128
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->isNeedResponseUdpForFtp:Z

    return p1
.end method

.method static synthetic access$1400(Lcom/yanhua/femv2/activity/MainActivity;)I
    .locals 0

    .line 128
    iget p0, p0, Lcom/yanhua/femv2/activity/MainActivity;->udpFtpReqId:I

    return p0
.end method

.method static synthetic access$1402(Lcom/yanhua/femv2/activity/MainActivity;I)I
    .locals 0

    .line 128
    iput p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->udpFtpReqId:I

    return p1
.end method

.method static synthetic access$1500(Lcom/yanhua/femv2/activity/MainActivity;)Ljava/lang/String;
    .locals 0

    .line 128
    iget-object p0, p0, Lcom/yanhua/femv2/activity/MainActivity;->udpFtpReqCmd:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1502(Lcom/yanhua/femv2/activity/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->udpFtpReqCmd:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1600(Lcom/yanhua/femv2/activity/MainActivity;)Ljava/net/InetAddress;
    .locals 0

    .line 128
    iget-object p0, p0, Lcom/yanhua/femv2/activity/MainActivity;->udpFtpClientAddress:Ljava/net/InetAddress;

    return-object p0
.end method

.method static synthetic access$1602(Lcom/yanhua/femv2/activity/MainActivity;Ljava/net/InetAddress;)Ljava/net/InetAddress;
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->udpFtpClientAddress:Ljava/net/InetAddress;

    return-object p1
.end method

.method static synthetic access$1700(Lcom/yanhua/femv2/activity/MainActivity;)I
    .locals 0

    .line 128
    iget p0, p0, Lcom/yanhua/femv2/activity/MainActivity;->udpFtpClientPort:I

    return p0
.end method

.method static synthetic access$1702(Lcom/yanhua/femv2/activity/MainActivity;I)I
    .locals 0

    .line 128
    iput p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->udpFtpClientPort:I

    return p1
.end method

.method static synthetic access$1800(Lcom/yanhua/femv2/activity/MainActivity;)Lcom/yanhua/femv2/sqlite/SqliteHelper;
    .locals 0

    .line 128
    iget-object p0, p0, Lcom/yanhua/femv2/activity/MainActivity;->sqliteHelper:Lcom/yanhua/femv2/sqlite/SqliteHelper;

    return-object p0
.end method

.method static synthetic access$1802(Lcom/yanhua/femv2/activity/MainActivity;Lcom/yanhua/femv2/sqlite/SqliteHelper;)Lcom/yanhua/femv2/sqlite/SqliteHelper;
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->sqliteHelper:Lcom/yanhua/femv2/sqlite/SqliteHelper;

    return-object p1
.end method

.method static synthetic access$1900(Lcom/yanhua/femv2/activity/MainActivity;)Landroid/content/Context;
    .locals 0

    .line 128
    iget-object p0, p0, Lcom/yanhua/femv2/activity/MainActivity;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$200()Landroid/media/MediaPlayer;
    .locals 1

    .line 128
    sget-object v0, Lcom/yanhua/femv2/activity/MainActivity;->mediaPlayer:Landroid/media/MediaPlayer;

    return-object v0
.end method

.method static synthetic access$2000(Lcom/yanhua/femv2/activity/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 128
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/MainActivity;->downloadadimgfiles(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/MainActivity;)Z
    .locals 0

    .line 128
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/MainActivity;->isFront:Z

    return p0
.end method

.method static synthetic access$402(Lcom/yanhua/femv2/activity/MainActivity;Z)Z
    .locals 0

    .line 128
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->isNeedShowForcedOfflineDlg:Z

    return p1
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/activity/MainActivity;)V
    .locals 0

    .line 128
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/MainActivity;->showForcedOfflineDlg()V

    return-void
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/activity/MainActivity;)V
    .locals 0

    .line 128
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/MainActivity;->showFragment()V

    return-void
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/activity/MainActivity;)Ljava/util/Timer;
    .locals 0

    .line 128
    iget-object p0, p0, Lcom/yanhua/femv2/activity/MainActivity;->mWifiCheckTimer:Ljava/util/Timer;

    return-object p0
.end method

.method static synthetic access$702(Lcom/yanhua/femv2/activity/MainActivity;Ljava/util/Timer;)Ljava/util/Timer;
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mWifiCheckTimer:Ljava/util/Timer;

    return-object p1
.end method

.method static synthetic access$802(Lcom/yanhua/femv2/activity/MainActivity;Ljava/util/TimerTask;)Ljava/util/TimerTask;
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mWifiCheckTimerTask:Ljava/util/TimerTask;

    return-object p1
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/activity/MainActivity;)Ljava/util/TimerTask;
    .locals 0

    .line 128
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/MainActivity;->createWifiCheckTimerTask()Ljava/util/TimerTask;

    move-result-object p0

    return-object p0
.end method

.method private checkForResUpdate()V
    .locals 13

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "CCDP_Web"

    .line 1488
    invoke-static {v2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v1, v4

    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity;->currentLanguage:Ljava/lang/String;

    const/4 v5, 0x1

    aput-object v3, v1, v5

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1489
    invoke-static {v2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/String;

    const-string v3, "update"

    .line 1491
    invoke-static {v3}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity;->currentLanguage:Ljava/lang/String;

    aput-object v3, v2, v5

    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-array v2, v0, [Ljava/lang/String;

    aput-object v10, v2, v4

    const-string v3, "ver_down.txt"

    aput-object v3, v2, v5

    .line 1492
    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/String;

    aput-object v1, v3, v4

    .line 1495
    iget-object v1, p0, Lcom/yanhua/femv2/activity/MainActivity;->currentLanguage:Ljava/lang/String;

    aput-object v1, v3, v5

    const-string v1, "version.txt"

    aput-object v1, v3, v0

    invoke-static {v3}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 1497
    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->isFileExist(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1499
    invoke-static {v2}, Lcom/yanhua/femv2/utils/Util;->getResVersionNumber(Ljava/lang/String;)I

    move-result v9

    .line 1500
    invoke-static {v12}, Lcom/yanhua/femv2/utils/Util;->getResVersionNumber(Ljava/lang/String;)I

    move-result v8

    if-le v9, v8, :cond_0

    .line 1502
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/MainActivity$10;

    move-object v6, v1

    move-object v7, p0

    invoke-direct/range {v6 .. v12}, Lcom/yanhua/femv2/activity/MainActivity$10;-><init>(Lcom/yanhua/femv2/activity/MainActivity;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method private checkUpdate()V
    .locals 2

    .line 988
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getNetWorkStatus()I

    move-result v0

    const/4 v1, 0x1

    if-ne v1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->mIsWifiEnable:Z

    .line 989
    sget v0, Lcom/yanhua/femv2/activity/MainActivity;->currIndex:I

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->isUpdating:Z

    if-nez v0, :cond_1

    .line 990
    iput-boolean v1, p0, Lcom/yanhua/femv2/activity/MainActivity;->isUpdating:Z

    .line 991
    iput-boolean v1, p0, Lcom/yanhua/femv2/activity/MainActivity;->isCanUpdate:Z

    .line 992
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/MainActivity;->checkApkUpdate()V

    :cond_1
    return-void
.end method

.method private checkcountformsgnotread()V
    .locals 7

    .line 1449
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->sqliteHelper:Lcom/yanhua/femv2/sqlite/SqliteHelper;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->user_info_red_point:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 1450
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->sqliteHelper:Lcom/yanhua/femv2/sqlite/SqliteHelper;

    const-string v1, "pushmsg"

    const-string v2, "%s=? "

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    const-string v6, "pushmsg_read"

    aput-object v6, v4, v5

    invoke-static {v2, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "0"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v2, v4}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->selectCount(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    if-ge v0, v3, :cond_0

    .line 1452
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->user_info_red_point:Landroid/view/View;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1456
    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    :cond_0
    :goto_0
    return-void
.end method

.method private checkcountformsgnotreadforartical()V
    .locals 7

    .line 1461
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->sqliteHelper:Lcom/yanhua/femv2/sqlite/SqliteHelper;

    const-string v1, "pushmsg"

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-string v5, "id"

    const-string v6, "DESC"

    invoke-virtual/range {v0 .. v6}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->selectpushmsg(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v1, 0x0

    .line 1463
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1465
    :try_start_0
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    const-string v3, "pushmsg_read"

    .line 1466
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "pushmsg_type"

    .line 1467
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const-string v5, "pushmsg_content"

    .line 1468
    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const-string v6, "pushmsg_title"

    .line 1469
    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v6, "0"

    .line 1470
    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "new_article"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1471
    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity;->sqliteHelper:Lcom/yanhua/femv2/sqlite/SqliteHelper;

    invoke-virtual {v3, v2, v5}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->updatepushmsgreadstate(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 1475
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :cond_0
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1478
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->learning_red_point:Landroid/view/View;

    if-eqz v0, :cond_2

    const/4 v1, 0x4

    .line 1479
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method private createWifiCheckTimerTask()Ljava/util/TimerTask;
    .locals 1

    .line 211
    new-instance v0, Lcom/yanhua/femv2/activity/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/MainActivity$1;-><init>(Lcom/yanhua/femv2/activity/MainActivity;)V

    return-object v0
.end method

.method private downloadadimg()V
    .locals 4

    .line 1727
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "position"

    const-string v2, "4"

    .line 1728
    invoke-virtual {v0, v1, v2}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 1730
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "en"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v3, "language"

    if-eqz v1, :cond_0

    .line 1732
    invoke-virtual {v0, v3, v2}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "https://usa.yhstore.net:9903/wx/ad/detail"

    goto :goto_0

    :cond_0
    const-string v1, "zh-CN"

    .line 1734
    invoke-virtual {v0, v3, v1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "https://china.yhstore.net:9903/wx/ad/detail"

    .line 1737
    :goto_0
    new-instance v2, Lcom/yanhua/femv2/activity/MainActivity$13;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/MainActivity$13;-><init>(Lcom/yanhua/femv2/activity/MainActivity;)V

    invoke-static {v1, v0, v2}, Lcom/yanhua/femv2/net/HttpHelper;->getReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void
.end method

.method private downloadadimgfiles(Ljava/lang/String;)V
    .locals 3

    .line 1791
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "data"

    invoke-static {v1}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/adimg/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1792
    invoke-virtual {p1, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 1793
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1795
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1797
    new-instance v0, Lcom/yanhua/femv2/activity/MainActivity$14;

    invoke-direct {v0, p0, v1}, Lcom/yanhua/femv2/activity/MainActivity$14;-><init>(Lcom/yanhua/femv2/activity/MainActivity;Ljava/io/File;)V

    invoke-static {p1, v0}, Lcom/yanhua/femv2/net/HttpHelper;->downloadFile(Ljava/lang/String;Lcom/loopj/android/http/FileAsyncHttpResponseHandler;)V

    return-void
.end method

.method public static generalFtpFilePathDesc()V
    .locals 7

    const-string v0, "ic"

    .line 545
    sget-object v1, Lcom/yanhua/femv2/activity/MainActivity;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5f00\u59cb\u5904\u7406\u7528\u6237\u76ee\u5f55\u63cf\u8ff0\u6587\u4ef6:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/DatetimeUtils;->getCurrentDtFull()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 546
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "ATmatch"

    .line 547
    invoke-static {v2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "0003"

    const/4 v5, 0x0

    invoke-static {v3, v4, v5}, Lcom/yanhua/femv2/utils/FileUtils;->getDirPath(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    .line 549
    :try_start_0
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    if-eqz v3, :cond_0

    .line 551
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 552
    invoke-virtual {v5, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 555
    :cond_0
    invoke-virtual {v1, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 557
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 558
    new-instance v3, Ljava/io/File;

    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 559
    invoke-virtual {v3}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v3

    array-length v3, v3

    if-lez v3, :cond_1

    .line 560
    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 562
    :cond_1
    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "js_files"

    .line 564
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 565
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    if-eqz v0, :cond_2

    .line 567
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 568
    invoke-virtual {v3}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v3

    array-length v3, v3

    if-lez v3, :cond_2

    const-string v3, "data"

    .line 569
    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_2
    const-string v0, "isn"

    .line 571
    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 573
    sget-object v0, Lcom/yanhua/femv2/activity/MainActivity;->TAG:Ljava/lang/String;

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "cache"

    .line 575
    invoke-static {v3}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    const/4 v2, 0x1

    const-string v3, "ftpPath.json"

    aput-object v3, v0, v2

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 576
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->isFileExist(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 577
    invoke-static {v0}, Lcom/yanhua/femv2/utils/ToolsMD5;->getMd5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 579
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    invoke-static {v3}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5([B)[B

    move-result-object v3

    .line 578
    invoke-static {v3}, Lcom/yanhua/femv2/utils/StringConverter;->toHexStringNoSpace([B)Ljava/lang/String;

    move-result-object v3

    .line 580
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 581
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/FileUtils;->writeFile(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_1

    .line 583
    :cond_3
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/FileUtils;->writeFile(Ljava/lang/String;Ljava/lang/String;)Z

    .line 585
    :cond_4
    :goto_1
    sget-object v0, Lcom/yanhua/femv2/activity/MainActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5b8c\u6210\u5904\u7406\u7528\u6237\u76ee\u5f55\u63cf\u8ff0\u6587\u4ef6:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/utils/DatetimeUtils;->getCurrentDtFull()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 587
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-void
.end method

.method private hideSavedFragment()V
    .locals 3

    .line 1081
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->fragmentManager:Landroid/support/v4/app/FragmentManager;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/MainActivity;->fragmentTags:Ljava/util/ArrayList;

    sget v2, Lcom/yanhua/femv2/activity/MainActivity;->currIndex:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1083
    iget-object v1, p0, Lcom/yanhua/femv2/activity/MainActivity;->fragmentManager:Landroid/support/v4/app/FragmentManager;

    invoke-virtual {v1}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/support/v4/app/FragmentTransaction;->hide(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentTransaction;->commit()I

    :cond_0
    return-void
.end method

.method private initData(Landroid/os/Bundle;)V
    .locals 5

    .line 1001
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "ToolFragment"

    aput-object v3, v1, v2

    const/4 v3, 0x1

    const-string v4, "ConversationListDynamicFragment"

    aput-object v4, v1, v3

    const-class v3, Lcom/yanhua/femv2/fragment/LearningFragment;

    .line 1002
    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v1, v4

    const/4 v3, 0x3

    const-string v4, "MemberFragment"

    aput-object v4, v1, v3

    .line 1001
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->fragmentTags:Ljava/util/ArrayList;

    .line 1003
    sput v2, Lcom/yanhua/femv2/activity/MainActivity;->currIndex:I

    .line 1004
    iput-boolean v2, p0, Lcom/yanhua/femv2/activity/MainActivity;->isUpdating:Z

    if-eqz p1, :cond_0

    const-string v0, "currIndex"

    .line 1006
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    sput p1, Lcom/yanhua/femv2/activity/MainActivity;->currIndex:I

    .line 1007
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/MainActivity;->hideSavedFragment()V

    :cond_0
    return-void
.end method

.method private initDirs()V
    .locals 2

    .line 863
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/yanhua/femv2/activity/MainActivity;->TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-initSaveDirs"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;)V

    .line 865
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->init()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "local_server_logs"

    .line 870
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/localserver/YHLocalServer;->setLogFilePath(Ljava/lang/String;)V

    const-string v0, "Diagnosis"

    .line 871
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 872
    invoke-static {v0}, Lcom/yanhua/localserver/YHLocalServer;->setDataFilePath(Ljava/lang/String;)V

    .line 875
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 874
    invoke-static {v0}, Lcom/yanhua/femv2/net/ServerConf;->getLocalServerRemoteResBasePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 876
    invoke-static {v0}, Lcom/yanhua/localserver/YHLocalServer;->setRemoteDataFilePath(Ljava/lang/String;)V

    .line 877
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/yanhua/femv2/support/LanguageChange;->CHANGE_LANGUAGE_CHINA:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    invoke-static {v0}, Lcom/yanhua/localserver/YHLocalServer;->startServer(I)V

    goto :goto_1

    .line 881
    :cond_1
    sget-object v0, Lcom/yanhua/femv2/activity/MainActivity;->TAG:Ljava/lang/String;

    const-string v1, "\u521d\u59cb\u5316\u6587\u4ef6\u76ee\u5f55\u5931\u8d25."

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const v0, 0x7f1000f6

    .line 882
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 883
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/MainActivity;->finish()V

    :goto_1
    return-void
.end method

.method private instantFragment(I)Landroid/support/v4/app/Fragment;
    .locals 1

    if-eqz p1, :cond_4

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 1037
    :cond_0
    new-instance p1, Lcom/yanhua/femv2/fragment/MemberFragment;

    invoke-direct {p1}, Lcom/yanhua/femv2/fragment/MemberFragment;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mFragment:Landroid/support/v4/app/Fragment;

    goto :goto_0

    .line 1031
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->learning_red_point:Landroid/view/View;

    if-eqz p1, :cond_2

    const/4 v0, 0x4

    .line 1032
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1034
    :cond_2
    new-instance p1, Lcom/yanhua/femv2/fragment/LearningFragment;

    invoke-direct {p1}, Lcom/yanhua/femv2/fragment/LearningFragment;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mFragment:Landroid/support/v4/app/Fragment;

    goto :goto_0

    .line 1028
    :cond_3
    new-instance p1, Lcom/yanhua/femv2/fragment/RongYunMainFragment;

    invoke-direct {p1}, Lcom/yanhua/femv2/fragment/RongYunMainFragment;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mFragment:Landroid/support/v4/app/Fragment;

    goto :goto_0

    .line 1021
    :cond_4
    new-instance p1, Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-direct {p1}, Lcom/yanhua/femv2/fragment/ToolFragment;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mFragment:Landroid/support/v4/app/Fragment;

    .line 1040
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mFragment:Landroid/support/v4/app/Fragment;

    return-object p1
.end method

.method private sendData2udpFtp(Lcom/yanhua/femv2/support/FtpServerMsg;)V
    .locals 2

    .line 515
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/MainActivity$5;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/activity/MainActivity$5;-><init>(Lcom/yanhua/femv2/activity/MainActivity;Lcom/yanhua/femv2/support/FtpServerMsg;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private showForcedOfflineDlg()V
    .locals 4

    .line 927
    new-instance v0, Landroid/util/SparseArray;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/util/SparseArray;-><init>(I)V

    const v1, 0x7f10021f

    .line 928
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const v1, 0x7f100004

    .line 929
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 930
    new-instance v1, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;

    const v2, 0x7f100183

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, p0, v2, v0}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/util/SparseArray;)V

    .line 931
    iget-wide v2, p0, Lcom/yanhua/femv2/activity/MainActivity;->FORCE_OFFLINE_BTN_ID:J

    invoke-virtual {v1, v2, v3}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->setId(J)V

    .line 932
    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/dlg/MoreBtnDlg;->show()V

    .line 933
    iput-object v1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mDialog:Landroid/app/Dialog;

    return-void
.end method

.method private declared-synchronized showFragment()V
    .locals 5

    monitor-enter p0

    .line 1048
    :try_start_0
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/MainActivity;->checkcountformsgnotread()V

    .line 1049
    sget-object v0, Lcom/yanhua/femv2/activity/MainActivity;->TAG:Ljava/lang/String;

    const-string v1, "showFragment"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1050
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->fragmentManager:Landroid/support/v4/app/FragmentManager;

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    .line 1051
    iget-object v1, p0, Lcom/yanhua/femv2/activity/MainActivity;->fragmentManager:Landroid/support/v4/app/FragmentManager;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/MainActivity;->fragmentTags:Ljava/util/ArrayList;

    sget v3, Lcom/yanhua/femv2/activity/MainActivity;->currIndex:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v1

    if-nez v1, :cond_0

    .line 1053
    sget v1, Lcom/yanhua/femv2/activity/MainActivity;->currIndex:I

    invoke-direct {p0, v1}, Lcom/yanhua/femv2/activity/MainActivity;->instantFragment(I)Landroid/support/v4/app/Fragment;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    .line 1055
    monitor-exit p0

    return-void

    :cond_0
    const/4 v2, 0x0

    .line 1057
    :goto_0
    :try_start_1
    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity;->fragmentTags:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 1058
    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity;->fragmentManager:Landroid/support/v4/app/FragmentManager;

    iget-object v4, p0, Lcom/yanhua/femv2/activity/MainActivity;->fragmentTags:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 1059
    invoke-virtual {v3}, Landroid/support/v4/app/Fragment;->isAdded()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1060
    invoke-virtual {v0, v3}, Landroid/support/v4/app/FragmentTransaction;->hide(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1063
    :cond_2
    invoke-virtual {v1}, Landroid/support/v4/app/Fragment;->isAdded()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1064
    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentTransaction;->show(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    goto :goto_1

    :cond_3
    const v2, 0x7f090181

    .line 1066
    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity;->fragmentTags:Ljava/util/ArrayList;

    sget v4, Lcom/yanhua/femv2/activity/MainActivity;->currIndex:I

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v2, v1, v3}, Landroid/support/v4/app/FragmentTransaction;->add(ILandroid/support/v4/app/Fragment;Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    .line 1068
    :goto_1
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentTransaction;->commitAllowingStateLoss()I

    .line 1069
    sget-object v0, Lcom/yanhua/femv2/activity/MainActivity;->TAG:Ljava/lang/String;

    const-string v1, "showFragment"

    const-string v2, "end"

    invoke-static {v0, v1, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1075
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public static startAlarm(Landroid/content/Context;)V
    .locals 3

    .line 296
    :try_start_0
    sget-object v0, Lcom/yanhua/femv2/activity/MainActivity;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v0, :cond_0

    .line 297
    sget-object v0, Lcom/yanhua/femv2/activity/MainActivity;->mediaUri:Landroid/net/Uri;

    invoke-static {p0, v0}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;Landroid/net/Uri;)Landroid/media/MediaPlayer;

    move-result-object p0

    sput-object p0, Lcom/yanhua/femv2/activity/MainActivity;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 298
    sget-object p0, Lcom/yanhua/femv2/activity/MainActivity;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 300
    :cond_0
    sget-object p0, Lcom/yanhua/femv2/activity/MainActivity;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p0}, Landroid/media/MediaPlayer;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 302
    sget-object v0, Lcom/yanhua/femv2/activity/MainActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "e:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 1315
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Lcom/yanhua/femv2/activity/UpdateActivity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public dismissProcessState()V
    .locals 1

    .line 1331
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1332
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->dismiss()V

    const/4 v0, 0x0

    .line 1333
    iput-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    :cond_0
    return-void
.end method

.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 3

    .line 1339
    iget-wide v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->FORCE_OFFLINE_BTN_ID:J

    cmp-long v2, v0, p1

    if-nez v2, :cond_1

    .line 1340
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    if-nez p4, :cond_0

    .line 1342
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/MainActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 1344
    :cond_0
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/MainActivity;->showFragment()V

    goto :goto_0

    .line 1347
    :cond_1
    invoke-super/range {p0 .. p5}, Lcom/yanhua/femv2/activity/UpdateActivity;->dlgTapBtn(JII[Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public getCurrIndex()I
    .locals 1

    .line 1305
    sget v0, Lcom/yanhua/femv2/activity/MainActivity;->currIndex:I

    return v0
.end method

.method public getIpAddress()Ljava/net/InetAddress;
    .locals 6

    .line 1813
    :try_start_0
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1814
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/NetworkInterface;

    .line 1815
    invoke-virtual {v1}, Ljava/net/NetworkInterface;->getInetAddresses()Ljava/util/Enumeration;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1816
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/InetAddress;

    .line 1817
    invoke-virtual {v2}, Ljava/net/InetAddress;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "192.168"

    .line 1818
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1819
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x1

    const-string v5, "."

    invoke-virtual {v2, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".255"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/yanhua/femv2/device/udp/UDPProcessor;->SCAN_ADDR_HOSTPOT:Ljava/lang/String;
    :try_end_0
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1827
    invoke-virtual {v0}, Ljava/net/SocketException;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "error"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method protected initView()V
    .locals 0

    return-void
.end method

.method public isFront()Z
    .locals 1

    .line 1302
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->isFront:Z

    return v0
.end method

.method public isStateDlgShowing()Z
    .locals 1

    .line 1327
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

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

.method public myTimeoutCallback(J)V
    .locals 0

    const/4 p1, 0x0

    .line 329
    sput p1, Lcom/yanhua/femv2/activity/MainActivity;->tapCount:I

    return-void
.end method

.method public netConnected()V
    .locals 2

    const/4 v0, 0x1

    .line 321
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->mIsWifiEnable:Z

    .line 322
    sget v0, Lcom/yanhua/femv2/activity/MainActivity;->currIndex:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->mFragment:Landroid/support/v4/app/Fragment;

    instance-of v1, v0, Lcom/yanhua/femv2/fragment/ToolFragment;

    if-eqz v1, :cond_0

    .line 323
    check-cast v0, Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->loadHtmlIndex()V

    :cond_0
    return-void
.end method

.method public netConnected(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    const/4 p1, 0x1

    .line 313
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mIsWifiEnable:Z

    .line 314
    sget p1, Lcom/yanhua/femv2/activity/MainActivity;->currIndex:I

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mFragment:Landroid/support/v4/app/Fragment;

    instance-of p2, p1, Lcom/yanhua/femv2/fragment/ToolFragment;

    if-eqz p2, :cond_0

    .line 315
    check-cast p1, Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-virtual {p1}, Lcom/yanhua/femv2/fragment/ToolFragment;->loadHtmlIndex()V

    :cond_0
    return-void
.end method

.method public netDisconnected()V
    .locals 1

    const/4 v0, 0x0

    .line 308
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->mIsWifiEnable:Z

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 1559
    invoke-static {p1, p2, p3}, Lcom/google/zxing/integration/android/IntentIntegrator;->parseActivityResult(IILandroid/content/Intent;)Lcom/google/zxing/integration/android/IntentResult;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 1561
    invoke-virtual {v0}, Lcom/google/zxing/integration/android/IntentResult;->getContents()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    goto/16 :goto_2

    .line 1563
    :cond_0
    invoke-virtual {v0}, Lcom/google/zxing/integration/android/IntentResult;->getContents()Ljava/lang/String;

    move-result-object p1

    const-string p2, "http://"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3

    invoke-virtual {v0}, Lcom/google/zxing/integration/android/IntentResult;->getContents()Ljava/lang/String;

    move-result-object p1

    const-string p2, "https://"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto/16 :goto_1

    .line 1567
    :cond_1
    invoke-virtual {v0}, Lcom/google/zxing/integration/android/IntentResult;->getContents()Ljava/lang/String;

    move-result-object p1

    const-string p2, "acdp://yhstore.net?action=web_open_action_auth"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1570
    invoke-virtual {v0}, Lcom/google/zxing/integration/android/IntentResult;->getContents()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    :try_start_0
    const-string p3, "GBK"

    .line 1573
    invoke-static {p1, p3}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1575
    invoke-virtual {p1}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    :goto_0
    const-string p1, "?action="

    .line 1577
    invoke-virtual {p2, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    add-int/lit8 p1, p1, 0x8

    const-string p3, "&redirect_url="

    invoke-virtual {p2, p3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 1578
    invoke-virtual {p2, p3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p3

    add-int/lit8 p3, p3, 0xe

    const-string v0, "&mode="

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, p3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 1579
    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p3

    add-int/lit8 p3, p3, 0x6

    const-string v0, "&vCode="

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, p3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    .line 1580
    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x7

    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    .line 1584
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isLogin()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1585
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    new-instance v2, Lcom/yanhua/femv2/activity/MainActivity$11;

    invoke-direct {v2, p0, p3, p2, p1}, Lcom/yanhua/femv2/activity/MainActivity$11;-><init>(Lcom/yanhua/femv2/activity/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/rong_yun_server/RongYunServer;->getUserOpenid(ILcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    goto :goto_2

    .line 1697
    :cond_2
    new-instance p1, Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;-><init>(Landroid/content/Context;)V

    .line 1698
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f100066

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    .line 1699
    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->show()V

    .line 1700
    iget-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f10013d

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    .line 1701
    new-instance p2, Lcom/yanhua/femv2/activity/MainActivity$12;

    invoke-direct {p2, p0, p1}, Lcom/yanhua/femv2/activity/MainActivity$12;-><init>(Lcom/yanhua/femv2/activity/MainActivity;Lcom/yanhua/femv2/ui/dlg/AlertDlg;)V

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    goto :goto_2

    .line 1564
    :cond_3
    :goto_1
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity;->mContext:Landroid/content/Context;

    const-class p3, Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1565
    invoke-virtual {v0}, Lcom/google/zxing/integration/android/IntentResult;->getContents()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    const-string p3, "load_url_key"

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1566
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/MainActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_2

    .line 1712
    :cond_4
    invoke-super {p0, p1, p2, p3}, Lcom/yanhua/femv2/activity/UpdateActivity;->onActivityResult(IILandroid/content/Intent;)V

    :cond_5
    :goto_2
    return-void
.end method

.method public onBackPressed()V
    .locals 3

    .line 1260
    sget v0, Lcom/yanhua/femv2/activity/MainActivity;->tapCount:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/yanhua/femv2/activity/MainActivity;->tapCount:I

    .line 1261
    sget v0, Lcom/yanhua/femv2/activity/MainActivity;->tapCount:I

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    const v0, 0x7f10053d

    .line 1262
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 1263
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->myTimer:Lcom/my/timer/MyTimer;

    sget-wide v1, Lcom/yanhua/femv2/activity/MainActivity;->exitTimeId:J

    invoke-virtual {v0, v1, v2}, Lcom/my/timer/MyTimer;->reStart(J)J

    goto :goto_0

    .line 1265
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/MainActivity;->finish()V

    :goto_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1127
    sget-object v0, Lcom/yanhua/femv2/activity/MainActivity;->TAG:Ljava/lang/String;

    const-string v1, "onClick"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1128
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/4 v0, 0x1

    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const/4 p1, 0x3

    .line 1158
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/MainActivity;->switchFragment(I)V

    goto :goto_0

    :sswitch_1
    const/4 p1, 0x0

    .line 1130
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/MainActivity;->switchFragment(I)V

    goto :goto_0

    .line 1137
    :sswitch_2
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isLogin()Z

    move-result p1

    if-nez p1, :cond_0

    .line 1138
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mContext:Landroid/content/Context;

    const-class v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/UIHelper;->showActivity(Landroid/content/Context;Ljava/lang/Class;)V

    return-void

    .line 1141
    :cond_0
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/MainActivity;->switchFragment(I)V

    goto :goto_0

    .line 1144
    :sswitch_3
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isLogin()Z

    move-result p1

    if-nez p1, :cond_1

    .line 1145
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mContext:Landroid/content/Context;

    const-class v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/UIHelper;->showActivity(Landroid/content/Context;Ljava/lang/Class;)V

    return-void

    .line 1148
    :cond_1
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/MainActivity;->switchFragment(I)V

    goto :goto_0

    :sswitch_4
    const/4 p1, 0x2

    .line 1155
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/MainActivity;->switchFragment(I)V

    .line 1162
    :goto_0
    sget-object p1, Lcom/yanhua/femv2/activity/MainActivity;->TAG:Ljava/lang/String;

    const-string v0, "end"

    invoke-static {p1, v1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f090227 -> :sswitch_4
        0x7f09025f -> :sswitch_3
        0x7f09047d -> :sswitch_2
        0x7f0904b0 -> :sswitch_1
        0x7f0904fd -> :sswitch_0
    .end sparse-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 603
    invoke-super {p0, p1}, Lcom/yanhua/femv2/activity/UpdateActivity;->onCreate(Landroid/os/Bundle;)V

    .line 604
    sput-object p0, Lcom/yanhua/femv2/common/AppContext;->mainActivity:Landroid/app/Activity;

    .line 605
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/common/AppContext;->closeActivitis()V

    .line 606
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/common/AppContext;->clear()V

    const/4 v0, 0x1

    .line 607
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->mIsUpdateOnly:Z

    .line 608
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    const-string v2, "onNotificationMessageArrived"

    .line 609
    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 611
    iget-object v2, p0, Lcom/yanhua/femv2/activity/MainActivity;->systemReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v2, v1}, Lcom/yanhua/femv2/activity/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 612
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f06008b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    iput v1, p0, Lcom/yanhua/femv2/activity/MainActivity;->bottomTextColorSelected:I

    .line 613
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f06008a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    iput v1, p0, Lcom/yanhua/femv2/activity/MainActivity;->bottomTextColorUnselected:I

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "MainActivity:onCreate"

    .line 614
    invoke-static {v3, v2}, Lcom/orhanobut/logger/Logger;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 615
    iput-object p0, p0, Lcom/yanhua/femv2/activity/MainActivity;->mContext:Landroid/content/Context;

    .line 616
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v2

    .line 617
    invoke-static {v2}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/yanhua/femv2/activity/MainActivity;->currentLanguage:Ljava/lang/String;

    const v2, 0x7f0c0043

    .line 618
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/MainActivity;->setContentView(I)V

    .line 619
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/MainActivity;->initDirs()V

    .line 620
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 621
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/MainActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v2

    iput-object v2, p0, Lcom/yanhua/femv2/activity/MainActivity;->fragmentManager:Landroid/support/v4/app/FragmentManager;

    .line 622
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/MainActivity;->initData(Landroid/os/Bundle;)V

    .line 623
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V

    .line 624
    invoke-static {p0}, Lcom/umeng/message/PushAgent;->getInstance(Landroid/content/Context;)Lcom/umeng/message/PushAgent;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mPushAgent:Lcom/umeng/message/PushAgent;

    .line 625
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object p1

    const-string v2, "language:en"

    .line 626
    iput-object v2, p0, Lcom/yanhua/femv2/activity/MainActivity;->tt:Ljava/lang/String;

    const-string v2, "zh"

    .line 627
    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "language:zh-cn"

    .line 628
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->tt:Ljava/lang/String;

    :cond_0
    const/4 p1, 0x3

    new-array p1, p1, [Ljava/lang/String;

    const-string v2, "CCDP_Web"

    .line 631
    invoke-static {v2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, p1, v1

    .line 632
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v2

    .line 631
    invoke-static {v2}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, p1, v0

    const/4 v2, 0x2

    const-string v3, "version.txt"

    aput-object v3, p1, v2

    .line 630
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/Util;->getResVersionNumber(Ljava/lang/String;)I

    move-result p1

    .line 633
    invoke-static {}, Lcom/yanhua/femv2/utils/AppBuildUtils;->getAppTypeName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity;->apptypename:Ljava/lang/String;

    .line 634
    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity;->apptypename:Ljava/lang/String;

    const-string v4, "ON"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "platform:online"

    .line 635
    iput-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity;->apptypename:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string v3, "platform:offline"

    .line 637
    iput-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity;->apptypename:Ljava/lang/String;

    .line 639
    :goto_0
    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity;->mPushAgent:Lcom/umeng/message/PushAgent;

    invoke-virtual {v3}, Lcom/umeng/message/PushAgent;->getTagManager()Lcom/umeng/message/tag/TagManager;

    move-result-object v3

    new-instance v4, Lcom/yanhua/femv2/activity/MainActivity$6;

    invoke-direct {v4, p0, p1}, Lcom/yanhua/femv2/activity/MainActivity$6;-><init>(Lcom/yanhua/femv2/activity/MainActivity;I)V

    invoke-virtual {v3, v4}, Lcom/umeng/message/tag/TagManager;->getTags(Lcom/umeng/message/api/UPushTagCallback;)V

    .line 823
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/MainActivity;->switchFragment(I)V

    .line 824
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 825
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->getInstance()Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->addRongCloudListener(Lcom/yanhua/femv2/rongcloud/IRongCloudListener;)V

    .line 827
    new-instance p1, Lcom/my/timer/MyTimer;

    invoke-direct {p1, p0, v2}, Lcom/my/timer/MyTimer;-><init>(Ljava/lang/Object;I)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->myTimer:Lcom/my/timer/MyTimer;

    .line 828
    new-instance p1, Landroid/content/Intent;

    const-class v1, Lcom/yanhua/wifi/WiFiSignalStrengthService;

    invoke-direct {p1, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mWifiServiceIntent:Landroid/content/Intent;

    .line 829
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt p1, v1, :cond_2

    .line 830
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mWifiServiceIntent:Landroid/content/Intent;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/MainActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_1

    .line 832
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mWifiServiceIntent:Landroid/content/Intent;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/MainActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 834
    :goto_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mWiFiSignalFilter:Landroid/content/IntentFilter;

    const-string v1, "wifi_signal_trength_permision_action"

    invoke-virtual {p1, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 835
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mWiFiSignalFilter:Landroid/content/IntentFilter;

    const-string v1, "wifi_signal_trength_action"

    invoke-virtual {p1, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 836
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mWiFiSignalStrengthBroadcastReceiver:Landroid/content/BroadcastReceiver;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mWiFiSignalFilter:Landroid/content/IntentFilter;

    invoke-virtual {p0, p1, v1}, Lcom/yanhua/femv2/activity/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 837
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mUserLoginStatueFilter:Landroid/content/IntentFilter;

    const-string v1, "user_forced_offline_event"

    invoke-virtual {p1, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 838
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mUserLoginStatueFilter:Landroid/content/IntentFilter;

    const-string v1, "rong_cloud_login_event"

    invoke-virtual {p1, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 839
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mUserLoginStatueFilter:Landroid/content/IntentFilter;

    const-string v1, "rong_cloud_logout_event"

    invoke-virtual {p1, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 840
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mUserLoginStatueFilter:Landroid/content/IntentFilter;

    const-string v1, "user_login_event"

    invoke-virtual {p1, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 841
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mUserLoginStatueFilter:Landroid/content/IntentFilter;

    const-string v1, "user_logout_event"

    invoke-virtual {p1, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 842
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mForceOfflineReceiver:Landroid/content/BroadcastReceiver;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/MainActivity;->mUserLoginStatueFilter:Landroid/content/IntentFilter;

    invoke-virtual {p0, p1, v1}, Lcom/yanhua/femv2/activity/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 843
    invoke-static {p0}, Lcom/yanhua/femv2/common/AppContext;->addNetStateListener(Lcom/yanhua/femv2/common/INetStateInterface;)V

    .line 844
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v1, Lcom/yanhua/femv2/activity/MainActivity$7;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/MainActivity$7;-><init>(Lcom/yanhua/femv2/activity/MainActivity;)V

    invoke-interface {p1, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 856
    new-instance p1, Landroid/content/Intent;

    const-class v1, Lcom/yanhua/femv2/support/UdpForFtp;

    invoke-direct {p1, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 857
    iget-object v1, p0, Lcom/yanhua/femv2/activity/MainActivity;->udpForFtpServiceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {p0, p1, v1, v0}, Lcom/yanhua/femv2/activity/MainActivity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    .line 858
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->sqliteHelper:Lcom/yanhua/femv2/sqlite/SqliteHelper;

    .line 859
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/MainActivity;->downloadadimg()V

    return-void
.end method

.method public onCreateNavigateUpTaskStack(Landroid/app/TaskStackBuilder;)V
    .locals 0

    .line 1271
    invoke-super {p0, p1}, Lcom/yanhua/femv2/activity/UpdateActivity;->onCreateNavigateUpTaskStack(Landroid/app/TaskStackBuilder;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 4

    .line 947
    invoke-super {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->onDestroy()V

    const/4 v0, 0x0

    .line 948
    sput-object v0, Lcom/yanhua/femv2/common/AppContext;->mainActivity:Landroid/app/Activity;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "MainActivity:onDestroy"

    .line 949
    invoke-static {v3, v2}, Lcom/orhanobut/logger/Logger;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 950
    iget-object v2, p0, Lcom/yanhua/femv2/activity/MainActivity;->mWiFiSignalStrengthBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/MainActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 951
    iget-object v2, p0, Lcom/yanhua/femv2/activity/MainActivity;->mForceOfflineReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/MainActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 952
    iget-object v2, p0, Lcom/yanhua/femv2/activity/MainActivity;->mWifiServiceIntent:Landroid/content/Intent;

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/MainActivity;->stopService(Landroid/content/Intent;)Z

    .line 953
    iget-object v2, p0, Lcom/yanhua/femv2/activity/MainActivity;->mWifiCheckTimer:Ljava/util/Timer;

    if-eqz v2, :cond_0

    .line 954
    invoke-virtual {v2}, Ljava/util/Timer;->cancel()V

    .line 955
    iput-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->mWifiCheckTimer:Ljava/util/Timer;

    .line 957
    :cond_0
    iget-object v2, p0, Lcom/yanhua/femv2/activity/MainActivity;->mWifiCheckTimerTask:Ljava/util/TimerTask;

    if-eqz v2, :cond_1

    .line 958
    invoke-virtual {v2}, Ljava/util/TimerTask;->cancel()Z

    .line 959
    iput-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->mWifiCheckTimerTask:Ljava/util/TimerTask;

    .line 961
    :cond_1
    invoke-static {p0}, Lcom/yanhua/femv2/common/AppContext;->removeNetStateListener(Lcom/yanhua/femv2/common/INetStateInterface;)V

    .line 963
    :try_start_0
    sget-object v2, Lcom/yanhua/femv2/activity/MainActivity;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v2, :cond_2

    .line 964
    sget-object v2, Lcom/yanhua/femv2/activity/MainActivity;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 968
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 970
    :cond_2
    :goto_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v2

    invoke-virtual {v2, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    .line 971
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imlib/RongIMClient;->logout()V

    .line 972
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->setRongLogin(Z)V

    .line 973
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->setLoginInfo(Lcom/yanhua/femv2/model/tech/LoginInfo;)V

    .line 977
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->systemReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_3

    .line 978
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/MainActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 980
    :cond_3
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/MainActivity;->finishAffinity()V

    const-string v0, "activity"

    .line 981
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 982
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/ActivityManager;->killBackgroundProcesses(Ljava/lang/String;)V

    .line 983
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    .line 984
    invoke-static {v1}, Ljava/lang/System;->exit(I)V

    return-void
.end method

.method protected onEndUpdateRes()V
    .locals 1

    .line 1284
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->isCanUpdate:Z

    if-eqz v0, :cond_1

    sget v0, Lcom/yanhua/femv2/activity/MainActivity;->currIndex:I

    if-nez v0, :cond_1

    .line 1285
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->mFragment:Landroid/support/v4/app/Fragment;

    if-eqz v0, :cond_0

    .line 1286
    check-cast v0, Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->loadHtmlIndex()V

    .line 1288
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/MainActivity;->checkApkUpdate()V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 1290
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->isUpdating:Z

    :goto_0
    return-void
.end method

.method public onError(ILjava/lang/String;Lio/rong/imlib/model/Message;)V
    .locals 0

    return-void
.end method

.method public onFail(ILjava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public onMainThread(Lcom/yanhua/femv2/support/FtpServerMsg;)V
    .locals 4
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 489
    :try_start_0
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/FtpServerMsg;->isFromServer()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 490
    sget-object v0, Lcom/yanhua/femv2/activity/MainActivity;->TAG:Ljava/lang/String;

    const-string v1, "onMainThread"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "FTP\u670d\u52a1\u72b6\u6001\u56de\u590d:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/yanhua/femv2/support/FtpServerMsg;->getServerStatus()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 491
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/FtpServerMsg;->getServerStatus()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 p1, 0x2

    if-eq v0, p1, :cond_2

    const/4 p1, 0x3

    goto :goto_0

    .line 498
    :cond_0
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->isNeedResponseUdpForFtp:Z

    if-eqz v0, :cond_2

    .line 499
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/MainActivity;->sendData2udpFtp(Lcom/yanhua/femv2/support/FtpServerMsg;)V

    goto :goto_0

    .line 493
    :cond_1
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->isNeedResponseUdpForFtp:Z

    if-eqz v0, :cond_2

    .line 494
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/MainActivity;->sendData2udpFtp(Lcom/yanhua/femv2/support/FtpServerMsg;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 510
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_0
    return-void
.end method

.method public onMainThread(Lcom/yanhua/femv2/support/UpdateInfo;)V
    .locals 1

    .line 1276
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->isCanUpdate:Z

    if-eqz v0, :cond_0

    sget v0, Lcom/yanhua/femv2/activity/MainActivity;->currIndex:I

    if-nez v0, :cond_0

    .line 1277
    invoke-super {p0, p1}, Lcom/yanhua/femv2/activity/UpdateActivity;->onMainThread(Lcom/yanhua/femv2/support/UpdateInfo;)V

    :cond_0
    return-void
.end method

.method public onMessage(Lio/rong/imlib/model/Message;IZ)V
    .locals 0

    return-void
.end method

.method protected onNoUpdateApp()V
    .locals 1

    const/4 v0, 0x0

    .line 1310
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->isUpdating:Z

    return-void
.end method

.method protected onNoUpdateRes()V
    .locals 1

    .line 1295
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->isCanUpdate:Z

    if-eqz v0, :cond_0

    sget v0, Lcom/yanhua/femv2/activity/MainActivity;->currIndex:I

    if-nez v0, :cond_0

    .line 1296
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/MainActivity;->checkApkUpdate()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1298
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->isUpdating:Z

    :goto_0
    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 938
    invoke-super {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->onPause()V

    const/4 v0, 0x0

    .line 939
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->isFront:Z

    .line 941
    iget-boolean v1, p0, Lcom/yanhua/femv2/activity/MainActivity;->isUpdating:Z

    if-nez v1, :cond_0

    .line 942
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->isCanUpdate:Z

    :cond_0
    return-void
.end method

.method protected onPostResume()V
    .locals 0

    .line 923
    invoke-super {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->onPostResume()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 900
    invoke-super {p0}, Lcom/yanhua/femv2/activity/UpdateActivity;->onResume()V

    const/4 v0, 0x1

    .line 901
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->isFront:Z

    .line 902
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->isNeedShowForcedOfflineDlg:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 903
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->isNeedShowForcedOfflineDlg:Z

    .line 905
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/MainActivity;->showForcedOfflineDlg()V

    goto :goto_0

    .line 907
    :cond_0
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/MainActivity;->checkUpdate()V

    .line 910
    :goto_0
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/MainActivity;->checkcountformsgnotread()V

    .line 911
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/MainActivity;->getIpAddress()Ljava/net/InetAddress;

    .line 913
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/MainActivity$8;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/MainActivity$8;-><init>(Lcom/yanhua/femv2/activity/MainActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 894
    invoke-super {p0, p1}, Lcom/yanhua/femv2/activity/UpdateActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 895
    sget v0, Lcom/yanhua/femv2/activity/MainActivity;->currIndex:I

    const-string v1, "currIndex"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-void
.end method

.method public onSuccess(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 3

    const/4 p3, 0x1

    const/16 v0, 0x9

    if-ne p1, v0, :cond_1

    .line 1091
    instance-of p1, p2, Ljava/util/ArrayList;

    if-eqz p1, :cond_2

    .line 1092
    check-cast p2, Ljava/util/ArrayList;

    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p3, :cond_2

    .line 1095
    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 1096
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->sqliteHelper:Lcom/yanhua/femv2/sqlite/SqliteHelper;

    new-array p3, p3, [Ljava/lang/Object;

    const-string v1, "pushmsg_read"

    aput-object v1, p3, p1

    const-string v1, "%s=? "

    invoke-static {v1, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    const-string v1, "0"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "pushmsg"

    invoke-virtual {v0, v2, p3, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->selectCount(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p3

    add-int/2addr p2, p3

    if-lez p2, :cond_0

    .line 1099
    iget-object p3, p0, Lcom/yanhua/femv2/activity/MainActivity;->unread_tv:Landroid/widget/TextView;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1100
    iget-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity;->unread_tv:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 1102
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->unread_tv:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    :cond_1
    if-ne p1, p3, :cond_2

    .line 1107
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->getInstance()Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p3, p2, p2}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->dealWithUnreadMessage(ILio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public showProcessState(Ljava/lang/String;)V
    .locals 1

    .line 1318
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-nez v0, :cond_0

    .line 1319
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 1321
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 1322
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result p1

    if-nez p1, :cond_1

    .line 1323
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->show()V

    :cond_1
    return-void
.end method

.method public switchFragment(I)V
    .locals 7

    .line 1171
    sget-object v0, Lcom/yanhua/femv2/activity/MainActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "index="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "switchFragment"

    invoke-static {v0, v2, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1172
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->message_tv:Landroid/widget/TextView;

    const v1, 0x7f100232

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1173
    sput p1, Lcom/yanhua/femv2/activity/MainActivity;->currIndex:I

    .line 1174
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->isUpdating:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 1175
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->isCanUpdate:Z

    :cond_0
    const v0, 0x7f0e0085

    const v1, 0x7f0e0043

    const v3, 0x7f0e0058

    const/4 v4, 0x1

    const v5, 0x7f0e0077

    if-eqz p1, :cond_4

    const v6, 0x7f0e007c

    if-eq p1, v4, :cond_3

    const/4 v4, 0x2

    if-eq p1, v4, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    goto/16 :goto_0

    .line 1235
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->tool_img:Landroid/widget/ImageView;

    invoke-virtual {p1, v6}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 1236
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->tool_tv:Landroid/widget/TextView;

    iget v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->bottomTextColorUnselected:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1237
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->tech_circle_img:Landroid/widget/ImageView;

    invoke-virtual {p1, v5}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 1238
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->tech_circle_tv:Landroid/widget/TextView;

    iget v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->bottomTextColorUnselected:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1239
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->message_img:Landroid/widget/ImageView;

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 1240
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->message_tv:Landroid/widget/TextView;

    iget v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->bottomTextColorUnselected:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1241
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->learning_img:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 1242
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->learning_tv:Landroid/widget/TextView;

    iget v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->bottomTextColorUnselected:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1243
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->user_info_img:Landroid/widget/ImageView;

    const v0, 0x7f0e0086

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 1244
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->user_info_tv:Landroid/widget/TextView;

    iget v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->bottomTextColorSelected:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_0

    .line 1220
    :cond_2
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/MainActivity;->checkcountformsgnotreadforartical()V

    .line 1221
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/MainActivity;->checkcountformsgnotread()V

    .line 1222
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->tool_img:Landroid/widget/ImageView;

    invoke-virtual {p1, v6}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 1223
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->tool_tv:Landroid/widget/TextView;

    iget v1, p0, Lcom/yanhua/femv2/activity/MainActivity;->bottomTextColorUnselected:I

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1224
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->tech_circle_img:Landroid/widget/ImageView;

    invoke-virtual {p1, v5}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 1225
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->tech_circle_tv:Landroid/widget/TextView;

    iget v1, p0, Lcom/yanhua/femv2/activity/MainActivity;->bottomTextColorUnselected:I

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1226
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->message_img:Landroid/widget/ImageView;

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 1227
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->message_tv:Landroid/widget/TextView;

    iget v1, p0, Lcom/yanhua/femv2/activity/MainActivity;->bottomTextColorUnselected:I

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1228
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->learning_img:Landroid/widget/ImageView;

    const v1, 0x7f0e0044

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 1229
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->learning_tv:Landroid/widget/TextView;

    iget v1, p0, Lcom/yanhua/femv2/activity/MainActivity;->bottomTextColorSelected:I

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1230
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->user_info_img:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 1231
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->user_info_tv:Landroid/widget/TextView;

    iget v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->bottomTextColorUnselected:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_0

    .line 1207
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->unread_tv:Landroid/widget/TextView;

    const/16 v3, 0x8

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1208
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->tool_img:Landroid/widget/ImageView;

    invoke-virtual {p1, v6}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 1209
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->tool_tv:Landroid/widget/TextView;

    iget v3, p0, Lcom/yanhua/femv2/activity/MainActivity;->bottomTextColorUnselected:I

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1210
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->tech_circle_img:Landroid/widget/ImageView;

    invoke-virtual {p1, v5}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 1211
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->tech_circle_tv:Landroid/widget/TextView;

    iget v3, p0, Lcom/yanhua/femv2/activity/MainActivity;->bottomTextColorUnselected:I

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1212
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->message_img:Landroid/widget/ImageView;

    const v3, 0x7f0e0059

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 1213
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->message_tv:Landroid/widget/TextView;

    iget v3, p0, Lcom/yanhua/femv2/activity/MainActivity;->bottomTextColorSelected:I

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1214
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->learning_img:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 1215
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->learning_tv:Landroid/widget/TextView;

    iget v1, p0, Lcom/yanhua/femv2/activity/MainActivity;->bottomTextColorUnselected:I

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1216
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->user_info_img:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 1217
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->user_info_tv:Landroid/widget/TextView;

    iget v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->bottomTextColorUnselected:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 1178
    :cond_4
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->tool_img:Landroid/widget/ImageView;

    const v6, 0x7f0e007d

    invoke-virtual {p1, v6}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 1179
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->tool_tv:Landroid/widget/TextView;

    iget v6, p0, Lcom/yanhua/femv2/activity/MainActivity;->bottomTextColorSelected:I

    invoke-virtual {p1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1180
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->tech_circle_img:Landroid/widget/ImageView;

    invoke-virtual {p1, v5}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 1181
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->tech_circle_tv:Landroid/widget/TextView;

    iget v5, p0, Lcom/yanhua/femv2/activity/MainActivity;->bottomTextColorUnselected:I

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1182
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->message_img:Landroid/widget/ImageView;

    invoke-virtual {p1, v3}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 1183
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->message_tv:Landroid/widget/TextView;

    iget v3, p0, Lcom/yanhua/femv2/activity/MainActivity;->bottomTextColorUnselected:I

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1184
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->learning_img:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 1185
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->learning_tv:Landroid/widget/TextView;

    iget v1, p0, Lcom/yanhua/femv2/activity/MainActivity;->bottomTextColorUnselected:I

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1186
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->user_info_img:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 1187
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->user_info_tv:Landroid/widget/TextView;

    iget v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->bottomTextColorUnselected:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1188
    iput-boolean v4, p0, Lcom/yanhua/femv2/activity/MainActivity;->isCanUpdate:Z

    .line 1189
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/MainActivity;->isUpdating:Z

    if-nez p1, :cond_5

    .line 1190
    iput-boolean v4, p0, Lcom/yanhua/femv2/activity/MainActivity;->isUpdating:Z

    .line 1191
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/MainActivity;->checkApkUpdate()V

    .line 1247
    :cond_5
    :goto_0
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/MainActivity;->showFragment()V

    .line 1248
    sget-object p1, Lcom/yanhua/femv2/activity/MainActivity;->TAG:Ljava/lang/String;

    const-string v0, "end"

    invoke-static {p1, v2, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public updateIndex()V
    .locals 2

    .line 1253
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity;->mFragment:Landroid/support/v4/app/Fragment;

    instance-of v1, v0, Lcom/yanhua/femv2/fragment/ToolFragment;

    if-eqz v1, :cond_0

    .line 1254
    check-cast v0, Lcom/yanhua/femv2/fragment/ToolFragment;

    invoke-virtual {v0}, Lcom/yanhua/femv2/fragment/ToolFragment;->loadHtmlIndex()V

    :cond_0
    return-void
.end method
