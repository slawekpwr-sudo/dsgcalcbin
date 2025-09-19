.class Lio/rong/imkit/tools/RongWebviewActivity$RongWebviewClient;
.super Landroid/webkit/WebViewClient;
.source "RongWebviewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/tools/RongWebviewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RongWebviewClient"
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/tools/RongWebviewActivity;


# direct methods
.method private constructor <init>(Lio/rong/imkit/tools/RongWebviewActivity;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lio/rong/imkit/tools/RongWebviewActivity$RongWebviewClient;->this$0:Lio/rong/imkit/tools/RongWebviewActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/imkit/tools/RongWebviewActivity;Lio/rong/imkit/tools/RongWebviewActivity$1;)V
    .locals 0

    .line 69
    invoke-direct {p0, p1}, Lio/rong/imkit/tools/RongWebviewActivity$RongWebviewClient;-><init>(Lio/rong/imkit/tools/RongWebviewActivity;)V

    return-void
.end method


# virtual methods
.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 2

    .line 73
    iget-object p1, p0, Lio/rong/imkit/tools/RongWebviewActivity$RongWebviewClient;->this$0:Lio/rong/imkit/tools/RongWebviewActivity;

    invoke-static {p1}, Lio/rong/imkit/tools/RongWebviewActivity;->access$300(Lio/rong/imkit/tools/RongWebviewActivity;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    if-eqz p1, :cond_2

    .line 74
    iget-object p1, p0, Lio/rong/imkit/tools/RongWebviewActivity$RongWebviewClient;->this$0:Lio/rong/imkit/tools/RongWebviewActivity;

    invoke-static {p1}, Lio/rong/imkit/tools/RongWebviewActivity;->access$300(Lio/rong/imkit/tools/RongWebviewActivity;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 75
    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const-string v1, "http://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const-string v1, "https://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 76
    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 77
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    .line 78
    invoke-virtual {p1, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const/high16 p2, 0x10000000

    .line 79
    invoke-virtual {p1, p2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const/high16 p2, 0x20000000

    .line 80
    invoke-virtual {p1, p2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 82
    :try_start_0
    iget-object p2, p0, Lio/rong/imkit/tools/RongWebviewActivity$RongWebviewClient;->this$0:Lio/rong/imkit/tools/RongWebviewActivity;

    invoke-virtual {p2, p1}, Lio/rong/imkit/tools/RongWebviewActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 84
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "not apps install for this intent ="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v1, "RongWebviewActivity"

    invoke-static {v1, p2}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return v0

    .line 89
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/tools/RongWebviewActivity$RongWebviewClient;->this$0:Lio/rong/imkit/tools/RongWebviewActivity;

    invoke-static {p1, p2}, Lio/rong/imkit/tools/RongWebviewActivity;->access$302(Lio/rong/imkit/tools/RongWebviewActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 90
    iget-object p1, p0, Lio/rong/imkit/tools/RongWebviewActivity$RongWebviewClient;->this$0:Lio/rong/imkit/tools/RongWebviewActivity;

    invoke-static {p1}, Lio/rong/imkit/tools/RongWebviewActivity;->access$400(Lio/rong/imkit/tools/RongWebviewActivity;)Lio/rong/common/RongWebView;

    move-result-object p1

    invoke-virtual {p1, p2}, Lio/rong/common/RongWebView;->loadUrl(Ljava/lang/String;)V

    return v0

    :cond_1
    const/4 p1, 0x0

    return p1

    .line 96
    :cond_2
    iget-object p1, p0, Lio/rong/imkit/tools/RongWebviewActivity$RongWebviewClient;->this$0:Lio/rong/imkit/tools/RongWebviewActivity;

    invoke-static {p1, p2}, Lio/rong/imkit/tools/RongWebviewActivity;->access$302(Lio/rong/imkit/tools/RongWebviewActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 97
    iget-object p1, p0, Lio/rong/imkit/tools/RongWebviewActivity$RongWebviewClient;->this$0:Lio/rong/imkit/tools/RongWebviewActivity;

    invoke-static {p1}, Lio/rong/imkit/tools/RongWebviewActivity;->access$400(Lio/rong/imkit/tools/RongWebviewActivity;)Lio/rong/common/RongWebView;

    move-result-object p1

    invoke-virtual {p1, p2}, Lio/rong/common/RongWebView;->loadUrl(Ljava/lang/String;)V

    return v0
.end method
