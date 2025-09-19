.class Lcom/yanhua/femv2/activity/LearnDetailActivity$5;
.super Landroid/webkit/WebViewClient;
.source "LearnDetailActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/LearnDetailActivity;->onCreateWindow(Landroid/webkit/WebView;ZZLandroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/LearnDetailActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/LearnDetailActivity;)V
    .locals 0

    .line 301
    iput-object p1, p0, Lcom/yanhua/femv2/activity/LearnDetailActivity$5;->this$0:Lcom/yanhua/femv2/activity/LearnDetailActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 3

    .line 304
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/yanhua/femv2/activity/LearnDetailActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "load_url_key"

    .line 305
    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 306
    invoke-virtual {p1}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const/4 p1, 0x1

    return p1
.end method
