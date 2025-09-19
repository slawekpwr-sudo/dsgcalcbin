.class public Lcom/yanhua/femv2/activity/tech/LoginActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "LoginActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field public static final LOGIN_EVENT_LOGIN:Ljava/lang/String; = "user_login_event"

.field public static final LOGIN_EVENT_LOGOUT:Ljava/lang/String; = "user_logout_event"

.field public static final LOGIN_TYPE_TOKEN:I = 0x2

.field public static final LOGIN_TYPE_USER_CODE:I = 0x1

.field public static final LOGIN_TYPE_USER_PSW:I = 0x3

.field public static LOGIN_USERID:I = -0x1

.field public static final REQ_FORGET_PWD_ACTIVITY:I = 0x64


# instance fields
.field action:Ljava/lang/String;

.field private currentFocusView:Landroid/view/View;

.field eyeImg:Landroid/widget/ImageView;

.field forgetPswTv:Landroid/widget/TextView;

.field getvcodeBtn:Landroid/widget/Button;

.field private isFirstIn:Z

.field private isNotify:Z

.field isPasswordShown:Z

.field private isWaitingRong:Z

.field private loginHistoryInfoArray:Lorg/json/JSONArray;

.field private final loginLock:Ljava/lang/Object;

.field loginType:I

.field private mContext:Landroid/content/Context;

.field mTimer:Landroid/os/CountDownTimer;

.field mode:Ljava/lang/String;

.field phoneNumberEt:Landroid/widget/AutoCompleteTextView;

.field pswEt:Landroid/widget/EditText;

.field pswTv:Landroid/widget/TextView;

.field redirect_url:Ljava/lang/String;

.field registerTv:Landroid/widget/TextView;

.field private rongConnectState:Landroid/content/BroadcastReceiver;

.field showConfirm:Ljava/lang/String;

.field private stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

.field private url:Ljava/lang/String;

.field vCodeTv:Landroid/widget/TextView;

.field zoneTextView:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 71
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    const/4 v0, 0x3

    .line 101
    iput v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginType:I

    const/4 v0, 0x0

    .line 103
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->isPasswordShown:Z

    .line 104
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->isFirstIn:Z

    .line 108
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->isWaitingRong:Z

    .line 109
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginLock:Ljava/lang/Object;

    .line 110
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->isNotify:Z

    const-string v0, ""

    .line 112
    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->url:Ljava/lang/String;

    .line 113
    new-instance v1, Lcom/yanhua/femv2/activity/tech/LoginActivity$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity$1;-><init>(Lcom/yanhua/femv2/activity/tech/LoginActivity;)V

    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->rongConnectState:Landroid/content/BroadcastReceiver;

    .line 693
    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->action:Ljava/lang/String;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->redirect_url:Ljava/lang/String;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->mode:Ljava/lang/String;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->showConfirm:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/tech/LoginActivity;)Z
    .locals 0

    .line 71
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->isWaitingRong:Z

    return p0
.end method

.method static synthetic access$002(Lcom/yanhua/femv2/activity/tech/LoginActivity;Z)Z
    .locals 0

    .line 71
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->isWaitingRong:Z

    return p1
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/tech/LoginActivity;)Z
    .locals 0

    .line 71
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->isNotify:Z

    return p0
.end method

.method static synthetic access$102(Lcom/yanhua/femv2/activity/tech/LoginActivity;Z)Z
    .locals 0

    .line 71
    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->isNotify:Z

    return p1
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/tech/LoginActivity;)Ljava/lang/Object;
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/tech/LoginActivity;)Lorg/json/JSONArray;
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginHistoryInfoArray:Lorg/json/JSONArray;

    return-object p0
.end method

.method static synthetic access$302(Lcom/yanhua/femv2/activity/tech/LoginActivity;Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginHistoryInfoArray:Lorg/json/JSONArray;

    return-object p1
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/activity/tech/LoginActivity;Lorg/json/JSONObject;)V
    .locals 0

    .line 71
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->setDefLoginInfo(Lorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$502(Lcom/yanhua/femv2/activity/tech/LoginActivity;Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->currentFocusView:Landroid/view/View;

    return-object p1
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/activity/tech/LoginActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 71
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getZoneFromAccount(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/activity/tech/LoginActivity;)V
    .locals 0

    .line 71
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->dismissProcessState()V

    return-void
.end method

.method static synthetic access$800(Lcom/yanhua/femv2/activity/tech/LoginActivity;Ljava/lang/String;)V
    .locals 0

    .line 71
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->dealwithlogin(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/activity/tech/LoginActivity;)Landroid/content/Context;
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method public static afterLoginProcess(Landroid/content/Context;Lorg/json/JSONObject;)V
    .locals 2

    .line 592
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/LoginActivity$9;

    invoke-direct {v1, p1, p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity$9;-><init>(Lorg/json/JSONObject;Landroid/content/Context;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private cutDowm()V
    .locals 7

    .line 638
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->mTimer:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_0

    .line 639
    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    const/4 v0, 0x0

    .line 640
    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->mTimer:Landroid/os/CountDownTimer;

    .line 642
    :cond_0
    new-instance v0, Lcom/yanhua/femv2/activity/tech/LoginActivity$10;

    const-wide/32 v3, 0xea60

    const-wide/16 v5, 0x3e8

    move-object v1, v0

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/yanhua/femv2/activity/tech/LoginActivity$10;-><init>(Lcom/yanhua/femv2/activity/tech/LoginActivity;JJ)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->mTimer:Landroid/os/CountDownTimer;

    .line 659
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->mTimer:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    return-void
.end method

.method private dealwithlogin(Ljava/lang/String;)V
    .locals 2

    const-string v0, "web_open_action_auth"

    .line 735
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 736
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object p1

    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/LoginActivity$11;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity$11;-><init>(Lcom/yanhua/femv2/activity/tech/LoginActivity;)V

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/rong_yun_server/RongYunServer;->getUserOpenid(ILcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    :cond_0
    return-void
.end method

.method private dealwithurl(Ljava/lang/String;)V
    .locals 7

    :try_start_0
    const-string v0, "&"

    .line 710
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 712
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_2

    .line 713
    aget-object v2, p1, v1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v3, 0x1

    if-le v2, v3, :cond_1

    const-string v2, "="

    if-nez v1, :cond_0

    .line 715
    :try_start_1
    aget-object v4, p1, v1

    aget-object v5, p1, v1

    const-string v6, "?"

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    add-int/2addr v5, v3

    aget-object v6, p1, v1

    invoke-virtual {v6, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 716
    aget-object v5, p1, v1

    aget-object v6, p1, v1

    invoke-virtual {v6, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    add-int/2addr v2, v3

    invoke-virtual {v5, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 718
    :cond_0
    aget-object v4, p1, v1

    aget-object v5, p1, v1

    invoke-virtual {v5, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v0, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 719
    aget-object v5, p1, v1

    aget-object v6, p1, v1

    invoke-virtual {v6, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    add-int/2addr v2, v3

    invoke-virtual {v5, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-static {v2, v3}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 721
    :goto_1
    invoke-direct {p0, v4, v2}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->setParameterValue(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 724
    :cond_2
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isLogin()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 725
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->action:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->dealwithlogin(Ljava/lang/String;)V

    goto :goto_2

    .line 727
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f10013d

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 730
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-void
.end method

.method private dismissProcessState()V
    .locals 1

    .line 685
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 686
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->dismiss()V

    :cond_0
    return-void
.end method

.method private getDataForEditAccountDropDown()[Ljava/lang/String;
    .locals 10

    const-string v0, "zone"

    .line 362
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginHistoryInfoArray:Lorg/json/JSONArray;

    if-nez v1, :cond_0

    .line 363
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getLoginInfoList()Lorg/json/JSONArray;

    move-result-object v1

    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginHistoryInfoArray:Lorg/json/JSONArray;

    .line 364
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginHistoryInfoArray:Lorg/json/JSONArray;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    :goto_0
    new-array v1, v1, [Ljava/lang/String;

    .line 365
    array-length v3, v1

    const/4 v4, 0x1

    if-ge v3, v4, :cond_2

    return-object v1

    :cond_2
    const/4 v3, 0x0

    .line 367
    :goto_1
    iget-object v5, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginHistoryInfoArray:Lorg/json/JSONArray;

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v3, v5, :cond_4

    .line 369
    :try_start_0
    iget-object v5, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginHistoryInfoArray:Lorg/json/JSONArray;

    invoke-virtual {v5, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 370
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v7, "account"

    const/4 v8, 0x2

    if-ge v6, v4, :cond_3

    .line 371
    :try_start_1
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    const-string v9, "%s(%s)"

    new-array v8, v8, [Ljava/lang/Object;

    .line 372
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v8, v2

    const v5, 0x7f100111

    invoke-virtual {p0, v5}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v8, v4

    .line 371
    invoke-static {v6, v9, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v3

    goto :goto_2

    .line 374
    :cond_3
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    const-string v9, "%s(+%d)"

    new-array v8, v8, [Ljava/lang/Object;

    .line 375
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v8, v2

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v8, v4

    .line 374
    invoke-static {v6, v9, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v3
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception v5

    .line 377
    invoke-virtual {v5}, Lorg/json/JSONException;->printStackTrace()V

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_4
    return-object v1
.end method

.method private getZoneFromAccount(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    const-string v0, "zone"

    .line 384
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginHistoryInfoArray:Lorg/json/JSONArray;

    if-nez v1, :cond_0

    .line 385
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getLoginInfoList()Lorg/json/JSONArray;

    move-result-object v1

    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginHistoryInfoArray:Lorg/json/JSONArray;

    .line 386
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginHistoryInfoArray:Lorg/json/JSONArray;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return-object v2

    :cond_1
    const/4 v1, 0x0

    const/4 v3, 0x0

    .line 388
    :goto_0
    iget-object v4, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginHistoryInfoArray:Lorg/json/JSONArray;

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_4

    .line 390
    :try_start_0
    iget-object v4, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginHistoryInfoArray:Lorg/json/JSONArray;

    invoke-virtual {v4, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "account"

    .line 391
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 392
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    const/4 v6, 0x1

    if-ge v5, v6, :cond_2

    const v4, 0x7f100111

    .line 393
    invoke-virtual {p0, v4}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 395
    :cond_2
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    const-string v7, "+%d"

    new-array v6, v6, [Ljava/lang/Object;

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v6, v1

    invoke-static {v5, v7, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception v4

    .line 398
    invoke-virtual {v4}, Lorg/json/JSONException;->printStackTrace()V

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    return-object v2
.end method

.method private hiddenSoftKeyBoard()V
    .locals 3

    :try_start_0
    const-string v0, "input_method"

    .line 285
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_0

    .line 286
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->currentFocusView:Landroid/view/View;

    if-eqz v1, :cond_0

    .line 287
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->currentFocusView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->clearFocus()V

    .line 288
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->currentFocusView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 291
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private initView()V
    .locals 3

    .line 234
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->registerTv:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 235
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->forgetPswTv:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090017

    .line 236
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 237
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->zoneTextView:Landroid/widget/TextView;

    const v1, 0x7f100111

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 238
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->phoneNumberEt:Landroid/widget/AutoCompleteTextView;

    new-instance v1, Lcom/yanhua/femv2/activity/tech/LoginActivity$3;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity$3;-><init>(Lcom/yanhua/femv2/activity/tech/LoginActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/AutoCompleteTextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 245
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->phoneNumberEt:Landroid/widget/AutoCompleteTextView;

    new-instance v1, Lcom/yanhua/femv2/activity/tech/LoginActivity$4;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity$4;-><init>(Lcom/yanhua/femv2/activity/tech/LoginActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/AutoCompleteTextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 269
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->pswEt:Landroid/widget/EditText;

    new-instance v1, Lcom/yanhua/femv2/activity/tech/LoginActivity$5;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity$5;-><init>(Lcom/yanhua/femv2/activity/tech/LoginActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 277
    new-instance v0, Landroid/widget/ArrayAdapter;

    .line 279
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getDataForEditAccountDropDown()[Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f0c00c7

    invoke-direct {v0, p0, v2, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 280
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->phoneNumberEt:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {v1, v0}, Landroid/widget/AutoCompleteTextView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method private loadLoginHistoryInfo()V
    .locals 2

    .line 177
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/LoginActivity$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity$2;-><init>(Lcom/yanhua/femv2/activity/tech/LoginActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private proAccountDropDown()V
    .locals 13

    const-string v0, "zone"

    .line 319
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginHistoryInfoArray:Lorg/json/JSONArray;

    if-nez v1, :cond_0

    .line 320
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getLoginInfoList()Lorg/json/JSONArray;

    move-result-object v1

    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginHistoryInfoArray:Lorg/json/JSONArray;

    .line 321
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginHistoryInfoArray:Lorg/json/JSONArray;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_3

    .line 322
    new-instance v1, Lcom/yanhua/femv2/support/MyPopupMenuView;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/support/MyPopupMenuView;-><init>(Landroid/content/Context;)V

    const/high16 v2, 0x41a00000    # 20.0f

    .line 323
    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setOptionMenuTextSize(F)V

    .line 324
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 325
    :goto_0
    iget-object v5, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginHistoryInfoArray:Lorg/json/JSONArray;

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/4 v6, 0x1

    if-ge v4, v5, :cond_2

    .line 327
    :try_start_0
    iget-object v5, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginHistoryInfoArray:Lorg/json/JSONArray;

    invoke-virtual {v5, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 328
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v8, "account"

    const/4 v9, 0x2

    if-ge v7, v6, :cond_1

    .line 329
    :try_start_1
    new-instance v7, Lme/kareluo/ui/OptionMenu;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v10

    const-string v11, "%-5s %s"

    new-array v9, v9, [Ljava/lang/Object;

    const v12, 0x7f100111

    .line 330
    invoke-virtual {p0, v12}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v9, v3

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v9, v6

    .line 329
    invoke-static {v10, v11, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v7, v5}, Lme/kareluo/ui/OptionMenu;-><init>(Ljava/lang/CharSequence;)V

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 332
    :cond_1
    new-instance v7, Lme/kareluo/ui/OptionMenu;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v10

    const-string v11, "+%-5d %s"

    new-array v9, v9, [Ljava/lang/Object;

    .line 333
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    aput-object v12, v9, v3

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v9, v6

    .line 332
    invoke-static {v10, v11, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v7, v5}, Lme/kareluo/ui/OptionMenu;-><init>(Ljava/lang/CharSequence;)V

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v5

    .line 335
    invoke-virtual {v5}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 338
    :cond_2
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_4

    .line 339
    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setMenuItems(Ljava/util/List;)V

    .line 340
    invoke-virtual {v1, v6}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setOrientation(I)V

    const v0, 0x7f090017

    .line 341
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/support/MyPopupMenuView;->show(Landroid/view/View;)V

    .line 342
    new-instance v0, Lcom/yanhua/femv2/activity/tech/LoginActivity$6;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity$6;-><init>(Lcom/yanhua/femv2/activity/tech/LoginActivity;)V

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/support/MyPopupMenuView;->setOnMenuClickListener(Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;)V

    goto :goto_2

    :cond_3
    const v0, 0x7f10024c

    .line 358
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :cond_4
    :goto_2
    return-void
.end method

.method private setDefLoginInfo(Lorg/json/JSONObject;)V
    .locals 8

    const-string v0, "type"

    const-string v1, "password"

    const-string v2, "zone"

    .line 209
    :try_start_0
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x1

    if-ge v3, v4, :cond_0

    .line 210
    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->zoneTextView:Landroid/widget/TextView;

    const v3, 0x7f100111

    invoke-virtual {p0, v3}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 212
    :cond_0
    iget-object v3, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->zoneTextView:Landroid/widget/TextView;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    const-string v6, "+%d"

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v7, 0x0

    .line 213
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v4, v7

    .line 212
    invoke-static {v5, v6, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 214
    :goto_0
    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->phoneNumberEt:Landroid/widget/AutoCompleteTextView;

    const-string v3, "account"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/AutoCompleteTextView;->setText(Ljava/lang/CharSequence;)V

    .line 215
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 216
    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->pswEt:Landroid/widget/EditText;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 217
    :cond_1
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 218
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginType:I

    const/4 p1, 0x3

    .line 219
    iget v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginType:I

    const/4 v1, 0x0

    if-ne p1, v0, :cond_2

    .line 220
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->onClickPsw(Landroid/view/View;)V

    goto :goto_1

    .line 222
    :cond_2
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->onClickVCode(Landroid/view/View;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 225
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_3
    :goto_1
    return-void
.end method

.method private setParameterValue(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "action"

    .line 697
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 698
    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->action:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, "redirect_url"

    .line 699
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 700
    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->redirect_url:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string v0, "mode"

    .line 701
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 702
    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->mode:Ljava/lang/String;

    goto :goto_0

    :cond_2
    const-string v0, "showConfirm"

    .line 703
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 704
    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->showConfirm:Ljava/lang/String;

    :cond_3
    :goto_0
    return-void
.end method

.method private showProcessState(Ljava/lang/String;)V
    .locals 1

    .line 677
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-nez v0, :cond_0

    .line 678
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 680
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 681
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result p1

    if-nez p1, :cond_1

    .line 682
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->show()V

    :cond_1
    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 690
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public getAccount()Ljava/lang/String;
    .locals 1

    .line 578
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->phoneNumberEt:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {v0}, Landroid/widget/AutoCompleteTextView;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLoginType()I
    .locals 1

    .line 585
    iget v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginType:I

    return v0
.end method

.method public getPassword()Ljava/lang/String;
    .locals 1

    .line 582
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->pswEt:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getZone()I
    .locals 1

    .line 574
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->zoneTextView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    const/4 v0, -0x1

    const/16 v1, 0x23

    if-ne v1, p1, :cond_1

    if-ne v0, p2, :cond_1

    if-eqz p3, :cond_1

    const-string p1, "country_zone_ret_key"

    .line 406
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;

    if-eqz p1, :cond_0

    .line 408
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->zoneTextView:Landroid/widget/TextView;

    sget-object p3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/CountryZoneInfo;->getCountryNo()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    const-string p1, "+%s"

    invoke-static {p3, p1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void

    :cond_1
    const/16 v1, 0x64

    if-ne v1, p1, :cond_3

    if-ne v0, p2, :cond_3

    if-eqz p3, :cond_3

    .line 412
    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 413
    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "user_name"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 414
    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p2

    const-string p3, "zone_code"

    invoke-virtual {p2, p3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 415
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_2

    .line 416
    iget-object p3, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->phoneNumberEt:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {p3, p1}, Landroid/widget/AutoCompleteTextView;->setText(Ljava/lang/CharSequence;)V

    .line 417
    :cond_2
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 418
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->zoneTextView:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 298
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    .line 309
    :sswitch_0
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->onCountyZone(Landroid/view/View;)V

    goto :goto_0

    .line 300
    :sswitch_1
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 301
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->isFirstIn:Z

    const-string v1, "FIRST_IN"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 302
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 305
    :sswitch_2
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v0, 0x64

    .line 306
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 312
    :sswitch_3
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->proAccountDropDown()V

    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f090017 -> :sswitch_3
        0x7f090177 -> :sswitch_2
        0x7f0903d0 -> :sswitch_1
        0x7f090526 -> :sswitch_0
    .end sparse-switch
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 230
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->finish()V

    return-void
.end method

.method public onClickGetVCode(Landroid/view/View;)V
    .locals 2

    .line 465
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->phoneNumberEt:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {p1}, Landroid/widget/AutoCompleteTextView;->getText()Landroid/text/Editable;

    move-result-object p1

    .line 466
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const p1, 0x7f1001f0

    .line 467
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 475
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x6

    if-ge v0, v1, :cond_1

    const p1, 0x7f10026c

    .line 476
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 479
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getvcodeBtn:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 480
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->cutDowm()V

    .line 481
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/yanhua/femv2/activity/tech/LoginActivity$7;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity$7;-><init>(Lcom/yanhua/femv2/activity/tech/LoginActivity;)V

    invoke-virtual {v0, p1, v1}, Lcom/yanhua/rong_yun_server/RongYunServer;->getLoginCaptcha(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public onClickLogin(Landroid/view/View;)V
    .locals 4

    .line 494
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->phoneNumberEt:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {p1}, Landroid/widget/AutoCompleteTextView;->getText()Landroid/text/Editable;

    move-result-object p1

    .line 495
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->pswEt:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 496
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const p1, 0x7f1001f0

    .line 497
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 500
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "[A-Za-z0-9]+"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const p1, 0x7f10026c

    .line 502
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 505
    :cond_1
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x3

    if-eqz v1, :cond_4

    .line 506
    iget p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginType:I

    if-ne p1, v2, :cond_2

    const p1, 0x7f100222

    .line 507
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const/4 v0, 0x2

    if-ne p1, v0, :cond_3

    const p1, 0x7f1001ea

    .line 509
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void

    .line 513
    :cond_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->zoneTextView:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const v1, 0x7f100111

    .line 514
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 515
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v3, ""

    invoke-virtual {p1, v1, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 517
    :cond_5
    iget v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginType:I

    if-ne v2, v1, :cond_6

    .line 518
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5([B)[B

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/ToolsHexString;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 520
    :cond_6
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    const v1, 0x7f100227

    .line 522
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->showProcessState(Ljava/lang/String;)V

    .line 523
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v1

    iget v2, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginType:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/yanhua/femv2/activity/tech/LoginActivity$8;

    invoke-direct {v3, p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity$8;-><init>(Lcom/yanhua/femv2/activity/tech/LoginActivity;)V

    invoke-virtual {v1, v2, p1, v0, v3}, Lcom/yanhua/rong_yun_server/RongYunServer;->userLogin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method public onClickPsw(Landroid/view/View;)V
    .locals 3

    const/4 p1, 0x3

    .line 429
    iput p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginType:I

    .line 430
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->pswTv:Landroid/widget/TextView;

    const/16 v0, 0xff

    const/16 v1, 0x37

    const/16 v2, 0x9b

    invoke-static {v0, v1, v2, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 431
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->vCodeTv:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-static {v0, v1, v1, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 432
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getvcodeBtn:Landroid/widget/Button;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 434
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->pswEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    .line 435
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 436
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->pswEt:Landroid/widget/EditText;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSelection(I)V

    goto :goto_0

    .line 438
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->pswEt:Landroid/widget/EditText;

    const v0, 0x7f100222

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 440
    :goto_0
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->isPasswordShown:Z

    if-eqz p1, :cond_1

    .line 441
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->pswEt:Landroid/widget/EditText;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    goto :goto_1

    .line 443
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->pswEt:Landroid/widget/EditText;

    new-instance v0, Landroid/text/method/PasswordTransformationMethod;

    invoke-direct {v0}, Landroid/text/method/PasswordTransformationMethod;-><init>()V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 445
    :goto_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->eyeImg:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public onClickVCode(Landroid/view/View;)V
    .locals 3

    const/4 p1, 0x1

    .line 449
    iput p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loginType:I

    .line 450
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->vCodeTv:Landroid/widget/TextView;

    const/16 v0, 0xff

    const/16 v1, 0x37

    const/16 v2, 0x9b

    invoke-static {v0, v1, v2, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 451
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->pswTv:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-static {v0, v1, v1, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 452
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getvcodeBtn:Landroid/widget/Button;

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 454
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->pswEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    .line 455
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 456
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->pswEt:Landroid/widget/EditText;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSelection(I)V

    goto :goto_0

    .line 458
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->pswEt:Landroid/widget/EditText;

    const v0, 0x7f1001ea

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 460
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->pswEt:Landroid/widget/EditText;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 461
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->eyeImg:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public onCountyZone(Landroid/view/View;)V
    .locals 1

    .line 423
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->hiddenSoftKeyBoard()V

    .line 424
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/tech/CountryZoneActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v0, 0x23

    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 137
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 138
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/common/AppContext;->put(Landroid/app/Activity;)V

    .line 139
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0c0042

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 140
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->setContentView(Landroid/view/View;)V

    const p1, 0x7f090047

    .line 141
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f10021f

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 142
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 143
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->initView()V

    .line 144
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 145
    iput-object p0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->mContext:Landroid/content/Context;

    if-eqz p1, :cond_0

    .line 147
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->url:Ljava/lang/String;

    .line 148
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->url:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->dealwithurl(Ljava/lang/String;)V

    .line 154
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 155
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "FIRST_IN"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->isFirstIn:Z

    .line 157
    :cond_1
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "udp_dev_get_code_event"

    .line 158
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 160
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->loadLoginHistoryInfo()V

    .line 162
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "rong_cloud_login_event"

    .line 163
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "rong_cloud_login_failed_event"

    .line 164
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v0, "rong_cloud_token_err_event"

    .line 165
    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 167
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->rongConnectState:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0, p1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 172
    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onDestroy()V

    .line 173
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->rongConnectState:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public passwordCharactersVisibility(Landroid/view/View;)V
    .locals 1

    .line 663
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->isPasswordShown:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->isPasswordShown:Z

    .line 664
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->isPasswordShown:Z

    if-eqz p1, :cond_0

    .line 665
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->pswEt:Landroid/widget/EditText;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 666
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->eyeImg:Landroid/widget/ImageView;

    const v0, 0x7f0e0023

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 668
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->eyeImg:Landroid/widget/ImageView;

    const v0, 0x7f0e0024

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 669
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->pswEt:Landroid/widget/EditText;

    new-instance v0, Landroid/text/method/PasswordTransformationMethod;

    invoke-direct {v0}, Landroid/text/method/PasswordTransformationMethod;-><init>()V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 671
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->pswEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    .line 672
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 673
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->pswEt:Landroid/widget/EditText;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSelection(I)V

    :cond_1
    return-void
.end method
