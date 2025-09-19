.class Lcom/yanhua/femv2/activity/LearnDetailActivity$4;
.super Landroid/webkit/WebViewClient;
.source "LearnDetailActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/LearnDetailActivity;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/LearnDetailActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/LearnDetailActivity;)V
    .locals 0

    .line 216
    iput-object p1, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity$4;->this$0:Lcom/yanhua/femv2/activity/LearnDetailActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageCommitVisible(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 263
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageCommitVisible(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1

    .line 250
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 251
    iget-object p1, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity$4;->this$0:Lcom/yanhua/femv2/activity/LearnDetailActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->access$300(Lcom/yanhua/femv2/activity/LearnDetailActivity;)Z

    move-result p1

    const/16 p2, 0x8

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 252
    iget-object p1, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity$4;->this$0:Lcom/yanhua/femv2/activity/LearnDetailActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->access$100(Lcom/yanhua/femv2/activity/LearnDetailActivity;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 253
    iget-object p1, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity$4;->this$0:Lcom/yanhua/femv2/activity/LearnDetailActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->access$400(Lcom/yanhua/femv2/activity/LearnDetailActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_0

    .line 256
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity$4;->this$0:Lcom/yanhua/femv2/activity/LearnDetailActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->access$100(Lcom/yanhua/femv2/activity/LearnDetailActivity;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 257
    iget-object p1, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity$4;->this$0:Lcom/yanhua/femv2/activity/LearnDetailActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->access$400(Lcom/yanhua/femv2/activity/LearnDetailActivity;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;Landroid/webkit/WebResourceError;)V
    .locals 0

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 0

    .line 221
    :try_start_0
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "UTF-8"

    invoke-static {p1, p2}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 222
    iget-object p2, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity$4;->this$0:Lcom/yanhua/femv2/activity/LearnDetailActivity;

    invoke-static {p2, p1}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->access$200(Lcom/yanhua/femv2/activity/LearnDetailActivity;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception p1

    .line 225
    invoke-virtual {p1}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 0

    :try_start_0
    const-string p1, "UTF-8"

    .line 234
    invoke-static {p2, p1}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 235
    iget-object p2, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity$4;->this$0:Lcom/yanhua/femv2/activity/LearnDetailActivity;

    invoke-static {p2, p1}, Lcom/yanhua/femv2/activity/LearnDetailActivity;->access$200(Lcom/yanhua/femv2/activity/LearnDetailActivity;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    return p1

    :catch_0
    move-exception p1

    .line 238
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    const/4 p1, 0x0

    return p1
.end method
