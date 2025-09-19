.class public Lwendu/dsbridge/DWebView;
.super Lcom/tencent/smtt/sdk/WebView;
.source "DWebView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lwendu/dsbridge/DWebView$CallInfo;,
        Lwendu/dsbridge/DWebView$JavascriptCloseWindowListener;,
        Lwendu/dsbridge/DWebView$RequestInfo;,
        Lwendu/dsbridge/DWebView$MyHandler;
    }
.end annotation


# static fields
.field private static final BRIDGE_NAME:Ljava/lang/String; = "_dsbridge"

.field private static final EXEC_SCRIPT:I = 0x1

.field private static final JS_CLOSE_WINDOW:I = 0x4

.field private static final JS_RETURN_VALUE:I = 0x5

.field private static final LOAD_URL:I = 0x2

.field private static final LOAD_URL_WITH_HEADERS:I = 0x3

.field private static final LOG_TAG:Ljava/lang/String; = "dsBridge"

.field private static isDebug:Z = false


# instance fields
.field private APP_CACHE_DIRNAME:Ljava/lang/String;

.field private volatile alertboxBlock:Z

.field callID:I

.field private callInfoList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lwendu/dsbridge/DWebView$CallInfo;",
            ">;"
        }
    .end annotation
.end field

.field handlerMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lwendu/dsbridge/OnReturnValue;",
            ">;"
        }
    .end annotation
.end field

.field private javaScriptNamespaceInterfaces:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private javascriptCloseWindowListener:Lwendu/dsbridge/DWebView$JavascriptCloseWindowListener;

.field private mWebChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

.field mainThreadHandler:Lwendu/dsbridge/DWebView$MyHandler;

.field webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 154
    invoke-direct {p0, p1}, Lcom/tencent/smtt/sdk/WebView;-><init>(Landroid/content/Context;)V

    .line 59
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lwendu/dsbridge/DWebView;->javaScriptNamespaceInterfaces:Ljava/util/Map;

    const/4 p1, 0x0

    .line 61
    iput p1, p0, Lwendu/dsbridge/DWebView;->callID:I

    const/4 p1, 0x0

    .line 68
    iput-object p1, p0, Lwendu/dsbridge/DWebView;->mainThreadHandler:Lwendu/dsbridge/DWebView$MyHandler;

    const/4 v0, 0x1

    .line 69
    iput-boolean v0, p0, Lwendu/dsbridge/DWebView;->alertboxBlock:Z

    .line 70
    iput-object p1, p0, Lwendu/dsbridge/DWebView;->javascriptCloseWindowListener:Lwendu/dsbridge/DWebView$JavascriptCloseWindowListener;

    .line 71
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lwendu/dsbridge/DWebView;->callInfoList:Ljava/util/ArrayList;

    .line 139
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lwendu/dsbridge/DWebView;->handlerMap:Ljava/util/Map;

    .line 577
    new-instance p1, Lwendu/dsbridge/DWebView$3;

    invoke-direct {p1, p0}, Lwendu/dsbridge/DWebView$3;-><init>(Lwendu/dsbridge/DWebView;)V

    iput-object p1, p0, Lwendu/dsbridge/DWebView;->mWebChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    .line 155
    invoke-virtual {p0}, Lwendu/dsbridge/DWebView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 149
    invoke-direct {p0, p1, p2}, Lcom/tencent/smtt/sdk/WebView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 59
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lwendu/dsbridge/DWebView;->javaScriptNamespaceInterfaces:Ljava/util/Map;

    const/4 p1, 0x0

    .line 61
    iput p1, p0, Lwendu/dsbridge/DWebView;->callID:I

    const/4 p1, 0x0

    .line 68
    iput-object p1, p0, Lwendu/dsbridge/DWebView;->mainThreadHandler:Lwendu/dsbridge/DWebView$MyHandler;

    const/4 p2, 0x1

    .line 69
    iput-boolean p2, p0, Lwendu/dsbridge/DWebView;->alertboxBlock:Z

    .line 70
    iput-object p1, p0, Lwendu/dsbridge/DWebView;->javascriptCloseWindowListener:Lwendu/dsbridge/DWebView$JavascriptCloseWindowListener;

    .line 71
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lwendu/dsbridge/DWebView;->callInfoList:Ljava/util/ArrayList;

    .line 139
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lwendu/dsbridge/DWebView;->handlerMap:Ljava/util/Map;

    .line 577
    new-instance p1, Lwendu/dsbridge/DWebView$3;

    invoke-direct {p1, p0}, Lwendu/dsbridge/DWebView$3;-><init>(Lwendu/dsbridge/DWebView;)V

    iput-object p1, p0, Lwendu/dsbridge/DWebView;->mWebChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    .line 150
    invoke-virtual {p0}, Lwendu/dsbridge/DWebView;->init()V

    return-void
.end method

.method private _evaluateJavascript(Ljava/lang/String;)V
    .locals 2

    .line 409
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    .line 410
    invoke-static {p0, p1, v0}, Lwendu/dsbridge/DWebView;->access$901(Lwendu/dsbridge/DWebView;Ljava/lang/String;Lcom/tencent/smtt/sdk/ValueCallback;)V

    goto :goto_0

    .line 412
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "javascript:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lwendu/dsbridge/DWebView;->loadUrl(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method static synthetic access$000(Lwendu/dsbridge/DWebView;Ljava/lang/String;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1}, Lwendu/dsbridge/DWebView;->_evaluateJavascript(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$101(Lwendu/dsbridge/DWebView;Ljava/lang/String;)V
    .locals 0

    .line 55
    invoke-super {p0, p1}, Lcom/tencent/smtt/sdk/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$201(Lwendu/dsbridge/DWebView;Ljava/lang/String;Ljava/util/Map;)V
    .locals 0

    .line 55
    invoke-super {p0, p1, p2}, Lcom/tencent/smtt/sdk/WebView;->loadUrl(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method static synthetic access$300(Lwendu/dsbridge/DWebView;)Lwendu/dsbridge/DWebView$JavascriptCloseWindowListener;
    .locals 0

    .line 55
    iget-object p0, p0, Lwendu/dsbridge/DWebView;->javascriptCloseWindowListener:Lwendu/dsbridge/DWebView$JavascriptCloseWindowListener;

    return-object p0
.end method

.method static synthetic access$400()Z
    .locals 1

    .line 55
    sget-boolean v0, Lwendu/dsbridge/DWebView;->isDebug:Z

    return v0
.end method

.method static synthetic access$500(Lwendu/dsbridge/DWebView;Ljava/lang/String;)[Ljava/lang/String;
    .locals 0

    .line 55
    invoke-direct {p0, p1}, Lwendu/dsbridge/DWebView;->parseNamespace(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lwendu/dsbridge/DWebView;)Ljava/util/Map;
    .locals 0

    .line 55
    iget-object p0, p0, Lwendu/dsbridge/DWebView;->javaScriptNamespaceInterfaces:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$700(Lwendu/dsbridge/DWebView;)Z
    .locals 0

    .line 55
    iget-boolean p0, p0, Lwendu/dsbridge/DWebView;->alertboxBlock:Z

    return p0
.end method

.method static synthetic access$702(Lwendu/dsbridge/DWebView;Z)Z
    .locals 0

    .line 55
    iput-boolean p1, p0, Lwendu/dsbridge/DWebView;->alertboxBlock:Z

    return p1
.end method

.method static synthetic access$800(Lwendu/dsbridge/DWebView;)V
    .locals 0

    .line 55
    invoke-direct {p0}, Lwendu/dsbridge/DWebView;->dispatchStartupQueue()V

    return-void
.end method

.method static synthetic access$901(Lwendu/dsbridge/DWebView;Ljava/lang/String;Lcom/tencent/smtt/sdk/ValueCallback;)V
    .locals 0

    .line 55
    invoke-super {p0, p1, p2}, Lcom/tencent/smtt/sdk/WebView;->evaluateJavascript(Ljava/lang/String;Lcom/tencent/smtt/sdk/ValueCallback;)V

    return-void
.end method

.method private addInternalJavascriptObject()V
    .locals 2

    .line 331
    new-instance v0, Lwendu/dsbridge/DWebView$2;

    invoke-direct {v0, p0}, Lwendu/dsbridge/DWebView$2;-><init>(Lwendu/dsbridge/DWebView;)V

    const-string v1, "_dsb"

    invoke-virtual {p0, v0, v1}, Lwendu/dsbridge/DWebView;->addJavascriptObject(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method private dispatchJavascriptCall(Lwendu/dsbridge/DWebView$CallInfo;)V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 504
    invoke-virtual {p1}, Lwendu/dsbridge/DWebView$CallInfo;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "window._handleMessageFromNative(%s)"

    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lwendu/dsbridge/DWebView;->evaluateJavascript(Ljava/lang/String;)V

    return-void
.end method

.method private declared-synchronized dispatchStartupQueue()V
    .locals 2

    monitor-enter p0

    .line 497
    :try_start_0
    iget-object v0, p0, Lwendu/dsbridge/DWebView;->callInfoList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lwendu/dsbridge/DWebView$CallInfo;

    .line 498
    invoke-direct {p0, v1}, Lwendu/dsbridge/DWebView;->dispatchJavascriptCall(Lwendu/dsbridge/DWebView$CallInfo;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 500
    iput-object v0, p0, Lwendu/dsbridge/DWebView;->callInfoList:Ljava/util/ArrayList;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 501
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private parseNamespace(Ljava/lang/String;)[Ljava/lang/String;
    .locals 4

    const/16 v0, 0x2e

    .line 320
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-eq v0, v3, :cond_0

    .line 323
    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    add-int/2addr v0, v1

    .line 324
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string v3, ""

    :goto_0
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    aput-object v3, v0, v2

    aput-object p1, v0, v1

    return-object v0
.end method

.method public static setWebContentsDebuggingEnabled(Z)V
    .locals 2

    .line 164
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    if-lt v0, v1, :cond_0

    .line 165
    invoke-static {p0}, Lcom/tencent/smtt/sdk/WebView;->setWebContentsDebuggingEnabled(Z)V

    .line 167
    :cond_0
    sput-boolean p0, Lwendu/dsbridge/DWebView;->isDebug:Z

    return-void
.end method


# virtual methods
.method public addJavascriptObject(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 1

    if-nez p2, :cond_0

    const-string p2, ""

    :cond_0
    if-eqz p1, :cond_1

    .line 551
    iget-object v0, p0, Lwendu/dsbridge/DWebView;->javaScriptNamespaceInterfaces:Ljava/util/Map;

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method public callHandler(Ljava/lang/String;Lwendu/dsbridge/OnReturnValue;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Lwendu/dsbridge/OnReturnValue<",
            "TT;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 526
    invoke-virtual {p0, p1, v0, p2}, Lwendu/dsbridge/DWebView;->callHandler(Ljava/lang/String;[Ljava/lang/Object;Lwendu/dsbridge/OnReturnValue;)V

    return-void
.end method

.method public callHandler(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    .line 523
    invoke-virtual {p0, p1, p2, v0}, Lwendu/dsbridge/DWebView;->callHandler(Ljava/lang/String;[Ljava/lang/Object;Lwendu/dsbridge/OnReturnValue;)V

    return-void
.end method

.method public declared-synchronized callHandler(Ljava/lang/String;[Ljava/lang/Object;Lwendu/dsbridge/OnReturnValue;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            "Lwendu/dsbridge/OnReturnValue<",
            "TT;>;)V"
        }
    .end annotation

    monitor-enter p0

    .line 509
    :try_start_0
    new-instance v0, Lwendu/dsbridge/DWebView$CallInfo;

    iget v1, p0, Lwendu/dsbridge/DWebView;->callID:I

    invoke-direct {v0, p0, p1, v1, p2}, Lwendu/dsbridge/DWebView$CallInfo;-><init>(Lwendu/dsbridge/DWebView;Ljava/lang/String;I[Ljava/lang/Object;)V

    if-eqz p3, :cond_0

    .line 511
    iget-object p1, p0, Lwendu/dsbridge/DWebView;->handlerMap:Ljava/util/Map;

    iget p2, p0, Lwendu/dsbridge/DWebView;->callID:I

    add-int/lit8 v1, p2, 0x1

    iput v1, p0, Lwendu/dsbridge/DWebView;->callID:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 514
    :cond_0
    iget-object p1, p0, Lwendu/dsbridge/DWebView;->callInfoList:Ljava/util/ArrayList;

    if-eqz p1, :cond_1

    .line 515
    iget-object p1, p0, Lwendu/dsbridge/DWebView;->callInfoList:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 517
    :cond_1
    invoke-direct {p0, v0}, Lwendu/dsbridge/DWebView;->dispatchJavascriptCall(Lwendu/dsbridge/DWebView$CallInfo;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 520
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public clearCache(Z)V
    .locals 3

    .line 894
    invoke-super {p0, p1}, Lcom/tencent/smtt/sdk/WebView;->clearCache(Z)V

    .line 895
    invoke-static {}, Lcom/tencent/smtt/sdk/CookieManager;->getInstance()Lcom/tencent/smtt/sdk/CookieManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tencent/smtt/sdk/CookieManager;->removeAllCookie()V

    .line 896
    invoke-virtual {p0}, Lwendu/dsbridge/DWebView;->getContext()Landroid/content/Context;

    move-result-object p1

    :try_start_0
    const-string v0, "webview.db"

    .line 898
    invoke-virtual {p1, v0}, Landroid/content/Context;->deleteDatabase(Ljava/lang/String;)Z

    const-string v0, "webviewCache.db"

    .line 899
    invoke-virtual {p1, v0}, Landroid/content/Context;->deleteDatabase(Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 901
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 904
    :goto_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lwendu/dsbridge/DWebView;->APP_CACHE_DIRNAME:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 905
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p1

    .line 906
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/webviewCache"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 908
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 909
    invoke-virtual {p0, v1}, Lwendu/dsbridge/DWebView;->deleteFile(Ljava/io/File;)V

    .line 912
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 913
    invoke-virtual {p0, v0}, Lwendu/dsbridge/DWebView;->deleteFile(Ljava/io/File;)V

    :cond_1
    return-void
.end method

.method public deleteFile(Ljava/io/File;)V
    .locals 3

    .line 918
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 919
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 920
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    goto :goto_1

    .line 921
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 922
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    .line 923
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    .line 924
    aget-object v2, v0, v1

    invoke-virtual {p0, v2}, Lwendu/dsbridge/DWebView;->deleteFile(Ljava/io/File;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 927
    :cond_1
    :goto_1
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    goto :goto_2

    .line 929
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "delete file no exists "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Webview"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    return-void
.end method

.method public disableJavascriptDialogBlock(Z)V
    .locals 0

    xor-int/lit8 p1, p1, 0x1

    .line 569
    iput-boolean p1, p0, Lwendu/dsbridge/DWebView;->alertboxBlock:Z

    return-void
.end method

.method public evaluateJavascript(Ljava/lang/String;)V
    .locals 2

    .line 423
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 424
    invoke-direct {p0, p1}, Lwendu/dsbridge/DWebView;->_evaluateJavascript(Ljava/lang/String;)V

    goto :goto_0

    .line 426
    :cond_0
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    const/4 v1, 0x1

    .line 427
    iput v1, v0, Landroid/os/Message;->what:I

    .line 428
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 429
    iget-object p1, p0, Lwendu/dsbridge/DWebView;->mainThreadHandler:Lwendu/dsbridge/DWebView$MyHandler;

    invoke-virtual {p1, v0}, Lwendu/dsbridge/DWebView$MyHandler;->sendMessage(Landroid/os/Message;)Z

    :goto_0
    return-void
.end method

.method public hasJavascriptMethod(Ljava/lang/String;Lwendu/dsbridge/OnReturnValue;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lwendu/dsbridge/OnReturnValue<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "_hasJavascriptMethod"

    .line 537
    invoke-virtual {p0, p1, v0, p2}, Lwendu/dsbridge/DWebView;->callHandler(Ljava/lang/String;[Ljava/lang/Object;Lwendu/dsbridge/OnReturnValue;)V

    return-void
.end method

.method init()V
    .locals 5

    .line 172
    new-instance v0, Lwendu/dsbridge/DWebView$MyHandler;

    invoke-virtual {p0}, Lwendu/dsbridge/DWebView;->getContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    invoke-direct {v0, p0, v1}, Lwendu/dsbridge/DWebView$MyHandler;-><init>(Lwendu/dsbridge/DWebView;Landroid/app/Activity;)V

    iput-object v0, p0, Lwendu/dsbridge/DWebView;->mainThreadHandler:Lwendu/dsbridge/DWebView$MyHandler;

    .line 173
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lwendu/dsbridge/DWebView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/webcache"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lwendu/dsbridge/DWebView;->APP_CACHE_DIRNAME:Ljava/lang/String;

    .line 174
    invoke-virtual {p0}, Lwendu/dsbridge/DWebView;->getSettings()Lcom/tencent/smtt/sdk/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    .line 175
    invoke-virtual {v0, v1}, Lcom/tencent/smtt/sdk/WebSettings;->setDomStorageEnabled(Z)V

    .line 176
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v3, 0x0

    const/16 v4, 0x15

    if-lt v2, v4, :cond_0

    .line 177
    invoke-static {}, Lcom/tencent/smtt/sdk/CookieManager;->getInstance()Lcom/tencent/smtt/sdk/CookieManager;

    move-result-object v2

    invoke-virtual {v2, p0, v1}, Lcom/tencent/smtt/sdk/CookieManager;->setAcceptThirdPartyCookies(Lcom/tencent/smtt/sdk/WebView;Z)V

    .line 178
    invoke-virtual {v0, v3}, Lcom/tencent/smtt/sdk/WebSettings;->setMixedContentMode(I)V

    .line 180
    :cond_0
    invoke-virtual {v0, v3}, Lcom/tencent/smtt/sdk/WebSettings;->setAllowFileAccess(Z)V

    .line 181
    invoke-virtual {v0, v3}, Lcom/tencent/smtt/sdk/WebSettings;->setAppCacheEnabled(Z)V

    const/4 v2, 0x2

    .line 182
    invoke-virtual {v0, v2}, Lcom/tencent/smtt/sdk/WebSettings;->setCacheMode(I)V

    .line 183
    invoke-virtual {v0, v1}, Lcom/tencent/smtt/sdk/WebSettings;->setJavaScriptEnabled(Z)V

    .line 184
    invoke-virtual {v0, v1}, Lcom/tencent/smtt/sdk/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 185
    invoke-virtual {v0, v1}, Lcom/tencent/smtt/sdk/WebSettings;->setSupportMultipleWindows(Z)V

    .line 186
    iget-object v2, p0, Lwendu/dsbridge/DWebView;->APP_CACHE_DIRNAME:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/tencent/smtt/sdk/WebSettings;->setAppCachePath(Ljava/lang/String;)V

    .line 187
    invoke-virtual {v0, v1}, Lcom/tencent/smtt/sdk/WebSettings;->setUseWideViewPort(Z)V

    .line 188
    iget-object v0, p0, Lwendu/dsbridge/DWebView;->mWebChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    invoke-super {p0, v0}, Lcom/tencent/smtt/sdk/WebView;->setWebChromeClient(Lcom/tencent/smtt/sdk/WebChromeClient;)V

    .line 189
    invoke-direct {p0}, Lwendu/dsbridge/DWebView;->addInternalJavascriptObject()V

    .line 190
    new-instance v0, Lwendu/dsbridge/DWebView$1;

    invoke-direct {v0, p0}, Lwendu/dsbridge/DWebView$1;-><init>(Lwendu/dsbridge/DWebView;)V

    const-string v1, "_dsbridge"

    invoke-super {p0, v0, v1}, Lcom/tencent/smtt/sdk/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public loadUrl(Ljava/lang/String;)V
    .locals 2

    .line 441
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    const/4 v1, 0x2

    .line 442
    iput v1, v0, Landroid/os/Message;->what:I

    .line 443
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 444
    iget-object p1, p0, Lwendu/dsbridge/DWebView;->mainThreadHandler:Lwendu/dsbridge/DWebView$MyHandler;

    invoke-virtual {p1, v0}, Lwendu/dsbridge/DWebView$MyHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public loadUrl(Ljava/lang/String;Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 456
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    const/4 v1, 0x3

    .line 457
    iput v1, v0, Landroid/os/Message;->what:I

    .line 458
    new-instance v1, Lwendu/dsbridge/DWebView$RequestInfo;

    invoke-direct {v1, p0, p1, p2}, Lwendu/dsbridge/DWebView$RequestInfo;-><init>(Lwendu/dsbridge/DWebView;Ljava/lang/String;Ljava/util/Map;)V

    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 459
    iget-object p1, p0, Lwendu/dsbridge/DWebView;->mainThreadHandler:Lwendu/dsbridge/DWebView$MyHandler;

    invoke-virtual {p1, v0}, Lwendu/dsbridge/DWebView$MyHandler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public removeJavascriptObject(Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    const-string p1, ""

    .line 563
    :cond_0
    iget-object v0, p0, Lwendu/dsbridge/DWebView;->javaScriptNamespaceInterfaces:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setJavascriptCloseWindowListener(Lwendu/dsbridge/DWebView$JavascriptCloseWindowListener;)V
    .locals 0

    .line 466
    iput-object p1, p0, Lwendu/dsbridge/DWebView;->javascriptCloseWindowListener:Lwendu/dsbridge/DWebView$JavascriptCloseWindowListener;

    return-void
.end method

.method public setWebChromeClient(Lcom/tencent/smtt/sdk/WebChromeClient;)V
    .locals 0

    .line 574
    iput-object p1, p0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    return-void
.end method
