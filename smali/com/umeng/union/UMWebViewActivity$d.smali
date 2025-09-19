.class public Lcom/umeng/union/UMWebViewActivity$d;
.super Landroid/webkit/WebChromeClient;
.source "UMWebViewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/union/UMWebViewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "d"
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/UMWebViewActivity;


# direct methods
.method public constructor <init>(Lcom/umeng/union/UMWebViewActivity;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/UMWebViewActivity$d;->a:Lcom/umeng/union/UMWebViewActivity;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .locals 1

    const/16 p1, 0x64

    if-ne p2, p1, :cond_0

    .line 1
    iget-object p1, p0, Lcom/umeng/union/UMWebViewActivity$d;->a:Lcom/umeng/union/UMWebViewActivity;

    invoke-static {p1}, Lcom/umeng/union/UMWebViewActivity;->d(Lcom/umeng/union/UMWebViewActivity;)Landroid/widget/ProgressBar;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_0

    .line 3
    :cond_0
    iget-object p1, p0, Lcom/umeng/union/UMWebViewActivity$d;->a:Lcom/umeng/union/UMWebViewActivity;

    invoke-static {p1}, Lcom/umeng/union/UMWebViewActivity;->d(Lcom/umeng/union/UMWebViewActivity;)Landroid/widget/ProgressBar;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 4
    iget-object p1, p0, Lcom/umeng/union/UMWebViewActivity$d;->a:Lcom/umeng/union/UMWebViewActivity;

    invoke-static {p1}, Lcom/umeng/union/UMWebViewActivity;->d(Lcom/umeng/union/UMWebViewActivity;)Landroid/widget/ProgressBar;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setProgress(I)V

    :goto_0
    return-void
.end method

.method public onReceivedTitle(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/UMWebViewActivity$d;->a:Lcom/umeng/union/UMWebViewActivity;

    invoke-static {v0}, Lcom/umeng/union/UMWebViewActivity;->e(Lcom/umeng/union/UMWebViewActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2
    invoke-super {p0, p1, p2}, Landroid/webkit/WebChromeClient;->onReceivedTitle(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method
