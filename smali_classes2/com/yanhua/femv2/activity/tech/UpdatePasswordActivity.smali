.class public Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity;
.super Landroid/app/Activity;
.source "UpdatePasswordActivity.java"


# instance fields
.field newPswEt:Landroid/widget/EditText;

.field oldPswEt:Landroid/widget/EditText;

.field surePswEt:Landroid/widget/EditText;

.field updateBtn:Landroid/widget/Button;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 104
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity;->finish()V

    return-void
.end method

.method public onClickUpdateBtn(Landroid/view/View;)V
    .locals 7

    .line 56
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity;->oldPswEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    .line 57
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const p1, 0x7f1001ef

    .line 58
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 61
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity;->newPswEt:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 63
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const v2, 0x7f1001ee

    if-eqz v1, :cond_1

    .line 64
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 68
    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity;->surePswEt:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    .line 69
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 70
    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 74
    :cond_2
    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const p1, 0x7f100571

    .line 75
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 78
    :cond_3
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5([B)[B

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsHexString;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object v5

    .line 79
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5([B)[B

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsHexString;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object v4

    .line 80
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 81
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v1

    new-instance v6, Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity$1;

    invoke-direct {v6, p0, v2, v0}, Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity$1;-><init>(Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity;Ljava/lang/String;Ljava/lang/CharSequence;)V

    const-string v3, "9"

    invoke-virtual/range {v1 .. v6}, Lcom/yanhua/rong_yun_server/RongYunServer;->updateUserInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 44
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0060

    .line 45
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/UpdatePasswordActivity;->setContentView(I)V

    .line 46
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    return-void
.end method
