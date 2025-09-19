.class public Lcom/yanhua/femv2/net/SSDKWebViewClient;
.super Lcom/tencent/smtt/sdk/WebViewClient;
.source "SSDKWebViewClient.java"


# static fields
.field public static final ERROR_AUTHENTICATION:I = -0x4

.field public static final ERROR_BAD_URL:I = -0xc

.field public static final ERROR_CONNECT:I = -0x6

.field public static final ERROR_FAILED_SSL_HANDSHAKE:I = -0xb

.field public static final ERROR_FILE:I = -0xd

.field public static final ERROR_FILE_NOT_FOUND:I = -0xe

.field public static final ERROR_HOST_LOOKUP:I = -0x2

.field public static final ERROR_IO:I = -0x7

.field public static final ERROR_PROXY_AUTHENTICATION:I = -0x5

.field public static final ERROR_REDIRECT_LOOP:I = -0x9

.field public static final ERROR_TIMEOUT:I = -0x8

.field public static final ERROR_TOO_MANY_REQUESTS:I = -0xf

.field public static final ERROR_UNKNOWN:I = -0x1

.field public static final ERROR_UNSUPPORTED_AUTH_SCHEME:I = -0x3

.field public static final ERROR_UNSUPPORTED_SCHEME:I = -0xa


# instance fields
.field isFirstOpen:Z

.field private mActivity:Landroid/app/Activity;

.field private mContent:Landroid/content/Context;

.field private shareSDK:Lcom/yanhua/femv2/net/ShareSDKUtils;

.field private stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

.field private uploadMessage:Landroid/webkit/ValueCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/webkit/ValueCallback<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private uploadMessageAboveL:Landroid/webkit/ValueCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private wbClient:Lcom/tencent/smtt/sdk/WebViewClient;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/net/ShareSDKUtils;)V
    .locals 1

    .line 49
    invoke-direct {p0}, Lcom/tencent/smtt/sdk/WebViewClient;-><init>()V

    const/4 v0, 0x0

    .line 45
    iput-boolean v0, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->isFirstOpen:Z

    .line 50
    iput-object p1, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->shareSDK:Lcom/yanhua/femv2/net/ShareSDKUtils;

    return-void
.end method

.method private openImageChooserActivity()V
    .locals 3

    .line 418
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.OPENABLE"

    .line 419
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "image/*"

    .line 420
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 421
    iget-object v1, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->mActivity:Landroid/app/Activity;

    const-string v2, "Image Chooser"

    invoke-static {v0, v2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    const/16 v2, 0x2710

    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method


# virtual methods
.method public dismissProcessState()V
    .locals 1

    .line 366
    iget-object v0, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 367
    iget-object v0, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->dismiss()V

    :cond_0
    return-void
.end method

.method public doUpdateVisitedHistory(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;Z)V
    .locals 1

    .line 261
    iget-object v0, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->wbClient:Lcom/tencent/smtt/sdk/WebViewClient;

    if-eqz v0, :cond_0

    .line 262
    invoke-virtual {v0, p1, p2, p3}, Lcom/tencent/smtt/sdk/WebViewClient;->doUpdateVisitedHistory(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;Z)V

    :cond_0
    return-void
.end method

.method public getValueCallback()Landroid/webkit/ValueCallback;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/webkit/ValueCallback<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation

    .line 72
    iget-object v0, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->uploadMessage:Landroid/webkit/ValueCallback;

    return-object v0
.end method

.method public getValueCallbackList()Landroid/webkit/ValueCallback;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->uploadMessageAboveL:Landroid/webkit/ValueCallback;

    return-object v0
.end method

.method public onFormResubmission(Lcom/tencent/smtt/sdk/WebView;Landroid/os/Message;Landroid/os/Message;)V
    .locals 1

    .line 245
    iget-object v0, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->wbClient:Lcom/tencent/smtt/sdk/WebViewClient;

    if-eqz v0, :cond_0

    .line 246
    invoke-virtual {v0, p1, p2, p3}, Lcom/tencent/smtt/sdk/WebViewClient;->onFormResubmission(Lcom/tencent/smtt/sdk/WebView;Landroid/os/Message;Landroid/os/Message;)V

    goto :goto_0

    .line 248
    :cond_0
    invoke-virtual {p2}, Landroid/os/Message;->sendToTarget()V

    :goto_0
    return-void
.end method

.method public onLoadResource(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;)V
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->wbClient:Lcom/tencent/smtt/sdk/WebViewClient;

    if-eqz v0, :cond_0

    .line 161
    invoke-virtual {v0, p1, p2}, Lcom/tencent/smtt/sdk/WebViewClient;->onLoadResource(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onPageFinished(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;)V
    .locals 1

    .line 146
    invoke-virtual {p0}, Lcom/yanhua/femv2/net/SSDKWebViewClient;->dismissProcessState()V

    .line 147
    iget-object v0, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->wbClient:Lcom/tencent/smtt/sdk/WebViewClient;

    if-eqz v0, :cond_0

    .line 148
    invoke-virtual {v0, p1, p2}, Lcom/tencent/smtt/sdk/WebViewClient;->onPageFinished(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onPageStarted(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 120
    iget-boolean v0, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->isFirstOpen:Z

    if-nez v0, :cond_1

    if-eqz p2, :cond_1

    const-string v0, "http://112.124.26.243:9902/phone/index.html#/"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "http://www.acdpmaster.com/cn/Functionch.html"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "http://www.acdpmaster.com/"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    .line 124
    iput-boolean v0, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->isFirstOpen:Z

    :cond_1
    const-string v0, "sharesdk://init"

    .line 126
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 127
    iget-object p1, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->shareSDK:Lcom/yanhua/femv2/net/ShareSDKUtils;

    invoke-virtual {p1}, Lcom/yanhua/femv2/net/ShareSDKUtils;->onInit()V

    return-void

    .line 131
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->wbClient:Lcom/tencent/smtt/sdk/WebViewClient;

    if-eqz v0, :cond_3

    .line 132
    invoke-virtual {v0, p1, p2, p3}, Lcom/tencent/smtt/sdk/WebViewClient;->onPageStarted(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    :cond_3
    return-void
.end method

.method public onReceivedError(Lcom/tencent/smtt/sdk/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 229
    iget-object v0, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->wbClient:Lcom/tencent/smtt/sdk/WebViewClient;

    if-eqz v0, :cond_0

    .line 230
    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/tencent/smtt/sdk/WebViewClient;->onReceivedError(Lcom/tencent/smtt/sdk/WebView;ILjava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onReceivedHttpAuthRequest(Lcom/tencent/smtt/sdk/WebView;Lcom/tencent/smtt/export/external/interfaces/HttpAuthHandler;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 299
    iget-object v0, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->wbClient:Lcom/tencent/smtt/sdk/WebViewClient;

    if-eqz v0, :cond_0

    .line 300
    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/tencent/smtt/sdk/WebViewClient;->onReceivedHttpAuthRequest(Lcom/tencent/smtt/sdk/WebView;Lcom/tencent/smtt/export/external/interfaces/HttpAuthHandler;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 302
    :cond_0
    invoke-interface {p2}, Lcom/tencent/smtt/export/external/interfaces/HttpAuthHandler;->cancel()V

    :goto_0
    return-void
.end method

.method public onReceivedSslError(Lcom/tencent/smtt/sdk/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 0

    .line 280
    iget-object p1, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->wbClient:Lcom/tencent/smtt/sdk/WebViewClient;

    if-eqz p1, :cond_0

    goto :goto_0

    .line 283
    :cond_0
    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->cancel()V

    :goto_0
    return-void
.end method

.method public onScaleChanged(Lcom/tencent/smtt/sdk/WebView;FF)V
    .locals 1

    .line 351
    iget-object v0, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->wbClient:Lcom/tencent/smtt/sdk/WebViewClient;

    if-eqz v0, :cond_0

    .line 352
    invoke-virtual {v0, p1, p2, p3}, Lcom/tencent/smtt/sdk/WebViewClient;->onScaleChanged(Lcom/tencent/smtt/sdk/WebView;FF)V

    :cond_0
    return-void
.end method

.method public onShowFileChooser(Lcom/tencent/smtt/sdk/WebView;Lcom/tencent/smtt/sdk/ValueCallback;Lcom/tencent/smtt/sdk/WebChromeClient$FileChooserParams;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/smtt/sdk/WebView;",
            "Lcom/tencent/smtt/sdk/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;",
            "Lcom/tencent/smtt/sdk/WebChromeClient$FileChooserParams;",
            ")Z"
        }
    .end annotation

    .line 411
    iput-object p2, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->uploadMessageAboveL:Landroid/webkit/ValueCallback;

    .line 412
    invoke-direct {p0}, Lcom/yanhua/femv2/net/SSDKWebViewClient;->openImageChooserActivity()V

    const/4 p1, 0x1

    return p1
.end method

.method public onTooManyRedirects(Lcom/tencent/smtt/sdk/WebView;Landroid/os/Message;Landroid/os/Message;)V
    .locals 1

    .line 179
    iget-object v0, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->wbClient:Lcom/tencent/smtt/sdk/WebViewClient;

    if-eqz v0, :cond_0

    .line 180
    invoke-virtual {v0, p1, p2, p3}, Lcom/tencent/smtt/sdk/WebViewClient;->onTooManyRedirects(Lcom/tencent/smtt/sdk/WebView;Landroid/os/Message;Landroid/os/Message;)V

    goto :goto_0

    .line 182
    :cond_0
    invoke-virtual {p2}, Landroid/os/Message;->sendToTarget()V

    :goto_0
    return-void
.end method

.method public onUnhandledKeyEvent(Lcom/tencent/smtt/sdk/WebView;Landroid/view/KeyEvent;)V
    .locals 1

    .line 337
    iget-object v0, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->wbClient:Lcom/tencent/smtt/sdk/WebViewClient;

    if-eqz v0, :cond_0

    .line 338
    invoke-virtual {v0, p1, p2}, Lcom/tencent/smtt/sdk/WebViewClient;->onUnhandledKeyEvent(Lcom/tencent/smtt/sdk/WebView;Landroid/view/KeyEvent;)V

    :cond_0
    return-void
.end method

.method public openFileChooser(Lcom/tencent/smtt/sdk/ValueCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/smtt/sdk/ValueCallback<",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    .line 393
    iput-object p1, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->uploadMessage:Landroid/webkit/ValueCallback;

    .line 394
    invoke-direct {p0}, Lcom/yanhua/femv2/net/SSDKWebViewClient;->openImageChooserActivity()V

    return-void
.end method

.method public openFileChooser(Lcom/tencent/smtt/sdk/ValueCallback;Ljava/lang/String;)V
    .locals 0

    .line 399
    iput-object p1, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->uploadMessage:Landroid/webkit/ValueCallback;

    .line 400
    invoke-direct {p0}, Lcom/yanhua/femv2/net/SSDKWebViewClient;->openImageChooserActivity()V

    return-void
.end method

.method public openFileChooser(Lcom/tencent/smtt/sdk/ValueCallback;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/smtt/sdk/ValueCallback<",
            "Landroid/net/Uri;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 405
    iput-object p1, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->uploadMessage:Landroid/webkit/ValueCallback;

    .line 406
    invoke-direct {p0}, Lcom/yanhua/femv2/net/SSDKWebViewClient;->openImageChooserActivity()V

    return-void
.end method

.method public setContext(Landroid/content/Context;)V
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->mContent:Landroid/content/Context;

    return-void
.end method

.method public setValueCallback(Landroid/app/Activity;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->mActivity:Landroid/app/Activity;

    return-void
.end method

.method public setValueCallback(Landroid/webkit/ValueCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/ValueCallback<",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    .line 61
    iput-object p1, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->uploadMessage:Landroid/webkit/ValueCallback;

    return-void
.end method

.method public setValueCallbackList(Landroid/webkit/ValueCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    .line 65
    iput-object p1, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->uploadMessageAboveL:Landroid/webkit/ValueCallback;

    return-void
.end method

.method public setWebViewClient(Lcom/tencent/smtt/sdk/WebViewClient;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->wbClient:Lcom/tencent/smtt/sdk/WebViewClient;

    return-void
.end method

.method public shouldOverrideKeyEvent(Lcom/tencent/smtt/sdk/WebView;Landroid/view/KeyEvent;)Z
    .locals 1

    .line 319
    iget-object v0, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->wbClient:Lcom/tencent/smtt/sdk/WebViewClient;

    if-eqz v0, :cond_0

    .line 320
    invoke-virtual {v0, p1, p2}, Lcom/tencent/smtt/sdk/WebViewClient;->shouldOverrideKeyEvent(Lcom/tencent/smtt/sdk/WebView;Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public shouldOverrideUrlLoading(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;)Z
    .locals 3

    const-string v0, "sharesdk://init"

    .line 92
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 93
    iget-object p1, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->shareSDK:Lcom/yanhua/femv2/net/ShareSDKUtils;

    invoke-virtual {p1}, Lcom/yanhua/femv2/net/ShareSDKUtils;->onInit()V

    return v1

    :cond_0
    const-string v0, "weixin://wap/pay"

    .line 96
    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 97
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v2, "android.intent.action.VIEW"

    .line 98
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 99
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/high16 p2, 0x10000000

    .line 100
    invoke-virtual {v0, p2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 101
    invoke-virtual {p1}, Lcom/tencent/smtt/sdk/WebView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return v1

    .line 104
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->wbClient:Lcom/tencent/smtt/sdk/WebViewClient;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p1, p2}, Lcom/tencent/smtt/sdk/WebViewClient;->shouldOverrideUrlLoading(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;)Z

    move-result p1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public showProcessState(Ljava/lang/String;)V
    .locals 2

    .line 357
    iget-object v0, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->mContent:Landroid/content/Context;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    if-nez v1, :cond_0

    .line 358
    new-instance v1, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-direct {v1, v0}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 360
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setCancelable(Z)V

    .line 361
    iget-object v0, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->setMessage(Ljava/lang/String;)Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    .line 362
    iget-object p1, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->isShowing()Z

    move-result p1

    if-nez p1, :cond_1

    .line 363
    iget-object p1, p0, Lcom/yanhua/femv2/net/SSDKWebViewClient;->stateDlg:Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/BussinessStateDlg;->show()V

    :cond_1
    return-void
.end method
