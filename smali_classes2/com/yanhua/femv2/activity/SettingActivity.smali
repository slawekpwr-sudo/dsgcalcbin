.class public Lcom/yanhua/femv2/activity/SettingActivity;
.super Landroid/app/Activity;
.source "SettingActivity.java"


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;


# instance fields
.field blutoothSetting:Landroid/widget/TextView;

.field clear_cache_ll:Landroid/widget/LinearLayout;

.field langSettingView:Landroid/widget/TextView;

.field ll_usb_wifi:Landroid/widget/LinearLayout;

.field mServerTv:Landroid/widget/TextView;

.field progressDialog:Lcom/yanhua/femv2/ui/CustomProgressDialog;

.field private serverName:Ljava/lang/String;

.field private unbinder:Lbutterknife/Unbinder;

.field public version:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    const-class v0, Lcom/yanhua/femv2/activity/SettingActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/SettingActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/SettingActivity;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/SettingActivity;->dismissProgressDlg()V

    return-void
.end method

.method public static deleteCCDPWebFile()V
    .locals 2

    .line 239
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/SettingActivity$3;

    invoke-direct {v1}, Lcom/yanhua/femv2/activity/SettingActivity$3;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private dismissProgressDlg()V
    .locals 1

    .line 232
    invoke-static {}, Lcom/yanhua/femv2/utils/DialogUtils;->getInstance()Lcom/yanhua/femv2/utils/DialogUtils;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/utils/DialogUtils;->hideTip()V

    return-void
.end method

.method private init()V
    .locals 5

    .line 80
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SettingActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    .line 81
    invoke-static {p0}, Lcom/yanhua/femv2/net/ServerConf;->getServerName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const v3, 0x7f10041d

    .line 80
    invoke-virtual {v0, v3, v2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    .line 84
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SettingActivity;->langSettingView:Landroid/widget/TextView;

    new-array v2, v1, [Ljava/lang/Object;

    .line 85
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v3

    invoke-virtual {v3}, Lcom/yanhua/femv2/common/AppContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/yanhua/femv2/support/LanguageChange;->getCurrentUserLanguageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    const v3, 0x7f100103

    .line 84
    invoke-virtual {p0, v3, v2}, Lcom/yanhua/femv2/activity/SettingActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 88
    sget-object v0, Lcom/yanhua/femv2/activity/SettingActivity;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    const-string v2, "current_version_number"

    const/4 v3, -0x1

    invoke-virtual {v0, v2, v3}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/yanhua/femv2/activity/SettingActivity;->version:I

    .line 89
    iget v0, p0, Lcom/yanhua/femv2/activity/SettingActivity;->version:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    .line 90
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SettingActivity;->ll_usb_wifi:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 91
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SettingActivity;->blutoothSetting:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SettingActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f10050c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 93
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SettingActivity;->ll_usb_wifi:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 94
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SettingActivity;->blutoothSetting:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SettingActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f10042b

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 98
    :goto_0
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    const-string v2, "switch_server"

    invoke-virtual {v0, v2, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 99
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SettingActivity;->mServerTv:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SettingActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f100529

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 101
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SettingActivity;->mServerTv:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SettingActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f10052a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    return-void
.end method

.method private showProgressDlg()V
    .locals 2

    .line 227
    invoke-static {}, Lcom/yanhua/femv2/utils/DialogUtils;->getInstance()Lcom/yanhua/femv2/utils/DialogUtils;

    move-result-object v0

    const v1, 0x7f1000c6

    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/SettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/utils/DialogUtils;->showLoadTip(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 236
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public changeLanguage(Landroid/view/View;)V
    .locals 1

    .line 177
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/ChangeLanguageActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 178
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SettingActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    return-void
.end method

.method public onChangeVersion(Landroid/view/View;)V
    .locals 1

    .line 151
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/VersionChangeActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 152
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SettingActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 136
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SettingActivity;->finish()V

    return-void
.end method

.method public onClickBlue(Landroid/view/View;)V
    .locals 1

    .line 182
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/common/AppContext;->closeActivitis()V

    .line 183
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/common/AppContext;->clear()V

    .line 185
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 186
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SettingActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onClickClearCache(Landroid/view/View;)V
    .locals 1

    .line 190
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/SettingActivity;->showProgressDlg()V

    .line 193
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/activity/SettingActivity$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/SettingActivity$1;-><init>(Lcom/yanhua/femv2/activity/SettingActivity;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 206
    new-instance p1, Lcom/yanhua/femv2/activity/SettingActivity$2;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/activity/SettingActivity$2;-><init>(Lcom/yanhua/femv2/activity/SettingActivity;)V

    invoke-static {p0, p1}, Lcom/yanhua/femv2/support/WebViewHelper;->clearWebViewCache(Landroid/content/Context;Lcom/yanhua/femv2/support/WebViewHelper$ClearWebViewCacheCallback;)V

    return-void
.end method

.method public onClickDevBind(Landroid/view/View;)V
    .locals 1

    .line 126
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/BindDevActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 127
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SettingActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onClickUpdate(Landroid/view/View;)V
    .locals 1

    .line 161
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/UpdateActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 162
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SettingActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 66
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0050

    .line 67
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SettingActivity;->setContentView(I)V

    .line 68
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    sput-object p1, Lcom/yanhua/femv2/activity/SettingActivity;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    .line 70
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/SettingActivity;->unbinder:Lbutterknife/Unbinder;

    .line 71
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/common/AppContext;->put(Landroid/app/Activity;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 113
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 114
    sget-object v0, Lcom/yanhua/femv2/activity/SettingActivity;->TAG:Ljava/lang/String;

    const-string v1, "onDestroy"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/femv2/common/AppContext;->popActivity(Landroid/app/Activity;)Landroid/app/Activity;

    .line 116
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SettingActivity;->unbinder:Lbutterknife/Unbinder;

    invoke-interface {v0}, Lbutterknife/Unbinder;->unbind()V

    .line 117
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/SettingActivity;->finish()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 107
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 108
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/SettingActivity;->init()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 0

    .line 77
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method public onSwitchServer(Landroid/view/View;)V
    .locals 1

    .line 169
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/SwitchServerActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 170
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SettingActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onUsbSetWifi(Landroid/view/View;)V
    .locals 1

    .line 143
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/UsbSetWifiActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 144
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/SettingActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
