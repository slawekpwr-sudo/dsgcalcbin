.class public Lio/rong/imkit/plugin/location/LocationManager;
.super Ljava/lang/Object;
.source "LocationManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/plugin/location/LocationManager$MyLocationThread;,
        Lio/rong/imkit/plugin/location/LocationManager$LoopThread;,
        Lio/rong/imkit/plugin/location/LocationManager$SingletonHolder;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "LocationManager"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

.field private mLatLng:Lcom/amap/api/maps2d/model/LatLng;

.field private mLocationChangedListener:Lio/rong/imkit/plugin/location/ILocationChangedListener;

.field private mLocationClient:Lcom/amap/api/netlocation/AMapNetworkLocationClient;

.field private mLocationParser:Lio/rong/imkit/plugin/location/AMapLocationParser;

.field private mLoopThread:Lio/rong/imkit/plugin/location/LocationManager$LoopThread;

.field private mMyLastLatLng:Lio/rong/imkit/plugin/location/AMapLocationInfo;

.field private mMyLocationChangedListener:Lio/rong/imkit/plugin/location/IMyLocationChangedListener;

.field private mParticipantChangedListener:Lio/rong/imkit/plugin/location/IRealTimeLocationStateListener;

.field private mTargetId:Ljava/lang/String;

.field private mUserInfoProvider:Lio/rong/imkit/plugin/location/IUserInfoProvider;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/imkit/plugin/location/LocationManager$1;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Lio/rong/imkit/plugin/location/LocationManager;-><init>()V

    return-void
.end method

.method static synthetic access$1000(Lio/rong/imkit/plugin/location/LocationManager;)Landroid/content/Context;
    .locals 0

    .line 18
    iget-object p0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$1100(Lio/rong/imkit/plugin/location/LocationManager;)Lio/rong/imkit/plugin/location/AMapLocationParser;
    .locals 0

    .line 18
    iget-object p0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mLocationParser:Lio/rong/imkit/plugin/location/AMapLocationParser;

    return-object p0
.end method

.method static synthetic access$1200(Lio/rong/imkit/plugin/location/LocationManager;)Lio/rong/imlib/model/Conversation$ConversationType;
    .locals 0

    .line 18
    iget-object p0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    return-object p0
.end method

.method static synthetic access$1300(Lio/rong/imkit/plugin/location/LocationManager;)Ljava/lang/String;
    .locals 0

    .line 18
    iget-object p0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mTargetId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1402(Lio/rong/imkit/plugin/location/LocationManager;Lio/rong/imkit/plugin/location/AMapLocationInfo;)Lio/rong/imkit/plugin/location/AMapLocationInfo;
    .locals 0

    .line 18
    iput-object p1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mMyLastLatLng:Lio/rong/imkit/plugin/location/AMapLocationInfo;

    return-object p1
.end method

.method static synthetic access$1500(Lio/rong/imkit/plugin/location/LocationManager;Lio/rong/imkit/plugin/location/AMapLocationInfo;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lio/rong/imkit/plugin/location/LocationManager;->sendOnMyLocationChanged(Lio/rong/imkit/plugin/location/AMapLocationInfo;)V

    return-void
.end method

.method static synthetic access$200(Lio/rong/imkit/plugin/location/LocationManager;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Lio/rong/imkit/plugin/location/LocationManager;->sendOnParticipantChanged()V

    return-void
.end method

.method static synthetic access$302(Lio/rong/imkit/plugin/location/LocationManager;Lcom/amap/api/maps2d/model/LatLng;)Lcom/amap/api/maps2d/model/LatLng;
    .locals 0

    .line 18
    iput-object p1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mLatLng:Lcom/amap/api/maps2d/model/LatLng;

    return-object p1
.end method

.method static synthetic access$400(Lio/rong/imkit/plugin/location/LocationManager;DDLjava/lang/String;)V
    .locals 0

    .line 18
    invoke-direct/range {p0 .. p5}, Lio/rong/imkit/plugin/location/LocationManager;->sendOnLocationChanged(DDLjava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lio/rong/imkit/plugin/location/LocationManager;Ljava/lang/String;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lio/rong/imkit/plugin/location/LocationManager;->sendOnParticipantJoinSharing(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lio/rong/imkit/plugin/location/LocationManager;Ljava/lang/String;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lio/rong/imkit/plugin/location/LocationManager;->sendOnParticipantQuitSharing(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Lio/rong/imkit/plugin/location/LocationManager;Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lio/rong/imkit/plugin/location/LocationManager;->sendOnRealTimeLocationError(Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;)V

    return-void
.end method

.method static synthetic access$900(Lio/rong/imkit/plugin/location/LocationManager;)Lcom/amap/api/netlocation/AMapNetworkLocationClient;
    .locals 0

    .line 18
    iget-object p0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mLocationClient:Lcom/amap/api/netlocation/AMapNetworkLocationClient;

    return-object p0
.end method

.method static synthetic access$902(Lio/rong/imkit/plugin/location/LocationManager;Lcom/amap/api/netlocation/AMapNetworkLocationClient;)Lcom/amap/api/netlocation/AMapNetworkLocationClient;
    .locals 0

    .line 18
    iput-object p1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mLocationClient:Lcom/amap/api/netlocation/AMapNetworkLocationClient;

    return-object p1
.end method

.method public static getInstance()Lio/rong/imkit/plugin/location/LocationManager;
    .locals 1

    .line 46
    invoke-static {}, Lio/rong/imkit/plugin/location/LocationManager$SingletonHolder;->access$100()Lio/rong/imkit/plugin/location/LocationManager;

    move-result-object v0

    return-object v0
.end method

.method private sendOnLocationChanged(DDLjava/lang/String;)V
    .locals 7

    .line 238
    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mLocationChangedListener:Lio/rong/imkit/plugin/location/ILocationChangedListener;

    if-eqz v1, :cond_0

    move-wide v2, p1

    move-wide v4, p3

    move-object v6, p5

    .line 239
    invoke-interface/range {v1 .. v6}, Lio/rong/imkit/plugin/location/ILocationChangedListener;->onLocationChanged(DDLjava/lang/String;)V

    :cond_0
    return-void
.end method

.method private sendOnMyLocationChanged(Lio/rong/imkit/plugin/location/AMapLocationInfo;)V
    .locals 1

    .line 223
    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mMyLocationChangedListener:Lio/rong/imkit/plugin/location/IMyLocationChangedListener;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 224
    invoke-interface {v0, p1}, Lio/rong/imkit/plugin/location/IMyLocationChangedListener;->onMyLocationChanged(Lio/rong/imkit/plugin/location/AMapLocationInfo;)V

    :cond_0
    return-void
.end method

.method private sendOnParticipantChanged()V
    .locals 3

    .line 216
    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mParticipantChangedListener:Lio/rong/imkit/plugin/location/IRealTimeLocationStateListener;

    if-eqz v0, :cond_0

    .line 217
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lio/rong/imkit/plugin/location/LocationManager;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lio/rong/imlib/RongIMClient;->getRealTimeLocationParticipants(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 218
    iget-object v1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mParticipantChangedListener:Lio/rong/imkit/plugin/location/IRealTimeLocationStateListener;

    invoke-interface {v1, v0}, Lio/rong/imkit/plugin/location/IRealTimeLocationStateListener;->onParticipantChanged(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method private sendOnParticipantJoinSharing(Ljava/lang/String;)V
    .locals 1

    .line 244
    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mLocationChangedListener:Lio/rong/imkit/plugin/location/ILocationChangedListener;

    if-eqz v0, :cond_0

    .line 245
    invoke-interface {v0, p1}, Lio/rong/imkit/plugin/location/ILocationChangedListener;->onParticipantJoinSharing(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private sendOnParticipantQuitSharing(Ljava/lang/String;)V
    .locals 1

    .line 250
    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mLocationChangedListener:Lio/rong/imkit/plugin/location/ILocationChangedListener;

    if-eqz v0, :cond_0

    .line 251
    invoke-interface {v0, p1}, Lio/rong/imkit/plugin/location/ILocationChangedListener;->onParticipantQuitSharing(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private sendOnRealTimeLocationError(Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;)V
    .locals 1

    .line 229
    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mLocationChangedListener:Lio/rong/imkit/plugin/location/ILocationChangedListener;

    if-eqz v0, :cond_0

    .line 230
    invoke-interface {v0, p1}, Lio/rong/imkit/plugin/location/ILocationChangedListener;->onError(Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;)V

    .line 232
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mParticipantChangedListener:Lio/rong/imkit/plugin/location/IRealTimeLocationStateListener;

    if-eqz p1, :cond_1

    .line 233
    invoke-interface {p1}, Lio/rong/imkit/plugin/location/IRealTimeLocationStateListener;->onErrorException()V

    :cond_1
    return-void
.end method


# virtual methods
.method public bindConversation(Landroid/content/Context;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
    .locals 2

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bindConversation context = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LocationManager"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 57
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mContext:Landroid/content/Context;

    .line 58
    iput-object p2, p0, Lio/rong/imkit/plugin/location/LocationManager;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 59
    iput-object p3, p0, Lio/rong/imkit/plugin/location/LocationManager;->mTargetId:Ljava/lang/String;

    .line 60
    new-instance p1, Lio/rong/imkit/plugin/location/AMapLocationParser;

    invoke-direct {p1}, Lio/rong/imkit/plugin/location/AMapLocationParser;-><init>()V

    iput-object p1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mLocationParser:Lio/rong/imkit/plugin/location/AMapLocationParser;

    .line 61
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    iget-object p2, p0, Lio/rong/imkit/plugin/location/LocationManager;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object p3, p0, Lio/rong/imkit/plugin/location/LocationManager;->mTargetId:Ljava/lang/String;

    new-instance v0, Lio/rong/imkit/plugin/location/LocationManager$1;

    invoke-direct {v0, p0}, Lio/rong/imkit/plugin/location/LocationManager$1;-><init>(Lio/rong/imkit/plugin/location/LocationManager;)V

    invoke-virtual {p1, p2, p3, v0}, Lio/rong/imlib/RongIMClient;->addRealTimeLocationListener(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$RealTimeLocationListener;)V

    return-void
.end method

.method public getUserInfo(Ljava/lang/String;Lio/rong/imkit/plugin/location/IUserInfoProvider$UserInfoCallback;)V
    .locals 1

    .line 50
    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mUserInfoProvider:Lio/rong/imkit/plugin/location/IUserInfoProvider;

    if-eqz v0, :cond_0

    .line 51
    invoke-interface {v0, p1, p2}, Lio/rong/imkit/plugin/location/IUserInfoProvider;->getUserInfo(Ljava/lang/String;Lio/rong/imkit/plugin/location/IUserInfoProvider$UserInfoCallback;)V

    :cond_0
    return-void
.end method

.method public isSharing()Z
    .locals 3

    .line 210
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lio/rong/imkit/plugin/location/LocationManager;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lio/rong/imlib/RongIMClient;->getRealTimeLocationCurrentState(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    move-result-object v0

    .line 211
    sget-object v1, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;->RC_REAL_TIME_LOCATION_STATUS_CONNECTED:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    if-eq v0, v1, :cond_1

    sget-object v1, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;->RC_REAL_TIME_LOCATION_STATUS_OUTGOING:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    if-ne v0, v1, :cond_0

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

.method public joinLocationSharing()I
    .locals 4

    .line 157
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/RongIMClient;->getCurrentConnectionStatus()Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    move-result-object v0

    .line 158
    sget-object v1, Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;->CONNECTED:Lio/rong/imlib/RongIMClient$ConnectionStatusListener$ConnectionStatus;

    const/4 v2, 0x1

    if-eq v0, v1, :cond_0

    return v2

    .line 161
    :cond_0
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v3, p0, Lio/rong/imkit/plugin/location/LocationManager;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v1, v3}, Lio/rong/imlib/RongIMClient;->getRealTimeLocationCurrentState(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    move-result-object v0

    .line 162
    sget-object v1, Lio/rong/imkit/plugin/location/LocationManager$2;->$SwitchMap$io$rong$imlib$location$RealTimeLocationConstant$RealTimeLocationStatus:[I

    invoke-virtual {v0}, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;->ordinal()I

    move-result v0

    aget v0, v1, v0

    if-eq v0, v2, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 167
    :cond_1
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    iget-object v2, p0, Lio/rong/imkit/plugin/location/LocationManager;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v3, p0, Lio/rong/imkit/plugin/location/LocationManager;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lio/rong/imlib/RongIMClient;->joinRealTimeLocation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;->getValue()I

    move-result v0

    .line 168
    sget-object v2, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;->RC_REAL_TIME_LOCATION_EXCEED_MAX_PARTICIPANT:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;

    invoke-virtual {v2}, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;->getValue()I

    move-result v2

    if-ne v0, v2, :cond_3

    return v1

    .line 164
    :cond_2
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lio/rong/imkit/plugin/location/LocationManager;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lio/rong/imlib/RongIMClient;->startRealTimeLocation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;

    :cond_3
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public quitLocationSharing()V
    .locals 3

    const-string v0, "LocationManager"

    const-string v1, "quitLocationSharing"

    .line 179
    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lio/rong/imkit/plugin/location/LocationManager;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lio/rong/imlib/RongIMClient;->getRealTimeLocationCurrentState(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    move-result-object v0

    .line 181
    sget-object v1, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;->RC_REAL_TIME_LOCATION_STATUS_CONNECTED:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    if-eq v0, v1, :cond_0

    sget-object v1, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;->RC_REAL_TIME_LOCATION_STATUS_OUTGOING:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    if-ne v0, v1, :cond_1

    .line 183
    :cond_0
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lio/rong/imkit/plugin/location/LocationManager;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lio/rong/imlib/RongIMClient;->quitRealTimeLocation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    .line 184
    invoke-virtual {p0}, Lio/rong/imkit/plugin/location/LocationManager;->stopMyLocationInLoop()V

    const/4 v0, 0x0

    .line 185
    iput-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mLatLng:Lcom/amap/api/maps2d/model/LatLng;

    :cond_1
    return-void
.end method

.method public setLocationChangedListener(Lio/rong/imkit/plugin/location/ILocationChangedListener;)V
    .locals 6

    .line 148
    iput-object p1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mLocationChangedListener:Lio/rong/imkit/plugin/location/ILocationChangedListener;

    .line 149
    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mLocationChangedListener:Lio/rong/imkit/plugin/location/ILocationChangedListener;

    if-eqz v0, :cond_0

    .line 150
    iget-object p1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mLatLng:Lcom/amap/api/maps2d/model/LatLng;

    if-eqz p1, :cond_0

    .line 151
    iget-wide v1, p1, Lcom/amap/api/maps2d/model/LatLng;->latitude:D

    iget-object p1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mLatLng:Lcom/amap/api/maps2d/model/LatLng;

    iget-wide v3, p1, Lcom/amap/api/maps2d/model/LatLng;->longitude:D

    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imlib/RongIMClient;->getCurrentUserId()Ljava/lang/String;

    move-result-object v5

    invoke-interface/range {v0 .. v5}, Lio/rong/imkit/plugin/location/ILocationChangedListener;->onLocationChanged(DDLjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setMyLocationChangedListener(Lio/rong/imkit/plugin/location/IMyLocationChangedListener;)V
    .locals 1

    .line 138
    iput-object p1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mMyLocationChangedListener:Lio/rong/imkit/plugin/location/IMyLocationChangedListener;

    .line 139
    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mMyLocationChangedListener:Lio/rong/imkit/plugin/location/IMyLocationChangedListener;

    if-eqz v0, :cond_0

    .line 140
    invoke-virtual {p0}, Lio/rong/imkit/plugin/location/LocationManager;->updateMyLocation()V

    .line 141
    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mMyLastLatLng:Lio/rong/imkit/plugin/location/AMapLocationInfo;

    if-eqz v0, :cond_0

    .line 142
    invoke-interface {p1, v0}, Lio/rong/imkit/plugin/location/IMyLocationChangedListener;->onMyLocationChanged(Lio/rong/imkit/plugin/location/AMapLocationInfo;)V

    :cond_0
    return-void
.end method

.method public setParticipantChangedListener(Lio/rong/imkit/plugin/location/IRealTimeLocationStateListener;)V
    .locals 3

    .line 131
    iput-object p1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mParticipantChangedListener:Lio/rong/imkit/plugin/location/IRealTimeLocationStateListener;

    .line 132
    iget-object p1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mParticipantChangedListener:Lio/rong/imkit/plugin/location/IRealTimeLocationStateListener;

    if-eqz p1, :cond_0

    .line 133
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lio/rong/imkit/plugin/location/LocationManager;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lio/rong/imlib/RongIMClient;->getRealTimeLocationParticipants(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {p1, v0}, Lio/rong/imkit/plugin/location/IRealTimeLocationStateListener;->onParticipantChanged(Ljava/util/List;)V

    :cond_0
    return-void
.end method

.method public setUserInfoProvider(Lio/rong/imkit/plugin/location/IUserInfoProvider;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mUserInfoProvider:Lio/rong/imkit/plugin/location/IUserInfoProvider;

    return-void
.end method

.method public stopMyLocationInLoop()V
    .locals 1

    .line 203
    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mLoopThread:Lio/rong/imkit/plugin/location/LocationManager$LoopThread;

    if-eqz v0, :cond_0

    .line 204
    invoke-virtual {v0}, Lio/rong/imkit/plugin/location/LocationManager$LoopThread;->stopLooping()V

    const/4 v0, 0x0

    .line 205
    iput-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mLoopThread:Lio/rong/imkit/plugin/location/LocationManager$LoopThread;

    :cond_0
    return-void
.end method

.method public unBindConversation()V
    .locals 3

    .line 123
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v2, p0, Lio/rong/imkit/plugin/location/LocationManager;->mTargetId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lio/rong/imlib/RongIMClient;->removeRealTimeLocationObserver(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V

    return-void
.end method

.method public updateMyLocation()V
    .locals 2

    .line 190
    new-instance v0, Lio/rong/imkit/plugin/location/LocationManager$MyLocationThread;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lio/rong/imkit/plugin/location/LocationManager$MyLocationThread;-><init>(Lio/rong/imkit/plugin/location/LocationManager;Lio/rong/imkit/plugin/location/LocationManager$1;)V

    .line 191
    invoke-virtual {v0}, Lio/rong/imkit/plugin/location/LocationManager$MyLocationThread;->start()V

    return-void
.end method

.method public updateMyLocationInLoop(I)V
    .locals 1

    .line 195
    iget-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mLoopThread:Lio/rong/imkit/plugin/location/LocationManager$LoopThread;

    if-eqz v0, :cond_0

    .line 196
    invoke-virtual {v0}, Lio/rong/imkit/plugin/location/LocationManager$LoopThread;->stopLooping()V

    .line 198
    :cond_0
    new-instance v0, Lio/rong/imkit/plugin/location/LocationManager$LoopThread;

    invoke-direct {v0, p0, p1}, Lio/rong/imkit/plugin/location/LocationManager$LoopThread;-><init>(Lio/rong/imkit/plugin/location/LocationManager;I)V

    iput-object v0, p0, Lio/rong/imkit/plugin/location/LocationManager;->mLoopThread:Lio/rong/imkit/plugin/location/LocationManager$LoopThread;

    .line 199
    iget-object p1, p0, Lio/rong/imkit/plugin/location/LocationManager;->mLoopThread:Lio/rong/imkit/plugin/location/LocationManager$LoopThread;

    invoke-virtual {p1}, Lio/rong/imkit/plugin/location/LocationManager$LoopThread;->start()V

    return-void
.end method
