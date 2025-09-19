.class Lcom/yanhua/femv2/fragment/LearningFragment$2;
.super Landroid/webkit/WebViewClient;
.source "LearningFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/fragment/LearningFragment;->initView(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/fragment/LearningFragment;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/fragment/LearningFragment;)V
    .locals 0

    .line 194
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/LearningFragment$2;->this$0:Lcom/yanhua/femv2/fragment/LearningFragment;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageCommitVisible(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 251
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageCommitVisible(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1

    .line 239
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 240
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/LearningFragment$2;->this$0:Lcom/yanhua/femv2/fragment/LearningFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/LearningFragment;->access$100(Lcom/yanhua/femv2/fragment/LearningFragment;)Z

    move-result p1

    const/16 p2, 0x8

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 241
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/LearningFragment$2;->this$0:Lcom/yanhua/femv2/fragment/LearningFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/LearningFragment;->access$200(Lcom/yanhua/femv2/fragment/LearningFragment;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 242
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/LearningFragment$2;->this$0:Lcom/yanhua/femv2/fragment/LearningFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/LearningFragment;->access$300(Lcom/yanhua/femv2/fragment/LearningFragment;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 244
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/LearningFragment$2;->this$0:Lcom/yanhua/femv2/fragment/LearningFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/LearningFragment;->access$200(Lcom/yanhua/femv2/fragment/LearningFragment;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 245
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/LearningFragment$2;->this$0:Lcom/yanhua/femv2/fragment/LearningFragment;

    invoke-static {p1}, Lcom/yanhua/femv2/fragment/LearningFragment;->access$300(Lcom/yanhua/femv2/fragment/LearningFragment;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V
    .locals 0

    return-void
.end method

.method public shouldOverrideKeyEvent(Landroid/webkit/WebView;Landroid/view/KeyEvent;)Z
    .locals 0

    .line 234
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldOverrideKeyEvent(Landroid/webkit/WebView;Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 1

    .line 199
    :try_start_0
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "UTF-8"

    invoke-static {p2, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 200
    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception p1

    .line 203
    invoke-virtual {p1}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 1

    :try_start_0
    const-string v0, "UTF-8"

    .line 212
    invoke-static {p2, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 213
    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception p1

    .line 216
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method
