.class public Lcom/yanhua/femv2/net/tcp/YHTCPListener;
.super Ljava/lang/Object;
.source "YHTCPListener.java"

# interfaces
.implements Lnet/INetStatus;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/net/tcp/YHTCPListener$PushMessage;
    }
.end annotation


# static fields
.field private static mInstance:Lcom/yanhua/femv2/net/tcp/YHTCPListener;


# instance fields
.field private final SUCCESS:I

.field private mContext:Landroid/content/Context;

.field private mHandler:Landroid/os/Handler;

.field private mRongCloud:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

.field private page:I


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 38
    iput v0, p0, Lcom/yanhua/femv2/net/tcp/YHTCPListener;->SUCCESS:I

    const/4 v0, 0x1

    .line 44
    iput v0, p0, Lcom/yanhua/femv2/net/tcp/YHTCPListener;->page:I

    .line 54
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/net/tcp/YHTCPListener;->mContext:Landroid/content/Context;

    .line 55
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/yanhua/femv2/net/tcp/YHTCPListener;->mHandler:Landroid/os/Handler;

    .line 56
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->getInstance()Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/net/tcp/YHTCPListener;->mRongCloud:Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    return-void
.end method

.method private check(Lcom/yanhua/femv2/net/message/YHMessage;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public static getInstance()Lcom/yanhua/femv2/net/tcp/YHTCPListener;
    .locals 1

    .line 47
    sget-object v0, Lcom/yanhua/femv2/net/tcp/YHTCPListener;->mInstance:Lcom/yanhua/femv2/net/tcp/YHTCPListener;

    if-nez v0, :cond_0

    .line 48
    new-instance v0, Lcom/yanhua/femv2/net/tcp/YHTCPListener;

    invoke-direct {v0}, Lcom/yanhua/femv2/net/tcp/YHTCPListener;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/net/tcp/YHTCPListener;->mInstance:Lcom/yanhua/femv2/net/tcp/YHTCPListener;

    .line 50
    :cond_0
    sget-object v0, Lcom/yanhua/femv2/net/tcp/YHTCPListener;->mInstance:Lcom/yanhua/femv2/net/tcp/YHTCPListener;

    return-object v0
.end method

.method private login(Ljava/lang/String;)V
    .locals 1

    .line 85
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/TCPImpl;->getInstance()Lcom/yanhua/femv2/net/tcp/TCPImpl;

    move-result-object v0

    invoke-static {p1}, Lcom/yanhua/femv2/net/message/YHMessageFactory;->loginWithToken(Ljava/lang/String;)Lcom/yanhua/femv2/net/message/YHMessage;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/net/tcp/TCPImpl;->sendMessage(Lcom/yanhua/femv2/net/message/YHMessage;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 87
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method


# virtual methods
.method public connectionEstablished()V
    .locals 2

    .line 64
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/TCPImpl;->getInstance()Lcom/yanhua/femv2/net/tcp/TCPImpl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/net/tcp/TCPImpl;->startHeartbeat()V

    .line 67
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/ACache;->get(Landroid/content/Context;)Lcom/yanhua/femv2/utils/ACache;

    move-result-object v0

    const-string v1, "LOGININFO"

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/utils/ACache;->getAsJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "tempToken"

    .line 70
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 71
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 72
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/net/tcp/YHTCPListener;->login(Ljava/lang/String;)V

    goto :goto_0

    .line 74
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/ACache;->get(Landroid/content/Context;)Lcom/yanhua/femv2/utils/ACache;

    move-result-object v0

    const-string v1, "TEMPTOKEN"

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/utils/ACache;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 75
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/net/tcp/YHTCPListener;->login(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 78
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method public connectionLost()V
    .locals 2

    .line 97
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/net/tcp/YHTCPListener$PushMessage;

    invoke-direct {v1}, Lcom/yanhua/femv2/net/tcp/YHTCPListener$PushMessage;-><init>()V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 98
    invoke-static {}, Lcom/yanhua/femv2/net/tcp/TCPImpl;->getInstance()Lcom/yanhua/femv2/net/tcp/TCPImpl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/net/tcp/TCPImpl;->stopHeartbeat()V

    return-void
.end method

.method public process(Ljava/lang/Object;)V
    .locals 0

    .line 103
    check-cast p1, Lcom/yanhua/femv2/net/message/YHMessage;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/net/tcp/YHTCPListener;->check(Lcom/yanhua/femv2/net/message/YHMessage;)Z

    return-void
.end method
