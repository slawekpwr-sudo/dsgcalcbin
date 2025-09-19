.class public Lcom/yanhua/femv2/activity/BluetoothActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "BluetoothActivity.java"


# instance fields
.field private isFirstIn:Z

.field jumpTv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    const/4 v0, 0x0

    .line 33
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/BluetoothActivity;->isFirstIn:Z

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 72
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public jumpStep(Landroid/view/View;)V
    .locals 2

    .line 57
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 58
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/BluetoothActivity;->isFirstIn:Z

    const-string v1, "FIRST_IN"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 59
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/BluetoothActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public nextStep(Landroid/view/View;)V
    .locals 2

    .line 52
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/BluetoothListActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 53
    iget-boolean v0, p0, Lcom/yanhua/femv2/activity/BluetoothActivity;->isFirstIn:Z

    const-string v1, "FIRST_IN"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 54
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/BluetoothActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 64
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/BluetoothActivity;->finish()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 36
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 38
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/BluetoothActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 39
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/BluetoothActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "FIRST_IN"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/yanhua/femv2/activity/BluetoothActivity;->isFirstIn:Z

    :cond_0
    const p1, 0x7f0c0024

    .line 40
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/BluetoothActivity;->setContentView(I)V

    const p1, 0x7f0904a4

    .line 41
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/BluetoothActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f1001d9

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/BluetoothActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 42
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 43
    iget-boolean p1, p0, Lcom/yanhua/femv2/activity/BluetoothActivity;->isFirstIn:Z

    if-nez p1, :cond_1

    .line 44
    iget-object p1, p0, Lcom/yanhua/femv2/activity/BluetoothActivity;->jumpTv:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 46
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/common/AppContext;->put(Landroid/app/Activity;)V

    const/4 p1, 0x2

    .line 47
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguageNO()I

    move-result v0

    if-ne p1, v0, :cond_2

    const p1, 0x7f090424

    .line 48
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/BluetoothActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lpl/droidsonroids/gif/GifImageView;

    const v0, 0x7f0e0071

    invoke-virtual {p1, v0}, Lpl/droidsonroids/gif/GifImageView;->setImageResource(I)V

    :cond_2
    return-void
.end method
