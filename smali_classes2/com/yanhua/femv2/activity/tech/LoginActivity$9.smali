.class Lcom/yanhua/femv2/activity/tech/LoginActivity$9;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/LoginActivity;->afterLoginProcess(Landroid/content/Context;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$object:Lorg/json/JSONObject;


# direct methods
.method constructor <init>(Lorg/json/JSONObject;Landroid/content/Context;)V
    .locals 0

    .line 592
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$9;->val$object:Lorg/json/JSONObject;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$9;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    .line 595
    new-instance v7, Lcom/yanhua/femv2/model/tech/LoginInfo;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$9;->val$object:Lorg/json/JSONObject;

    const-string v1, "userId"

    .line 596
    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$9;->val$object:Lorg/json/JSONObject;

    const-string v2, "nickName"

    .line 597
    invoke-static {v0, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$9;->val$object:Lorg/json/JSONObject;

    const-string v3, "icon"

    .line 598
    invoke-static {v0, v3}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$9;->val$object:Lorg/json/JSONObject;

    const-string v4, "role"

    .line 599
    invoke-static {v0, v4}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$9;->val$object:Lorg/json/JSONObject;

    const-string v5, "token"

    .line 600
    invoke-static {v0, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$9;->val$object:Lorg/json/JSONObject;

    const-string v6, "rongToken"

    .line 601
    invoke-static {v0, v6}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/yanhua/femv2/model/tech/LoginInfo;-><init>(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 602
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0, v7}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->setLoginInfo(Lcom/yanhua/femv2/model/tech/LoginInfo;)V

    .line 603
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData()Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    .line 604
    invoke-virtual {v7}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getToken()Ljava/lang/String;

    move-result-object v1

    const-string v2, "login_token"

    invoke-virtual {v0, v2, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Ljava/lang/String;)Z

    .line 605
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData()Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    .line 606
    invoke-virtual {v7}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getRongToken()Ljava/lang/String;

    move-result-object v1

    const-string v2, "rong_token"

    invoke-virtual {v0, v2, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Ljava/lang/String;)Z

    .line 607
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$9;->val$context:Landroid/content/Context;

    instance-of v1, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;

    if-nez v1, :cond_0

    instance-of v0, v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    if-eqz v0, :cond_2

    .line 612
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$9;->val$context:Landroid/content/Context;

    instance-of v1, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;

    if-eqz v1, :cond_1

    .line 613
    check-cast v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;

    .line 614
    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getLoginType()I

    move-result v1

    .line 615
    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getZone()I

    move-result v2

    .line 616
    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getAccount()Ljava/lang/String;

    move-result-object v3

    .line 617
    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->getPassword()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 619
    :cond_1
    check-cast v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    .line 620
    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getLoginType()I

    move-result v1

    .line 621
    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getZone()I

    move-result v2

    .line 622
    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getAccount()Ljava/lang/String;

    move-result-object v3

    .line 623
    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->getPassword()Ljava/lang/String;

    move-result-object v0

    :goto_0
    move-object v12, v0

    move v9, v1

    move v10, v2

    .line 625
    invoke-virtual {v7}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v0

    sput v0, Lcom/yanhua/femv2/activity/tech/LoginActivity;->LOGIN_USERID:I

    .line 626
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v8

    invoke-virtual {v7}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v13

    move-object v11, v3

    invoke-virtual/range {v8 .. v13}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertLoginInfo(IILjava/lang/String;Ljava/lang/String;I)J

    .line 627
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    invoke-virtual {v7}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    invoke-virtual {v7}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getRole()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertRole(II)J

    .line 628
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    invoke-virtual {v7}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    invoke-virtual {v7}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getNickName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getAvatar()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v3, v2, v4}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertUserInfo(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)J

    .line 632
    :cond_2
    invoke-static {}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->getInstance()Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;

    move-result-object v0

    invoke-virtual {v7}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getRongToken()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/rongcloud/RongCloudWrapper;->connectRongCloud(Ljava/lang/String;)V

    return-void
.end method
