.class public Lcom/yanhua/femv2/support/WebViewHelper;
.super Ljava/lang/Object;
.source "WebViewHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/support/WebViewHelper$ClearWebViewCacheCallback;
    }
.end annotation


# static fields
.field private static final DB_CACHE_FILE_WEB_VIEW:Ljava/lang/String; = "webview.db"

.field private static final DB_CACHE_FILE_WEB_VIEW_CACHE:Ljava/lang/String; = "webviewCache.db"

.field private static final TAG:Ljava/lang/String;

.field private static final URL_CACHE_FILE:Ljava/lang/String; = "webviewCache"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    const-class v0, Lcom/yanhua/femv2/support/WebViewHelper;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/support/WebViewHelper;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 18
    sget-object v0, Lcom/yanhua/femv2/support/WebViewHelper;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method public static clearWebViewCache(Landroid/content/Context;Lcom/yanhua/femv2/support/WebViewHelper$ClearWebViewCacheCallback;)V
    .locals 2

    .line 57
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/support/WebViewHelper$1;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/support/WebViewHelper$1;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/support/WebViewHelper$ClearWebViewCacheCallback;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static setWebViewSettings(Landroid/webkit/WebSettings;)Landroid/webkit/WebSettings;
    .locals 2

    const/4 v0, 0x1

    .line 26
    invoke-virtual {p0, v0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 30
    invoke-virtual {p0, v0}, Landroid/webkit/WebSettings;->setSupportMultipleWindows(Z)V

    .line 31
    invoke-virtual {p0, v0}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 32
    invoke-virtual {p0, v0}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 34
    invoke-virtual {p0, v0}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 35
    invoke-virtual {p0, v0}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    const/4 v1, 0x0

    .line 36
    invoke-virtual {p0, v1}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    .line 45
    invoke-virtual {p0, v0}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 47
    invoke-virtual {p0, v0}, Landroid/webkit/WebSettings;->setJavaScriptCanOpenWindowsAutomatically(Z)V

    .line 48
    sget-object v1, Landroid/webkit/WebSettings$PluginState;->ON:Landroid/webkit/WebSettings$PluginState;

    invoke-virtual {p0, v1}, Landroid/webkit/WebSettings;->setPluginState(Landroid/webkit/WebSettings$PluginState;)V

    .line 50
    invoke-virtual {p0, v0}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    .line 51
    invoke-virtual {p0, v0}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    return-object p0
.end method
