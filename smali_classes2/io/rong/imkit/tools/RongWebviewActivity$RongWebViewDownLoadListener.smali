.class Lio/rong/imkit/tools/RongWebviewActivity$RongWebViewDownLoadListener;
.super Ljava/lang/Object;
.source "RongWebviewActivity.java"

# interfaces
.implements Landroid/webkit/DownloadListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/tools/RongWebviewActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RongWebViewDownLoadListener"
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/tools/RongWebviewActivity;


# direct methods
.method private constructor <init>(Lio/rong/imkit/tools/RongWebviewActivity;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lio/rong/imkit/tools/RongWebviewActivity$RongWebViewDownLoadListener;->this$0:Lio/rong/imkit/tools/RongWebviewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/imkit/tools/RongWebviewActivity;Lio/rong/imkit/tools/RongWebviewActivity$1;)V
    .locals 0

    .line 125
    invoke-direct {p0, p1}, Lio/rong/imkit/tools/RongWebviewActivity$RongWebViewDownLoadListener;-><init>(Lio/rong/imkit/tools/RongWebviewActivity;)V

    return-void
.end method


# virtual methods
.method public onDownloadStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 0

    .line 130
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 131
    new-instance p2, Landroid/content/Intent;

    const-string p3, "android.intent.action.VIEW"

    invoke-direct {p2, p3, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 132
    iget-object p3, p0, Lio/rong/imkit/tools/RongWebviewActivity$RongWebViewDownLoadListener;->this$0:Lio/rong/imkit/tools/RongWebviewActivity;

    invoke-virtual {p3, p3, p2}, Lio/rong/imkit/tools/RongWebviewActivity;->checkIntent(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 133
    iget-object p3, p0, Lio/rong/imkit/tools/RongWebviewActivity$RongWebViewDownLoadListener;->this$0:Lio/rong/imkit/tools/RongWebviewActivity;

    invoke-virtual {p3, p2}, Lio/rong/imkit/tools/RongWebviewActivity;->startActivity(Landroid/content/Intent;)V

    .line 134
    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object p2

    const-string p3, "file"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, ".txt"

    invoke-virtual {p1, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 135
    iget-object p1, p0, Lio/rong/imkit/tools/RongWebviewActivity$RongWebViewDownLoadListener;->this$0:Lio/rong/imkit/tools/RongWebviewActivity;

    invoke-virtual {p1}, Lio/rong/imkit/tools/RongWebviewActivity;->finish()V

    :cond_0
    return-void
.end method
