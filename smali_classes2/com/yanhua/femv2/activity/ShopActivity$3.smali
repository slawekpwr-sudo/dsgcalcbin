.class Lcom/yanhua/femv2/activity/ShopActivity$3;
.super Lcom/tencent/smtt/sdk/WebChromeClient;
.source "ShopActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ShopActivity;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/ShopActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ShopActivity;)V
    .locals 0

    .line 256
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$3;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-direct {p0}, Lcom/tencent/smtt/sdk/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onJsAlert(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;Ljava/lang/String;Lcom/tencent/smtt/export/external/interfaces/JsResult;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onProgressChanged(Lcom/tencent/smtt/sdk/WebView;I)V
    .locals 1

    .line 274
    invoke-super {p0, p1, p2}, Lcom/tencent/smtt/sdk/WebChromeClient;->onProgressChanged(Lcom/tencent/smtt/sdk/WebView;I)V

    .line 275
    sget p1, Lcom/yanhua/femv2/activity/ShopActivity;->countforactivity:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    const/16 p1, 0x64

    if-ne p2, p1, :cond_0

    .line 277
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$3;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ShopActivity;->access$500(Lcom/yanhua/femv2/activity/ShopActivity;)Landroid/widget/ProgressBar;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_0

    .line 279
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$3;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ShopActivity;->access$500(Lcom/yanhua/femv2/activity/ShopActivity;)Landroid/widget/ProgressBar;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 280
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$3;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ShopActivity;->access$500(Lcom/yanhua/femv2/activity/ShopActivity;)Landroid/widget/ProgressBar;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onShowFileChooser(Lcom/tencent/smtt/sdk/WebView;Lcom/tencent/smtt/sdk/ValueCallback;Lcom/tencent/smtt/sdk/WebChromeClient$FileChooserParams;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/smtt/sdk/WebView;",
            "Lcom/tencent/smtt/sdk/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;",
            "Lcom/tencent/smtt/sdk/WebChromeClient$FileChooserParams;",
            ")Z"
        }
    .end annotation

    .line 264
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$3;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/ShopActivity;->access$302(Lcom/yanhua/femv2/activity/ShopActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;

    .line 265
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$3;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ShopActivity;->access$400(Lcom/yanhua/femv2/activity/ShopActivity;)V

    const/4 p1, 0x1

    return p1
.end method

.method public openFileChooser(Lcom/tencent/smtt/sdk/ValueCallback;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/smtt/sdk/ValueCallback<",
            "Landroid/net/Uri;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 259
    invoke-super {p0, p1, p2, p3}, Lcom/tencent/smtt/sdk/WebChromeClient;->openFileChooser(Lcom/tencent/smtt/sdk/ValueCallback;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
