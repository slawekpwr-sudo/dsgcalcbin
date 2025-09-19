.class public Lcom/yanhua/femv2/activity/LearnDetailActivity;
.super Landroid/app/Activity;
.source "LearnDetailActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/support/CustomWebChromeClient$Callback;


# static fields
.field public static final ISPUSHMSG_KEY:Ljava/lang/String; = "ispushmsg"

.field private static final JS_ARG_CONTENT:Ljava/lang/String; = "content"

.field private static final JS_ARG_TITLE:Ljava/lang/String; = "title"

.field private static final JS_ARG_URL:Ljava/lang/String; = "url"

.field public static final LOAD_URL_KEY:Ljava/lang/String; = "load_url_key"

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private errorLoadLayout:Landroid/widget/LinearLayout;

.field private ispushmsg:Ljava/lang/String;

.field private loadUrlStack:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mIsLoadFailed:Z

.field private mLoadUrl:Ljava/lang/String;

.field private mWebView:Landroid/webkit/WebView;

.field private webViewFullScreenContainer:Landroid/widget/FrameLayout;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    const-class v0, Lcom/yanhua/femv2/activity/LearnDetailActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 47
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const-string v0, "0"

    .line 57
    iput-object v0, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->ispushmsg:Ljava/lang/String;

    .line 60
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->loadUrlStack:Ljava/util/Stack;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/LearnDetailActivity;)Ljava/lang/String;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->mLoadUrl:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/LearnDetailActivity;)Landroid/webkit/WebView;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->mWebView:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/LearnDetailActivity;Ljava/lang/String;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/LearnDetailActivity;)Z
    .locals 0

    .line 47
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->mIsLoadFailed:Z

    return p0
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/activity/LearnDetailActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->errorLoadLayout:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method private init()V
    .locals 4

    const v0, 0x7f090516

    .line 160
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->webViewFullScreenContainer:Landroid/widget/FrameLayout;

    const v0, 0x7f0903d6

    .line 161
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/LearnDetailActivity$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/LearnDetailActivity$2;-><init>(Lcom/yanhua/femv2/activity/LearnDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09005e

    .line 167
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 168
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0e0016

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 169
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 170
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/LearnDetailActivity$3;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/LearnDetailActivity$3;-><init>(Lcom/yanhua/femv2/activity/LearnDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090515

    .line 176
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->mWebView:Landroid/webkit/WebView;

    const v0, 0x7f090142

    .line 177
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->errorLoadLayout:Landroid/widget/LinearLayout;

    .line 179
    iget-object v0, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/support/WebViewHelper;->setWebViewSettings(Landroid/webkit/WebSettings;)Landroid/webkit/WebSettings;

    .line 180
    iget-object v0, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->mWebView:Landroid/webkit/WebView;

    new-instance v1, Lcom/yanhua/femv2/support/CustomWebChromeClient;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->webViewFullScreenContainer:Landroid/widget/FrameLayout;

    invoke-direct {v1, v2, v0, p0}, Lcom/yanhua/femv2/support/CustomWebChromeClient;-><init>(Landroid/view/ViewGroup;Landroid/view/View;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 216
    iget-object v0, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->mWebView:Landroid/webkit/WebView;

    new-instance v1, Lcom/yanhua/femv2/activity/LearnDetailActivity$4;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/LearnDetailActivity$4;-><init>(Lcom/yanhua/femv2/activity/LearnDetailActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 267
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->loadHtmlIndex()V

    return-void
.end method

.method private loadUrl(Ljava/lang/String;)V
    .locals 2

    .line 271
    iget-object v0, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->mLoadUrl:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 272
    iget-object v0, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    goto :goto_0

    .line 274
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->loadUrlStack:Ljava/util/Stack;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->mLoadUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 275
    iget-object v0, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->loadUrlStack:Ljava/util/Stack;

    invoke-virtual {v0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->loadHtmlIndex()V

    :goto_0
    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 290
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public loadHtmlIndex()V
    .locals 2

    const/4 v0, 0x0

    .line 281
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->mIsLoadFailed:Z

    .line 282
    iget-object v0, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->loadUrlStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->empty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 283
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->finish()V

    goto :goto_0

    .line 285
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->mWebView:Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->loadUrlStack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->mLoadUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 1

    .line 152
    iget-object p1, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->ispushmsg:Ljava/lang/String;

    const-string v0, "1"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 153
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->finish()V

    goto :goto_0

    .line 155
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->loadHtmlIndex()V

    :goto_0
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    .line 109
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 111
    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v0, 0x1

    const/16 v1, 0x800

    const/16 v2, 0x400

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 113
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 114
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/Window;->addFlags(I)V

    goto :goto_0

    .line 117
    :cond_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/Window;->clearFlags(I)V

    .line 118
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->addFlags(I)V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 64
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0040

    .line 65
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->setContentView(I)V

    .line 66
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    .line 68
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/high16 v0, 0x1000000

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    .line 70
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "load_url_key"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->mLoadUrl:Ljava/lang/String;

    .line 71
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "ispushmsg"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->ispushmsg:Ljava/lang/String;

    .line 72
    iget-object p1, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->loadUrlStack:Ljava/util/Stack;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->mLoadUrl:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->init()V

    return-void
.end method

.method public onCreateWindow(Landroid/webkit/WebView;ZZLandroid/os/Message;)V
    .locals 0

    .line 300
    new-instance p2, Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p2, p1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 301
    new-instance p1, Lcom/yanhua/femv2/activity/LearnDetailActivity$5;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/activity/LearnDetailActivity$5;-><init>(Lcom/yanhua/femv2/activity/LearnDetailActivity;)V

    invoke-virtual {p2, p1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 310
    iget-object p1, p4, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/webkit/WebView$WebViewTransport;

    .line 311
    invoke-virtual {p1, p2}, Landroid/webkit/WebView$WebViewTransport;->setWebView(Landroid/webkit/WebView;)V

    .line 312
    invoke-virtual {p4}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public onMainThread(Lcom/yanhua/femv2/javascript/JSReques2APP;)V
    .locals 4
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "utf-8"

    .line 78
    invoke-virtual {p1}, Lcom/yanhua/femv2/javascript/JSReques2APP;->getAction()I

    move-result v1

    const/16 v2, 0xbdf

    if-ne v2, v1, :cond_0

    .line 80
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/yanhua/femv2/javascript/JSReques2APP;->getReq()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "url"

    .line 81
    invoke-static {v1, p1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 82
    invoke-static {p1, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "title"

    .line 83
    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 84
    invoke-static {v2, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "content"

    .line 85
    invoke-static {v1, v3}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 86
    invoke-static {v1, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 87
    invoke-virtual {p0, p1, v2, v0}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->shareWebpager(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 89
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 103
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 104
    iget-object v0, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->mWebView:Landroid/webkit/WebView;

    const-string v1, "external"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    .line 105
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method public onReceivedTitle(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    const p1, 0x7f090047

    .line 295
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method protected onResume()V
    .locals 3

    .line 96
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 97
    iget-object v0, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity;->mWebView:Landroid/webkit/WebView;

    invoke-static {}, Lcom/yanhua/femv2/javascript/JavaScriptInterface;->getInstance()Lcom/yanhua/femv2/javascript/JavaScriptInterface;

    move-result-object v1

    const-string v2, "external"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 98
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    return-void
.end method

.method public shareWebpager(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 123
    sget-object v0, Lcn/sharesdk/wechat/friends/Wechat;->NAME:Ljava/lang/String;

    invoke-static {v0}, Lcn/sharesdk/framework/ShareSDK;->getPlatform(Ljava/lang/String;)Lcn/sharesdk/framework/Platform;

    move-result-object v0

    .line 124
    new-instance v1, Lcn/sharesdk/framework/Platform$ShareParams;

    invoke-direct {v1}, Lcn/sharesdk/framework/Platform$ShareParams;-><init>()V

    .line 125
    invoke-virtual {v1, p3}, Lcn/sharesdk/framework/Platform$ShareParams;->setText(Ljava/lang/String;)V

    .line 126
    invoke-virtual {v1, p2}, Lcn/sharesdk/framework/Platform$ShareParams;->setTitle(Ljava/lang/String;)V

    .line 127
    invoke-virtual {v1, p1}, Lcn/sharesdk/framework/Platform$ShareParams;->setUrl(Ljava/lang/String;)V

    const/4 p1, 0x4

    .line 130
    invoke-virtual {v1, p1}, Lcn/sharesdk/framework/Platform$ShareParams;->setShareType(I)V

    .line 131
    new-instance p1, Lcom/yanhua/femv2/activity/LearnDetailActivity$1;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/activity/LearnDetailActivity$1;-><init>(Lcom/yanhua/femv2/activity/LearnDetailActivity;)V

    invoke-virtual {v0, p1}, Lcn/sharesdk/framework/Platform;->setPlatformActionListener(Lcn/sharesdk/framework/PlatformActionListener;)V

    .line 148
    invoke-virtual {v0, v1}, Lcn/sharesdk/framework/Platform;->share(Lcn/sharesdk/framework/Platform$ShareParams;)V

    return-void
.end method
