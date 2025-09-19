.class public Lcom/yanhua/femv2/activity/tech/ServerDescripActivity;
.super Landroid/app/Activity;
.source "ServerDescripActivity.java"


# static fields
.field public static final DESC_KEY:Ljava/lang/String; = "desc_key"


# instance fields
.field mBtnSubmit:Landroid/widget/Button;

.field mDescEt:Landroid/widget/EditText;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 70
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 47
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f09041e

    if-eq p1, v0, :cond_3

    const v0, 0x7f09046f

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 52
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/ServerDescripActivity;->mDescEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 53
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const p1, 0x7f100420

    .line 54
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/ServerDescripActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 56
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x78

    if-le v0, v1, :cond_2

    const p1, 0x7f100421

    .line 57
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/ServerDescripActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 60
    :cond_2
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "desc_key"

    .line 61
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, -0x1

    .line 62
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/ServerDescripActivity;->setResult(ILandroid/content/Intent;)V

    .line 63
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ServerDescripActivity;->finish()V

    goto :goto_0

    .line 49
    :cond_3
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ServerDescripActivity;->finish()V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 33
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c004d

    .line 34
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/ServerDescripActivity;->setContentView(I)V

    .line 35
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    const/4 p1, 0x0

    .line 36
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/ServerDescripActivity;->setResult(I)V

    .line 37
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/ServerDescripActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "desc_key"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 38
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/ServerDescripActivity;->mDescEt:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 43
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method
