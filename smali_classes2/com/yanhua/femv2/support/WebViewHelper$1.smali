.class Lcom/yanhua/femv2/support/WebViewHelper$1;
.super Ljava/lang/Object;
.source "WebViewHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/support/WebViewHelper;->clearWebViewCache(Landroid/content/Context;Lcom/yanhua/femv2/support/WebViewHelper$ClearWebViewCacheCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cacheCallback:Lcom/yanhua/femv2/support/WebViewHelper$ClearWebViewCacheCallback;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/support/WebViewHelper$ClearWebViewCacheCallback;)V
    .locals 0

    .line 57
    iput-object p1, p0, Lcom/yanhua/femv2/support/WebViewHelper$1;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/yanhua/femv2/support/WebViewHelper$1;->val$cacheCallback:Lcom/yanhua/femv2/support/WebViewHelper$ClearWebViewCacheCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 70
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/support/WebViewHelper$1;->val$context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 75
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->isFolderExist(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 76
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->clearDirStake(Ljava/lang/String;)V

    .line 77
    invoke-static {}, Lcom/yanhua/femv2/support/WebViewHelper;->access$000()Ljava/lang/String;

    move-result-object v1

    const-string v2, "clearWebViewCache"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5220\u9664WebView\u7f13\u5b58\u6587\u4ef6:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v2, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/support/WebViewHelper$1;->val$cacheCallback:Lcom/yanhua/femv2/support/WebViewHelper$ClearWebViewCacheCallback;

    if-eqz v0, :cond_1

    .line 81
    iget-object v0, p0, Lcom/yanhua/femv2/support/WebViewHelper$1;->val$cacheCallback:Lcom/yanhua/femv2/support/WebViewHelper$ClearWebViewCacheCallback;

    invoke-interface {v0}, Lcom/yanhua/femv2/support/WebViewHelper$ClearWebViewCacheCallback;->onResult()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 83
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 84
    iget-object v1, p0, Lcom/yanhua/femv2/support/WebViewHelper$1;->val$cacheCallback:Lcom/yanhua/femv2/support/WebViewHelper$ClearWebViewCacheCallback;

    if-eqz v1, :cond_1

    .line 85
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lcom/yanhua/femv2/support/WebViewHelper$ClearWebViewCacheCallback;->onError(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
