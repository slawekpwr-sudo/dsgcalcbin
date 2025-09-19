.class public Lcom/yanhua/femv2/model/tech/UserLoginManager;
.super Ljava/lang/Object;
.source "UserLoginManager.java"


# static fields
.field private static instance:Lcom/yanhua/femv2/model/tech/UserLoginManager; = null

.field static isHasuseridtag:Z = false


# instance fields
.field private isRongLogin:Z

.field private loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static autoLogin(Landroid/content/Context;)V
    .locals 5

    .line 46
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object v0

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "login_token"

    invoke-virtual {v0, v2, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 48
    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 50
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/yanhua/femv2/model/tech/UserLoginManager$1;

    invoke-direct {v4, p0}, Lcom/yanhua/femv2/model/tech/UserLoginManager$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v3, v0, v1, v4}, Lcom/yanhua/rong_yun_server/RongYunServer;->userLogin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    :cond_0
    return-void
.end method

.method public static getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;
    .locals 1

    .line 32
    sget-object v0, Lcom/yanhua/femv2/model/tech/UserLoginManager;->instance:Lcom/yanhua/femv2/model/tech/UserLoginManager;

    if-nez v0, :cond_0

    .line 33
    new-instance v0, Lcom/yanhua/femv2/model/tech/UserLoginManager;

    invoke-direct {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/model/tech/UserLoginManager;->instance:Lcom/yanhua/femv2/model/tech/UserLoginManager;

    .line 34
    :cond_0
    sget-object v0, Lcom/yanhua/femv2/model/tech/UserLoginManager;->instance:Lcom/yanhua/femv2/model/tech/UserLoginManager;

    return-object v0
.end method


# virtual methods
.method public getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/UserLoginManager;->loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    return-object v0
.end method

.method public isLogin()Z
    .locals 1

    .line 108
    iget-boolean v0, p0, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isRongLogin:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/UserLoginManager;->loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isRongLogin()Z
    .locals 1

    .line 112
    iget-boolean v0, p0, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isRongLogin:Z

    return v0
.end method

.method public setLoginInfo(Lcom/yanhua/femv2/model/tech/LoginInfo;)V
    .locals 0

    .line 120
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/UserLoginManager;->loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    return-void
.end method

.method public setRongLogin(Z)V
    .locals 0

    .line 116
    iput-boolean p1, p0, Lcom/yanhua/femv2/model/tech/UserLoginManager;->isRongLogin:Z

    return-void
.end method
