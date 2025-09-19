.class public Lcom/yanhua/femv2/activity/FlowControl;
.super Landroid/app/Activity;
.source "FlowControl.java"

# interfaces
.implements Lcom/yanhua/femv2/common/INetStateInterface;


# static fields
.field public static final LOAD_URL_KEY:Ljava/lang/String; = "load_url_key"

.field private static final TAG:Ljava/lang/String;

.field private static mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;


# instance fields
.field DevversionHandler:Landroid/os/Handler;

.field private devArg:Ljava/lang/String;

.field private errorLoadLayout:Landroid/widget/LinearLayout;

.field private flow_txt_devversion:Landroid/widget/TextView;

.field private hasError:Z

.field private isProEndThis:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private licArg:Ljava/lang/String;

.field loadUrl:Ljava/lang/String;

.field private loadUrlStack:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field mContext:Landroid/content/Context;

.field mHandler:Landroid/os/Handler;

.field mPresenter:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

.field mWebView:Landroid/webkit/WebView;

.field private webType:Ljava/lang/String;

.field webViewFullScreenContainer:Landroid/widget/FrameLayout;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 78
    const-class v0, Lcom/yanhua/femv2/activity/FlowControl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/FlowControl;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 69
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const-string v0, ""

    .line 84
    iput-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->webType:Ljava/lang/String;

    .line 85
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->isProEndThis:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 101
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->loadUrlStack:Ljava/util/Stack;

    .line 104
    iput-boolean v1, p0, Lcom/yanhua/femv2/activity/FlowControl;->hasError:Z

    .line 529
    new-instance v0, Lcom/yanhua/femv2/activity/FlowControl$8;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/FlowControl$8;-><init>(Lcom/yanhua/femv2/activity/FlowControl;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->DevversionHandler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000()Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;
    .locals 1

    .line 69
    sget-object v0, Lcom/yanhua/femv2/activity/FlowControl;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    return-object v0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/FlowControl;Ljava/lang/String;)Landroid/text/SpannableStringBuilder;
    .locals 0

    .line 69
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/FlowControl;->parseContent(Ljava/lang/String;)Landroid/text/SpannableStringBuilder;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/FlowControl;)Ljava/util/Stack;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/yanhua/femv2/activity/FlowControl;->loadUrlStack:Ljava/util/Stack;

    return-object p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/activity/FlowControl;)V
    .locals 0

    .line 69
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/FlowControl;->loadUrl()V

    return-void
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/activity/FlowControl;)Z
    .locals 0

    .line 69
    iget-boolean p0, p0, Lcom/yanhua/femv2/activity/FlowControl;->hasError:Z

    return p0
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/activity/FlowControl;)V
    .locals 0

    .line 69
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/FlowControl;->showWebView()V

    return-void
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/activity/FlowControl;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/yanhua/femv2/activity/FlowControl;->isProEndThis:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/activity/FlowControl;Ljava/lang/String;)V
    .locals 0

    .line 69
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/FlowControl;->getDevLicArg(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$802(Lcom/yanhua/femv2/activity/FlowControl;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl;->webType:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$900(Lcom/yanhua/femv2/activity/FlowControl;)Landroid/widget/TextView;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/yanhua/femv2/activity/FlowControl;->flow_txt_devversion:Landroid/widget/TextView;

    return-object p0
.end method

.method private getDevLicArg(Ljava/lang/String;)V
    .locals 3

    .line 244
    :try_start_0
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "dev"

    invoke-virtual {v0, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->devArg:Ljava/lang/String;

    .line 245
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "lic"

    invoke-virtual {v0, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->licArg:Ljava/lang/String;

    .line 246
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->devArg:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "null"

    const-string v2, "functionId"

    if-eqz v0, :cond_0

    :try_start_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->devArg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 247
    :cond_0
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->devArg:Ljava/lang/String;

    .line 249
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->licArg:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->licArg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 250
    :cond_2
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl;->licArg:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 253
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    :goto_0
    return-void
.end method

.method private initView()V
    .locals 5

    .line 257
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    const v0, 0x7f090194

    .line 258
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/FlowControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/FlowControl$3;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/FlowControl$3;-><init>(Lcom/yanhua/femv2/activity/FlowControl;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0903d6

    .line 264
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/FlowControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/FlowControl$4;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/FlowControl$4;-><init>(Lcom/yanhua/femv2/activity/FlowControl;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090142

    .line 270
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/FlowControl;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->errorLoadLayout:Landroid/widget/LinearLayout;

    .line 271
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    .line 273
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 275
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 277
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    .line 278
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptCanOpenWindowsAutomatically(Z)V

    .line 279
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/FlowControl;->getApplication()Landroid/app/Application;

    move-result-object v2

    const/4 v3, 0x0

    const-string v4, "database"

    invoke-virtual {v2, v4, v3}, Landroid/app/Application;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    .line 280
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDatabasePath(Ljava/lang/String;)V

    .line 293
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAppCacheEnabled(Z)V

    .line 294
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/FlowControl;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v4, "cache"

    invoke-virtual {v2, v4, v3}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    .line 295
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setAppCachePath(Ljava/lang/String;)V

    .line 299
    iget-object v2, p0, Lcom/yanhua/femv2/activity/FlowControl;->mWebView:Landroid/webkit/WebView;

    invoke-static {}, Lcom/yanhua/femv2/javascript/JavaScriptInterface;->getInstance()Lcom/yanhua/femv2/javascript/JavaScriptInterface;

    move-result-object v3

    const-string v4, "external"

    invoke-virtual {v2, v3, v4}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 300
    invoke-static {}, Lcom/yanhua/femv2/javascript/JavaScriptInterface;->getInstance()Lcom/yanhua/femv2/javascript/JavaScriptInterface;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/activity/FlowControl;->DevversionHandler:Landroid/os/Handler;

    invoke-virtual {v2, v3}, Lcom/yanhua/femv2/javascript/JavaScriptInterface;->setmDevversionHandler(Landroid/os/Handler;)V

    .line 302
    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 303
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/FlowControl;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x106000d

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 304
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->mWebView:Landroid/webkit/WebView;

    const v1, 0x7f060131

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundResource(I)V

    .line 306
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->mWebView:Landroid/webkit/WebView;

    new-instance v1, Lcom/yanhua/femv2/support/CustomWebChromeClient;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/FlowControl;->webViewFullScreenContainer:Landroid/widget/FrameLayout;

    invoke-direct {v1, v2, v0, p0}, Lcom/yanhua/femv2/support/CustomWebChromeClient;-><init>(Landroid/view/ViewGroup;Landroid/view/View;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 307
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->mWebView:Landroid/webkit/WebView;

    new-instance v1, Lcom/yanhua/femv2/activity/FlowControl$5;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/FlowControl$5;-><init>(Lcom/yanhua/femv2/activity/FlowControl;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 391
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/FlowControl;->loadUrl()V

    return-void
.end method

.method private loadUrl()V
    .locals 2

    const/4 v0, 0x0

    .line 401
    iput-boolean v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->hasError:Z

    .line 402
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->loadUrlStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->empty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 403
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->mWebView:Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/FlowControl;->loadUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 404
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->loadUrl:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/FlowControl;->getDevLicArg(Ljava/lang/String;)V

    goto :goto_0

    .line 406
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->mWebView:Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/FlowControl;->loadUrlStack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private parseContent(Ljava/lang/String;)Landroid/text/SpannableStringBuilder;
    .locals 3

    .line 202
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "\n"

    const-string v1, "<br>"

    .line 203
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 205
    :cond_0
    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    .line 206
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0, p1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 207
    new-instance p1, Landroid/text/style/UnderlineSpan;

    invoke-direct {p1}, Landroid/text/style/UnderlineSpan;-><init>()V

    const/16 v1, 0x33

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2, v2, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    return-object v0
.end method

.method private reSizeInputHeight()V
    .locals 2

    .line 445
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/FlowControl;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/FlowControl$6;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/FlowControl$6;-><init>(Lcom/yanhua/femv2/activity/FlowControl;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method private showWebView()V
    .locals 2

    .line 395
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    .line 396
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->mWebView:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 397
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->errorLoadLayout:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 527
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public endThis(I)V
    .locals 3

    .line 212
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->isProEndThis:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 214
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->isProEndThis:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/16 v0, 0xf9f

    if-eq v0, p1, :cond_2

    .line 215
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->webType:Ljava/lang/String;

    const-string v1, "business"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 237
    :cond_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/FlowControl;->finish()V

    .line 238
    sget-object v0, Lcom/yanhua/femv2/activity/FlowControl;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "endThis-finish: action>>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_2
    :goto_0
    const-string v0, "main"

    .line 216
    iput-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->webType:Ljava/lang/String;

    .line 217
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/activity/FlowControl$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/FlowControl$2;-><init>(Lcom/yanhua/femv2/activity/FlowControl;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/16 v0, -0x63

    if-eq v0, p1, :cond_3

    .line 231
    :try_start_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl;->mPresenter:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->getFlowStub()Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;

    move-result-object p1

    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->FINISH:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 233
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    :goto_1
    return-void
.end method

.method public getDevArg()Ljava/lang/String;
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->devArg:Ljava/lang/String;

    return-object v0
.end method

.method public getLicArg()Ljava/lang/String;
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->licArg:Ljava/lang/String;

    return-object v0
.end method

.method public getPresenter()Lcom/yanhua/femv2/presenter/FlowControlPresenter;
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->mPresenter:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    return-object v0
.end method

.method public netConnected()V
    .locals 2

    .line 479
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-ne v1, v0, :cond_0

    .line 480
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/FlowControl;->loadUrl()V

    :cond_0
    return-void
.end method

.method public netConnected(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 472
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getVisibility()I

    move-result p1

    const/16 p2, 0x8

    if-ne p2, p1, :cond_0

    .line 473
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/FlowControl;->loadUrl()V

    :cond_0
    return-void
.end method

.method public netDisconnected()V
    .locals 0

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    .line 486
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 487
    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v0, 0x1

    const/16 v1, 0x800

    const/16 v2, 0x400

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 489
    :cond_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/FlowControl;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 490
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/FlowControl;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/Window;->addFlags(I)V

    goto :goto_0

    .line 493
    :cond_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/FlowControl;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/Window;->clearFlags(I)V

    .line 494
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/FlowControl;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/Window;->addFlags(I)V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 109
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 110
    iput-object p0, p0, Lcom/yanhua/femv2/activity/FlowControl;->mContext:Landroid/content/Context;

    .line 111
    invoke-static {p0}, Lcom/yanhua/femv2/common/AppContext;->addNetStateListener(Lcom/yanhua/femv2/common/INetStateInterface;)V

    .line 112
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/FlowControl;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    .line 114
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/FlowControl;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/high16 v0, 0x1000000

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    const p1, 0x7f0c0032

    .line 116
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/FlowControl;->setContentView(I)V

    .line 118
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 119
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object p1

    sput-object p1, Lcom/yanhua/femv2/activity/FlowControl;->mShare:Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    .line 120
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/FlowControl;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "load_url_key"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl;->loadUrl:Ljava/lang/String;

    .line 121
    invoke-static {}, Lcom/yanhua/femv2/utils/Util;->isOnlineVersion()Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "file:///"

    aput-object v1, p1, v0

    const/4 v0, 0x1

    .line 122
    iget-object v1, p0, Lcom/yanhua/femv2/activity/FlowControl;->loadUrl:Ljava/lang/String;

    aput-object v1, p1, v0

    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl;->loadUrl:Ljava/lang/String;

    .line 124
    :cond_0
    new-instance p1, Landroid/os/Handler;

    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/FlowControl;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl;->mHandler:Landroid/os/Handler;

    const p1, 0x7f090170

    .line 125
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/FlowControl;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl;->flow_txt_devversion:Landroid/widget/TextView;

    .line 126
    new-instance p1, Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/FlowControl;->mWebView:Landroid/webkit/WebView;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/FlowControl;->DevversionHandler:Landroid/os/Handler;

    invoke-direct {p1, v0, v1, v2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;-><init>(Landroid/content/Context;Landroid/webkit/WebView;Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl;->mPresenter:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    .line 127
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/FlowControl;->reSizeInputHeight()V

    .line 128
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/FlowControl;->initView()V

    .line 129
    invoke-static {}, Lcom/hoho/android/usbserial/util/ThreadCachePoolUtil;->getInstance()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/activity/FlowControl$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/FlowControl$1;-><init>(Lcom/yanhua/femv2/activity/FlowControl;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 198
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->checkDevStatu()V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 414
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 415
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->mPresenter:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-virtual {v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->shutdown()V

    .line 417
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    .line 422
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->mWebView:Landroid/webkit/WebView;

    const-string v1, "external"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    .line 423
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->removeAllViews()V

    .line 424
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    .line 425
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->mContext:Landroid/content/Context;

    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/support/LanguageChange;->setLanguage(Landroid/content/Context;Ljava/lang/String;)Z

    .line 426
    invoke-static {p0}, Lcom/yanhua/femv2/common/AppContext;->removeNetStateListener(Lcom/yanhua/femv2/common/INetStateInterface;)V

    .line 427
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl;->DevversionHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onPause()V
    .locals 0

    .line 500
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 0

    .line 506
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void
.end method

.method public showHostPotHintDlg(Ljava/lang/Runnable;)V
    .locals 2

    .line 512
    new-instance v0, Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;-><init>(Landroid/content/Context;)V

    const v1, 0x7f1001d1

    .line 513
    invoke-virtual {p0, v1}, Lcom/yanhua/femv2/activity/FlowControl;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setMsg(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    const v1, 0x800003

    .line 514
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setGravity(I)Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    .line 515
    new-instance v1, Lcom/yanhua/femv2/activity/FlowControl$7;

    invoke-direct {v1, p0, v0, p1}, Lcom/yanhua/femv2/activity/FlowControl$7;-><init>(Lcom/yanhua/femv2/activity/FlowControl;Lcom/yanhua/femv2/ui/dlg/AlertDlg;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->setCallback(Lcom/yanhua/femv2/ui/dlg/IDlgBtnSelCallback;)V

    .line 522
    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->show()V

    return-void
.end method
