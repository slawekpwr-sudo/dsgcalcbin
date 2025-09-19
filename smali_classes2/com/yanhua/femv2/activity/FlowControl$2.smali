.class Lcom/yanhua/femv2/activity/FlowControl$2;
.super Ljava/lang/Object;
.source "FlowControl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/FlowControl;->endThis(I)V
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

    .line 217
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl$2;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 220
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl$2;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/FlowControl;->access$200(Lcom/yanhua/femv2/activity/FlowControl;)Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 221
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl$2;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/FlowControl;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 222
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl$2;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/FlowControl;->mWebView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    goto :goto_0

    .line 223
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl$2;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/FlowControl;->access$200(Lcom/yanhua/femv2/activity/FlowControl;)Ljava/util/Stack;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Stack;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 224
    iget-object v0, p0, Lcom/yanhua/femv2/activity/FlowControl$2;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/FlowControl;->mWebView:Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/FlowControl$2;->this$0:Lcom/yanhua/femv2/activity/FlowControl;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/FlowControl;->access$200(Lcom/yanhua/femv2/activity/FlowControl;)Ljava/util/Stack;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
