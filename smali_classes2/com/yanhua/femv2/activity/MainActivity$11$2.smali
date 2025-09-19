.class Lcom/yanhua/femv2/activity/MainActivity$11$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/MainActivity$11;->onResult(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/MainActivity$11;

.field final synthetic val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

.field final synthetic val$openId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/MainActivity$11;Ljava/lang/String;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;)V
    .locals 0

    .line 1629
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$11$2;->this$1:Lcom/yanhua/femv2/activity/MainActivity$11;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$11$2;->val$openId:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/activity/MainActivity$11$2;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public varargs dlgTapBtn(JII[Ljava/lang/String;)V
    .locals 7

    const-string p1, "http://180.136.156.186:25119/yh_tomcat_server_manager/ajax/user/login/qrcode/statusChange"

    const-string p2, "code"

    const-string p3, "mode"

    const-string p5, "status"

    const-string v0, "3a8ecd6686e951d6f5b3a227afc4fd6d4b42a693"

    const-string v1, "appKey"

    const-string v2, "6N8X60DR"

    const-string v3, "appId"

    const-string v4, "openId"

    const-string v5, "userId"

    if-nez p4, :cond_0

    .line 1635
    new-instance p4, Lcom/loopj/android/http/RequestParams;

    invoke-direct {p4}, Lcom/loopj/android/http/RequestParams;-><init>()V

    .line 1636
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v6

    invoke-virtual {v6}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v6

    invoke-virtual {p4, v5, v6}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;I)V

    .line 1637
    iget-object v5, p0, Lcom/yanhua/femv2/activity/MainActivity$11$2;->val$openId:Ljava/lang/String;

    invoke-virtual {p4, v4, v5}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1638
    invoke-virtual {p4, v3, v2}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1639
    invoke-virtual {p4, v1, v0}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x3

    .line 1640
    invoke-virtual {p4, p5, v0}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;I)V

    .line 1641
    iget-object p5, p0, Lcom/yanhua/femv2/activity/MainActivity$11$2;->this$1:Lcom/yanhua/femv2/activity/MainActivity$11;

    iget-object p5, p5, Lcom/yanhua/femv2/activity/MainActivity$11;->val$mode:Ljava/lang/String;

    invoke-virtual {p4, p3, p5}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1642
    iget-object p3, p0, Lcom/yanhua/femv2/activity/MainActivity$11$2;->this$1:Lcom/yanhua/femv2/activity/MainActivity$11;

    iget-object p3, p3, Lcom/yanhua/femv2/activity/MainActivity$11;->val$code:Ljava/lang/String;

    invoke-virtual {p4, p2, p3}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1643
    new-instance p2, Lcom/yanhua/femv2/activity/MainActivity$11$2$1;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/activity/MainActivity$11$2$1;-><init>(Lcom/yanhua/femv2/activity/MainActivity$11$2;)V

    invoke-static {p1, p4, p2}, Lcom/yanhua/femv2/net/HttpHelper;->postReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    .line 1653
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$11$2;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->dismiss()V

    goto :goto_0

    :cond_0
    const/4 v6, 0x1

    if-ne p4, v6, :cond_1

    .line 1658
    new-instance p4, Lcom/loopj/android/http/RequestParams;

    invoke-direct {p4}, Lcom/loopj/android/http/RequestParams;-><init>()V

    .line 1659
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v6

    invoke-virtual {v6}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v6

    invoke-virtual {p4, v5, v6}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;I)V

    .line 1660
    iget-object v5, p0, Lcom/yanhua/femv2/activity/MainActivity$11$2;->val$openId:Ljava/lang/String;

    invoke-virtual {p4, v4, v5}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1661
    invoke-virtual {p4, v3, v2}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1662
    invoke-virtual {p4, v1, v0}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x4

    .line 1663
    invoke-virtual {p4, p5, v0}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;I)V

    .line 1664
    iget-object p5, p0, Lcom/yanhua/femv2/activity/MainActivity$11$2;->this$1:Lcom/yanhua/femv2/activity/MainActivity$11;

    iget-object p5, p5, Lcom/yanhua/femv2/activity/MainActivity$11;->val$mode:Ljava/lang/String;

    invoke-virtual {p4, p3, p5}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1665
    iget-object p3, p0, Lcom/yanhua/femv2/activity/MainActivity$11$2;->this$1:Lcom/yanhua/femv2/activity/MainActivity$11;

    iget-object p3, p3, Lcom/yanhua/femv2/activity/MainActivity$11;->val$code:Ljava/lang/String;

    invoke-virtual {p4, p2, p3}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1666
    new-instance p2, Lcom/yanhua/femv2/activity/MainActivity$11$2$2;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/activity/MainActivity$11$2$2;-><init>(Lcom/yanhua/femv2/activity/MainActivity$11$2;)V

    invoke-static {p1, p4, p2}, Lcom/yanhua/femv2/net/HttpHelper;->postReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    .line 1677
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$11$2;->val$mdialog:Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->dismiss()V

    :cond_1
    :goto_0
    return-void
.end method
