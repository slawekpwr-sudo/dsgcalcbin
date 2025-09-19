.class Lcom/yanhua/femv2/fragment/LearningFragment$1;
.super Landroid/webkit/WebChromeClient;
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

    .line 168
    iput-object p1, p0, Lcom/yanhua/femv2/fragment/LearningFragment$1;->this$0:Lcom/yanhua/femv2/fragment/LearningFragment;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreateWindow(Landroid/webkit/WebView;ZZLandroid/os/Message;)Z
    .locals 0

    .line 177
    new-instance p2, Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p2, p1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 178
    new-instance p1, Lcom/yanhua/femv2/fragment/LearningFragment$1$1;

    invoke-direct {p1, p0}, Lcom/yanhua/femv2/fragment/LearningFragment$1$1;-><init>(Lcom/yanhua/femv2/fragment/LearningFragment$1;)V

    invoke-virtual {p2, p1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 187
    iget-object p1, p4, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/webkit/WebView$WebViewTransport;

    .line 188
    invoke-virtual {p1, p2}, Landroid/webkit/WebView$WebViewTransport;->setWebView(Landroid/webkit/WebView;)V

    .line 189
    invoke-virtual {p4}, Landroid/os/Message;->sendToTarget()V

    const/4 p1, 0x1

    return p1
.end method

.method public onReceivedTitle(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 171
    invoke-super {p0, p1, p2}, Landroid/webkit/WebChromeClient;->onReceivedTitle(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 172
    iget-object p1, p0, Lcom/yanhua/femv2/fragment/LearningFragment$1;->this$0:Lcom/yanhua/femv2/fragment/LearningFragment;

    invoke-static {p1, p2}, Lcom/yanhua/femv2/fragment/LearningFragment;->access$000(Lcom/yanhua/femv2/fragment/LearningFragment;Ljava/lang/String;)V

    return-void
.end method
