.class public Lio/rong/imlib/location/RealTimeLocationManager;
.super Ljava/lang/Object;
.source "RealTimeLocationManager.java"

# interfaces
.implements Lio/rong/imlib/location/RealTimeLocation$OnRealTimeLocationQuitListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;,
        Lio/rong/imlib/location/RealTimeLocationManager$SingletonHolder;
    }
.end annotation


# static fields
.field private static final DEFALUT_MAX_PERTICIPANT:I = 0x5

.field private static final TAG:Ljava/lang/String;

.field private static final TIMEOUT_INTERVAL:I = 0x7530

.field private static sIns:Lio/rong/imlib/location/RealTimeLocationManager;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mInitialized:Z

.field private mInsMap:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;",
            ">;"
        }
    .end annotation
.end field

.field private mReceiveMessageListener:Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;

.field private mRtMessages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Lio/rong/imlib/model/MessageContent;",
            ">;>;"
        }
    .end annotation
.end field

.field private maxParticipants:I

.field private supportConversationTypes:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 29
    const-class v0, Lio/rong/imlib/location/RealTimeLocationManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/rong/imlib/location/RealTimeLocationManager;->TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x5

    .line 37
    iput v0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->maxParticipants:I

    const/4 v0, 0x0

    .line 38
    iput-object v0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->supportConversationTypes:[Ljava/lang/String;

    .line 43
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mInsMap:Ljava/util/HashMap;

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mRtMessages:Ljava/util/List;

    const/4 v0, 0x0

    .line 45
    iput-boolean v0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mInitialized:Z

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/imlib/location/RealTimeLocationManager$1;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Lio/rong/imlib/location/RealTimeLocationManager;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lio/rong/imlib/location/RealTimeLocationManager;)Ljava/util/List;
    .locals 0

    .line 28
    iget-object p0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mRtMessages:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Lio/rong/imlib/location/RealTimeLocationManager;J)J
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2}, Lio/rong/imlib/location/RealTimeLocationManager;->getDeltaTime(J)J

    move-result-wide p0

    return-wide p0
.end method

.method static synthetic access$200(Lio/rong/imlib/location/RealTimeLocationManager;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Lio/rong/imlib/location/RealTimeLocation;
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2}, Lio/rong/imlib/location/RealTimeLocationManager;->getRealTimeLocation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Lio/rong/imlib/location/RealTimeLocation;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lio/rong/imlib/location/RealTimeLocationManager;)Ljava/util/HashMap;
    .locals 0

    .line 28
    iget-object p0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mInsMap:Ljava/util/HashMap;

    return-object p0
.end method

.method private getDeltaTime(J)J
    .locals 4

    .line 131
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/RongIMClient;->getDeltaTime()J

    move-result-wide v0

    .line 132
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    sub-long/2addr v2, p1

    return-wide v2
.end method

.method public static getInstance()Lio/rong/imlib/location/RealTimeLocationManager;
    .locals 1

    .line 158
    sget-object v0, Lio/rong/imlib/location/RealTimeLocationManager$SingletonHolder;->sIns:Lio/rong/imlib/location/RealTimeLocationManager;

    return-object v0
.end method

.method private getRealTimeLocation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Lio/rong/imlib/location/RealTimeLocation;
    .locals 4

    .line 171
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 172
    iget-object v1, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mInsMap:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;

    if-nez v1, :cond_0

    .line 174
    new-instance v1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;-><init>(Lio/rong/imlib/location/RealTimeLocationManager$1;)V

    .line 175
    iget-object v2, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mInsMap:Ljava/util/HashMap;

    invoke-virtual {v2, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    :cond_0
    iget-object v0, v1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    if-nez v0, :cond_1

    .line 178
    new-instance v0, Lio/rong/imlib/location/RealTimeLocation;

    iget-object v2, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mReceiveMessageListener:Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;

    invoke-direct {v0, v2, p1, p2, v3}, Lio/rong/imlib/location/RealTimeLocation;-><init>(Landroid/content/Context;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;)V

    iput-object v0, v1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    .line 179
    iget-object p1, v1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    iget-object p2, v1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->observer:Lio/rong/imlib/location/RealTimeLocationObserver;

    invoke-virtual {p1, p2}, Lio/rong/imlib/location/RealTimeLocation;->addListener(Lio/rong/imlib/location/RealTimeLocationObserver;)V

    .line 180
    iget-object p1, v1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    invoke-virtual {p1, p0}, Lio/rong/imlib/location/RealTimeLocation;->setOnRealTimeLocationQuitListener(Lio/rong/imlib/location/RealTimeLocation$OnRealTimeLocationQuitListener;)V

    .line 183
    :cond_1
    iget-object p1, v1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    return-object p1
.end method

.method private registerMessage(Lio/rong/imlib/IHandler;)V
    .locals 3

    .line 139
    :try_start_0
    const-class v0, Lio/rong/imlib/location/message/RealTimeLocationStartMessage;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lio/rong/imlib/IHandler;->registerMessageType(Ljava/lang/String;)V

    .line 140
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mRtMessages:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;

    .line 141
    const-class v2, Lio/rong/imlib/MessageTag;

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v2

    check-cast v2, Lio/rong/imlib/MessageTag;

    invoke-interface {v2}, Lio/rong/imlib/MessageTag;->value()Ljava/lang/String;

    move-result-object v2

    .line 142
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Lio/rong/imlib/IHandler;->registerMessageType(Ljava/lang/String;)V

    .line 143
    invoke-interface {p1, v2}, Lio/rong/imlib/IHandler;->registerCmdMsgType(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 146
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 147
    new-instance v1, Ljava/io/PrintWriter;

    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 148
    invoke-virtual {p1, v1}, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 149
    sget-object p1, Lio/rong/imlib/location/RealTimeLocationManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Exception : \n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method


# virtual methods
.method public addListener(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/location/RealTimeLocationObserver;)V
    .locals 2

    .line 326
    sget-object v0, Lio/rong/imlib/location/RealTimeLocationManager;->TAG:Ljava/lang/String;

    const-string v1, "addListener"

    invoke-static {v0, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 328
    iget-object p2, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mInsMap:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;

    if-eqz p2, :cond_0

    .line 330
    iput-object p3, p2, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->observer:Lio/rong/imlib/location/RealTimeLocationObserver;

    goto :goto_0

    .line 332
    :cond_0
    new-instance p2, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;

    const/4 v0, 0x0

    invoke-direct {p2, v0}, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;-><init>(Lio/rong/imlib/location/RealTimeLocationManager$1;)V

    .line 333
    iput-object p3, p2, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->observer:Lio/rong/imlib/location/RealTimeLocationObserver;

    .line 334
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mInsMap:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 336
    :goto_0
    iget-object p1, p2, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    if-eqz p1, :cond_1

    .line 337
    iget-object p1, p2, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    invoke-virtual {p1, p3}, Lio/rong/imlib/location/RealTimeLocation;->addListener(Lio/rong/imlib/location/RealTimeLocationObserver;)V

    :cond_1
    return-void
.end method

.method public getRealTimeLocationCurrentState(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;
    .locals 2

    .line 312
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mInsMap:Ljava/util/HashMap;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;

    if-eqz p1, :cond_1

    .line 313
    iget-object p2, p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    if-nez p2, :cond_0

    goto :goto_0

    .line 317
    :cond_0
    iget-object p1, p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    invoke-virtual {p1}, Lio/rong/imlib/location/RealTimeLocation;->getRealTimeLocationCurrentState()Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    move-result-object p1

    return-object p1

    .line 314
    :cond_1
    :goto_0
    sget-object p1, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;->RC_REAL_TIME_LOCATION_STATUS_IDLE:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    return-object p1
.end method

.method public getRealTimeLocationParticipants(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/rong/imlib/model/Conversation$ConversationType;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 298
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mInsMap:Ljava/util/HashMap;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;

    if-eqz p1, :cond_1

    .line 299
    iget-object p2, p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    if-nez p2, :cond_0

    goto :goto_0

    .line 303
    :cond_0
    iget-object p1, p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    invoke-virtual {p1}, Lio/rong/imlib/location/RealTimeLocation;->getParticipants()Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public init(Landroid/content/Context;Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;Lio/rong/imlib/IHandler;)V
    .locals 3

    .line 49
    sget-object v0, Lio/rong/imlib/location/RealTimeLocationManager;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "init "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mInitialized:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    iget-boolean v0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mInitialized:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 51
    iput-boolean v0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mInitialized:Z

    .line 52
    iput-object p1, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mContext:Landroid/content/Context;

    .line 53
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mRtMessages:Ljava/util/List;

    const-class v1, Lio/rong/imlib/location/message/RealTimeLocationStartMessage;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 54
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mRtMessages:Ljava/util/List;

    const-class v1, Lio/rong/imlib/location/message/RealTimeLocationJoinMessage;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 55
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mRtMessages:Ljava/util/List;

    const-class v1, Lio/rong/imlib/location/message/RealTimeLocationQuitMessage;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 56
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mRtMessages:Ljava/util/List;

    const-class v1, Lio/rong/imlib/location/message/RealTimeLocationStatusMessage;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 57
    iput-object p2, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mReceiveMessageListener:Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;

    .line 59
    new-instance p2, Lio/rong/imlib/location/RealTimeLocationManager$1;

    invoke-direct {p2, p0}, Lio/rong/imlib/location/RealTimeLocationManager$1;-><init>(Lio/rong/imlib/location/RealTimeLocationManager;)V

    invoke-static {p2}, Lio/rong/imlib/ModuleManager;->addMessageRouter(Lio/rong/imlib/ModuleManager$MessageRouter;)V

    .line 101
    new-instance p2, Lio/rong/imlib/location/RealTimeLocationManager$2;

    invoke-direct {p2, p0}, Lio/rong/imlib/location/RealTimeLocationManager$2;-><init>(Lio/rong/imlib/location/RealTimeLocationManager;)V

    invoke-static {p2}, Lio/rong/imlib/ModuleManager;->addConnectivityStateChangedListener(Lio/rong/imlib/ModuleManager$ConnectivityStateChangedListener;)V

    .line 114
    iget-object p2, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    :try_start_0
    const-string v0, "rc_max_realtime_location_perticipants"

    const-string v1, "integer"

    .line 116
    iget-object v2, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v0, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    iput v0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->maxParticipants:I
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x5

    .line 118
    iput v0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->maxParticipants:I

    :goto_0
    :try_start_1
    const-string v0, "rc_realtime_support_conversation_types"

    const-string v1, "array"

    .line 121
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, v1, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/imlib/location/RealTimeLocationManager;->supportConversationTypes:[Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 127
    :catch_1
    :cond_0
    invoke-direct {p0, p3}, Lio/rong/imlib/location/RealTimeLocationManager;->registerMessage(Lio/rong/imlib/IHandler;)V

    return-void
.end method

.method public joinRealTimeLocation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I
    .locals 4

    .line 258
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mInsMap:Ljava/util/HashMap;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;

    .line 259
    sget-object v1, Lio/rong/imlib/location/RealTimeLocationManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "joinRealTimeLocation "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_3

    .line 260
    iget-object v1, v0, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    if-nez v1, :cond_0

    goto :goto_0

    .line 265
    :cond_0
    invoke-virtual {p0, p1, p2}, Lio/rong/imlib/location/RealTimeLocationManager;->getRealTimeLocationParticipants(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 267
    iget p2, p0, Lio/rong/imlib/location/RealTimeLocationManager;->maxParticipants:I

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-gt p2, p1, :cond_1

    .line 268
    sget-object p1, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;->RC_REAL_TIME_LOCATION_EXCEED_MAX_PARTICIPANT:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;

    invoke-virtual {p1}, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;->getValue()I

    move-result p1

    return p1

    .line 270
    :cond_1
    iget-object p1, v0, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lio/rong/imlib/location/RealTimeLocation;->sendMessage(I)V

    .line 272
    iget-object p1, v0, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    invoke-virtual {p1}, Lio/rong/imlib/location/RealTimeLocation;->gpsIsAvailable()Z

    move-result p1

    if-nez p1, :cond_2

    .line 273
    sget-object p1, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;->RC_REAL_TIME_LOCATION_GPS_DISABLED:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;

    invoke-virtual {p1}, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;->getValue()I

    move-result p1

    return p1

    .line 275
    :cond_2
    sget-object p1, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;->RC_REAL_TIME_LOCATION_SUCCESS:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;

    invoke-virtual {p1}, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;->getValue()I

    move-result p1

    return p1

    .line 261
    :cond_3
    :goto_0
    sget-object p1, Lio/rong/imlib/location/RealTimeLocationManager;->TAG:Ljava/lang/String;

    const-string p2, "joinRealTimeLocation No instance!"

    invoke-static {p1, p2}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    sget-object p1, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;->RC_REAL_TIME_LOCATION_NOT_INIT:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;

    invoke-virtual {p1}, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;->getValue()I

    move-result p1

    return p1
.end method

.method public onRealTimeLocationQuit(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
    .locals 2

    .line 163
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mInsMap:Ljava/util/HashMap;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;

    if-eqz p1, :cond_0

    .line 165
    iget-object p2, p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    invoke-virtual {p2}, Lio/rong/imlib/location/RealTimeLocation;->destroy()V

    const/4 p2, 0x0

    .line 166
    iput-object p2, p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    :cond_0
    return-void
.end method

.method public quitRealTimeLocation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
    .locals 4

    .line 282
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mInsMap:Ljava/util/HashMap;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;

    .line 283
    sget-object v1, Lio/rong/imlib/location/RealTimeLocationManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "quitRealTimeLocation "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_1

    .line 284
    iget-object p1, v0, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    if-nez p1, :cond_0

    goto :goto_0

    .line 287
    :cond_0
    iget-object p1, v0, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Lio/rong/imlib/location/RealTimeLocation;->sendMessage(I)V

    .line 288
    iget-object p1, v0, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->observer:Lio/rong/imlib/location/RealTimeLocationObserver;

    invoke-interface {p1, p2}, Lio/rong/imlib/location/RealTimeLocationObserver;->onParticipantsQuit(Ljava/lang/String;)V

    .line 289
    iget-object p1, v0, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->observer:Lio/rong/imlib/location/RealTimeLocationObserver;

    sget-object p2, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;->RC_REAL_TIME_LOCATION_STATUS_IDLE:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    invoke-interface {p1, p2}, Lio/rong/imlib/location/RealTimeLocationObserver;->onStatusChange(Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public removeListener(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)V
    .locals 1

    .line 345
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 346
    iget-object p2, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mInsMap:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    .line 348
    iput-object p2, p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->observer:Lio/rong/imlib/location/RealTimeLocationObserver;

    .line 349
    iget-object p2, p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    if-eqz p2, :cond_0

    .line 350
    iget-object p1, p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    invoke-virtual {p1}, Lio/rong/imlib/location/RealTimeLocation;->deleteListener()V

    :cond_0
    return-void
.end method

.method public setupRealTimeLocation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I
    .locals 6

    .line 195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 196
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->supportConversationTypes:[Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 197
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_4

    aget-object v4, v0, v3

    .line 198
    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 199
    iget-object p1, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mInsMap:Ljava/util/HashMap;

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;

    if-eqz p1, :cond_0

    .line 200
    iget-object p2, p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    if-eqz p2, :cond_0

    iget-object p1, p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    invoke-virtual {p1}, Lio/rong/imlib/location/RealTimeLocation;->getRealTimeLocationCurrentState()Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    move-result-object p1

    sget-object p2, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;->RC_REAL_TIME_LOCATION_STATUS_IDLE:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    invoke-virtual {p1, p2}, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 201
    sget-object p1, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;->RC_REAL_TIME_LOCATION_IS_ON_GOING:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;

    invoke-virtual {p1}, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;->getValue()I

    move-result v1

    :cond_0
    return v1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 206
    :cond_2
    sget-object v0, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1, v0}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 207
    iget-object p1, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mInsMap:Ljava/util/HashMap;

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;

    if-eqz p1, :cond_3

    .line 208
    iget-object p2, p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    if-eqz p2, :cond_3

    iget-object p1, p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    invoke-virtual {p1}, Lio/rong/imlib/location/RealTimeLocation;->getRealTimeLocationCurrentState()Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    move-result-object p1

    sget-object p2, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;->RC_REAL_TIME_LOCATION_STATUS_IDLE:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;

    invoke-virtual {p1, p2}, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationStatus;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 209
    sget-object p1, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;->RC_REAL_TIME_LOCATION_IS_ON_GOING:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;

    invoke-virtual {p1}, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;->getValue()I

    move-result v1

    :cond_3
    return v1

    .line 213
    :cond_4
    sget-object p1, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;->RC_REAL_TIME_LOCATION_CONVERSATION_NOT_SUPPORT:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;

    invoke-virtual {p1}, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;->getValue()I

    move-result p1

    return p1
.end method

.method public startRealTimeLocation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;)I
    .locals 8

    .line 221
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 222
    sget-object v1, Lio/rong/imlib/location/RealTimeLocationManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "startRealTimeLocation "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    iget-object v1, p0, Lio/rong/imlib/location/RealTimeLocationManager;->supportConversationTypes:[Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    sget-object v1, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {p1, v1}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 224
    :cond_0
    iget-object v1, p0, Lio/rong/imlib/location/RealTimeLocationManager;->supportConversationTypes:[Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 225
    array-length v3, v1

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v4, v3, :cond_3

    aget-object v6, v1, v4

    .line 226
    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/4 v5, 0x1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    const/4 v5, 0x0

    :cond_3
    if-nez v5, :cond_4

    .line 232
    sget-object p1, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;->RC_REAL_TIME_LOCATION_CONVERSATION_NOT_SUPPORT:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;

    invoke-virtual {p1}, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;->getValue()I

    move-result p1

    return p1

    .line 235
    :cond_4
    iget-object v1, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mInsMap:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;

    if-nez v1, :cond_5

    .line 237
    new-instance v1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;

    const/4 v3, 0x0

    invoke-direct {v1, v3}, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;-><init>(Lio/rong/imlib/location/RealTimeLocationManager$1;)V

    .line 238
    iget-object v3, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mInsMap:Ljava/util/HashMap;

    invoke-virtual {v3, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    :cond_5
    iget-object v0, v1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    if-nez v0, :cond_6

    .line 241
    new-instance v0, Lio/rong/imlib/location/RealTimeLocation;

    iget-object v3, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mReceiveMessageListener:Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;

    invoke-direct {v0, v3, p1, p2, v4}, Lio/rong/imlib/location/RealTimeLocation;-><init>(Landroid/content/Context;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Lio/rong/imlib/RongIMClient$OnReceiveMessageListener;)V

    iput-object v0, v1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    .line 242
    iget-object p1, v1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    iget-object p2, v1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->observer:Lio/rong/imlib/location/RealTimeLocationObserver;

    invoke-virtual {p1, p2}, Lio/rong/imlib/location/RealTimeLocation;->addListener(Lio/rong/imlib/location/RealTimeLocationObserver;)V

    .line 243
    iget-object p1, v1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    invoke-virtual {p1, p0}, Lio/rong/imlib/location/RealTimeLocation;->setOnRealTimeLocationQuitListener(Lio/rong/imlib/location/RealTimeLocation$OnRealTimeLocationQuitListener;)V

    .line 246
    :cond_6
    iget-object p1, v1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    invoke-virtual {p1, v2}, Lio/rong/imlib/location/RealTimeLocation;->sendMessage(I)V

    .line 248
    iget-object p1, v1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    invoke-virtual {p1}, Lio/rong/imlib/location/RealTimeLocation;->gpsIsAvailable()Z

    move-result p1

    if-nez p1, :cond_7

    .line 249
    sget-object p1, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;->RC_REAL_TIME_LOCATION_GPS_DISABLED:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;

    invoke-virtual {p1}, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;->getValue()I

    move-result p1

    return p1

    .line 251
    :cond_7
    sget-object p1, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;->RC_REAL_TIME_LOCATION_SUCCESS:Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;

    invoke-virtual {p1}, Lio/rong/imlib/location/RealTimeLocationConstant$RealTimeLocationErrorCode;->getValue()I

    move-result p1

    return p1
.end method

.method public updateLocation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;DD)V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 357
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mInsMap:Ljava/util/HashMap;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;

    if-eqz p1, :cond_1

    .line 358
    iget-object p2, p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    if-nez p2, :cond_0

    goto :goto_0

    .line 363
    :cond_0
    iget-object p1, p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    invoke-virtual {p1, p3, p4, p5, p6}, Lio/rong/imlib/location/RealTimeLocation;->updateLocation(DD)V

    return-void

    .line 359
    :cond_1
    :goto_0
    sget-object p1, Lio/rong/imlib/location/RealTimeLocationManager;->TAG:Ljava/lang/String;

    const-string p2, "getRealTimeLocationCurrentState No instance!"

    invoke-static {p1, p2}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public updateLocation(Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;DDLio/rong/imlib/location/RealTimeLocationType;)V
    .locals 6

    .line 379
    iget-object v0, p0, Lio/rong/imlib/location/RealTimeLocationManager;->mInsMap:Ljava/util/HashMap;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$ConversationType;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;

    if-eqz p1, :cond_1

    .line 380
    iget-object p2, p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    if-nez p2, :cond_0

    goto :goto_0

    .line 385
    :cond_0
    iget-object v0, p1, Lio/rong/imlib/location/RealTimeLocationManager$RealTimeInstance;->realTimeLocation:Lio/rong/imlib/location/RealTimeLocation;

    move-wide v1, p3

    move-wide v3, p5

    move-object v5, p7

    invoke-virtual/range {v0 .. v5}, Lio/rong/imlib/location/RealTimeLocation;->updateLocationWithType(DDLio/rong/imlib/location/RealTimeLocationType;)V

    return-void

    .line 381
    :cond_1
    :goto_0
    sget-object p1, Lio/rong/imlib/location/RealTimeLocationManager;->TAG:Ljava/lang/String;

    const-string p2, "getRealTimeLocationCurrentState No instance!"

    invoke-static {p1, p2}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
