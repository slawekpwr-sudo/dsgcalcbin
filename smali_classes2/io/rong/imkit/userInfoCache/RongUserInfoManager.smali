.class public Lio/rong/imkit/userInfoCache/RongUserInfoManager;
.super Ljava/lang/Object;
.source "RongUserInfoManager.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imkit/userInfoCache/RongUserInfoManager$SingletonHolder;
    }
.end annotation


# static fields
.field private static final DISCUSSION_CACHE_MAX_COUNT:I = 0x10

.field private static final EVENT_CLEAR_CACHE:I = 0xc

.field private static final EVENT_GET_DISCUSSION:I = 0x5

.field private static final EVENT_GET_GROUP_INFO:I = 0x3

.field private static final EVENT_GET_GROUP_USER_INFO:I = 0x4

.field private static final EVENT_GET_USER_INFO:I = 0x2

.field private static final EVENT_LOGOUT:I = 0xb

.field private static final EVENT_UPDATE_DISCUSSION:I = 0xa

.field private static final EVENT_UPDATE_GROUP_INFO:I = 0x9

.field private static final EVENT_UPDATE_GROUP_USER_INFO:I = 0x8

.field private static final EVENT_UPDATE_USER_INFO:I = 0x7

.field private static final GROUP_CACHE_MAX_COUNT:I = 0x80

.field private static final GROUP_PREFIX:Ljava/lang/String; = "groups"

.field private static final PUBLIC_ACCOUNT_CACHE_MAX_COUNT:I = 0x40

.field private static final TAG:Ljava/lang/String; = "RongUserInfoManager"

.field private static final USER_CACHE_MAX_COUNT:I = 0x100


# instance fields
.field private mAppKey:Ljava/lang/String;

.field private mCacheListener:Lio/rong/imkit/userInfoCache/IRongCacheListener;

.field private mContext:Landroid/content/Context;

.field private mDiscussionCache:Lio/rong/imkit/cache/RongCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/rong/imkit/cache/RongCache<",
            "Ljava/lang/String;",
            "Lio/rong/imkit/userInfoCache/RongConversationInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mGroupCache:Lio/rong/imkit/cache/RongCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/rong/imkit/cache/RongCache<",
            "Ljava/lang/String;",
            "Lio/rong/imkit/userInfoCache/RongConversationInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mGroupUserInfoCache:Lio/rong/imkit/cache/RongCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/rong/imkit/cache/RongCache<",
            "Ljava/lang/String;",
            "Lio/rong/imkit/model/GroupUserInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mInitialized:Z

.field private mIsCacheGroupInfo:Z

.field private mIsCacheGroupUserInfo:Z

.field private mIsCacheUserInfo:Z

.field private mPublicServiceProfileCache:Lio/rong/imkit/cache/RongCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/rong/imkit/cache/RongCache<",
            "Ljava/lang/String;",
            "Lio/rong/imlib/model/PublicServiceProfile;",
            ">;"
        }
    .end annotation
.end field

.field private mRequestCache:Lio/rong/imkit/cache/RongCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/rong/imkit/cache/RongCache<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mRongDatabaseDao:Lio/rong/imkit/userInfoCache/RongDatabaseDao;

.field private mUserId:Ljava/lang/String;

.field private mUserInfoCache:Lio/rong/imkit/cache/RongCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/rong/imkit/cache/RongCache<",
            "Ljava/lang/String;",
            "Lio/rong/imlib/model/UserInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mWorkHandler:Landroid/os/Handler;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 53
    iput-boolean v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mIsCacheUserInfo:Z

    .line 54
    iput-boolean v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mIsCacheGroupInfo:Z

    .line 55
    iput-boolean v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mIsCacheGroupUserInfo:Z

    .line 67
    new-instance v0, Lio/rong/imkit/cache/RongCache;

    const/16 v1, 0x100

    invoke-direct {v0, v1}, Lio/rong/imkit/cache/RongCache;-><init>(I)V

    iput-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mUserInfoCache:Lio/rong/imkit/cache/RongCache;

    .line 68
    new-instance v0, Lio/rong/imkit/cache/RongCache;

    invoke-direct {v0, v1}, Lio/rong/imkit/cache/RongCache;-><init>(I)V

    iput-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mGroupUserInfoCache:Lio/rong/imkit/cache/RongCache;

    .line 69
    new-instance v0, Lio/rong/imkit/cache/RongCache;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Lio/rong/imkit/cache/RongCache;-><init>(I)V

    iput-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mGroupCache:Lio/rong/imkit/cache/RongCache;

    .line 70
    new-instance v0, Lio/rong/imkit/cache/RongCache;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Lio/rong/imkit/cache/RongCache;-><init>(I)V

    iput-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mDiscussionCache:Lio/rong/imkit/cache/RongCache;

    .line 71
    new-instance v0, Lio/rong/imkit/cache/RongCache;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Lio/rong/imkit/cache/RongCache;-><init>(I)V

    iput-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRequestCache:Lio/rong/imkit/cache/RongCache;

    .line 72
    new-instance v0, Lio/rong/imkit/cache/RongCache;

    invoke-direct {v0, v1}, Lio/rong/imkit/cache/RongCache;-><init>(I)V

    iput-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mPublicServiceProfileCache:Lio/rong/imkit/cache/RongCache;

    .line 73
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "RongUserInfoManager"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 74
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 75
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mWorkHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 76
    iput-boolean v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mInitialized:Z

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/imkit/userInfoCache/RongUserInfoManager$1;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;-><init>()V

    return-void
.end method

.method static synthetic access$100(Lio/rong/imkit/userInfoCache/RongUserInfoManager;)Lio/rong/imkit/userInfoCache/RongDatabaseDao;
    .locals 0

    .line 25
    iget-object p0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRongDatabaseDao:Lio/rong/imkit/userInfoCache/RongDatabaseDao;

    return-object p0
.end method

.method static synthetic access$200(Lio/rong/imkit/userInfoCache/RongUserInfoManager;)Lio/rong/imkit/cache/RongCache;
    .locals 0

    .line 25
    iget-object p0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mDiscussionCache:Lio/rong/imkit/cache/RongCache;

    return-object p0
.end method

.method static synthetic access$300(Lio/rong/imkit/userInfoCache/RongUserInfoManager;)Lio/rong/imkit/userInfoCache/IRongCacheListener;
    .locals 0

    .line 25
    iget-object p0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mCacheListener:Lio/rong/imkit/userInfoCache/IRongCacheListener;

    return-object p0
.end method

.method static synthetic access$400(Lio/rong/imkit/userInfoCache/RongUserInfoManager;)Lio/rong/imkit/cache/RongCache;
    .locals 0

    .line 25
    iget-object p0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mPublicServiceProfileCache:Lio/rong/imkit/cache/RongCache;

    return-object p0
.end method

.method private clearUserInfoCache()V
    .locals 1

    .line 338
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mUserInfoCache:Lio/rong/imkit/cache/RongCache;

    if-eqz v0, :cond_0

    .line 339
    invoke-virtual {v0}, Lio/rong/imkit/cache/RongCache;->clear()V

    .line 341
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mDiscussionCache:Lio/rong/imkit/cache/RongCache;

    if-eqz v0, :cond_1

    .line 342
    invoke-virtual {v0}, Lio/rong/imkit/cache/RongCache;->clear()V

    .line 344
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mGroupCache:Lio/rong/imkit/cache/RongCache;

    if-eqz v0, :cond_2

    .line 345
    invoke-virtual {v0}, Lio/rong/imkit/cache/RongCache;->clear()V

    .line 347
    :cond_2
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mGroupUserInfoCache:Lio/rong/imkit/cache/RongCache;

    if-eqz v0, :cond_3

    .line 348
    invoke-virtual {v0}, Lio/rong/imkit/cache/RongCache;->clear()V

    .line 350
    :cond_3
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mPublicServiceProfileCache:Lio/rong/imkit/cache/RongCache;

    if-eqz v0, :cond_4

    .line 351
    invoke-virtual {v0}, Lio/rong/imkit/cache/RongCache;->clear()V

    .line 353
    :cond_4
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRequestCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {v0}, Lio/rong/imkit/cache/RongCache;->clear()V

    return-void
.end method

.method public static getInstance()Lio/rong/imkit/userInfoCache/RongUserInfoManager;
    .locals 1

    .line 92
    sget-object v0, Lio/rong/imkit/userInfoCache/RongUserInfoManager$SingletonHolder;->sInstance:Lio/rong/imkit/userInfoCache/RongUserInfoManager;

    return-object v0
.end method

.method private insertUserInfoInDB(Lio/rong/imlib/model/UserInfo;)V
    .locals 1

    .line 370
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRongDatabaseDao:Lio/rong/imkit/userInfoCache/RongDatabaseDao;

    if-eqz v0, :cond_0

    .line 371
    invoke-virtual {v0, p1}, Lio/rong/imkit/userInfoCache/RongDatabaseDao;->insertUserInfo(Lio/rong/imlib/model/UserInfo;)V

    :cond_0
    return-void
.end method

.method private putUserInfoInCache(Lio/rong/imlib/model/UserInfo;)Lio/rong/imlib/model/UserInfo;
    .locals 2

    .line 362
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mUserInfoCache:Lio/rong/imkit/cache/RongCache;

    if-eqz v0, :cond_0

    .line 363
    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getUserId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lio/rong/imkit/cache/RongCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imlib/model/UserInfo;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private putUserInfoInDB(Lio/rong/imlib/model/UserInfo;)V
    .locals 1

    .line 376
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRongDatabaseDao:Lio/rong/imkit/userInfoCache/RongDatabaseDao;

    if-eqz v0, :cond_0

    .line 377
    invoke-virtual {v0, p1}, Lio/rong/imkit/userInfoCache/RongDatabaseDao;->putUserInfo(Lio/rong/imlib/model/UserInfo;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public getDiscussionInfo(Ljava/lang/String;)Lio/rong/imlib/model/Discussion;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 481
    :cond_0
    iget-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mDiscussionCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {v1, p1}, Lio/rong/imkit/cache/RongCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/userInfoCache/RongConversationInfo;

    if-nez v1, :cond_1

    .line 483
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    const/4 v2, 0x5

    .line 484
    iput v2, v1, Landroid/os/Message;->what:I

    .line 485
    iput-object p1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 486
    iget-object p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mWorkHandler:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 488
    :cond_1
    new-instance v0, Lio/rong/imlib/model/Discussion;

    invoke-virtual {v1}, Lio/rong/imkit/userInfoCache/RongConversationInfo;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1}, Lio/rong/imkit/userInfoCache/RongConversationInfo;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lio/rong/imlib/model/Discussion;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-object v0
.end method

.method public getGroupInfo(Ljava/lang/String;)Lio/rong/imlib/model/Group;
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 447
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getGroupInfo : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RongUserInfoManager"

    invoke-static {v2, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 450
    iget-boolean v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mIsCacheGroupInfo:Z

    if-eqz v1, :cond_3

    .line 451
    iget-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mGroupCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {v1, p1}, Lio/rong/imkit/cache/RongCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/userInfoCache/RongConversationInfo;

    if-nez v1, :cond_2

    .line 453
    iget-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRequestCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {v1, p1}, Lio/rong/imkit/cache/RongCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_1

    return-object v0

    .line 457
    :cond_1
    iget-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRequestCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {v1, p1, p1}, Lio/rong/imkit/cache/RongCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 458
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    const/4 v2, 0x3

    .line 459
    iput v2, v1, Landroid/os/Message;->what:I

    .line 460
    iput-object p1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 461
    iget-object p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mWorkHandler:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 462
    iget-object p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mWorkHandler:Landroid/os/Handler;

    const/16 v1, 0xc

    invoke-virtual {p1, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-nez p1, :cond_4

    .line 463
    iget-object p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mWorkHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x7530

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    goto :goto_0

    .line 466
    :cond_2
    new-instance p1, Lio/rong/imlib/model/Group;

    invoke-virtual {v1}, Lio/rong/imkit/userInfoCache/RongConversationInfo;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1}, Lio/rong/imkit/userInfoCache/RongConversationInfo;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lio/rong/imkit/userInfoCache/RongConversationInfo;->getUri()Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p1, v0, v2, v1}, Lio/rong/imlib/model/Group;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    move-object v0, p1

    goto :goto_0

    .line 469
    :cond_3
    iget-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mCacheListener:Lio/rong/imkit/userInfoCache/IRongCacheListener;

    if-eqz v1, :cond_4

    .line 470
    invoke-interface {v1, p1}, Lio/rong/imkit/userInfoCache/IRongCacheListener;->getGroupInfo(Ljava/lang/String;)Lio/rong/imlib/model/Group;

    move-result-object v0

    :cond_4
    :goto_0
    return-object v0
.end method

.method public getGroupUserInfo(Ljava/lang/String;Ljava/lang/String;)Lio/rong/imkit/model/GroupUserInfo;
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    if-nez p2, :cond_0

    goto :goto_0

    .line 416
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getGroupUserInfo : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "RongUserInfoManager"

    invoke-static {v2, v1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 417
    invoke-static {p1, p2}, Lio/rong/imkit/utils/StringUtils;->getKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 419
    iget-boolean v2, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mIsCacheGroupUserInfo:Z

    if-eqz v2, :cond_3

    .line 420
    iget-object p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mGroupUserInfoCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {p1, v1}, Lio/rong/imkit/cache/RongCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/rong/imkit/model/GroupUserInfo;

    if-nez p1, :cond_2

    .line 422
    iget-object p2, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRequestCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {p2, v1}, Lio/rong/imkit/cache/RongCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_1

    return-object v0

    .line 426
    :cond_1
    iget-object p2, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRequestCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {p2, v1, v1}, Lio/rong/imkit/cache/RongCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 427
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p2

    const/4 v0, 0x4

    .line 428
    iput v0, p2, Landroid/os/Message;->what:I

    .line 429
    iput-object v1, p2, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 430
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mWorkHandler:Landroid/os/Handler;

    invoke-virtual {v0, p2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 431
    iget-object p2, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mWorkHandler:Landroid/os/Handler;

    const/16 v0, 0xc

    invoke-virtual {p2, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p2

    if-nez p2, :cond_2

    .line 432
    iget-object p2, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mWorkHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x7530

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_2
    move-object v0, p1

    goto :goto_0

    .line 436
    :cond_3
    iget-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mCacheListener:Lio/rong/imkit/userInfoCache/IRongCacheListener;

    if-eqz v1, :cond_4

    .line 437
    invoke-interface {v1, p1, p2}, Lio/rong/imkit/userInfoCache/IRongCacheListener;->getGroupUserInfo(Ljava/lang/String;Ljava/lang/String;)Lio/rong/imkit/model/GroupUserInfo;

    move-result-object v0

    :cond_4
    :goto_0
    return-object v0
.end method

.method public getPublicServiceProfile(Lio/rong/imlib/model/Conversation$PublicServiceType;Ljava/lang/String;)Lio/rong/imlib/model/PublicServiceProfile;
    .locals 4

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    goto :goto_0

    .line 497
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lio/rong/imlib/model/Conversation$PublicServiceType;->getValue()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p2}, Lio/rong/imkit/utils/StringUtils;->getKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 499
    iget-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mPublicServiceProfileCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {v1, v0}, Lio/rong/imkit/cache/RongCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imlib/model/PublicServiceProfile;

    if-nez v1, :cond_1

    .line 502
    iget-object v2, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mWorkHandler:Landroid/os/Handler;

    new-instance v3, Lio/rong/imkit/userInfoCache/RongUserInfoManager$2;

    invoke-direct {v3, p0, p1, p2, v0}, Lio/rong/imkit/userInfoCache/RongUserInfoManager$2;-><init>(Lio/rong/imkit/userInfoCache/RongUserInfoManager;Lio/rong/imlib/model/Conversation$PublicServiceType;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-object v1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getUserInfo(Ljava/lang/String;)Lio/rong/imlib/model/UserInfo;
    .locals 4

    .line 382
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getUserInfo : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RongUserInfoManager"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 383
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 388
    :cond_0
    iget-boolean v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mIsCacheUserInfo:Z

    if-eqz v0, :cond_3

    .line 389
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mUserInfoCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {v0, p1}, Lio/rong/imkit/cache/RongCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imlib/model/UserInfo;

    if-nez v0, :cond_2

    .line 391
    iget-object v2, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRequestCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {v2, p1}, Lio/rong/imkit/cache/RongCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_1

    return-object v1

    .line 395
    :cond_1
    iget-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRequestCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {v1, p1, p1}, Lio/rong/imkit/cache/RongCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 396
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    const/4 v2, 0x2

    .line 397
    iput v2, v1, Landroid/os/Message;->what:I

    .line 398
    iput-object p1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 399
    iget-object p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mWorkHandler:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 400
    iget-object p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mWorkHandler:Landroid/os/Handler;

    const/16 v1, 0xc

    invoke-virtual {p1, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p1

    if-nez p1, :cond_2

    .line 401
    iget-object p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mWorkHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x7530

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    :cond_2
    move-object v1, v0

    goto :goto_0

    .line 405
    :cond_3
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mCacheListener:Lio/rong/imkit/userInfoCache/IRongCacheListener;

    if-eqz v0, :cond_4

    .line 406
    invoke-interface {v0, p1}, Lio/rong/imkit/userInfoCache/IRongCacheListener;->getUserInfo(Ljava/lang/String;)Lio/rong/imlib/model/UserInfo;

    move-result-object v1

    :cond_4
    :goto_0
    return-object v1
.end method

.method public handleMessage(Landroid/os/Message;)Z
    .locals 9

    .line 99
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mUserId:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "RongUserInfoManager"

    if-eqz v0, :cond_1

    .line 100
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/RongIMClient;->getCurrentUserId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 101
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/RongIMClient;->getCurrentUserId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mUserId:Ljava/lang/String;

    .line 102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "userId:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mUserId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    new-instance v0, Lio/rong/imkit/userInfoCache/RongDatabaseDao;

    invoke-direct {v0}, Lio/rong/imkit/userInfoCache/RongDatabaseDao;-><init>()V

    iput-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRongDatabaseDao:Lio/rong/imkit/userInfoCache/RongDatabaseDao;

    .line 104
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRongDatabaseDao:Lio/rong/imkit/userInfoCache/RongDatabaseDao;

    iget-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mAppKey:Ljava/lang/String;

    iget-object v3, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mUserId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lio/rong/imkit/userInfoCache/RongDatabaseDao;->open(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string p1, "user hasn\'t connected, return directly!"

    .line 106
    invoke-static {v1, p1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    return p1

    .line 109
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mUserId:Ljava/lang/String;

    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imlib/RongIMClient;->getCurrentUserId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 110
    invoke-direct {p0}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->clearUserInfoCache()V

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "user changed, old userId = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mUserId:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", current userId = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imlib/RongIMClient;->getCurrentUserId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imlib/RongIMClient;->getCurrentUserId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mUserId:Ljava/lang/String;

    .line 113
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRongDatabaseDao:Lio/rong/imkit/userInfoCache/RongDatabaseDao;

    if-eqz v0, :cond_2

    .line 114
    invoke-virtual {v0}, Lio/rong/imkit/userInfoCache/RongDatabaseDao;->close()V

    .line 115
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRongDatabaseDao:Lio/rong/imkit/userInfoCache/RongDatabaseDao;

    iget-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mAppKey:Ljava/lang/String;

    iget-object v3, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mUserId:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lio/rong/imkit/userInfoCache/RongDatabaseDao;->open(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    :cond_2
    :goto_0
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x7

    const-string v2, "file://"

    const-string v3, "groups"

    const/4 v4, 0x0

    const-string v5, ""

    const/4 v6, 0x0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_6

    .line 316
    :pswitch_1
    iget-object p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRequestCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {p1}, Lio/rong/imkit/cache/RongCache;->clear()V

    goto/16 :goto_6

    .line 306
    :pswitch_2
    invoke-direct {p0}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->clearUserInfoCache()V

    .line 307
    iput-boolean v4, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mInitialized:Z

    .line 308
    iput-object v6, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mUserId:Ljava/lang/String;

    .line 309
    iput-object v6, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mAppKey:Ljava/lang/String;

    .line 310
    iget-object p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRongDatabaseDao:Lio/rong/imkit/userInfoCache/RongDatabaseDao;

    if-eqz p1, :cond_19

    .line 311
    invoke-virtual {p1}, Lio/rong/imkit/userInfoCache/RongDatabaseDao;->close()V

    .line 312
    iput-object v6, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRongDatabaseDao:Lio/rong/imkit/userInfoCache/RongDatabaseDao;

    goto/16 :goto_6

    .line 246
    :pswitch_3
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lio/rong/imlib/model/Discussion;

    .line 247
    new-instance v0, Lio/rong/imkit/userInfoCache/RongConversationInfo;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v2}, Lio/rong/imlib/model/Conversation$ConversationType;->getValue()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lio/rong/imlib/model/Discussion;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lio/rong/imlib/model/Discussion;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3, v6}, Lio/rong/imkit/userInfoCache/RongConversationInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    .line 248
    iget-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mDiscussionCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {v0}, Lio/rong/imkit/userInfoCache/RongConversationInfo;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lio/rong/imkit/cache/RongCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/userInfoCache/RongConversationInfo;

    if-eqz v1, :cond_3

    .line 250
    invoke-virtual {v1}, Lio/rong/imkit/userInfoCache/RongConversationInfo;->getName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_19

    invoke-virtual {v0}, Lio/rong/imkit/userInfoCache/RongConversationInfo;->getName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_19

    invoke-virtual {v1}, Lio/rong/imkit/userInfoCache/RongConversationInfo;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lio/rong/imkit/userInfoCache/RongConversationInfo;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19

    .line 251
    :cond_3
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRongDatabaseDao:Lio/rong/imkit/userInfoCache/RongDatabaseDao;

    if-eqz v0, :cond_4

    .line 252
    invoke-virtual {v0, p1}, Lio/rong/imkit/userInfoCache/RongDatabaseDao;->putDiscussionInfo(Lio/rong/imlib/model/Discussion;)V

    .line 254
    :cond_4
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mCacheListener:Lio/rong/imkit/userInfoCache/IRongCacheListener;

    if-eqz v0, :cond_19

    .line 255
    invoke-interface {v0, p1}, Lio/rong/imkit/userInfoCache/IRongCacheListener;->onDiscussionUpdated(Lio/rong/imlib/model/Discussion;)V

    goto/16 :goto_6

    .line 229
    :pswitch_4
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lio/rong/imlib/model/Group;

    .line 230
    new-instance v0, Lio/rong/imkit/userInfoCache/RongConversationInfo;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v2}, Lio/rong/imlib/model/Conversation$ConversationType;->getValue()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lio/rong/imlib/model/Group;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lio/rong/imlib/model/Group;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lio/rong/imlib/model/Group;->getPortraitUri()Landroid/net/Uri;

    move-result-object v6

    invoke-direct {v0, v1, v2, v5, v6}, Lio/rong/imkit/userInfoCache/RongConversationInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    .line 231
    iget-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mGroupCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {v0}, Lio/rong/imkit/userInfoCache/RongConversationInfo;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lio/rong/imkit/cache/RongCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/userInfoCache/RongConversationInfo;

    if-eqz v1, :cond_5

    .line 232
    invoke-virtual {v1}, Lio/rong/imkit/userInfoCache/RongConversationInfo;->getName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-virtual {v1}, Lio/rong/imkit/userInfoCache/RongConversationInfo;->getUri()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 233
    invoke-virtual {v0}, Lio/rong/imkit/userInfoCache/RongConversationInfo;->getName()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_5

    .line 234
    invoke-virtual {v0}, Lio/rong/imkit/userInfoCache/RongConversationInfo;->getUri()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_19

    .line 235
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lio/rong/imlib/model/Group;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 236
    iget-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRequestCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {v1, v0}, Lio/rong/imkit/cache/RongCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 237
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRongDatabaseDao:Lio/rong/imkit/userInfoCache/RongDatabaseDao;

    if-eqz v0, :cond_6

    .line 238
    invoke-virtual {v0, p1}, Lio/rong/imkit/userInfoCache/RongDatabaseDao;->putGroupInfo(Lio/rong/imlib/model/Group;)V

    .line 240
    :cond_6
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mCacheListener:Lio/rong/imkit/userInfoCache/IRongCacheListener;

    if-eqz v0, :cond_19

    .line 241
    invoke-interface {v0, p1}, Lio/rong/imkit/userInfoCache/IRongCacheListener;->onGroupUpdated(Lio/rong/imlib/model/Group;)V

    goto/16 :goto_6

    .line 214
    :pswitch_5
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lio/rong/imkit/model/GroupUserInfo;

    .line 215
    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getGroupId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getUserId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lio/rong/imkit/utils/StringUtils;->getKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 216
    iget-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mGroupUserInfoCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {v1, v0, p1}, Lio/rong/imkit/cache/RongCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imkit/model/GroupUserInfo;

    if-eqz v1, :cond_7

    .line 218
    invoke-virtual {v1}, Lio/rong/imkit/model/GroupUserInfo;->getNickname()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_19

    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getNickname()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_19

    invoke-virtual {v1}, Lio/rong/imkit/model/GroupUserInfo;->getNickname()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lio/rong/imkit/model/GroupUserInfo;->getNickname()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    .line 219
    :cond_7
    iget-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRequestCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {v1, v0}, Lio/rong/imkit/cache/RongCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 220
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRongDatabaseDao:Lio/rong/imkit/userInfoCache/RongDatabaseDao;

    if-eqz v0, :cond_8

    .line 221
    invoke-virtual {v0, p1}, Lio/rong/imkit/userInfoCache/RongDatabaseDao;->putGroupUserInfo(Lio/rong/imkit/model/GroupUserInfo;)V

    .line 223
    :cond_8
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mCacheListener:Lio/rong/imkit/userInfoCache/IRongCacheListener;

    if-eqz v0, :cond_19

    .line 224
    invoke-interface {v0, p1}, Lio/rong/imkit/userInfoCache/IRongCacheListener;->onGroupUserInfoUpdated(Lio/rong/imkit/model/GroupUserInfo;)V

    goto/16 :goto_6

    .line 293
    :pswitch_6
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lio/rong/imlib/model/UserInfo;

    .line 294
    invoke-direct {p0, p1}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->putUserInfoInCache(Lio/rong/imlib/model/UserInfo;)Lio/rong/imlib/model/UserInfo;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 295
    invoke-virtual {v0}, Lio/rong/imlib/model/UserInfo;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_9

    invoke-virtual {v0}, Lio/rong/imlib/model/UserInfo;->getPortraitUri()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 296
    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_9

    .line 297
    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getPortraitUri()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_19

    .line 298
    :cond_9
    invoke-direct {p0, p1}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->putUserInfoInDB(Lio/rong/imlib/model/UserInfo;)V

    .line 299
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRequestCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {p1}, Lio/rong/imlib/model/UserInfo;->getUserId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/cache/RongCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mCacheListener:Lio/rong/imkit/userInfoCache/IRongCacheListener;

    if-eqz v0, :cond_19

    .line 301
    invoke-interface {v0, p1}, Lio/rong/imkit/userInfoCache/IRongCacheListener;->onUserInfoUpdated(Lio/rong/imlib/model/UserInfo;)V

    goto/16 :goto_6

    .line 180
    :pswitch_7
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    .line 182
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRongDatabaseDao:Lio/rong/imkit/userInfoCache/RongDatabaseDao;

    if-eqz v0, :cond_a

    .line 183
    invoke-virtual {v0, p1}, Lio/rong/imkit/userInfoCache/RongDatabaseDao;->getDiscussionInfo(Ljava/lang/String;)Lio/rong/imlib/model/Discussion;

    move-result-object v0

    goto :goto_1

    :cond_a
    move-object v0, v6

    :goto_1
    if-eqz v0, :cond_b

    .line 186
    new-instance v1, Lio/rong/imkit/userInfoCache/RongConversationInfo;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v3}, Lio/rong/imlib/model/Conversation$ConversationType;->getValue()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lio/rong/imlib/model/Discussion;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Lio/rong/imlib/model/Discussion;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v2, v3, v5, v6}, Lio/rong/imkit/userInfoCache/RongConversationInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    .line 187
    iget-object v2, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mDiscussionCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {v2, p1, v1}, Lio/rong/imkit/cache/RongCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    iget-object p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mCacheListener:Lio/rong/imkit/userInfoCache/IRongCacheListener;

    if-eqz p1, :cond_19

    .line 189
    invoke-interface {p1, v0}, Lio/rong/imkit/userInfoCache/IRongCacheListener;->onDiscussionUpdated(Lio/rong/imlib/model/Discussion;)V

    goto/16 :goto_6

    .line 192
    :cond_b
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v0

    new-instance v1, Lio/rong/imkit/userInfoCache/RongUserInfoManager$1;

    invoke-direct {v1, p0, p1}, Lio/rong/imkit/userInfoCache/RongUserInfoManager$1;-><init>(Lio/rong/imkit/userInfoCache/RongUserInfoManager;Ljava/lang/String;)V

    invoke-virtual {v0, p1, v1}, Lio/rong/imkit/RongIM;->getDiscussion(Ljava/lang/String;Lio/rong/imlib/RongIMClient$ResultCallback;)V

    goto/16 :goto_6

    .line 158
    :pswitch_8
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lio/rong/imkit/utils/StringUtils;->getArg1(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 159
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lio/rong/imkit/utils/StringUtils;->getArg2(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 160
    iget-object v2, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRongDatabaseDao:Lio/rong/imkit/userInfoCache/RongDatabaseDao;

    if-eqz v2, :cond_c

    .line 161
    invoke-virtual {v2, v0, v1}, Lio/rong/imkit/userInfoCache/RongDatabaseDao;->getGroupUserInfo(Ljava/lang/String;Ljava/lang/String;)Lio/rong/imkit/model/GroupUserInfo;

    move-result-object v6

    :cond_c
    if-nez v6, :cond_e

    .line 164
    iget-object v2, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mCacheListener:Lio/rong/imkit/userInfoCache/IRongCacheListener;

    if-eqz v2, :cond_d

    .line 165
    invoke-interface {v2, v0, v1}, Lio/rong/imkit/userInfoCache/IRongCacheListener;->getGroupUserInfo(Ljava/lang/String;Ljava/lang/String;)Lio/rong/imkit/model/GroupUserInfo;

    move-result-object v6

    :cond_d
    if-eqz v6, :cond_e

    .line 167
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRongDatabaseDao:Lio/rong/imkit/userInfoCache/RongDatabaseDao;

    if-eqz v0, :cond_e

    .line 168
    invoke-virtual {v0, v6}, Lio/rong/imkit/userInfoCache/RongDatabaseDao;->putGroupUserInfo(Lio/rong/imkit/model/GroupUserInfo;)V

    :cond_e
    if-eqz v6, :cond_19

    .line 172
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mGroupUserInfoCache:Lio/rong/imkit/cache/RongCache;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1, v6}, Lio/rong/imkit/cache/RongCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRequestCache:Lio/rong/imkit/cache/RongCache;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lio/rong/imkit/cache/RongCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    iget-object p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mCacheListener:Lio/rong/imkit/userInfoCache/IRongCacheListener;

    if-eqz p1, :cond_19

    .line 175
    invoke-interface {p1, v6}, Lio/rong/imkit/userInfoCache/IRongCacheListener;->onGroupUserInfoUpdated(Lio/rong/imkit/model/GroupUserInfo;)V

    goto/16 :goto_6

    .line 120
    :pswitch_9
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 123
    iget-object v3, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRongDatabaseDao:Lio/rong/imkit/userInfoCache/RongDatabaseDao;

    if-eqz v3, :cond_f

    .line 124
    invoke-virtual {v3, p1}, Lio/rong/imkit/userInfoCache/RongDatabaseDao;->getGroupInfo(Ljava/lang/String;)Lio/rong/imlib/model/Group;

    move-result-object v3

    goto :goto_2

    :cond_f
    move-object v3, v6

    :goto_2
    if-eqz v3, :cond_11

    .line 126
    invoke-virtual {v3}, Lio/rong/imlib/model/Group;->getPortraitUri()Landroid/net/Uri;

    move-result-object v7

    if-eqz v7, :cond_11

    .line 127
    invoke-virtual {v3}, Lio/rong/imlib/model/Group;->getPortraitUri()Landroid/net/Uri;

    move-result-object v7

    .line 128
    invoke-virtual {v7}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 129
    new-instance v2, Ljava/io/File;

    invoke-virtual {v7}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 130
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_11

    goto :goto_3

    .line 133
    :cond_10
    invoke-virtual {v7}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_3

    :cond_11
    move-object v6, v3

    :goto_3
    if-nez v6, :cond_13

    .line 138
    iget-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mCacheListener:Lio/rong/imkit/userInfoCache/IRongCacheListener;

    if-eqz v1, :cond_12

    .line 139
    invoke-interface {v1, p1}, Lio/rong/imkit/userInfoCache/IRongCacheListener;->getGroupInfo(Ljava/lang/String;)Lio/rong/imlib/model/Group;

    move-result-object v6

    :cond_12
    if-eqz v6, :cond_13

    .line 142
    iget-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRongDatabaseDao:Lio/rong/imkit/userInfoCache/RongDatabaseDao;

    if-eqz v1, :cond_13

    .line 143
    invoke-virtual {v1, v6}, Lio/rong/imkit/userInfoCache/RongDatabaseDao;->putGroupInfo(Lio/rong/imlib/model/Group;)V

    :cond_13
    if-eqz v6, :cond_19

    .line 148
    new-instance v1, Lio/rong/imkit/userInfoCache/RongConversationInfo;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->GROUP:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v3}, Lio/rong/imlib/model/Conversation$ConversationType;->getValue()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6}, Lio/rong/imlib/model/Group;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6}, Lio/rong/imlib/model/Group;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6}, Lio/rong/imlib/model/Group;->getPortraitUri()Landroid/net/Uri;

    move-result-object v7

    invoke-direct {v1, v2, v3, v5, v7}, Lio/rong/imkit/userInfoCache/RongConversationInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    .line 149
    iget-object v2, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mGroupCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {v2, p1, v1}, Lio/rong/imkit/cache/RongCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 150
    iget-object p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRequestCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {p1, v0}, Lio/rong/imkit/cache/RongCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    iget-object p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mCacheListener:Lio/rong/imkit/userInfoCache/IRongCacheListener;

    if-eqz p1, :cond_19

    .line 152
    invoke-interface {p1, v6}, Lio/rong/imkit/userInfoCache/IRongCacheListener;->onGroupUpdated(Lio/rong/imlib/model/Group;)V

    goto/16 :goto_6

    .line 260
    :pswitch_a
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    .line 262
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRongDatabaseDao:Lio/rong/imkit/userInfoCache/RongDatabaseDao;

    if-eqz v0, :cond_14

    .line 263
    invoke-virtual {v0, p1}, Lio/rong/imkit/userInfoCache/RongDatabaseDao;->getUserInfo(Ljava/lang/String;)Lio/rong/imlib/model/UserInfo;

    move-result-object v0

    goto :goto_4

    :cond_14
    move-object v0, v6

    :goto_4
    if-eqz v0, :cond_16

    .line 265
    invoke-virtual {v0}, Lio/rong/imlib/model/UserInfo;->getPortraitUri()Landroid/net/Uri;

    move-result-object v3

    if-eqz v3, :cond_16

    .line 266
    invoke-virtual {v0}, Lio/rong/imlib/model/UserInfo;->getPortraitUri()Landroid/net/Uri;

    move-result-object v3

    .line 267
    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_15

    .line 268
    new-instance v2, Ljava/io/File;

    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 269
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_16

    goto :goto_5

    .line 272
    :cond_15
    invoke-virtual {v3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    goto :goto_5

    :cond_16
    move-object v6, v0

    :goto_5
    if-nez v6, :cond_18

    .line 277
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mCacheListener:Lio/rong/imkit/userInfoCache/IRongCacheListener;

    if-eqz v0, :cond_17

    .line 278
    invoke-interface {v0, p1}, Lio/rong/imkit/userInfoCache/IRongCacheListener;->getUserInfo(Ljava/lang/String;)Lio/rong/imlib/model/UserInfo;

    move-result-object v6

    :cond_17
    if-eqz v6, :cond_18

    .line 281
    invoke-direct {p0, v6}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->putUserInfoInDB(Lio/rong/imlib/model/UserInfo;)V

    :cond_18
    if-eqz v6, :cond_19

    .line 285
    invoke-direct {p0, v6}, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->putUserInfoInCache(Lio/rong/imlib/model/UserInfo;)Lio/rong/imlib/model/UserInfo;

    .line 286
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mRequestCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {v0, p1}, Lio/rong/imkit/cache/RongCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 287
    iget-object p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mCacheListener:Lio/rong/imkit/userInfoCache/IRongCacheListener;

    if-eqz p1, :cond_19

    .line 288
    invoke-interface {p1, v6}, Lio/rong/imkit/userInfoCache/IRongCacheListener;->onUserInfoUpdated(Lio/rong/imlib/model/UserInfo;)V

    :cond_19
    :goto_6
    return v4

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public init(Landroid/content/Context;Ljava/lang/String;Lio/rong/imkit/userInfoCache/IRongCacheListener;)V
    .locals 2

    .line 323
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "RongUserInfoManager"

    if-eqz v0, :cond_0

    const-string p1, "init, appkey is null."

    .line 324
    invoke-static {v1, p1}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 327
    :cond_0
    iget-boolean v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mInitialized:Z

    if-eqz v0, :cond_1

    const-string p1, "has been init, no need init again"

    .line 328
    invoke-static {v1, p1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 331
    :cond_1
    iput-object p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mContext:Landroid/content/Context;

    .line 332
    iput-object p2, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mAppKey:Ljava/lang/String;

    .line 333
    iput-object p3, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mCacheListener:Lio/rong/imkit/userInfoCache/IRongCacheListener;

    const/4 p1, 0x1

    .line 334
    iput-boolean p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mInitialized:Z

    return-void
.end method

.method public setDiscussionInfo(Lio/rong/imlib/model/Discussion;)V
    .locals 2

    .line 578
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xa

    .line 579
    iput v1, v0, Landroid/os/Message;->what:I

    .line 580
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 581
    iget-object p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mWorkHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public setGroupInfo(Lio/rong/imlib/model/Group;)V
    .locals 2

    .line 565
    iget-boolean v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mIsCacheGroupInfo:Z

    if-eqz v0, :cond_0

    .line 566
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x9

    .line 567
    iput v1, v0, Landroid/os/Message;->what:I

    .line 568
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 569
    iget-object p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mWorkHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 571
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mCacheListener:Lio/rong/imkit/userInfoCache/IRongCacheListener;

    if-eqz v0, :cond_1

    .line 572
    invoke-interface {v0, p1}, Lio/rong/imkit/userInfoCache/IRongCacheListener;->onGroupUpdated(Lio/rong/imlib/model/Group;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setGroupUserInfo(Lio/rong/imkit/model/GroupUserInfo;)V
    .locals 2

    .line 552
    iget-boolean v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mIsCacheGroupUserInfo:Z

    if-eqz v0, :cond_0

    .line 553
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x8

    .line 554
    iput v1, v0, Landroid/os/Message;->what:I

    .line 555
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 556
    iget-object p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mWorkHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 558
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mCacheListener:Lio/rong/imkit/userInfoCache/IRongCacheListener;

    if-eqz v0, :cond_1

    .line 559
    invoke-interface {v0, p1}, Lio/rong/imkit/userInfoCache/IRongCacheListener;->onGroupUserInfoUpdated(Lio/rong/imkit/model/GroupUserInfo;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setIsCacheGroupInfo(Z)V
    .locals 0

    .line 84
    iput-boolean p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mIsCacheGroupInfo:Z

    return-void
.end method

.method public setIsCacheGroupUserInfo(Z)V
    .locals 0

    .line 88
    iput-boolean p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mIsCacheGroupUserInfo:Z

    return-void
.end method

.method public setIsCacheUserInfo(Z)V
    .locals 0

    .line 80
    iput-boolean p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mIsCacheUserInfo:Z

    return-void
.end method

.method public setPublicServiceProfile(Lio/rong/imlib/model/PublicServiceProfile;)V
    .locals 3

    .line 585
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceProfile;->getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v1

    invoke-virtual {v1}, Lio/rong/imlib/model/Conversation$ConversationType;->getValue()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceProfile;->getTargetId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lio/rong/imkit/utils/StringUtils;->getKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 586
    iget-object v1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mPublicServiceProfileCache:Lio/rong/imkit/cache/RongCache;

    invoke-virtual {v1, v0, p1}, Lio/rong/imkit/cache/RongCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imlib/model/PublicServiceProfile;

    if-eqz v0, :cond_1

    .line 589
    invoke-virtual {v0}, Lio/rong/imlib/model/PublicServiceProfile;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceProfile;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lio/rong/imlib/model/PublicServiceProfile;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceProfile;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 590
    :cond_0
    invoke-virtual {v0}, Lio/rong/imlib/model/PublicServiceProfile;->getPortraitUri()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceProfile;->getPortraitUri()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lio/rong/imlib/model/PublicServiceProfile;->getPortraitUri()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lio/rong/imlib/model/PublicServiceProfile;->getPortraitUri()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 591
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mCacheListener:Lio/rong/imkit/userInfoCache/IRongCacheListener;

    if-eqz v0, :cond_2

    .line 592
    invoke-interface {v0, p1}, Lio/rong/imkit/userInfoCache/IRongCacheListener;->onPublicServiceProfileUpdated(Lio/rong/imlib/model/PublicServiceProfile;)V

    :cond_2
    return-void
.end method

.method public setUserInfo(Lio/rong/imlib/model/UserInfo;)V
    .locals 2

    .line 539
    iget-boolean v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mIsCacheUserInfo:Z

    if-eqz v0, :cond_0

    .line 540
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x7

    .line 541
    iput v1, v0, Landroid/os/Message;->what:I

    .line 542
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 543
    iget-object p1, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mWorkHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 545
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mCacheListener:Lio/rong/imkit/userInfoCache/IRongCacheListener;

    if-eqz v0, :cond_1

    .line 546
    invoke-interface {v0, p1}, Lio/rong/imkit/userInfoCache/IRongCacheListener;->onUserInfoUpdated(Lio/rong/imlib/model/UserInfo;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public uninit()V
    .locals 2

    const-string v0, "RongUserInfoManager"

    const-string v1, "uninit"

    .line 357
    invoke-static {v0, v1}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 358
    iget-object v0, p0, Lio/rong/imkit/userInfoCache/RongUserInfoManager;->mWorkHandler:Landroid/os/Handler;

    const/16 v1, 0xb

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method
