.class Lwendu/dsbridge/DWebView$3;
.super Lcom/tencent/smtt/sdk/WebChromeClient;
.source "DWebView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lwendu/dsbridge/DWebView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lwendu/dsbridge/DWebView;


# direct methods
.method constructor <init>(Lwendu/dsbridge/DWebView;)V
    .locals 0

    .line 577
    iput-object p1, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    invoke-direct {p0}, Lcom/tencent/smtt/sdk/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public getDefaultVideoPoster()Landroid/graphics/Bitmap;
    .locals 1

    .line 850
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    if-eqz v0, :cond_0

    .line 851
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    invoke-virtual {v0}, Lcom/tencent/smtt/sdk/WebChromeClient;->getDefaultVideoPoster()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    .line 853
    :cond_0
    invoke-super {p0}, Lcom/tencent/smtt/sdk/WebChromeClient;->getDefaultVideoPoster()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public getVideoLoadingProgressView()Landroid/view/View;
    .locals 1

    .line 858
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    if-eqz v0, :cond_0

    .line 859
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    invoke-virtual {v0}, Lcom/tencent/smtt/sdk/WebChromeClient;->getVideoLoadingProgressView()Landroid/view/View;

    move-result-object v0

    return-object v0

    .line 861
    :cond_0
    invoke-super {p0}, Lcom/tencent/smtt/sdk/WebChromeClient;->getVideoLoadingProgressView()Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public getVisitedHistory(Lcom/tencent/smtt/sdk/ValueCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/tencent/smtt/sdk/ValueCallback<",
            "[",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 866
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    if-eqz v0, :cond_0

    .line 867
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    invoke-virtual {v0, p1}, Lcom/tencent/smtt/sdk/WebChromeClient;->getVisitedHistory(Lcom/tencent/smtt/sdk/ValueCallback;)V

    goto :goto_0

    .line 869
    :cond_0
    invoke-super {p0, p1}, Lcom/tencent/smtt/sdk/WebChromeClient;->getVisitedHistory(Lcom/tencent/smtt/sdk/ValueCallback;)V

    :goto_0
    return-void
.end method

.method public onCloseWindow(Lcom/tencent/smtt/sdk/WebView;)V
    .locals 1

    .line 664
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    if-eqz v0, :cond_0

    .line 665
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    invoke-virtual {v0, p1}, Lcom/tencent/smtt/sdk/WebChromeClient;->onCloseWindow(Lcom/tencent/smtt/sdk/WebView;)V

    goto :goto_0

    .line 667
    :cond_0
    invoke-super {p0, p1}, Lcom/tencent/smtt/sdk/WebChromeClient;->onCloseWindow(Lcom/tencent/smtt/sdk/WebView;)V

    :goto_0
    return-void
.end method

.method public onConsoleMessage(Lcom/tencent/smtt/export/external/interfaces/ConsoleMessage;)Z
    .locals 1

    .line 841
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    if-eqz v0, :cond_0

    .line 842
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    invoke-virtual {v0, p1}, Lcom/tencent/smtt/sdk/WebChromeClient;->onConsoleMessage(Lcom/tencent/smtt/export/external/interfaces/ConsoleMessage;)Z

    move-result p1

    return p1

    .line 844
    :cond_0
    invoke-super {p0, p1}, Lcom/tencent/smtt/sdk/WebChromeClient;->onConsoleMessage(Lcom/tencent/smtt/export/external/interfaces/ConsoleMessage;)Z

    move-result p1

    return p1
.end method

.method public onCreateWindow(Lcom/tencent/smtt/sdk/WebView;ZZLandroid/os/Message;)Z
    .locals 1

    .line 646
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    if-eqz v0, :cond_0

    .line 647
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/tencent/smtt/sdk/WebChromeClient;->onCreateWindow(Lcom/tencent/smtt/sdk/WebView;ZZLandroid/os/Message;)Z

    move-result p1

    return p1

    .line 650
    :cond_0
    invoke-super {p0, p1, p2, p3, p4}, Lcom/tencent/smtt/sdk/WebChromeClient;->onCreateWindow(Lcom/tencent/smtt/sdk/WebView;ZZLandroid/os/Message;)Z

    move-result p1

    return p1
.end method

.method public onExceededDatabaseQuota(Ljava/lang/String;Ljava/lang/String;JJJLcom/tencent/smtt/sdk/WebStorage$QuotaUpdater;)V
    .locals 12

    move-object v0, p0

    .line 793
    iget-object v1, v0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v1, v1, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    if-eqz v1, :cond_0

    .line 794
    iget-object v1, v0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v2, v1, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    move-object v3, p1

    move-object v4, p2

    move-wide v5, p3

    move-wide/from16 v7, p5

    move-wide/from16 v9, p7

    move-object/from16 v11, p9

    invoke-virtual/range {v2 .. v11}, Lcom/tencent/smtt/sdk/WebChromeClient;->onExceededDatabaseQuota(Ljava/lang/String;Ljava/lang/String;JJJLcom/tencent/smtt/sdk/WebStorage$QuotaUpdater;)V

    goto :goto_0

    .line 797
    :cond_0
    invoke-super/range {p0 .. p9}, Lcom/tencent/smtt/sdk/WebChromeClient;->onExceededDatabaseQuota(Ljava/lang/String;Ljava/lang/String;JJJLcom/tencent/smtt/sdk/WebStorage$QuotaUpdater;)V

    :goto_0
    return-void
.end method

.method public onGeolocationPermissionsHidePrompt()V
    .locals 1

    .line 821
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    if-eqz v0, :cond_0

    .line 822
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    invoke-virtual {v0}, Lcom/tencent/smtt/sdk/WebChromeClient;->onGeolocationPermissionsHidePrompt()V

    goto :goto_0

    .line 824
    :cond_0
    invoke-super {p0}, Lcom/tencent/smtt/sdk/WebChromeClient;->onGeolocationPermissionsHidePrompt()V

    :goto_0
    return-void
.end method

.method public onGeolocationPermissionsShowPrompt(Ljava/lang/String;Lcom/tencent/smtt/export/external/interfaces/GeolocationPermissionsCallback;)V
    .locals 1

    .line 812
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    if-eqz v0, :cond_0

    .line 813
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    invoke-virtual {v0, p1, p2}, Lcom/tencent/smtt/sdk/WebChromeClient;->onGeolocationPermissionsShowPrompt(Ljava/lang/String;Lcom/tencent/smtt/export/external/interfaces/GeolocationPermissionsCallback;)V

    goto :goto_0

    .line 815
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/tencent/smtt/sdk/WebChromeClient;->onGeolocationPermissionsShowPrompt(Ljava/lang/String;Lcom/tencent/smtt/export/external/interfaces/GeolocationPermissionsCallback;)V

    :goto_0
    return-void
.end method

.method public onHideCustomView()V
    .locals 1

    .line 636
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    if-eqz v0, :cond_0

    .line 637
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    invoke-virtual {v0}, Lcom/tencent/smtt/sdk/WebChromeClient;->onHideCustomView()V

    goto :goto_0

    .line 639
    :cond_0
    invoke-super {p0}, Lcom/tencent/smtt/sdk/WebChromeClient;->onHideCustomView()V

    :goto_0
    return-void
.end method

.method public onJsAlert(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;Ljava/lang/String;Lcom/tencent/smtt/export/external/interfaces/JsResult;)Z
    .locals 2

    .line 674
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    invoke-static {v0}, Lwendu/dsbridge/DWebView;->access$700(Lwendu/dsbridge/DWebView;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 675
    invoke-interface {p4}, Lcom/tencent/smtt/export/external/interfaces/JsResult;->confirm()V

    .line 677
    :cond_0
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 678
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/tencent/smtt/sdk/WebChromeClient;->onJsAlert(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;Ljava/lang/String;Lcom/tencent/smtt/export/external/interfaces/JsResult;)Z

    move-result p1

    if-eqz p1, :cond_1

    return v1

    .line 682
    :cond_1
    new-instance p1, Landroid/support/v7/app/AlertDialog$Builder;

    iget-object p2, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    invoke-virtual {p2}, Lwendu/dsbridge/DWebView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 683
    invoke-virtual {p1, p3}, Landroid/support/v7/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object p1

    const/4 p2, 0x0

    .line 684
    invoke-virtual {p1, p2}, Landroid/support/v7/app/AlertDialog$Builder;->setCancelable(Z)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object p1

    const p2, 0x104000a

    new-instance p3, Lwendu/dsbridge/DWebView$3$1;

    invoke-direct {p3, p0, p4}, Lwendu/dsbridge/DWebView$3$1;-><init>(Lwendu/dsbridge/DWebView$3;Lcom/tencent/smtt/export/external/interfaces/JsResult;)V

    .line 685
    invoke-virtual {p1, p2, p3}, Landroid/support/v7/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object p1

    .line 694
    invoke-virtual {p1}, Landroid/support/v7/app/AlertDialog$Builder;->create()Landroid/support/v7/app/AlertDialog;

    move-result-object p1

    .line 695
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return v1
.end method

.method public onJsBeforeUnload(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;Ljava/lang/String;Lcom/tencent/smtt/export/external/interfaces/JsResult;)Z
    .locals 1

    .line 782
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    if-eqz v0, :cond_0

    .line 783
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/tencent/smtt/sdk/WebChromeClient;->onJsBeforeUnload(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;Ljava/lang/String;Lcom/tencent/smtt/export/external/interfaces/JsResult;)Z

    move-result p1

    return p1

    .line 785
    :cond_0
    invoke-super {p0, p1, p2, p3, p4}, Lcom/tencent/smtt/sdk/WebChromeClient;->onJsBeforeUnload(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;Ljava/lang/String;Lcom/tencent/smtt/export/external/interfaces/JsResult;)Z

    move-result p1

    return p1
.end method

.method public onJsConfirm(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;Ljava/lang/String;Lcom/tencent/smtt/export/external/interfaces/JsResult;)Z
    .locals 2

    .line 702
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    invoke-static {v0}, Lwendu/dsbridge/DWebView;->access$700(Lwendu/dsbridge/DWebView;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 703
    invoke-interface {p4}, Lcom/tencent/smtt/export/external/interfaces/JsResult;->confirm()V

    .line 705
    :cond_0
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/tencent/smtt/sdk/WebChromeClient;->onJsConfirm(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;Ljava/lang/String;Lcom/tencent/smtt/export/external/interfaces/JsResult;)Z

    move-result p1

    if-eqz p1, :cond_1

    return v1

    .line 708
    :cond_1
    new-instance p1, Lwendu/dsbridge/DWebView$3$2;

    invoke-direct {p1, p0, p4}, Lwendu/dsbridge/DWebView$3$2;-><init>(Lwendu/dsbridge/DWebView$3;Lcom/tencent/smtt/export/external/interfaces/JsResult;)V

    .line 720
    new-instance p2, Landroid/support/v7/app/AlertDialog$Builder;

    iget-object p4, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    invoke-virtual {p4}, Lwendu/dsbridge/DWebView;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-direct {p2, p4}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 721
    invoke-virtual {p2, p3}, Landroid/support/v7/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object p2

    const/4 p3, 0x0

    .line 722
    invoke-virtual {p2, p3}, Landroid/support/v7/app/AlertDialog$Builder;->setCancelable(Z)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object p2

    const p3, 0x104000a

    .line 723
    invoke-virtual {p2, p3, p1}, Landroid/support/v7/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object p2

    const/high16 p3, 0x1040000

    .line 724
    invoke-virtual {p2, p3, p1}, Landroid/support/v7/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v7/app/AlertDialog$Builder;->show()Landroid/support/v7/app/AlertDialog;

    return v1
.end method

.method public onJsPrompt(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/tencent/smtt/export/external/interfaces/JsPromptResult;)Z
    .locals 8

    .line 734
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    invoke-static {v0}, Lwendu/dsbridge/DWebView;->access$700(Lwendu/dsbridge/DWebView;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 735
    invoke-interface {p5}, Lcom/tencent/smtt/export/external/interfaces/JsPromptResult;->confirm()V

    .line 738
    :cond_0
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v2, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-virtual/range {v2 .. v7}, Lcom/tencent/smtt/sdk/WebChromeClient;->onJsPrompt(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/tencent/smtt/export/external/interfaces/JsPromptResult;)Z

    move-result p1

    if-eqz p1, :cond_1

    return v1

    .line 741
    :cond_1
    new-instance p1, Landroid/widget/EditText;

    iget-object p2, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    invoke-virtual {p2}, Lwendu/dsbridge/DWebView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 742
    invoke-virtual {p1, p4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    if-eqz p4, :cond_2

    .line 744
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setSelection(I)V

    .line 746
    :cond_2
    iget-object p2, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    invoke-virtual {p2}, Lwendu/dsbridge/DWebView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    .line 747
    new-instance p4, Lwendu/dsbridge/DWebView$3$3;

    invoke-direct {p4, p0, p5, p1}, Lwendu/dsbridge/DWebView$3$3;-><init>(Lwendu/dsbridge/DWebView$3;Lcom/tencent/smtt/export/external/interfaces/JsPromptResult;Landroid/widget/EditText;)V

    .line 759
    new-instance p5, Landroid/support/v7/app/AlertDialog$Builder;

    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    invoke-virtual {v0}, Lwendu/dsbridge/DWebView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p5, v0}, Landroid/support/v7/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 760
    invoke-virtual {p5, p3}, Landroid/support/v7/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object p3

    .line 761
    invoke-virtual {p3, p1}, Landroid/support/v7/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object p3

    const/4 p5, 0x0

    .line 762
    invoke-virtual {p3, p5}, Landroid/support/v7/app/AlertDialog$Builder;->setCancelable(Z)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object p3

    const v0, 0x104000a

    .line 763
    invoke-virtual {p3, v0, p4}, Landroid/support/v7/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object p3

    const/high16 v0, 0x1040000

    .line 764
    invoke-virtual {p3, v0, p4}, Landroid/support/v7/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/support/v7/app/AlertDialog$Builder;

    move-result-object p3

    .line 765
    invoke-virtual {p3}, Landroid/support/v7/app/AlertDialog$Builder;->show()Landroid/support/v7/app/AlertDialog;

    .line 766
    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p4, -0x1

    const/4 v0, -0x2

    invoke-direct {p3, p4, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/high16 p4, 0x41800000    # 16.0f

    mul-float p4, p4, p2

    float-to-int p4, p4

    .line 770
    invoke-virtual {p3, p4, p5, p4, p5}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 771
    iput v1, p3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 772
    invoke-virtual {p1, p3}, Landroid/widget/EditText;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 p3, 0x41700000    # 15.0f

    mul-float p3, p3, p2

    float-to-int p3, p3

    const/high16 p4, 0x40a00000    # 5.0f

    mul-float p2, p2, p4

    float-to-int p2, p2

    sub-int p2, p3, p2

    .line 774
    invoke-virtual {p1, p2, p3, p3, p3}, Landroid/widget/EditText;->setPadding(IIII)V

    return v1
.end method

.method public onJsTimeout()Z
    .locals 1

    .line 832
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    if-eqz v0, :cond_0

    .line 833
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    invoke-virtual {v0}, Lcom/tencent/smtt/sdk/WebChromeClient;->onJsTimeout()Z

    move-result v0

    return v0

    .line 835
    :cond_0
    invoke-super {p0}, Lcom/tencent/smtt/sdk/WebChromeClient;->onJsTimeout()Z

    move-result v0

    return v0
.end method

.method public onProgressChanged(Lcom/tencent/smtt/sdk/WebView;I)V
    .locals 1

    .line 581
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    if-eqz v0, :cond_0

    .line 582
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    invoke-virtual {v0, p1, p2}, Lcom/tencent/smtt/sdk/WebChromeClient;->onProgressChanged(Lcom/tencent/smtt/sdk/WebView;I)V

    goto :goto_0

    .line 584
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/tencent/smtt/sdk/WebChromeClient;->onProgressChanged(Lcom/tencent/smtt/sdk/WebView;I)V

    :goto_0
    return-void
.end method

.method public onReachedMaxAppCacheSize(JJLcom/tencent/smtt/sdk/WebStorage$QuotaUpdater;)V
    .locals 7

    .line 804
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    if-eqz v0, :cond_0

    .line 805
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v1, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    move-wide v2, p1

    move-wide v4, p3

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/tencent/smtt/sdk/WebChromeClient;->onReachedMaxAppCacheSize(JJLcom/tencent/smtt/sdk/WebStorage$QuotaUpdater;)V

    .line 807
    :cond_0
    invoke-super/range {p0 .. p5}, Lcom/tencent/smtt/sdk/WebChromeClient;->onReachedMaxAppCacheSize(JJLcom/tencent/smtt/sdk/WebStorage$QuotaUpdater;)V

    return-void
.end method

.method public onReceivedIcon(Lcom/tencent/smtt/sdk/WebView;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 599
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    if-eqz v0, :cond_0

    .line 600
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    invoke-virtual {v0, p1, p2}, Lcom/tencent/smtt/sdk/WebChromeClient;->onReceivedIcon(Lcom/tencent/smtt/sdk/WebView;Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 602
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/tencent/smtt/sdk/WebChromeClient;->onReceivedIcon(Lcom/tencent/smtt/sdk/WebView;Landroid/graphics/Bitmap;)V

    :goto_0
    return-void
.end method

.method public onReceivedTitle(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;)V
    .locals 1

    .line 590
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    if-eqz v0, :cond_0

    .line 591
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    invoke-virtual {v0, p1, p2}, Lcom/tencent/smtt/sdk/WebChromeClient;->onReceivedTitle(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;)V

    goto :goto_0

    .line 593
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/tencent/smtt/sdk/WebChromeClient;->onReceivedTitle(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onReceivedTouchIconUrl(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;Z)V
    .locals 1

    .line 608
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    if-eqz v0, :cond_0

    .line 609
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    invoke-virtual {v0, p1, p2, p3}, Lcom/tencent/smtt/sdk/WebChromeClient;->onReceivedTouchIconUrl(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;Z)V

    goto :goto_0

    .line 611
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lcom/tencent/smtt/sdk/WebChromeClient;->onReceivedTouchIconUrl(Lcom/tencent/smtt/sdk/WebView;Ljava/lang/String;Z)V

    :goto_0
    return-void
.end method

.method public onRequestFocus(Lcom/tencent/smtt/sdk/WebView;)V
    .locals 1

    .line 655
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    if-eqz v0, :cond_0

    .line 656
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    invoke-virtual {v0, p1}, Lcom/tencent/smtt/sdk/WebChromeClient;->onRequestFocus(Lcom/tencent/smtt/sdk/WebView;)V

    goto :goto_0

    .line 658
    :cond_0
    invoke-super {p0, p1}, Lcom/tencent/smtt/sdk/WebChromeClient;->onRequestFocus(Lcom/tencent/smtt/sdk/WebView;)V

    :goto_0
    return-void
.end method

.method public onShowCustomView(Landroid/view/View;ILcom/tencent/smtt/export/external/interfaces/IX5WebChromeClient$CustomViewCallback;)V
    .locals 1

    .line 627
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    if-eqz v0, :cond_0

    .line 628
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    invoke-virtual {v0, p1, p2, p3}, Lcom/tencent/smtt/sdk/WebChromeClient;->onShowCustomView(Landroid/view/View;ILcom/tencent/smtt/export/external/interfaces/IX5WebChromeClient$CustomViewCallback;)V

    goto :goto_0

    .line 630
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lcom/tencent/smtt/sdk/WebChromeClient;->onShowCustomView(Landroid/view/View;ILcom/tencent/smtt/export/external/interfaces/IX5WebChromeClient$CustomViewCallback;)V

    :goto_0
    return-void
.end method

.method public onShowCustomView(Landroid/view/View;Lcom/tencent/smtt/export/external/interfaces/IX5WebChromeClient$CustomViewCallback;)V
    .locals 1

    .line 617
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    if-eqz v0, :cond_0

    .line 618
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    invoke-virtual {v0, p1, p2}, Lcom/tencent/smtt/sdk/WebChromeClient;->onShowCustomView(Landroid/view/View;Lcom/tencent/smtt/export/external/interfaces/IX5WebChromeClient$CustomViewCallback;)V

    goto :goto_0

    .line 620
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/tencent/smtt/sdk/WebChromeClient;->onShowCustomView(Landroid/view/View;Lcom/tencent/smtt/export/external/interfaces/IX5WebChromeClient$CustomViewCallback;)V

    :goto_0
    return-void
.end method

.method public onShowFileChooser(Lcom/tencent/smtt/sdk/WebView;Lcom/tencent/smtt/sdk/ValueCallback;Lcom/tencent/smtt/sdk/WebChromeClient$FileChooserParams;)Z
    .locals 1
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

    .line 885
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    if-eqz v0, :cond_0

    .line 886
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    invoke-virtual {v0, p1, p2, p3}, Lcom/tencent/smtt/sdk/WebChromeClient;->onShowFileChooser(Lcom/tencent/smtt/sdk/WebView;Lcom/tencent/smtt/sdk/ValueCallback;Lcom/tencent/smtt/sdk/WebChromeClient$FileChooserParams;)Z

    move-result p1

    return p1

    .line 888
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lcom/tencent/smtt/sdk/WebChromeClient;->onShowFileChooser(Lcom/tencent/smtt/sdk/WebView;Lcom/tencent/smtt/sdk/ValueCallback;Lcom/tencent/smtt/sdk/WebChromeClient$FileChooserParams;)Z

    move-result p1

    return p1
.end method

.method public openFileChooser(Lcom/tencent/smtt/sdk/ValueCallback;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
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

    .line 875
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    if-eqz v0, :cond_0

    .line 876
    iget-object v0, p0, Lwendu/dsbridge/DWebView$3;->this$0:Lwendu/dsbridge/DWebView;

    iget-object v0, v0, Lwendu/dsbridge/DWebView;->webChromeClient:Lcom/tencent/smtt/sdk/WebChromeClient;

    invoke-virtual {v0, p1, p2, p3}, Lcom/tencent/smtt/sdk/WebChromeClient;->openFileChooser(Lcom/tencent/smtt/sdk/ValueCallback;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 879
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lcom/tencent/smtt/sdk/WebChromeClient;->openFileChooser(Lcom/tencent/smtt/sdk/ValueCallback;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
