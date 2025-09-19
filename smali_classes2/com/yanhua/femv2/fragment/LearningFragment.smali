.class public Lcom/yanhua/femv2/fragment/LearningFragment;
.super Landroid/support/v4/app/Fragment;
.source "LearningFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private errorLoadLayout:Landroid/widget/LinearLayout;

.field private isFront:Z

.field private isLoadFailed:Z

.field private mContext:Landroid/content/Context;

.field private mTitleView:Landroid/widget/TextView;

.field private mWeb:Landroid/webkit/WebView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    const-class v0, Lcom/yanhua/femv2/fragment/LearningFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/fragment/LearningFragment;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 47
    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    const/4 v0, 0x0

    .line 54
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/LearningFragment;->isLoadFailed:Z

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/fragment/LearningFragment;Ljava/lang/String;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/LearningFragment;->setTitle(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/fragment/LearningFragment;)Z
    .locals 0

    .line 47
    iget-boolean p0, p0, Lcom/yanhua/femv2/fragment/LearningFragment;->isLoadFailed:Z

    return p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/fragment/LearningFragment;)Landroid/webkit/WebView;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/LearningFragment;->mWeb:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/fragment/LearningFragment;)Landroid/widget/LinearLayout;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yanhua/femv2/fragment/LearningFragment;->errorLoadLayout:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method private getRootUrl()Ljava/lang/String;
    .locals 2

    .line 267
    sget-object v0, Lcom/yanhua/femv2/fragment/LearningFragment;->TAG:Ljava/lang/String;

    const-string v1, "getRootUrl"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 269
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerUpdateResLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 270
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 272
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, ""

    .line 275
    :goto_0
    invoke-static {v0, v1}, Lcom/yanhua/femv2/net/ServerConf;->getLearningFullUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private initView(Landroid/view/View;)V
    .locals 2

    .line 161
    sget-object v0, Lcom/yanhua/femv2/fragment/LearningFragment;->TAG:Ljava/lang/String;

    const-string v1, "initView"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const v0, 0x7f09041d

    .line 162
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0903d6

    .line 163
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090142

    .line 164
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/yanhua/femv2/fragment/LearningFragment;->errorLoadLayout:Landroid/widget/LinearLayout;

    const v0, 0x7f090515

    .line 166
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/webkit/WebView;

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/LearningFragment;->mWeb:Landroid/webkit/WebView;

    .line 167
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/LearningFragment;->mWeb:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/support/WebViewHelper;->setWebViewSettings(Landroid/webkit/WebSettings;)Landroid/webkit/WebSettings;

    .line 168
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/LearningFragment;->mWeb:Landroid/webkit/WebView;

    new-instance v0, Lcom/yanhua/femv2/fragment/LearningFragment$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/LearningFragment$1;-><init>(Lcom/yanhua/femv2/fragment/LearningFragment;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 194
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/LearningFragment;->mWeb:Landroid/webkit/WebView;

    new-instance v0, Lcom/yanhua/femv2/fragment/LearningFragment$2;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/fragment/LearningFragment$2;-><init>(Lcom/yanhua/femv2/fragment/LearningFragment;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 255
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/LearningFragment;->loadHtmlIndex()V

    return-void
.end method

.method private setTitle(Ljava/lang/String;)V
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/LearningFragment;->mTitleView:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 157
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public loadHtmlIndex()V
    .locals 2

    const/4 v0, 0x0

    .line 262
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/LearningFragment;->isLoadFailed:Z

    .line 263
    iget-object v0, p0, Lcom/yanhua/femv2/fragment/LearningFragment;->mWeb:Landroid/webkit/WebView;

    invoke-direct {p0}, Lcom/yanhua/femv2/fragment/LearningFragment;->getRootUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 1

    .line 79
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 80
    sget-object p1, Lcom/yanhua/femv2/fragment/LearningFragment;->TAG:Ljava/lang/String;

    const-string v0, "onActivityCreated"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 280
    sget-object v0, Lcom/yanhua/femv2/fragment/LearningFragment;->TAG:Ljava/lang/String;

    const-string v1, "onClick"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 281
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0903d6

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 287
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getNetWorkStatus()I

    move-result p1

    if-lez p1, :cond_1

    .line 288
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/LearningFragment;->loadHtmlIndex()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 59
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 60
    sget-object p1, Lcom/yanhua/femv2/fragment/LearningFragment;->TAG:Ljava/lang/String;

    const-string v0, "onCreate"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/LearningFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/fragment/LearningFragment;->mContext:Landroid/content/Context;

    .line 62
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    .line 69
    sget-object p1, Lcom/yanhua/femv2/fragment/LearningFragment;->TAG:Ljava/lang/String;

    const-string p2, "onCreateView"

    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/LearningFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const p2, 0x7f0c00ae

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f090047

    .line 71
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/yanhua/femv2/fragment/LearningFragment;->mTitleView:Landroid/widget/TextView;

    .line 72
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/fragment/LearningFragment;->initView(Landroid/view/View;)V

    const p2, 0x7f100204

    .line 73
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/fragment/LearningFragment;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/yanhua/femv2/fragment/LearningFragment;->setTitle(Ljava/lang/String;)V

    return-object p1
.end method

.method public onDestroy()V
    .locals 2

    .line 135
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onDestroy()V

    .line 136
    sget-object v0, Lcom/yanhua/femv2/fragment/LearningFragment;->TAG:Ljava/lang/String;

    const-string v1, "onDestroy"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 137
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method public onDestroyView()V
    .locals 2

    .line 129
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onDestroyView()V

    .line 130
    sget-object v0, Lcom/yanhua/femv2/fragment/LearningFragment;->TAG:Ljava/lang/String;

    const-string v1, "onDestroyView"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onDetach()V
    .locals 2

    .line 142
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onDetach()V

    .line 143
    sget-object v0, Lcom/yanhua/femv2/fragment/LearningFragment;->TAG:Ljava/lang/String;

    const-string v1, "onDetach"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onHiddenChanged(Z)V
    .locals 0

    .line 100
    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onHiddenChanged(Z)V

    if-nez p1, :cond_0

    .line 101
    iget-boolean p1, p0, Lcom/yanhua/femv2/fragment/LearningFragment;->isLoadFailed:Z

    if-eqz p1, :cond_0

    .line 102
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/LearningFragment;->loadHtmlIndex()V

    :cond_0
    return-void
.end method

.method public onMainThread(Lcom/yanhua/femv2/support/RefreshWebView;)V
    .locals 0
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 148
    invoke-virtual {p0}, Lcom/yanhua/femv2/fragment/LearningFragment;->loadHtmlIndex()V

    return-void
.end method

.method public onPause()V
    .locals 2

    .line 116
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onPause()V

    .line 117
    sget-object v0, Lcom/yanhua/femv2/fragment/LearningFragment;->TAG:Ljava/lang/String;

    const-string v1, "onPause"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 118
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/LearningFragment;->isFront:Z

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 108
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onResume()V

    .line 109
    sget-object v0, Lcom/yanhua/femv2/fragment/LearningFragment;->TAG:Ljava/lang/String;

    const-string v1, "onResume"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 110
    iput-boolean v0, p0, Lcom/yanhua/femv2/fragment/LearningFragment;->isFront:Z

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 85
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onStart()V

    .line 86
    sget-object v0, Lcom/yanhua/femv2/fragment/LearningFragment;->TAG:Ljava/lang/String;

    const-string v1, "onStart"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStop()V
    .locals 2

    .line 123
    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onStop()V

    .line 124
    sget-object v0, Lcom/yanhua/femv2/fragment/LearningFragment;->TAG:Ljava/lang/String;

    const-string v1, "onStop"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
