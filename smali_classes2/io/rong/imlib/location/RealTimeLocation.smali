.class public Lio/rong/imlib/location/RealTimeLocation;
.super Lio/rong/imlib/stateMachine/StateMachine;
.source "RealTimeLocation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imlib/location/RealTimeLocation$OnRealTimeLocationQuitListener;,
        Lio/rong/imlib/location/RealTimeLocation$ParticipantWatcher;,
        Lio/rong/imlib/location/RealTimeLocation$TerminalState;,
        Lio/rong/imlib/location/RealTimeLocation$ConnectedState;,
        Lio/rong/imlib/location/RealTimeLocation$IncomingState;,
        Lio/rong/imlib/location/RealTimeLocation$OutgoingState;,
        Lio/rong/imlib/location/RealTimeLocation$IdleState;
    }
.end annotation


# static fields
.field public static final RC_REAL_TIME_LOCATION_EVENT_DISABLE_GPS:I = 0xe

.field public static final RC_REAL_TIME_LOCATION_EVENT_JOIN:I = 0x1

.field public static final RC_REAL_TIME_LOCATION_EVENT_JOIN_FAILURE:I = 0x9

.field public static final RC_REAL_TIME_LOCATION_EVENT_NETWORK_UNAVAILABLE:I = 0xd

.field public static final RC_REAL_TIME_LOCATION_EVENT_PARTICIPANT_JOIN:I = 0x4

.field public static final RC_REAL_TIME_LOCATION_EVENT_PARTICIPANT_NO_RESPONSE:I = 0xc

.field public static final RC_REAL_TIME_LOCATION_EVENT_PARTICIPANT_QUIT:I = 0x5

.field public static final RC_REAL_TIME_LOCATION_EVENT_PARTICIPANT_START:I = 0x3

.field public static final RC_REAL_TIME_LOCATION_EVENT_QUIT:I = 0x2

.field public static final RC_REAL_TIME_LOCATION_EVENT_RECEIVE_LOCATION_MESSAGE:I = 0x6

.field public static final RC_REAL_TIME_LOCATION_EVENT_REFRESH_TIME_EXPIRE:I = 0xa

.field public static final RC_REAL_TIME_LOCATION_EVENT_SEND_LOCATION_MESSAGE:I = 0x7

.field public static final RC_REAL_TIME_LOCATION_EVENT_START:I = 0x0

.field public static final RC_REAL_TIME_LOCATION_EVENT_START_FAILURE:I = 0x8

.field public static final RC_REAL_TIME_LOCATION_EVENT_TERMINAL:I = 0xb

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mClient:Lio/rong/imlib/RongIMClient;

.field private mConnectedState:Lio/rong/imlib/stateMachine/State;

.field private mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

.field private mCurrentState:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

.field private mFilterDistance:I

.field private mGpsEnable:Z

.field private mIdleState:Lio/rong/imlib/stateMachine/State;

.field private mIncomingState:Lio/rong/imlib/stateMachine/State;

.field private mLatitude:D

.field private mLocationListener:Landroid/location/LocationListener;

.field private mLocationManager:Landroid/location/LocationManager;

.field private mLongitude:D

.field private mObservers:Lio/rong/imlib/location/RealTimeLocationObserver;

.field private mOnRealTimeLocationQuitListener:Lio/rong/imlib/location/RealTimeLocation$OnRealTimeLocationQuitListener;

.field private mOutgoingState:Lio/rong/imlib/stateMachine/State;

.field private mParticipants:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mRealTimeLocationType:Lio/rong/imlib/location/RealTimeLocationType;

.field private mReceiveMessageListener:Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;

.field private mRefreshInterval:I

.field private mRefreshRunnable:Ljava/lang/Runnable;

.field private mSelfId:Ljava/lang/String;

.field private mTargetId:Ljava/lang/String;

.field private mTerminalState:Lio/rong/imlib/stateMachine/State;

.field private mWatcher:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lio/rong/imlib/location/RealTimeLocation$ParticipantWatcher;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 41
    const-class v0, Lio/rong/imlib/location/RealTimeLocation;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/rong/imlib/location/RealTimeLocation;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;)V
    .locals 3

    .line 117
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lio/rong/imlib/stateMachine/StateMachine;-><init>(Ljava/lang/String;)V

    const/16 v0, 0x2710

    .line 63
    iput v0, p0, Lio/rong/imlib/location/RealTimeLocation;->mRefreshInterval:I

    const/4 v0, 0x5

    .line 65
    iput v0, p0, Lio/rong/imlib/location/RealTimeLocation;->mFilterDistance:I

    const-wide/16 v0, 0x0

    .line 67
    iput-wide v0, p0, Lio/rong/imlib/location/RealTimeLocation;->mLatitude:D

    .line 68
    iput-wide v0, p0, Lio/rong/imlib/location/RealTimeLocation;->mLongitude:D

    .line 69
    sget-object v0, Lio/rong/imlib/location/RealTimeLocationType;->UNKNOWN:Lio/rong/imlib/location/RealTimeLocationType;

    iput-object v0, p0, Lio/rong/imlib/location/RealTimeLocation;->mRealTimeLocationType:Lio/rong/imlib/location/RealTimeLocationType;

    const/4 v0, 0x1

    .line 70
    iput-boolean v0, p0, Lio/rong/imlib/location/RealTimeLocation;->mGpsEnable:Z

    .line 298
    new-instance v1, Lio/rong/imlib/location/RealTimeLocation$IdleState;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lio/rong/imlib/location/RealTimeLocation$IdleState;-><init>(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/location/RealTimeLocation$1;)V

    iput-object v1, p0, Lio/rong/imlib/location/RealTimeLocation;->mIdleState:Lio/rong/imlib/stateMachine/State;

    .line 348
    new-instance v1, Lio/rong/imlib/location/RealTimeLocation$OutgoingState;

    invoke-direct {v1, p0, v2}, Lio/rong/imlib/location/RealTimeLocation$OutgoingState;-><init>(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/location/RealTimeLocation$1;)V

    iput-object v1, p0, Lio/rong/imlib/location/RealTimeLocation;->mOutgoingState:Lio/rong/imlib/stateMachine/State;

    .line 414
    new-instance v1, Lio/rong/imlib/location/RealTimeLocation$IncomingState;

    invoke-direct {v1, p0, v2}, Lio/rong/imlib/location/RealTimeLocation$IncomingState;-><init>(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/location/RealTimeLocation$1;)V

    iput-object v1, p0, Lio/rong/imlib/location/RealTimeLocation;->mIncomingState:Lio/rong/imlib/stateMachine/State;

    .line 493
    new-instance v1, Lio/rong/imlib/location/RealTimeLocation$ConnectedState;

    invoke-direct {v1, p0, v2}, Lio/rong/imlib/location/RealTimeLocation$ConnectedState;-><init>(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/location/RealTimeLocation$1;)V

    iput-object v1, p0, Lio/rong/imlib/location/RealTimeLocation;->mConnectedState:Lio/rong/imlib/stateMachine/State;

    .line 588
    new-instance v1, Lio/rong/imlib/location/RealTimeLocation$TerminalState;

    invoke-direct {v1, p0, v2}, Lio/rong/imlib/location/RealTimeLocation$TerminalState;-><init>(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/location/RealTimeLocation$1;)V

    iput-object v1, p0, Lio/rong/imlib/location/RealTimeLocation;->mTerminalState:Lio/rong/imlib/stateMachine/State;

    .line 119
    sget-object v1, Lio/rong/imlib/location/RealTimeLocation;->TAG:Ljava/lang/String;

    const-string v2, "RealTimeLocation"

    invoke-static {v1, v2}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 121
    iput-object p2, p0, Lio/rong/imlib/location/RealTimeLocation;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 122
    iput-object p3, p0, Lio/rong/imlib/location/RealTimeLocation;->mTargetId:Ljava/lang/String;

    .line 123
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object p2

    iput-object p2, p0, Lio/rong/imlib/location/RealTimeLocation;->mClient:Lio/rong/imlib/RongIMClient;

    .line 124
    sget-object p2, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;->RC_REAL_TIME_LOCATION_STATUS_IDLE:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    iput-object p2, p0, Lio/rong/imlib/location/RealTimeLocation;->mCurrentState:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    .line 125
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lio/rong/imlib/location/RealTimeLocation;->mParticipants:Ljava/util/ArrayList;

    .line 126
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    iput-object p2, p0, Lio/rong/imlib/location/RealTimeLocation;->mWatcher:Ljava/util/HashMap;

    .line 127
    iput-object p4, p0, Lio/rong/imlib/location/RealTimeLocation;->mReceiveMessageListener:Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;

    .line 129
    invoke-static {}, Lio/rong/imlib/navigation/NavigationClient;->getInstance()Lio/rong/imlib/navigation/NavigationClient;

    move-result-object p2

    invoke-virtual {p2, p1}, Lio/rong/imlib/navigation/NavigationClient;->getLocationConfig(Landroid/content/Context;)Lio/rong/imlib/navigation/LocationConfig;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 131
    invoke-virtual {p2}, Lio/rong/imlib/navigation/LocationConfig;->getDistanceFilter()I

    move-result p3

    iput p3, p0, Lio/rong/imlib/location/RealTimeLocation;->mFilterDistance:I

    .line 132
    invoke-virtual {p2}, Lio/rong/imlib/navigation/LocationConfig;->getRefreshInterval()I

    move-result p2

    mul-int/lit16 p2, p2, 0x3e8

    iput p2, p0, Lio/rong/imlib/location/RealTimeLocation;->mRefreshInterval:I

    .line 135
    :cond_0
    new-instance p2, Lio/rong/imlib/location/RealTimeLocation$3;

    invoke-direct {p2, p0}, Lio/rong/imlib/location/RealTimeLocation$3;-><init>(Lio/rong/imlib/location/RealTimeLocation;)V

    iput-object p2, p0, Lio/rong/imlib/location/RealTimeLocation;->mRefreshRunnable:Ljava/lang/Runnable;

    const-string p2, "android.permission.ACCESS_FINE_LOCATION"

    .line 142
    invoke-virtual {p1, p2}, Landroid/content/Context;->checkCallingPermission(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 143
    :goto_0
    iput-boolean v0, p0, Lio/rong/imlib/location/RealTimeLocation;->mGpsEnable:Z

    .line 149
    iget-object p1, p0, Lio/rong/imlib/location/RealTimeLocation;->mIdleState:Lio/rong/imlib/stateMachine/State;

    invoke-virtual {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->addState(Lio/rong/imlib/stateMachine/State;)V

    .line 150
    iget-object p1, p0, Lio/rong/imlib/location/RealTimeLocation;->mIncomingState:Lio/rong/imlib/stateMachine/State;

    iget-object p2, p0, Lio/rong/imlib/location/RealTimeLocation;->mIdleState:Lio/rong/imlib/stateMachine/State;

    invoke-virtual {p0, p1, p2}, Lio/rong/imlib/location/RealTimeLocation;->addState(Lio/rong/imlib/stateMachine/State;Lio/rong/imlib/stateMachine/State;)V

    .line 151
    iget-object p1, p0, Lio/rong/imlib/location/RealTimeLocation;->mOutgoingState:Lio/rong/imlib/stateMachine/State;

    iget-object p2, p0, Lio/rong/imlib/location/RealTimeLocation;->mIdleState:Lio/rong/imlib/stateMachine/State;

    invoke-virtual {p0, p1, p2}, Lio/rong/imlib/location/RealTimeLocation;->addState(Lio/rong/imlib/stateMachine/State;Lio/rong/imlib/stateMachine/State;)V

    .line 152
    iget-object p1, p0, Lio/rong/imlib/location/RealTimeLocation;->mConnectedState:Lio/rong/imlib/stateMachine/State;

    iget-object p2, p0, Lio/rong/imlib/location/RealTimeLocation;->mIdleState:Lio/rong/imlib/stateMachine/State;

    invoke-virtual {p0, p1, p2}, Lio/rong/imlib/location/RealTimeLocation;->addState(Lio/rong/imlib/stateMachine/State;Lio/rong/imlib/stateMachine/State;)V

    .line 153
    iget-object p1, p0, Lio/rong/imlib/location/RealTimeLocation;->mTerminalState:Lio/rong/imlib/stateMachine/State;

    iget-object p2, p0, Lio/rong/imlib/location/RealTimeLocation;->mIdleState:Lio/rong/imlib/stateMachine/State;

    invoke-virtual {p0, p1, p2}, Lio/rong/imlib/location/RealTimeLocation;->addState(Lio/rong/imlib/stateMachine/State;Lio/rong/imlib/stateMachine/State;)V

    .line 154
    iget-object p1, p0, Lio/rong/imlib/location/RealTimeLocation;->mIdleState:Lio/rong/imlib/stateMachine/State;

    invoke-virtual {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->setInitialState(Lio/rong/imlib/stateMachine/State;)V

    .line 156
    invoke-virtual {p0}, Lio/rong/imlib/location/RealTimeLocation;->start()V

    return-void
.end method

.method static synthetic access$002(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/location/RealTimeLocationObserver;)Lio/rong/imlib/location/RealTimeLocationObserver;
    .locals 0

    .line 40
    iput-object p1, p0, Lio/rong/imlib/location/RealTimeLocation;->mObservers:Lio/rong/imlib/location/RealTimeLocationObserver;

    return-object p1
.end method

.method static synthetic access$100(Lio/rong/imlib/location/RealTimeLocation;)Ljava/lang/Runnable;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imlib/location/RealTimeLocation;->mRefreshRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1000(Lio/rong/imlib/location/RealTimeLocation;)Ljava/lang/String;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imlib/location/RealTimeLocation;->mSelfId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1002(Lio/rong/imlib/location/RealTimeLocation;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 40
    iput-object p1, p0, Lio/rong/imlib/location/RealTimeLocation;->mSelfId:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1100(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->onStatusChanged(Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;)V

    return-void
.end method

.method static synthetic access$1200(Lio/rong/imlib/location/RealTimeLocation;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lio/rong/imlib/location/RealTimeLocation;->sendStartMessage()V

    return-void
.end method

.method static synthetic access$1300(Lio/rong/imlib/location/RealTimeLocation;)Lio/rong/imlib/RongIMClient;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imlib/location/RealTimeLocation;->mClient:Lio/rong/imlib/RongIMClient;

    return-object p0
.end method

.method static synthetic access$1400(Lio/rong/imlib/location/RealTimeLocation;)Ljava/util/ArrayList;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imlib/location/RealTimeLocation;->mParticipants:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$1500(Lio/rong/imlib/location/RealTimeLocation;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lio/rong/imlib/location/RealTimeLocation;->updateSelfLocation()V

    return-void
.end method

.method static synthetic access$1600(Lio/rong/imlib/location/RealTimeLocation;)Lio/rong/imlib/stateMachine/State;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imlib/location/RealTimeLocation;->mOutgoingState:Lio/rong/imlib/stateMachine/State;

    return-object p0
.end method

.method static synthetic access$1700(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/stateMachine/IState;)V
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->transitionTo(Lio/rong/imlib/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$1800(Lio/rong/imlib/location/RealTimeLocation;)Ljava/util/HashMap;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imlib/location/RealTimeLocation;->mWatcher:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$1900(Lio/rong/imlib/location/RealTimeLocation;)Lio/rong/imlib/stateMachine/State;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imlib/location/RealTimeLocation;->mIncomingState:Lio/rong/imlib/stateMachine/State;

    return-object p0
.end method

.method static synthetic access$200(Lio/rong/imlib/location/RealTimeLocation;)I
    .locals 0

    .line 40
    iget p0, p0, Lio/rong/imlib/location/RealTimeLocation;->mRefreshInterval:I

    return p0
.end method

.method static synthetic access$2000(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/stateMachine/IState;)V
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->transitionTo(Lio/rong/imlib/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$2100(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/stateMachine/IState;)V
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->transitionTo(Lio/rong/imlib/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$2300(Lio/rong/imlib/location/RealTimeLocation;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lio/rong/imlib/location/RealTimeLocation;->startTimer()V

    return-void
.end method

.method static synthetic access$2400(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->onError(Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;)V

    return-void
.end method

.method static synthetic access$2500(Lio/rong/imlib/location/RealTimeLocation;)Lio/rong/imlib/stateMachine/State;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imlib/location/RealTimeLocation;->mTerminalState:Lio/rong/imlib/stateMachine/State;

    return-object p0
.end method

.method static synthetic access$2600(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/stateMachine/IState;)V
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->transitionTo(Lio/rong/imlib/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$2700(Lio/rong/imlib/location/RealTimeLocation;Ljava/lang/String;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->onParticipantsJoin(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2800(Lio/rong/imlib/location/RealTimeLocation;)Lio/rong/imlib/stateMachine/State;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imlib/location/RealTimeLocation;->mConnectedState:Lio/rong/imlib/stateMachine/State;

    return-object p0
.end method

.method static synthetic access$2900(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/stateMachine/IState;)V
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->transitionTo(Lio/rong/imlib/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$300()Ljava/lang/String;
    .locals 1

    .line 40
    sget-object v0, Lio/rong/imlib/location/RealTimeLocation;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$3000(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/stateMachine/IState;)V
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->transitionTo(Lio/rong/imlib/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$3100(Lio/rong/imlib/location/RealTimeLocation;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lio/rong/imlib/location/RealTimeLocation;->sendQuitMessage()V

    return-void
.end method

.method static synthetic access$3200(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/stateMachine/IState;)V
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->transitionTo(Lio/rong/imlib/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$3300(Lio/rong/imlib/location/RealTimeLocation;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lio/rong/imlib/location/RealTimeLocation;->sendLocationMessage()V

    return-void
.end method

.method static synthetic access$3400(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/stateMachine/IState;)V
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->transitionTo(Lio/rong/imlib/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$3500(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/stateMachine/IState;)V
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->transitionTo(Lio/rong/imlib/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$3700(Lio/rong/imlib/location/RealTimeLocation;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lio/rong/imlib/location/RealTimeLocation;->stopTimer()V

    return-void
.end method

.method static synthetic access$3800(Lio/rong/imlib/location/RealTimeLocation;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lio/rong/imlib/location/RealTimeLocation;->sendJoinMessage()V

    return-void
.end method

.method static synthetic access$3900(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/stateMachine/IState;)V
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->transitionTo(Lio/rong/imlib/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$4000(Lio/rong/imlib/location/RealTimeLocation;Ljava/lang/String;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->onParticipantQuit(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$402(Lio/rong/imlib/location/RealTimeLocation;D)D
    .locals 0

    .line 40
    iput-wide p1, p0, Lio/rong/imlib/location/RealTimeLocation;->mLatitude:D

    return-wide p1
.end method

.method static synthetic access$4100(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/stateMachine/IState;)V
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->transitionTo(Lio/rong/imlib/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$4200(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/stateMachine/IState;)V
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->transitionTo(Lio/rong/imlib/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$4300(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/stateMachine/IState;)V
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->transitionTo(Lio/rong/imlib/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$4400(Lio/rong/imlib/location/RealTimeLocation;DDLio/rong/imlib/location/RealTimeLocationType;Ljava/lang/String;)V
    .locals 0

    .line 40
    invoke-direct/range {p0 .. p6}, Lio/rong/imlib/location/RealTimeLocation;->onReceiveLocation(DDLio/rong/imlib/location/RealTimeLocationType;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$4600(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/stateMachine/IState;)V
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->transitionTo(Lio/rong/imlib/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$4700(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/stateMachine/IState;)V
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->transitionTo(Lio/rong/imlib/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$4800(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/stateMachine/IState;)V
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->transitionTo(Lio/rong/imlib/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$4900(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/stateMachine/IState;)V
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->transitionTo(Lio/rong/imlib/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$5000(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/stateMachine/IState;)V
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->transitionTo(Lio/rong/imlib/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$502(Lio/rong/imlib/location/RealTimeLocation;D)D
    .locals 0

    .line 40
    iput-wide p1, p0, Lio/rong/imlib/location/RealTimeLocation;->mLongitude:D

    return-wide p1
.end method

.method static synthetic access$5100(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/stateMachine/IState;)V
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->transitionTo(Lio/rong/imlib/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$5200(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/stateMachine/IState;)V
    .locals 0

    .line 40
    invoke-virtual {p0, p1}, Lio/rong/imlib/location/RealTimeLocation;->transitionTo(Lio/rong/imlib/stateMachine/IState;)V

    return-void
.end method

.method static synthetic access$5400(Lio/rong/imlib/location/RealTimeLocation;)Lio/rong/imlib/location/RealTimeLocation$OnRealTimeLocationQuitListener;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imlib/location/RealTimeLocation;->mOnRealTimeLocationQuitListener:Lio/rong/imlib/location/RealTimeLocation$OnRealTimeLocationQuitListener;

    return-object p0
.end method

.method static synthetic access$5500(Lio/rong/imlib/location/RealTimeLocation;)Lio/rong/imlib/model/Conversation$ConversationType;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imlib/location/RealTimeLocation;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    return-object p0
.end method

.method static synthetic access$5600(Lio/rong/imlib/location/RealTimeLocation;)Ljava/lang/String;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imlib/location/RealTimeLocation;->mTargetId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$5700(Lio/rong/imlib/location/RealTimeLocation;)Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imlib/location/RealTimeLocation;->mReceiveMessageListener:Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;

    return-object p0
.end method

.method static synthetic access$602(Lio/rong/imlib/location/RealTimeLocation;Z)Z
    .locals 0

    .line 40
    iput-boolean p1, p0, Lio/rong/imlib/location/RealTimeLocation;->mGpsEnable:Z

    return p1
.end method

.method static synthetic access$700(Lio/rong/imlib/location/RealTimeLocation;)Landroid/location/LocationManager;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imlib/location/RealTimeLocation;->mLocationManager:Landroid/location/LocationManager;

    return-object p0
.end method

.method static synthetic access$900(Lio/rong/imlib/location/RealTimeLocation;)Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;
    .locals 0

    .line 40
    iget-object p0, p0, Lio/rong/imlib/location/RealTimeLocation;->mCurrentState:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    return-object p0
.end method

.method static synthetic access$902(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;)Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;
    .locals 0

    .line 40
    iput-object p1, p0, Lio/rong/imlib/location/RealTimeLocation;->mCurrentState:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    return-object p1
.end method

.method private getCriteria()Landroid/location/Criteria;
    .locals 3

    .line 288
    new-instance v0, Landroid/location/Criteria;

    invoke-direct {v0}, Landroid/location/Criteria;-><init>()V

    const/4 v1, 0x1

    .line 289
    invoke-virtual {v0, v1}, Landroid/location/Criteria;->setAccuracy(I)V

    const/4 v2, 0x0

    .line 290
    invoke-virtual {v0, v2}, Landroid/location/Criteria;->setSpeedRequired(Z)V

    .line 291
    invoke-virtual {v0, v2}, Landroid/location/Criteria;->setCostAllowed(Z)V

    .line 292
    invoke-virtual {v0, v2}, Landroid/location/Criteria;->setBearingRequired(Z)V

    .line 293
    invoke-virtual {v0, v2}, Landroid/location/Criteria;->setAltitudeRequired(Z)V

    .line 294
    invoke-virtual {v0, v1}, Landroid/location/Criteria;->setPowerRequirement(I)V

    return-object v0
.end method

.method private gpsInit(Landroid/content/Context;)V
    .locals 4

    .line 225
    sget-object v0, Lio/rong/imlib/location/RealTimeLocation;->TAG:Ljava/lang/String;

    const-string v1, "gpsInit"

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "location"

    .line 227
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/location/LocationManager;

    iput-object p1, p0, Lio/rong/imlib/location/RealTimeLocation;->mLocationManager:Landroid/location/LocationManager;

    .line 228
    iget-object p1, p0, Lio/rong/imlib/location/RealTimeLocation;->mLocationManager:Landroid/location/LocationManager;

    const-string v0, "gps"

    invoke-virtual {p1, v0}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 229
    sget-object p1, Lio/rong/imlib/location/RealTimeLocation;->TAG:Ljava/lang/String;

    const-string v0, "GSP is disabled"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const/4 p1, 0x1

    .line 233
    iput-boolean p1, p0, Lio/rong/imlib/location/RealTimeLocation;->mGpsEnable:Z

    .line 235
    new-instance v0, Lio/rong/imlib/location/RealTimeLocation$4;

    invoke-direct {v0, p0}, Lio/rong/imlib/location/RealTimeLocation$4;-><init>(Lio/rong/imlib/location/RealTimeLocation;)V

    iput-object v0, p0, Lio/rong/imlib/location/RealTimeLocation;->mLocationListener:Landroid/location/LocationListener;

    .line 278
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocation;->mLocationManager:Landroid/location/LocationManager;

    invoke-direct {p0}, Lio/rong/imlib/location/RealTimeLocation;->getCriteria()Landroid/location/Criteria;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Landroid/location/LocationManager;->getBestProvider(Landroid/location/Criteria;Z)Ljava/lang/String;

    move-result-object p1

    .line 279
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocation;->mLocationManager:Landroid/location/LocationManager;

    invoke-virtual {v0, p1}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 281
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v0

    iput-wide v0, p0, Lio/rong/imlib/location/RealTimeLocation;->mLatitude:D

    .line 282
    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v0

    iput-wide v0, p0, Lio/rong/imlib/location/RealTimeLocation;->mLongitude:D

    .line 284
    :cond_1
    sget-object v0, Lio/rong/imlib/location/RealTimeLocation;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "gpsInit: location = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_2

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[ "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lio/rong/imlib/location/RealTimeLocation;->mLatitude:D

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lio/rong/imlib/location/RealTimeLocation;->mLongitude:D

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v2, " ]"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_2
    const-string p1, "null"

    :goto_0
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private onError(Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;)V
    .locals 1

    .line 758
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocation;->mObservers:Lio/rong/imlib/location/RealTimeLocationObserver;

    if-eqz v0, :cond_0

    .line 759
    invoke-interface {v0, p1}, Lio/rong/imlib/location/RealTimeLocationObserver;->onError(Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;)V

    :cond_0
    return-void
.end method

.method private onParticipantQuit(Ljava/lang/String;)V
    .locals 1

    .line 740
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocation;->mObservers:Lio/rong/imlib/location/RealTimeLocationObserver;

    if-eqz v0, :cond_0

    .line 741
    invoke-interface {v0, p1}, Lio/rong/imlib/location/RealTimeLocationObserver;->onParticipantsQuit(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private onParticipantsJoin(Ljava/lang/String;)V
    .locals 1

    .line 746
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocation;->mObservers:Lio/rong/imlib/location/RealTimeLocationObserver;

    if-eqz v0, :cond_0

    .line 747
    invoke-interface {v0, p1}, Lio/rong/imlib/location/RealTimeLocationObserver;->onParticipantsJoin(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private onReceiveLocation(DDLio/rong/imlib/location/RealTimeLocationType;Ljava/lang/String;)V
    .locals 7

    .line 752
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocation;->mObservers:Lio/rong/imlib/location/RealTimeLocationObserver;

    if-eqz v0, :cond_0

    move-wide v1, p1

    move-wide v3, p3

    move-object v5, p5

    move-object v6, p6

    .line 753
    invoke-interface/range {v0 .. v6}, Lio/rong/imlib/location/RealTimeLocationObserver;->onReceiveLocationWithType(DDLio/rong/imlib/location/RealTimeLocationType;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private onStatusChanged(Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;)V
    .locals 1

    .line 734
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocation;->mObservers:Lio/rong/imlib/location/RealTimeLocationObserver;

    if-eqz v0, :cond_0

    .line 735
    invoke-interface {v0, p1}, Lio/rong/imlib/location/RealTimeLocationObserver;->onStatusChange(Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;)V

    :cond_0
    return-void
.end method

.method private sendJoinMessage()V
    .locals 8

    const-string v0, "join real time location."

    .line 659
    invoke-static {v0}, Lio/rong/imlib/location/message/RealTimeLocationJoinMessage;->obtain(Ljava/lang/String;)Lio/rong/imlib/location/message/RealTimeLocationJoinMessage;

    move-result-object v4

    .line 660
    iget-object v1, p0, Lio/rong/imlib/location/RealTimeLocation;->mClient:Lio/rong/imlib/RongIMClient;

    iget-object v2, p0, Lio/rong/imlib/location/RealTimeLocation;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v3, p0, Lio/rong/imlib/location/RealTimeLocation;->mTargetId:Ljava/lang/String;

    new-instance v7, Lio/rong/imlib/location/RealTimeLocation$6;

    invoke-direct {v7, p0}, Lio/rong/imlib/location/RealTimeLocation$6;-><init>(Lio/rong/imlib/location/RealTimeLocation;)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v7}, Lio/rong/imlib/RongIMClient;->sendMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    return-void
.end method

.method private sendLocationMessage()V
    .locals 12

    .line 706
    iget-wide v0, p0, Lio/rong/imlib/location/RealTimeLocation;->mLatitude:D

    iget-wide v2, p0, Lio/rong/imlib/location/RealTimeLocation;->mLongitude:D

    iget-object v4, p0, Lio/rong/imlib/location/RealTimeLocation;->mRealTimeLocationType:Lio/rong/imlib/location/RealTimeLocationType;

    invoke-static {v0, v1, v2, v3, v4}, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;->obtain(DDLio/rong/imlib/location/RealTimeLocationType;)Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;

    move-result-object v8

    .line 707
    iget-object v5, p0, Lio/rong/imlib/location/RealTimeLocation;->mClient:Lio/rong/imlib/RongIMClient;

    iget-object v6, p0, Lio/rong/imlib/location/RealTimeLocation;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v7, p0, Lio/rong/imlib/location/RealTimeLocation;->mTargetId:Ljava/lang/String;

    new-instance v11, Lio/rong/imlib/location/RealTimeLocation$8;

    invoke-direct {v11, p0}, Lio/rong/imlib/location/RealTimeLocation$8;-><init>(Lio/rong/imlib/location/RealTimeLocation;)V

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v5 .. v11}, Lio/rong/imlib/RongIMClient;->sendMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    return-void
.end method

.method private sendQuitMessage()V
    .locals 8

    const-string v0, "quit real time location."

    .line 686
    invoke-static {v0}, Lio/rong/imlib/location/message/RealTimeLocationQuitMessage;->obtain(Ljava/lang/String;)Lio/rong/imlib/location/message/RealTimeLocationQuitMessage;

    move-result-object v4

    .line 687
    iget-object v1, p0, Lio/rong/imlib/location/RealTimeLocation;->mClient:Lio/rong/imlib/RongIMClient;

    iget-object v2, p0, Lio/rong/imlib/location/RealTimeLocation;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v3, p0, Lio/rong/imlib/location/RealTimeLocation;->mTargetId:Ljava/lang/String;

    new-instance v7, Lio/rong/imlib/location/RealTimeLocation$7;

    invoke-direct {v7, p0}, Lio/rong/imlib/location/RealTimeLocation$7;-><init>(Lio/rong/imlib/location/RealTimeLocation;)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v7}, Lio/rong/imlib/RongIMClient;->sendMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    return-void
.end method

.method private sendStartMessage()V
    .locals 8

    const-string v0, "start real time location."

    .line 630
    invoke-static {v0}, Lio/rong/imlib/location/message/RealTimeLocationStartMessage;->obtain(Ljava/lang/String;)Lio/rong/imlib/location/message/RealTimeLocationStartMessage;

    move-result-object v4

    .line 632
    iget-object v1, p0, Lio/rong/imlib/location/RealTimeLocation;->mClient:Lio/rong/imlib/RongIMClient;

    iget-object v2, p0, Lio/rong/imlib/location/RealTimeLocation;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object v3, p0, Lio/rong/imlib/location/RealTimeLocation;->mTargetId:Ljava/lang/String;

    new-instance v7, Lio/rong/imlib/location/RealTimeLocation$5;

    invoke-direct {v7, p0}, Lio/rong/imlib/location/RealTimeLocation$5;-><init>(Lio/rong/imlib/location/RealTimeLocation;)V

    const-string v5, "\u6536\u5230\u4e00\u6761\u4f4d\u7f6e\u5171\u4eab\u6d88\u606f"

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v7}, Lio/rong/imlib/RongIMClient;->sendMessage(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/model/MessageContent;Ljava/lang/String;Ljava/lang/String;Lio/rong/imlib/IRongCallback$ISendMessageCallback;)V

    return-void
.end method

.method private startTimer()V
    .locals 4

    .line 168
    invoke-virtual {p0}, Lio/rong/imlib/location/RealTimeLocation;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imlib/location/RealTimeLocation;->mRefreshRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 169
    invoke-virtual {p0}, Lio/rong/imlib/location/RealTimeLocation;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imlib/location/RealTimeLocation;->mRefreshRunnable:Ljava/lang/Runnable;

    iget v2, p0, Lio/rong/imlib/location/RealTimeLocation;->mRefreshInterval:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private stopTimer()V
    .locals 2

    .line 177
    invoke-virtual {p0}, Lio/rong/imlib/location/RealTimeLocation;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imlib/location/RealTimeLocation;->mRefreshRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private updateSelfLocation()V
    .locals 7

    .line 626
    iget-wide v1, p0, Lio/rong/imlib/location/RealTimeLocation;->mLatitude:D

    iget-wide v3, p0, Lio/rong/imlib/location/RealTimeLocation;->mLongitude:D

    iget-object v5, p0, Lio/rong/imlib/location/RealTimeLocation;->mRealTimeLocationType:Lio/rong/imlib/location/RealTimeLocationType;

    iget-object v6, p0, Lio/rong/imlib/location/RealTimeLocation;->mSelfId:Ljava/lang/String;

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lio/rong/imlib/location/RealTimeLocation;->onReceiveLocation(DDLio/rong/imlib/location/RealTimeLocationType;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public addListener(Lio/rong/imlib/location/RealTimeLocationObserver;)V
    .locals 2

    .line 88
    invoke-virtual {p0}, Lio/rong/imlib/location/RealTimeLocation;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/rong/imlib/location/RealTimeLocation$1;

    invoke-direct {v1, p0, p1}, Lio/rong/imlib/location/RealTimeLocation$1;-><init>(Lio/rong/imlib/location/RealTimeLocation;Lio/rong/imlib/location/RealTimeLocationObserver;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public deleteListener()V
    .locals 2

    .line 97
    invoke-virtual {p0}, Lio/rong/imlib/location/RealTimeLocation;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/rong/imlib/location/RealTimeLocation$2;

    invoke-direct {v1, p0}, Lio/rong/imlib/location/RealTimeLocation$2;-><init>(Lio/rong/imlib/location/RealTimeLocation;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method destroy()V
    .locals 2

    .line 795
    sget-object v0, Lio/rong/imlib/location/RealTimeLocation;->TAG:Ljava/lang/String;

    const-string v1, "destroy"

    invoke-static {v0, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 796
    invoke-virtual {p0}, Lio/rong/imlib/location/RealTimeLocation;->quitNow()V

    return-void
.end method

.method public getParticipants()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 216
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocation;->mParticipants:Ljava/util/ArrayList;

    return-object v0
.end method

.method public getRealTimeLocationCurrentState()Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;
    .locals 1

    .line 197
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocation;->mCurrentState:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    return-object v0
.end method

.method public gpsIsAvailable()Z
    .locals 1

    .line 207
    iget-boolean v0, p0, Lio/rong/imlib/location/RealTimeLocation;->mGpsEnable:Z

    return v0
.end method

.method setOnRealTimeLocationQuitListener(Lio/rong/imlib/location/RealTimeLocation$OnRealTimeLocationQuitListener;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lio/rong/imlib/location/RealTimeLocation;->mOnRealTimeLocationQuitListener:Lio/rong/imlib/location/RealTimeLocation$OnRealTimeLocationQuitListener;

    return-void
.end method

.method public updateLocation(DD)V
    .locals 0

    .line 181
    iput-wide p1, p0, Lio/rong/imlib/location/RealTimeLocation;->mLatitude:D

    .line 182
    iput-wide p3, p0, Lio/rong/imlib/location/RealTimeLocation;->mLongitude:D

    return-void
.end method

.method public updateLocationWithType(DDLio/rong/imlib/location/RealTimeLocationType;)V
    .locals 0

    .line 186
    iput-wide p1, p0, Lio/rong/imlib/location/RealTimeLocation;->mLatitude:D

    .line 187
    iput-wide p3, p0, Lio/rong/imlib/location/RealTimeLocation;->mLongitude:D

    .line 188
    iput-object p5, p0, Lio/rong/imlib/location/RealTimeLocation;->mRealTimeLocationType:Lio/rong/imlib/location/RealTimeLocationType;

    return-void
.end method
