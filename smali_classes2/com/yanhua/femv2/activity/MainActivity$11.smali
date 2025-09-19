.class Lcom/yanhua/femv2/activity/MainActivity$11;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/MainActivity;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/MainActivity;

.field final synthetic val$action:Ljava/lang/String;

.field final synthetic val$code:Ljava/lang/String;

.field final synthetic val$mode:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/MainActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1586
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$11;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$11;->val$mode:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/activity/MainActivity$11;->val$code:Ljava/lang/String;

    iput-object p4, p0, Lcom/yanhua/femv2/activity/MainActivity$11;->val$action:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 5

    const-string v0, "openId"

    const-string v1, "status"

    .line 1590
    :try_start_0
    check-cast p1, Lorg/json/JSONObject;

    .line 1591
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1592
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 1598
    :try_start_1
    new-instance v2, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v2}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v3, "userId"

    .line 1599
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v4

    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;I)V

    .line 1600
    invoke-virtual {v2, v0, p1}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "appId"

    const-string v3, "6N8X60DR"

    .line 1601
    invoke-virtual {v2, v0, v3}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "appKey"

    const-string v3, "3a8ecd6686e951d6f5b3a227afc4fd6d4b42a693"

    .line 1602
    invoke-virtual {v2, v0, v3}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x2

    .line 1603
    invoke-virtual {v2, v1, v0}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;I)V

    const-string v0, "mode"

    .line 1604
    iget-object v1, p0, Lcom/yanhua/femv2/activity/MainActivity$11;->val$mode:Ljava/lang/String;

    invoke-virtual {v2, v0, v1}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "code"

    .line 1605
    iget-object v1, p0, Lcom/yanhua/femv2/activity/MainActivity$11;->val$code:Ljava/lang/String;

    invoke-virtual {v2, v0, v1}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "http://180.136.156.186:25119/yh_tomcat_server_manager/ajax/user/login/qrcode/statusChange"

    .line 1607
    new-instance v1, Lcom/yanhua/femv2/activity/MainActivity$11$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/MainActivity$11$1;-><init>(Lcom/yanhua/femv2/activity/MainActivity$11;)V

    invoke-static {v0, v2, v1}, Lcom/yanhua/femv2/net/HttpHelper;->postReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    const-string v0, "web_open_action_auth"

    .line 1618
    iget-object v1, p0, Lcom/yanhua/femv2/activity/MainActivity$11;->val$action:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1623
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$11;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/MainActivity;->access$300(Lcom/yanhua/femv2/activity/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1624
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/MainActivity$11;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;-><init>(Landroid/content/Context;)V

    .line 1625
    iget-object v1, p0, Lcom/yanhua/femv2/activity/MainActivity$11;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/MainActivity;->access$1900(Lcom/yanhua/femv2/activity/MainActivity;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f100139

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setTitle(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 1626
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->show()V

    .line 1627
    iget-object v1, p0, Lcom/yanhua/femv2/activity/MainActivity$11;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/MainActivity;->access$1900(Lcom/yanhua/femv2/activity/MainActivity;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f10013e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 1628
    iget-object v1, p0, Lcom/yanhua/femv2/activity/MainActivity$11;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/MainActivity;->access$1900(Lcom/yanhua/femv2/activity/MainActivity;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f100539

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/activity/MainActivity$11;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {v2}, Lcom/yanhua/femv2/activity/MainActivity;->access$1900(Lcom/yanhua/femv2/activity/MainActivity;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f1000a4

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setBtnTitles(Ljava/lang/String;Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 1629
    new-instance v1, Lcom/yanhua/femv2/activity/MainActivity$11$2;

    invoke-direct {v1, p0, p1, v0}, Lcom/yanhua/femv2/activity/MainActivity$11$2;-><init>(Lcom/yanhua/femv2/activity/MainActivity$11;Ljava/lang/String;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1684
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 1687
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method
