.class Lcom/yanhua/femv2/activity/FlowControl$5;
.super Landroid/webkit/WebViewClient;
.source "FlowControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/FlowControl;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/FlowControl;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/FlowControl;)V
    .locals 0

    .line 307
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl$5;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageCommitVisible(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 388
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageCommitVisible(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 318
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 319
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl$5;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/FlowControl;->access$200(Lcom/yanhua/femv2/activity/FlowControl;)Ljava/util/Stack;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 311
    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebViewClient;->onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    .line 312
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl$5;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/FlowControl;->access$400(Lcom/yanhua/femv2/activity/FlowControl;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 313
    iget-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl$5;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/FlowControl;->access$500(Lcom/yanhua/femv2/activity/FlowControl;)V

    :cond_0
    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V
    .locals 0

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 5

    .line 355
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl$5;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/FlowControl;->access$600(Lcom/yanhua/femv2/activity/FlowControl;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/4 v0, 0x1

    .line 357
    :try_start_0
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "UTF-8"

    invoke-static {v2, v3}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 358
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    const-string v4, "key"

    invoke-virtual {v3, v4}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 360
    iget-object v4, p0, Lcom/yanhua/femv2/activity/FlowControl$5;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-static {v4, v2}, Lcom/yanhua/femv2/activity/FlowControl;->access$700(Lcom/yanhua/femv2/activity/FlowControl;Ljava/lang/String;)V

    const-string v2, "main"

    .line 361
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 362
    iget-object v2, p0, Lcom/yanhua/femv2/activity/FlowControl$5;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-virtual {v2, v1}, Lcom/yanhua/femv2/activity/FlowControl;->endThis(I)V

    return v0

    :cond_0
    const-string v1, "static"

    .line 365
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 366
    iget-object v1, p0, Lcom/yanhua/femv2/activity/FlowControl$5;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-static {v1, v3}, Lcom/yanhua/femv2/activity/FlowControl;->access$802(Lcom/yanhua/femv2/activity/FlowControl;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string v1, "business"

    .line 367
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 368
    iget-object v1, p0, Lcom/yanhua/femv2/activity/FlowControl$5;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-static {v1, v3}, Lcom/yanhua/femv2/activity/FlowControl;->access$802(Lcom/yanhua/femv2/activity/FlowControl;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 371
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 373
    :cond_2
    :goto_0
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return v0
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 5

    .line 327
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl$5;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/FlowControl;->access$600(Lcom/yanhua/femv2/activity/FlowControl;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/4 v0, 0x1

    :try_start_0
    const-string v2, "UTF-8"

    .line 330
    invoke-static {p2, v2}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 331
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    const-string v4, "key"

    invoke-virtual {v3, v4}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 332
    iget-object v4, p0, Lcom/yanhua/femv2/activity/FlowControl$5;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-static {v4, v2}, Lcom/yanhua/femv2/activity/FlowControl;->access$700(Lcom/yanhua/femv2/activity/FlowControl;Ljava/lang/String;)V

    const-string v2, "main"

    .line 334
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 335
    iget-object v2, p0, Lcom/yanhua/femv2/activity/FlowControl$5;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-virtual {v2, v1}, Lcom/yanhua/femv2/activity/FlowControl;->endThis(I)V

    return v0

    :cond_0
    const-string v1, "static"

    .line 338
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 339
    iget-object v1, p0, Lcom/yanhua/femv2/activity/FlowControl$5;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-static {v1, v3}, Lcom/yanhua/femv2/activity/FlowControl;->access$802(Lcom/yanhua/femv2/activity/FlowControl;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    :cond_1
    const-string v1, "business"

    .line 340
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 341
    iget-object v1, p0, Lcom/yanhua/femv2/activity/FlowControl$5;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-static {v1, v3}, Lcom/yanhua/femv2/activity/FlowControl;->access$802(Lcom/yanhua/femv2/activity/FlowControl;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 344
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 346
    :cond_2
    :goto_0
    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return v0
.end method
