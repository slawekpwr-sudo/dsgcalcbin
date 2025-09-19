.class public Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;
.super Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;
.source "PullToRefreshWebView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView$InternalWebViewSDK9;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase<",
        "Landroid/webkit/WebView;",
        ">;"
    }
.end annotation


# static fields
.field private static final defaultOnRefreshListener:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener<",
            "Landroid/webkit/WebView;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final defaultWebChromeClient:Landroid/webkit/WebChromeClient;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    new-instance v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView$1;

    invoke-direct {v0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView$1;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->defaultOnRefreshListener:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 53
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;-><init>(Landroid/content/Context;)V

    .line 41
    new-instance p1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView$2;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView$2;-><init>(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;)V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->defaultWebChromeClient:Landroid/webkit/WebChromeClient;

    .line 58
    sget-object p1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->defaultOnRefreshListener:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->setOnRefreshListener(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener;)V

    .line 59
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->mRefreshableView:Landroid/view/View;

    check-cast p1, Landroid/webkit/WebView;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->defaultWebChromeClient:Landroid/webkit/WebChromeClient;

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 41
    new-instance p1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView$2;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView$2;-><init>(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;)V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->defaultWebChromeClient:Landroid/webkit/WebChromeClient;

    .line 68
    sget-object p1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->defaultOnRefreshListener:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->setOnRefreshListener(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener;)V

    .line 69
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->mRefreshableView:Landroid/view/View;

    check-cast p1, Landroid/webkit/WebView;

    iget-object p2, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->defaultWebChromeClient:Landroid/webkit/WebChromeClient;

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;)V
    .locals 0

    .line 73
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;)V

    .line 41
    new-instance p1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView$2;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView$2;-><init>(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;)V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->defaultWebChromeClient:Landroid/webkit/WebChromeClient;

    .line 78
    sget-object p1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->defaultOnRefreshListener:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->setOnRefreshListener(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener;)V

    .line 79
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->mRefreshableView:Landroid/view/View;

    check-cast p1, Landroid/webkit/WebView;

    iget-object p2, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->defaultWebChromeClient:Landroid/webkit/WebChromeClient;

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;)V
    .locals 0

    .line 83
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Mode;Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$AnimationStyle;)V

    .line 41
    new-instance p1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView$2;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView$2;-><init>(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;)V

    iput-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->defaultWebChromeClient:Landroid/webkit/WebChromeClient;

    .line 88
    sget-object p1, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->defaultOnRefreshListener:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->setOnRefreshListener(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$OnRefreshListener;)V

    .line 89
    iget-object p1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->mRefreshableView:Landroid/view/View;

    check-cast p1, Landroid/webkit/WebView;

    iget-object p2, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->defaultWebChromeClient:Landroid/webkit/WebChromeClient;

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic createRefreshableView(Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 0

    .line 30
    invoke-virtual {p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->createRefreshableView(Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/webkit/WebView;

    move-result-object p1

    return-object p1
.end method

.method protected createRefreshableView(Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/webkit/WebView;
    .locals 2

    .line 100
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x9

    if-lt v0, v1, :cond_0

    .line 101
    new-instance v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView$InternalWebViewSDK9;

    invoke-direct {v0, p0, p1, p2}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView$InternalWebViewSDK9;-><init>(Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_0

    .line 103
    :cond_0
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p1, p2}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    :goto_0
    return-object v0
.end method

.method public final getPullToRefreshScrollDirection()Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;
    .locals 1

    .line 94
    sget-object v0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;->VERTICAL:Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase$Orientation;

    return-object v0
.end method

.method protected isReadyForPullEnd()Z
    .locals 6

    .line 117
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->mRefreshableView:Landroid/view/View;

    check-cast v0, Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getContentHeight()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->mRefreshableView:Landroid/view/View;

    check-cast v1, Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getScale()F

    move-result v1

    mul-float v0, v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    .line 118
    iget-object v2, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->mRefreshableView:Landroid/view/View;

    check-cast v2, Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getScrollY()I

    move-result v2

    int-to-double v2, v2

    iget-object v4, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->mRefreshableView:Landroid/view/View;

    check-cast v4, Landroid/webkit/WebView;

    invoke-virtual {v4}, Landroid/webkit/WebView;->getHeight()I

    move-result v4

    int-to-double v4, v4

    sub-double/2addr v0, v4

    cmpl-double v4, v2, v0

    if-ltz v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected isReadyForPullStart()Z
    .locals 1

    .line 112
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->mRefreshableView:Landroid/view/View;

    check-cast v0, Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getScrollY()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected onPtrRestoreInstanceState(Landroid/os/Bundle;)V
    .locals 1

    .line 123
    invoke-super {p0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->onPtrRestoreInstanceState(Landroid/os/Bundle;)V

    .line 124
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->mRefreshableView:Landroid/view/View;

    check-cast v0, Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->restoreState(Landroid/os/Bundle;)Landroid/webkit/WebBackForwardList;

    return-void
.end method

.method protected onPtrSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    .line 129
    invoke-super {p0, p1}, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshBase;->onPtrSaveInstanceState(Landroid/os/Bundle;)V

    .line 130
    iget-object v0, p0, Lcom/yanhua/femv2/ui/pulltorefresh/PullToRefreshWebView;->mRefreshableView:Landroid/view/View;

    check-cast v0, Landroid/webkit/WebView;

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->saveState(Landroid/os/Bundle;)Landroid/webkit/WebBackForwardList;

    return-void
.end method
