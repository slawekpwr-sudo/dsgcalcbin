.class Lcom/yanhua/femv2/activity/TestActivity$1;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "TestActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/activity/TestActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/TestActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/TestActivity;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/yanhua/femv2/activity/TestActivity$1;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .locals 1

    .line 76
    invoke-super {p0, p1}, Landroid/net/ConnectivityManager$NetworkCallback;->onAvailable(Landroid/net/Network;)V

    .line 77
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/activity/TestActivity$1$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/TestActivity$1$1;-><init>(Lcom/yanhua/femv2/activity/TestActivity$1;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onUnavailable()V
    .locals 2

    .line 64
    invoke-super {p0}, Landroid/net/ConnectivityManager$NetworkCallback;->onUnavailable()V

    .line 65
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TestActivity$1;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    const-string v1, "\u4ee5\u592a\u7f51\u4e0d\u53ef\u7528"

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/TestActivity;->access$000(Lcom/yanhua/femv2/activity/TestActivity;Ljava/lang/String;)V

    return-void
.end method
