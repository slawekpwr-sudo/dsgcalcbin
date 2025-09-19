.class Lio/rong/imkit/tools/RongWebviewActivity$RongWebChromeClient;
.super Landroid/webkit/WebChromeClient;
.source "RongWebviewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/tools/RongWebviewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RongWebChromeClient"
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/tools/RongWebviewActivity;


# direct methods
.method private constructor <init>(Lio/rong/imkit/tools/RongWebviewActivity;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lio/rong/imkit/tools/RongWebviewActivity$RongWebChromeClient;->this$0:Lio/rong/imkit/tools/RongWebviewActivity;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/imkit/tools/RongWebviewActivity;Lio/rong/imkit/tools/RongWebviewActivity$1;)V
    .locals 0

    .line 103
    invoke-direct {p0, p1}, Lio/rong/imkit/tools/RongWebviewActivity$RongWebChromeClient;-><init>(Lio/rong/imkit/tools/RongWebviewActivity;)V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .locals 2

    const/16 v0, 0x8

    const/16 v1, 0x64

    if-ne p2, v1, :cond_0

    .line 107
    iget-object v1, p0, Lio/rong/imkit/tools/RongWebviewActivity$RongWebChromeClient;->this$0:Lio/rong/imkit/tools/RongWebviewActivity;

    invoke-static {v1}, Lio/rong/imkit/tools/RongWebviewActivity;->access$500(Lio/rong/imkit/tools/RongWebviewActivity;)Landroid/widget/ProgressBar;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_0

    .line 109
    :cond_0
    iget-object v1, p0, Lio/rong/imkit/tools/RongWebviewActivity$RongWebChromeClient;->this$0:Lio/rong/imkit/tools/RongWebviewActivity;

    invoke-static {v1}, Lio/rong/imkit/tools/RongWebviewActivity;->access$500(Lio/rong/imkit/tools/RongWebviewActivity;)Landroid/widget/ProgressBar;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/ProgressBar;->getVisibility()I

    move-result v1

    if-ne v1, v0, :cond_1

    .line 110
    iget-object v0, p0, Lio/rong/imkit/tools/RongWebviewActivity$RongWebChromeClient;->this$0:Lio/rong/imkit/tools/RongWebviewActivity;

    invoke-static {v0}, Lio/rong/imkit/tools/RongWebviewActivity;->access$500(Lio/rong/imkit/tools/RongWebviewActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 112
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/tools/RongWebviewActivity$RongWebChromeClient;->this$0:Lio/rong/imkit/tools/RongWebviewActivity;

    invoke-static {v0}, Lio/rong/imkit/tools/RongWebviewActivity;->access$500(Lio/rong/imkit/tools/RongWebviewActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 114
    :goto_0
    invoke-super {p0, p1, p2}, Landroid/webkit/WebChromeClient;->onProgressChanged(Landroid/webkit/WebView;I)V

    return-void
.end method

.method public onReceivedTitle(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 119
    iget-object p1, p0, Lio/rong/imkit/tools/RongWebviewActivity$RongWebChromeClient;->this$0:Lio/rong/imkit/tools/RongWebviewActivity;

    iget-object p1, p1, Lio/rong/imkit/tools/RongWebviewActivity;->mWebViewTitle:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/rong/imkit/tools/RongWebviewActivity$RongWebChromeClient;->this$0:Lio/rong/imkit/tools/RongWebviewActivity;

    iget-object p1, p1, Lio/rong/imkit/tools/RongWebviewActivity;->mWebViewTitle:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 120
    iget-object p1, p0, Lio/rong/imkit/tools/RongWebviewActivity$RongWebChromeClient;->this$0:Lio/rong/imkit/tools/RongWebviewActivity;

    iget-object p1, p1, Lio/rong/imkit/tools/RongWebviewActivity;->mWebViewTitle:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
