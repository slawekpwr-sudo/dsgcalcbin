.class public Lcom/yanhua/femv2/presenter/FlowControlPresenter;
.super Ljava/lang/Object;
.source "FlowControlPresenter.java"

# interfaces
.implements Lcom/yanhua/femv2/device/plugin/IPluginCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private isLog:Z

.field private isShutdown:Z

.field private mAfterBusinessFlow:Lcom/yanhua/femv2/device/business/Flow;

.field private mBeforeBusinessFlow:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

.field private mBusinessFlow:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

.field private mContext:Landroid/content/Context;

.field private mDevTcpHelper:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

.field private mDtcs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field

.field private mFlowStub:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

.field private mFunctionUrl:Lcom/yanhua/femv2/device/business/FunctionUrl;

.field private mIsStartBusiness:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mPluginManager:Lcom/yanhua/femv2/device/plugin/PluginManager;

.field private mVoltageTimer:Ljava/util/Timer;

.field private mWebView:Landroid/webkit/WebView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 85
    const-class v0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/webkit/WebView;)V
    .locals 2

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 99
    iput-boolean v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->isShutdown:Z

    .line 105
    iput-boolean v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->isLog:Z

    .line 108
    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    .line 109
    iput-object p2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mWebView:Landroid/webkit/WebView;

    .line 110
    new-instance p1, Lcom/yanhua/femv2/device/plugin/PluginManager;

    iget-object p2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    invoke-direct {p1, p2, p0}, Lcom/yanhua/femv2/device/plugin/PluginManager;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mPluginManager:Lcom/yanhua/femv2/device/plugin/PluginManager;

    .line 111
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mIsStartBusiness:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 112
    new-instance p1, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;-><init>(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mFlowStub:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    .line 113
    new-instance p1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    iget-object p2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mFlowStub:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    invoke-direct {p1, p2, v0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;)V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mBeforeBusinessFlow:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    .line 114
    new-instance p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object p2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mFlowStub:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    invoke-direct {p1, p2, v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;)V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mBusinessFlow:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    .line 115
    new-instance p1, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;

    iget-object p2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mFlowStub:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    invoke-direct {p1, p2, v0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;)V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mAfterBusinessFlow:Lcom/yanhua/femv2/device/business/Flow;

    .line 116
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mDtcs:Ljava/util/ArrayList;

    .line 117
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 118
    new-instance p1, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p2

    iget-object p2, p2, Lcom/yanhua/femv2/device/DeviceManager$Device;->mHost:Ljava/lang/String;

    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mBeforeBusinessFlow:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    const/16 v1, 0x1772

    invoke-direct {p1, p2, v1, v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;-><init>(Ljava/lang/String;ILcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mDevTcpHelper:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/webkit/WebView;Landroid/os/Handler;)V
    .locals 1

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 99
    iput-boolean v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->isShutdown:Z

    .line 105
    iput-boolean v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->isLog:Z

    .line 122
    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    .line 123
    iput-object p2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mWebView:Landroid/webkit/WebView;

    .line 124
    new-instance p1, Lcom/yanhua/femv2/device/plugin/PluginManager;

    iget-object p2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    invoke-direct {p1, p2, p0}, Lcom/yanhua/femv2/device/plugin/PluginManager;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mPluginManager:Lcom/yanhua/femv2/device/plugin/PluginManager;

    .line 125
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mIsStartBusiness:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 126
    new-instance p1, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;-><init>(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mFlowStub:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    .line 127
    new-instance p1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    iget-object p2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mFlowStub:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    invoke-direct {p1, p2, v0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;)V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mBeforeBusinessFlow:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    .line 128
    new-instance p1, Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    iget-object p2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mFlowStub:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    invoke-direct {p1, p2, v0, p3}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mBusinessFlow:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    .line 129
    new-instance p1, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;

    iget-object p2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    iget-object p3, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mFlowStub:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    invoke-direct {p1, p2, p3}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;)V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mAfterBusinessFlow:Lcom/yanhua/femv2/device/business/Flow;

    .line 130
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mDtcs:Ljava/util/ArrayList;

    .line 131
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 132
    new-instance p1, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p2

    iget-object p2, p2, Lcom/yanhua/femv2/device/DeviceManager$Device;->mHost:Ljava/lang/String;

    iget-object p3, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mBeforeBusinessFlow:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    const/16 v0, 0x1772

    invoke-direct {p1, p2, v0, p3}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;-><init>(Ljava/lang/String;ILcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mDevTcpHelper:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    return-void
.end method

.method private LogFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 847
    iget-boolean v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->isLog:Z

    if-eqz v0, :cond_0

    .line 848
    invoke-static {p1, p2, p3}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/presenter/FlowControlPresenter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 84
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspServerDataToJS(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Landroid/content/Context;
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mDevTcpHelper:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/business/Flow;
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mAfterBusinessFlow:Lcom/yanhua/femv2/device/business/Flow;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mIsStartBusiness:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/business/FunctionUrl;
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mFunctionUrl:Lcom/yanhua/femv2/device/business/FunctionUrl;

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/presenter/FlowControlPresenter;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 84
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspServerDataToJS(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/presenter/FlowControlPresenter;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 84
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->processJs2APP(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Landroid/webkit/WebView;
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mWebView:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$500()Ljava/lang/String;
    .locals 1

    .line 84
    sget-object v0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/presenter/FlowControlPresenter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 84
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->LogFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/presenter/FlowControlPresenter;ILjava/lang/String;)V
    .locals 0

    .line 84
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspDeviceDataToJS(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mBeforeBusinessFlow:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    return-object p0
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/business/FlowFemBusiness;
    .locals 0

    .line 84
    iget-object p0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mBusinessFlow:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    return-object p0
.end method

.method private loadUrl(Ljava/lang/String;)V
    .locals 2

    .line 506
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mWebView:Landroid/webkit/WebView;

    new-instance v1, Lcom/yanhua/femv2/presenter/FlowControlPresenter$7;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter$7;-><init>(Lcom/yanhua/femv2/presenter/FlowControlPresenter;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private process1020(Ljava/lang/String;)V
    .locals 11

    const-string v0, "status"

    .line 523
    :try_start_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 524
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 525
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    .line 526
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-lez p1, :cond_3

    .line 527
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result p1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, p1, :cond_0

    .line 529
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 530
    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 532
    :cond_0
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 533
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    const-string v2, "systemName"

    .line 534
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "time"

    .line 535
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    const-string v4, "DTC"

    .line 536
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 538
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v4, :cond_1

    .line 540
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "danwei"

    .line 541
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "name"

    .line 542
    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 543
    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 544
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    const-string v10, "system"

    .line 545
    invoke-virtual {v9, v10, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "code"

    .line 546
    invoke-virtual {v9, v10, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v7, "codedesc"

    .line 547
    invoke-virtual {v9, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 548
    invoke-virtual {v9, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 549
    invoke-virtual {v9}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    .line 550
    iget-object v7, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mDtcs:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2

    .line 551
    iget-object v6, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mDtcs:Ljava/util/ArrayList;

    invoke-virtual {v9}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 558
    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p1

    const-string v0, "process1020"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 559
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mFlowStub:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    const/16 v0, 0x3ef

    iget-object v1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    const v2, 0x7f100003

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {p1, v0, v1, v2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    :cond_3
    return-void
.end method

.method private processJs2APP(ILjava/lang/String;Ljava/lang/String;)V
    .locals 7

    const-string v0, ""

    if-eqz p1, :cond_b

    const/16 v1, 0x3e8

    if-eq p1, v1, :cond_a

    const/16 v1, 0x3fc

    if-eq p1, v1, :cond_9

    const/16 v1, 0xbb9

    if-eq p1, v1, :cond_8

    const/16 v1, 0xbcd

    const/4 v2, 0x0

    const/16 v3, 0x3ef

    if-eq p1, v1, :cond_7

    const/16 v1, 0xbd8

    if-eq p1, v1, :cond_8

    const/16 v1, 0xc25

    if-eq p1, v1, :cond_6

    const/16 v1, 0xf9e

    if-eq p1, v1, :cond_c

    const/16 v1, 0xf9f

    const-string v4, ", \u6570\u636e\uff1a"

    const-string v5, "processJs2APP"

    if-eq p1, v1, :cond_5

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    goto/16 :goto_1

    .line 310
    :pswitch_0
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const/4 p2, 0x1

    const-string p3, "IS_JS_REQ"

    .line 311
    invoke-virtual {p1, p3, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 312
    new-instance p2, Landroid/content/Intent;

    iget-object p3, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    const-class v0, Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-direct {p2, p3, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 313
    invoke-virtual {p2, p1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 314
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    invoke-virtual {p1, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_1

    .line 341
    :pswitch_1
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p2, "filePath"

    .line 342
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string p1, "\\\\"

    .line 343
    sget-object p2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string p1, "/"

    .line 344
    sget-object p2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 345
    sget-object p1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 346
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 348
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 350
    :cond_0
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mBusinessFlow:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->goon(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 268
    :pswitch_2
    sget-object p3, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "209 \u5224\u65ad\u8bbe\u5907\u662f\u5426\u8fde\u63a5\u6210\u529f\uff1a\u6307\u4ee4:"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 269
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p1

    iget-object p1, p1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mHost:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 268
    invoke-direct {p0, p3, v5, p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->LogFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 270
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p1

    iget-object p1, p1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mHost:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 271
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    const p3, 0x7f100570

    invoke-virtual {p2, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2, v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 274
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mIsStartBusiness:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_2

    const/16 p1, 0x3ed

    .line 275
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string p2, "1"

    invoke-virtual {p0, p1, p2, v2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 277
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    invoke-static {p1}, Lcom/yanhua/femv2/net/HostPot;->isWifiApOpen(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 279
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    instance-of p3, p1, Lcom/yanhua/femv2/activity/FlowControl;

    if-eqz p3, :cond_3

    .line 280
    check-cast p1, Lcom/yanhua/femv2/activity/FlowControl;

    new-instance p3, Lcom/yanhua/femv2/presenter/FlowControlPresenter$4;

    invoke-direct {p3, p0, p2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter$4;-><init>(Lcom/yanhua/femv2/presenter/FlowControlPresenter;Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/activity/FlowControl;->showHostPotHintDlg(Ljava/lang/Runnable;)V

    goto/16 :goto_1

    .line 286
    :cond_3
    instance-of p3, p1, Lcom/yanhua/femv2/activity/HexEditorActivity;

    if-eqz p3, :cond_c

    .line 287
    check-cast p1, Lcom/yanhua/femv2/activity/HexEditorActivity;

    new-instance p3, Lcom/yanhua/femv2/presenter/FlowControlPresenter$5;

    invoke-direct {p3, p0, p2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter$5;-><init>(Lcom/yanhua/femv2/presenter/FlowControlPresenter;Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/activity/HexEditorActivity;->showHostPotHintDlg(Ljava/lang/Runnable;)V

    goto/16 :goto_1

    .line 296
    :cond_4
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->exeBissiness(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 301
    :cond_5
    sget-object p2, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "245 JS\u9000\u51fawebview\u754c\u9762\uff1a\u6307\u4ee4:"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 302
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p1

    iget-object p1, p1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mHost:Ljava/lang/String;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 301
    invoke-direct {p0, p2, v5, p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->LogFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 303
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mFlowStub:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    sget-object p2, Lcom/yanhua/femv2/device/business/FlowStep;->FINISH:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V

    goto/16 :goto_1

    .line 356
    :cond_6
    invoke-direct {p0, p2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->sendATMatchingDataHead2Dev(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 363
    :cond_7
    :try_start_1
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p2, "ServerType"

    .line 364
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "DataType"

    .line 365
    invoke-virtual {p1, p3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string v0, "DataPack"

    .line 366
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 367
    invoke-static {p2, p3, p1}, Lcom/yanhua/localserver/YHLocalServer;->getRemoteFileUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 368
    invoke-static {v0}, Lcom/yanhua/femv2/utils/Util;->jsonArrStr2list(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 369
    invoke-static {}, Lcom/yanhua/femv2/support/LocalResManager;->getInstance()Lcom/yanhua/femv2/support/LocalResManager;

    move-result-object v1

    new-instance v4, Lcom/yanhua/femv2/presenter/FlowControlPresenter$6;

    invoke-direct {v4, p0, p2, p3, p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter$6;-><init>(Lcom/yanhua/femv2/presenter/FlowControlPresenter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v0, v4}, Lcom/yanhua/femv2/support/LocalResManager;->checkLocalResource(Ljava/util/List;Lcom/yanhua/femv2/support/LocalResManager$Handler;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 387
    :catch_1
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    const p2, 0x7f100210

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v3, p1, v2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspServerDataToJS(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 398
    :cond_8
    :pswitch_3
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mPluginManager:Lcom/yanhua/femv2/device/plugin/PluginManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/yanhua/femv2/device/plugin/PluginManager;->exec(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_1

    .line 353
    :cond_9
    invoke-direct {p0, p2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->process1020(Ljava/lang/String;)V

    goto :goto_1

    .line 263
    :cond_a
    invoke-virtual {p0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->setStartMessage()V

    .line 265
    invoke-direct {p0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->sendCarVoltage2JS()V

    goto :goto_1

    .line 319
    :cond_b
    :pswitch_4
    :try_start_2
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p2, "helpFileIndex"

    .line 320
    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 322
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "CODEDATA"

    .line 323
    invoke-virtual {p2, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "CODETYPE"

    const-string v1, "0"

    .line 324
    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 326
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "addr"

    .line 327
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "json"

    .line 328
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "callback"

    .line 329
    invoke-virtual {v0, p1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 330
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    const-class p3, Lcom/yanhua/femv2/activity/HelpActivity;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 331
    invoke-virtual {p1, v0}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 332
    iget-object p2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    invoke-virtual {p2, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :cond_c
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0xbd1
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_3
        :pswitch_3
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xbda
        :pswitch_3
        :pswitch_3
        :pswitch_1
        :pswitch_0
        :pswitch_4
    .end packed-switch
.end method

.method private rspDeviceDataToJS(ILjava/lang/String;)V
    .locals 2

    .line 479
    new-instance v0, Lcom/yanhua/femv2/javascript/JavascriptMaker;

    invoke-direct {v0}, Lcom/yanhua/femv2/javascript/JavascriptMaker;-><init>()V

    const-string v1, "jsRecvDeviceData"

    .line 480
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/javascript/JavascriptMaker;->function(Ljava/lang/String;)Lcom/yanhua/femv2/javascript/JavascriptMaker;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/javascript/JavascriptMaker;->parameter(I)Lcom/yanhua/femv2/javascript/JavascriptMaker;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/javascript/JavascriptMaker;->parameter(Ljava/lang/String;)Lcom/yanhua/femv2/javascript/JavascriptMaker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/javascript/JavascriptMaker;->build()Ljava/lang/String;

    move-result-object p1

    .line 481
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method private rspServerDataToJS(ILjava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 492
    new-instance v0, Lcom/yanhua/femv2/javascript/JavascriptMaker;

    invoke-direct {v0}, Lcom/yanhua/femv2/javascript/JavascriptMaker;-><init>()V

    const-string v1, "jsRecvServerData"

    .line 493
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/javascript/JavascriptMaker;->function(Ljava/lang/String;)Lcom/yanhua/femv2/javascript/JavascriptMaker;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/javascript/JavascriptMaker;->parameter(I)Lcom/yanhua/femv2/javascript/JavascriptMaker;

    move-result-object p1

    .line 494
    invoke-virtual {p2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p2

    .line 493
    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/javascript/JavascriptMaker;->parameter(Ljava/lang/String;)Lcom/yanhua/femv2/javascript/JavascriptMaker;

    move-result-object p1

    .line 494
    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/javascript/JavascriptMaker;->parameter(Ljava/lang/String;)Lcom/yanhua/femv2/javascript/JavascriptMaker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/javascript/JavascriptMaker;->build()Ljava/lang/String;

    move-result-object p1

    .line 495
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method private rspServerDataToJS(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 499
    new-instance v0, Lcom/yanhua/femv2/javascript/JavascriptMaker;

    invoke-direct {v0}, Lcom/yanhua/femv2/javascript/JavascriptMaker;-><init>()V

    const-string v1, "jsRecvServerData"

    .line 500
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/javascript/JavascriptMaker;->function(Ljava/lang/String;)Lcom/yanhua/femv2/javascript/JavascriptMaker;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/javascript/JavascriptMaker;->parameter(Ljava/lang/String;)Lcom/yanhua/femv2/javascript/JavascriptMaker;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/javascript/JavascriptMaker;->parameter(Ljava/lang/String;)Lcom/yanhua/femv2/javascript/JavascriptMaker;

    move-result-object p1

    .line 501
    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/javascript/JavascriptMaker;->parameter(Ljava/lang/String;)Lcom/yanhua/femv2/javascript/JavascriptMaker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/javascript/JavascriptMaker;->build()Ljava/lang/String;

    move-result-object p1

    .line 502
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method private sendATMatchingDataHead2Dev(Ljava/lang/String;)V
    .locals 14

    const-string v0, ""

    const/16 v1, 0x3ef

    .line 570
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "fileName"

    .line 571
    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v3, "businessId"

    .line 572
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    int-to-byte v3, v3

    const-string v4, "processId"

    .line 573
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    int-to-byte v2, v2

    .line 574
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 575
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 577
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p1

    .line 578
    invoke-virtual {p1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v5, "-"

    invoke-virtual {p1, v5, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 579
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5(Ljava/lang/String;)[B

    move-result-object p1

    .line 580
    iget-object v5, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mBusinessFlow:Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    invoke-virtual {v5}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->getDeviceFileWriter()Lcom/yanhua/femv2/device/business/DeviceFileWriter;

    move-result-object v5

    .line 581
    iput-object p1, v5, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->md5:[B

    .line 582
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v6

    long-to-int v7, v6

    invoke-static {v7}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v6

    iput-object v6, v5, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    .line 583
    invoke-static {v4}, Lcom/yanhua/femv2/utils/FileUtils;->getFileByte(Ljava/io/File;)[B

    move-result-object v6

    .line 584
    iget-object v7, v5, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    invoke-virtual {v7, v6}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 585
    iget-object v7, v5, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileData:Ljava/nio/ByteBuffer;

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 586
    array-length v7, v6

    int-to-long v9, v7

    iput-wide v9, v5, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->mFileSize:J

    const/16 v7, 0x20

    new-array v9, v7, [B

    .line 588
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v10, "UTF-8"

    invoke-virtual {v4, v10}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v4

    .line 590
    array-length v10, v4

    sub-int/2addr v10, v7

    invoke-static {v8, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    array-length v11, v4

    .line 591
    invoke-static {v11, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 590
    invoke-static {v4, v8, v9, v10, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 592
    iput-object v9, v5, Lcom/yanhua/femv2/device/business/DeviceFileWriter;->bFileName:[B

    const/4 v4, 0x2

    new-array v5, v4, [B

    const/16 v7, 0x31

    aput-byte v7, v5, v8

    const/16 v7, 0x9

    const/4 v10, 0x1

    aput-byte v7, v5, v10

    const/16 v7, 0x3a

    const/16 v11, 0x3f

    .line 595
    invoke-static {v11}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v11

    new-array v12, v4, [B

    aput-byte v8, v12, v8

    aput-byte v8, v12, v10

    new-array v13, v4, [B

    aput-byte v8, v13, v8

    aput-byte v8, v13, v10

    .line 598
    invoke-virtual {v11, v5}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    int-to-short v3, v7

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 599
    invoke-virtual {v2, v9}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v2

    array-length v3, v6

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v12}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1, v13}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 600
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mDevTcpHelper:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    const/16 v2, -0x40

    invoke-virtual {v11}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V

    goto :goto_0

    .line 602
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mFlowStub:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    iget-object v2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    const v3, 0x7f100172

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2, v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 605
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 606
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mFlowStub:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    iget-object v2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    const v3, 0x7f10016d

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2, v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private sendCarVoltage2JS()V
    .locals 2

    .line 819
    invoke-static {}, Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;->getInstance()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/presenter/FlowControlPresenter$8;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter$8;-><init>(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private unregister()V
    .locals 3

    .line 795
    sget-object v0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->TAG:Ljava/lang/String;

    const-string v1, "unregister"

    const-string v2, "\u89e3\u9664\u6ce8\u518c\u603b\u7ebf"

    invoke-direct {p0, v0, v1, v2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->LogFile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 796
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public exeBissiness(Ljava/lang/String;)V
    .locals 4

    .line 407
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mIsStartBusiness:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 408
    new-instance v0, Lcom/yanhua/femv2/device/business/FunctionUrl;

    invoke-direct {v0, p1}, Lcom/yanhua/femv2/device/business/FunctionUrl;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mFunctionUrl:Lcom/yanhua/femv2/device/business/FunctionUrl;

    const/16 p1, 0x3e9

    .line 409
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    new-array v1, v1, [Ljava/lang/Object;

    .line 410
    invoke-static {v0}, Lcom/yanhua/femv2/net/ServerConf;->getServerName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const v2, 0x7f1005e5

    .line 409
    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 411
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    const v3, 0x7f1005df

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "3.0.106"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0, v1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 413
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mDevTcpHelper:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    if-nez p1, :cond_0

    .line 414
    new-instance p1, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mHost:Ljava/lang/String;

    const/16 v1, 0x1772

    iget-object v2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mBeforeBusinessFlow:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    invoke-direct {p1, v0, v1, v2}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;-><init>(Ljava/lang/String;ILcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V

    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mDevTcpHelper:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    .line 416
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mDevTcpHelper:Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mBeforeBusinessFlow:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->setListener(Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V

    .line 417
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mBeforeBusinessFlow:Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->start()V

    return-void
.end method

.method public getFlowStub()Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mFlowStub:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    return-object v0
.end method

.method public onMainThread(Lcom/yanhua/femv2/device/mode/Request2Js;)V
    .locals 4
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "No subscribers"

    const-string v1, "onMainThread():request2Js-->\u66f4\u65b0\u7535\u538b\u53ca\u56fe\u6807"

    .line 425
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 426
    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/Request2Js;->getAction()I

    move-result p1

    const/16 v0, 0x3ed

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    .line 427
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v0, "1"

    invoke-virtual {p0, p1, v0, v1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 429
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/16 p1, 0x3f6

    .line 430
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getNetWorkConnectIcon()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0, v1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    .line 433
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p1

    iget-boolean p1, p1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    const-string v0, "V"

    const/16 v2, 0x3f5

    if-nez p1, :cond_2

    .line 434
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 437
    :cond_2
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p1

    iget-object p1, p1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mVoltage:Ljava/lang/String;

    const-string v3, "-"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 438
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v3

    iget-object v3, v3, Lcom/yanhua/femv2/device/DeviceManager$Device;->mVoltage:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0, v1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public onMainThread(Lcom/yanhua/femv2/javascript/JSReques2APP;)V
    .locals 6
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 205
    :cond_0
    invoke-virtual {p1}, Lcom/yanhua/femv2/javascript/JSReques2APP;->getAction()I

    move-result v0

    .line 206
    invoke-virtual {p1}, Lcom/yanhua/femv2/javascript/JSReques2APP;->getReq()Ljava/lang/String;

    move-result-object v1

    .line 207
    invoke-virtual {p1}, Lcom/yanhua/femv2/javascript/JSReques2APP;->getCallbackId()Ljava/lang/String;

    move-result-object p1

    const/16 v2, 0xbd3

    if-ne v0, v2, :cond_5

    .line 211
    sget v2, Lcom/yanhua/femv2/acdp2tcp/ConstDefine;->LOAD_DEV_STATUE:I

    if-eqz v2, :cond_4

    sget v2, Lcom/yanhua/femv2/acdp2tcp/ConstDefine;->LOAD_DEV_STATUE:I

    const/4 v3, 0x4

    if-ne v2, v3, :cond_1

    goto :goto_0

    .line 214
    :cond_1
    sget v2, Lcom/yanhua/femv2/acdp2tcp/ConstDefine;->LOAD_DEV_STATUE:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_2

    .line 215
    invoke-static {}, Lcom/yanhua/femv2/utils/DialogUtils;->getInstance()Lcom/yanhua/femv2/utils/DialogUtils;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    const v4, 0x7f10052c

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/yanhua/femv2/presenter/FlowControlPresenter$2;

    invoke-direct {v5, p0, v0, v1, p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter$2;-><init>(Lcom/yanhua/femv2/presenter/FlowControlPresenter;ILjava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-virtual {v2, v3, v4, v5, p1}, Lcom/yanhua/femv2/utils/DialogUtils;->showTip(Landroid/content/Context;Ljava/lang/String;Lcom/yanhua/femv2/utils/DialogUtils$CallBack;Z)V

    goto :goto_1

    .line 229
    :cond_2
    sget v2, Lcom/yanhua/femv2/acdp2tcp/ConstDefine;->LOAD_DEV_STATUE:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_3

    .line 231
    invoke-direct {p0, v0, v1, p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->processJs2APP(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 233
    :cond_3
    sget p1, Lcom/yanhua/femv2/acdp2tcp/ConstDefine;->LOAD_DEV_STATUE:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_6

    .line 234
    invoke-static {}, Lcom/yanhua/femv2/utils/DialogUtils;->getInstance()Lcom/yanhua/femv2/utils/DialogUtils;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    const v1, 0x7f100516

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/presenter/FlowControlPresenter$3;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter$3;-><init>(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)V

    invoke-virtual {p1, v0, v1, v2}, Lcom/yanhua/femv2/utils/DialogUtils;->showTip(Landroid/content/Context;Ljava/lang/String;Lcom/yanhua/femv2/utils/DialogUtils$CallBack;)V

    goto :goto_1

    .line 212
    :cond_4
    :goto_0
    invoke-direct {p0, v0, v1, p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->processJs2APP(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 248
    :cond_5
    invoke-direct {p0, v0, v1, p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->processJs2APP(ILjava/lang/String;Ljava/lang/String;)V

    :cond_6
    :goto_1
    return-void
.end method

.method public onMainThread(Lcom/yanhua/femv2/javascript/JSReques2Server;)V
    .locals 5
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 152
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/yanhua/femv2/acdp2tcp/Controller;->isExecutionOfBusiness:Z

    .line 153
    invoke-virtual {p1}, Lcom/yanhua/femv2/javascript/JSReques2Server;->getAction()I

    move-result v0

    .line 154
    invoke-virtual {p1}, Lcom/yanhua/femv2/javascript/JSReques2Server;->getReq()Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0xbcd

    if-ne v1, v0, :cond_2

    .line 157
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v2

    const/16 v3, 0x15

    if-eq v2, v3, :cond_1

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v2

    invoke-virtual {v2}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v2

    const/16 v3, 0x16

    if-ne v2, v3, :cond_2

    :cond_1
    const-string v2, "ANTISTEEL_CTYPE"

    const-string v3, "ANTISTEEL_CTYPE2"

    .line 158
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    :cond_2
    if-ne v1, v0, :cond_3

    .line 164
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "ServerType"

    .line 165
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "DataType"

    .line 166
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "DataPack"

    .line 167
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 168
    invoke-static {p1, v1, v0}, Lcom/yanhua/localserver/YHLocalServer;->getRemoteFileUrl(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 169
    invoke-static {v2}, Lcom/yanhua/femv2/utils/Util;->jsonArrStr2list(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    const-string v3, "CCDP_Web"

    invoke-static {v2, v3}, Lcom/yanhua/femv2/utils/Util;->resPathFull2relation(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 171
    invoke-static {}, Lcom/yanhua/femv2/support/LocalResManager;->getInstance()Lcom/yanhua/femv2/support/LocalResManager;

    move-result-object v3

    new-instance v4, Lcom/yanhua/femv2/presenter/FlowControlPresenter$1;

    invoke-direct {v4, p0, p1, v1, v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter$1;-><init>(Lcom/yanhua/femv2/presenter/FlowControlPresenter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v2, v4}, Lcom/yanhua/femv2/support/LocalResManager;->checkLocalResource(Ljava/util/List;Lcom/yanhua/femv2/support/LocalResManager$Handler;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/16 p1, 0x3ef

    .line 190
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    const v1, 0x7f100210

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspServerDataToJS(ILjava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-string v0, "V"

    .line 451
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    const/16 v0, 0x3ef

    .line 454
    move-object v1, p1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 456
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "rsp:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", extra:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/orhanobut/logger/Logger;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 458
    :cond_0
    new-instance v0, Lcom/yanhua/femv2/javascript/JavascriptMaker;

    invoke-direct {v0}, Lcom/yanhua/femv2/javascript/JavascriptMaker;-><init>()V

    .line 460
    instance-of v1, p1, Ljava/lang/Integer;

    if-eqz v1, :cond_1

    .line 461
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 462
    :cond_1
    instance-of v1, p1, Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 463
    check-cast p1, Ljava/lang/String;

    :goto_0
    const-string v1, "jsRecvAppData"

    .line 467
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/javascript/JavascriptMaker;->function(Ljava/lang/String;)Lcom/yanhua/femv2/javascript/JavascriptMaker;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/javascript/JavascriptMaker;->parameter(Ljava/lang/String;)Lcom/yanhua/femv2/javascript/JavascriptMaker;

    move-result-object p1

    .line 468
    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/javascript/JavascriptMaker;->parameter(Ljava/lang/String;)Lcom/yanhua/femv2/javascript/JavascriptMaker;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/javascript/JavascriptMaker;->parameter(Ljava/lang/String;)Lcom/yanhua/femv2/javascript/JavascriptMaker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/javascript/JavascriptMaker;->build()Ljava/lang/String;

    move-result-object p1

    .line 469
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->loadUrl(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public sendToUI(ILjava/lang/Object;)V
    .locals 2

    .line 646
    check-cast p2, Landroid/os/Bundle;

    .line 647
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v0, "stringJson"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "callbackId"

    invoke-virtual {p2, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, v0, p2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public sendToUI(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 2

    .line 652
    check-cast p2, Landroid/os/Bundle;

    const-string v0, "stringJson"

    .line 653
    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "callbackId"

    invoke-virtual {p2, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, v0, p2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspServerDataToJS(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setStartMessage()V
    .locals 12

    .line 615
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    const/4 v1, 0x0

    const-string v2, "ScreenInfo"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-wide/16 v2, -0x1

    const-string v4, "x"

    .line 616
    invoke-interface {v0, v4, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    const-string v6, "y"

    .line 617
    invoke-interface {v0, v6, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 618
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u8bfb\u53d6\u5c4f\u5e55X:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "js-1000"

    invoke-static {v9, v8}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 619
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u8bfb\u53d6\u5c4f\u5e55Y:"

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v9, v8}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const-string v8, "diagonal"

    .line 620
    invoke-interface {v0, v8, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    .line 622
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    const-string v8, "window"

    invoke-virtual {v0, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 623
    new-instance v8, Landroid/util/DisplayMetrics;

    invoke-direct {v8}, Landroid/util/DisplayMetrics;-><init>()V

    .line 624
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0, v8}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 625
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v9, 0x7f070168

    invoke-virtual {v0, v9}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    iget v8, v8, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v0, v8

    .line 626
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 628
    :try_start_0
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9}, Lorg/json/JSONObject;-><init>()V

    const-string v10, "screenSize"

    .line 629
    invoke-virtual {v9, v10, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v2, "headHeight"

    float-to-double v10, v0

    .line 630
    invoke-virtual {v9, v2, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v0, "footHeight"

    .line 631
    invoke-virtual {v9, v0, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v0, "windowsX"

    .line 632
    invoke-virtual {v9, v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "windowsY"

    .line 633
    invoke-virtual {v9, v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "screenInfo"

    .line 634
    invoke-virtual {v8, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "serverHost"

    .line 635
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getServerHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "businessRole"

    .line 636
    invoke-virtual {v8, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 638
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 639
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mFlowStub:Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    const/16 v1, 0x3ef

    iget-object v2, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->mContext:Landroid/content/Context;

    const v3, 0x7f1001f6

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v0, v1, v2, v3}, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    :goto_0
    const/16 v0, 0x3e8

    .line 641
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v8}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public shutdown()V
    .locals 1

    .line 136
    iget-boolean v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->isShutdown:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 137
    iput-boolean v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->isShutdown:Z

    .line 138
    invoke-direct {p0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->unregister()V

    :cond_0
    return-void
.end method
