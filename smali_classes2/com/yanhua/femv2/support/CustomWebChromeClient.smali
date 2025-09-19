.class public Lcom/yanhua/femv2/support/CustomWebChromeClient;
.super Landroid/webkit/WebChromeClient;
.source "CustomWebChromeClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/support/CustomWebChromeClient$Callback;
    }
.end annotation


# instance fields
.field private activity:Landroid/app/Activity;

.field private callback:Lcom/yanhua/femv2/support/CustomWebChromeClient$Callback;

.field private mCustomView:Landroid/view/View;

.field private mCustomViewCallback:Landroid/webkit/WebChromeClient$CustomViewCallback;

.field private normalView:Landroid/view/View;

.field private viewContainer:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;Landroid/view/View;Landroid/app/Activity;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/yanhua/femv2/support/CustomWebChromeClient;->viewContainer:Landroid/view/ViewGroup;

    .line 31
    iput-object p2, p0, Lcom/yanhua/femv2/support/CustomWebChromeClient;->normalView:Landroid/view/View;

    .line 32
    iput-object p3, p0, Lcom/yanhua/femv2/support/CustomWebChromeClient;->activity:Landroid/app/Activity;

    .line 33
    instance-of p1, p3, Lcom/yanhua/femv2/support/CustomWebChromeClient$Callback;

    if-eqz p1, :cond_0

    .line 34
    check-cast p3, Lcom/yanhua/femv2/support/CustomWebChromeClient$Callback;

    iput-object p3, p0, Lcom/yanhua/femv2/support/CustomWebChromeClient;->callback:Lcom/yanhua/femv2/support/CustomWebChromeClient$Callback;

    :cond_0
    return-void
.end method


# virtual methods
.method public onCreateWindow(Landroid/webkit/WebView;ZZLandroid/os/Message;)Z
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/yanhua/femv2/support/CustomWebChromeClient;->callback:Lcom/yanhua/femv2/support/CustomWebChromeClient$Callback;

    if-eqz v0, :cond_0

    .line 76
    invoke-interface {v0, p1, p2, p3, p4}, Lcom/yanhua/femv2/support/CustomWebChromeClient$Callback;->onCreateWindow(Landroid/webkit/WebView;ZZLandroid/os/Message;)V

    const/4 p1, 0x1

    return p1

    .line 79
    :cond_0
    invoke-super {p0, p1, p2, p3, p4}, Landroid/webkit/WebChromeClient;->onCreateWindow(Landroid/webkit/WebView;ZZLandroid/os/Message;)Z

    move-result p1

    return p1
.end method

.method public onHideCustomView()V
    .locals 3

    .line 54
    iget-object v0, p0, Lcom/yanhua/femv2/support/CustomWebChromeClient;->normalView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 55
    iget-object v0, p0, Lcom/yanhua/femv2/support/CustomWebChromeClient;->mCustomView:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/16 v1, 0x8

    .line 58
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 59
    iget-object v0, p0, Lcom/yanhua/femv2/support/CustomWebChromeClient;->viewContainer:Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/yanhua/femv2/support/CustomWebChromeClient;->mCustomView:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 60
    iget-object v0, p0, Lcom/yanhua/femv2/support/CustomWebChromeClient;->mCustomViewCallback:Landroid/webkit/WebChromeClient$CustomViewCallback;

    invoke-interface {v0}, Landroid/webkit/WebChromeClient$CustomViewCallback;->onCustomViewHidden()V

    const/4 v0, 0x0

    .line 61
    iput-object v0, p0, Lcom/yanhua/femv2/support/CustomWebChromeClient;->mCustomView:Landroid/view/View;

    .line 62
    iget-object v0, p0, Lcom/yanhua/femv2/support/CustomWebChromeClient;->viewContainer:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    return-void
.end method

.method public onReceivedTitle(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 1

    .line 69
    invoke-super {p0, p1, p2}, Landroid/webkit/WebChromeClient;->onReceivedTitle(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 70
    iget-object v0, p0, Lcom/yanhua/femv2/support/CustomWebChromeClient;->callback:Lcom/yanhua/femv2/support/CustomWebChromeClient$Callback;

    if-eqz v0, :cond_0

    .line 71
    invoke-interface {v0, p1, p2}, Lcom/yanhua/femv2/support/CustomWebChromeClient$Callback;->onReceivedTitle(Landroid/webkit/WebView;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onShowCustomView(Landroid/view/View;Landroid/webkit/WebChromeClient$CustomViewCallback;)V
    .locals 1

    .line 39
    invoke-super {p0, p1, p2}, Landroid/webkit/WebChromeClient;->onShowCustomView(Landroid/view/View;Landroid/webkit/WebChromeClient$CustomViewCallback;)V

    .line 40
    iget-object v0, p0, Lcom/yanhua/femv2/support/CustomWebChromeClient;->mCustomView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 41
    invoke-interface {p2}, Landroid/webkit/WebChromeClient$CustomViewCallback;->onCustomViewHidden()V

    return-void

    .line 44
    :cond_0
    iput-object p1, p0, Lcom/yanhua/femv2/support/CustomWebChromeClient;->mCustomView:Landroid/view/View;

    .line 45
    iget-object p1, p0, Lcom/yanhua/femv2/support/CustomWebChromeClient;->viewContainer:Landroid/view/ViewGroup;

    iget-object v0, p0, Lcom/yanhua/femv2/support/CustomWebChromeClient;->mCustomView:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 46
    iput-object p2, p0, Lcom/yanhua/femv2/support/CustomWebChromeClient;->mCustomViewCallback:Landroid/webkit/WebChromeClient$CustomViewCallback;

    .line 47
    iget-object p1, p0, Lcom/yanhua/femv2/support/CustomWebChromeClient;->normalView:Landroid/view/View;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 48
    iget-object p1, p0, Lcom/yanhua/femv2/support/CustomWebChromeClient;->viewContainer:Landroid/view/ViewGroup;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->setVisibility(I)V

    return-void
.end method
