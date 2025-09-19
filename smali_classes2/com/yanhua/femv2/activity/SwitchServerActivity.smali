.class public Lcom/yanhua/femv2/activity/SwitchServerActivity;
.super Landroid/app/Activity;
.source "SwitchServerActivity.java"


# instance fields
.field developerTV:Landroid/widget/TextView;

.field public inputDlg:Lcom/yanhua/femv2/ui/dlg/InputDlg;

.field private switchDeveloperPassword:Ljava/lang/String;

.field title:Landroid/widget/TextView;

.field tvAliyun:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const-string v0, "admin"

    .line 32
    iput-object v0, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity;->switchDeveloperPassword:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/SwitchServerActivity;)Ljava/lang/String;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity;->switchDeveloperPassword:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public aliyunSetting(Landroid/view/View;)V
    .locals 2

    .line 51
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p1

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/common/AppContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    const-string v0, "switch_server"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 54
    :cond_0
    new-instance p1, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;-><init>(Landroid/content/Context;)V

    .line 55
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SwitchServerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f100522

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/YesNoDlg;

    .line 56
    new-instance v0, Lcom/yanhua/femv2/activity/SwitchServerActivity$1;

    invoke-direct {v0, p0, p1}, Lcom/yanhua/femv2/activity/SwitchServerActivity$1;-><init>(Lcom/yanhua/femv2/activity/SwitchServerActivity;Lcom/yanhua/femv2/ui/dlg/YesNoDlg;)V

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    .line 73
    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/YesNoDlg;->show()V

    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 123
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/common/AppContext;->popActivity(Landroid/app/Activity;)Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 125
    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 35
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0056

    .line 36
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SwitchServerActivity;->setContentView(I)V

    .line 37
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 38
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/common/AppContext;->put(Landroid/app/Activity;)V

    .line 39
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity;->title:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SwitchServerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f100526

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 41
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    const-string v0, "switch_server"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Z)Z

    move-result p1

    const v0, 0x7f060020

    const v1, 0x7f100511

    if-eqz p1, :cond_0

    .line 42
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity;->tvAliyun:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SwitchServerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f100529

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SwitchServerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 43
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity;->tvAliyun:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SwitchServerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    .line 45
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity;->developerTV:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SwitchServerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f10052a

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SwitchServerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 46
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity;->developerTV:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SwitchServerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_0
    return-void
.end method

.method public yanhuaSetting(Landroid/view/View;)V
    .locals 3

    .line 80
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p1

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/common/AppContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    const-string v0, "switch_server"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 84
    :cond_0
    new-instance p1, Lcom/yanhua/femv2/ui/dlg/InputDlg;

    const v0, 0x7f10054a

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/SwitchServerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-instance v2, Lcom/yanhua/femv2/activity/SwitchServerActivity$2;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/activity/SwitchServerActivity$2;-><init>(Lcom/yanhua/femv2/activity/SwitchServerActivity;)V

    invoke-direct {p1, p0, v0, v1, v2}, Lcom/yanhua/femv2/ui/dlg/InputDlg;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity;->inputDlg:Lcom/yanhua/femv2/ui/dlg/InputDlg;

    .line 118
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity;->inputDlg:Lcom/yanhua/femv2/ui/dlg/InputDlg;

    const v0, 0x7f10051c

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/SwitchServerActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/ui/dlg/InputDlg;->setHint(Ljava/lang/String;)V

    .line 119
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SwitchServerActivity;->inputDlg:Lcom/yanhua/femv2/ui/dlg/InputDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/InputDlg;->show()V

    return-void
.end method
