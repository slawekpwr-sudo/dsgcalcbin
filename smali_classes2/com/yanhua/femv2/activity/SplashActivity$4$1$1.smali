.class Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;
.super Ljava/lang/Object;
.source "SplashActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/SplashActivity$4$1;->onSuccess(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/yanhua/femv2/activity/SplashActivity$4$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/SplashActivity$4$1;)V
    .locals 0

    .line 346
    iput-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/SplashActivity$4$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 349
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/SplashActivity$4$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$200(Lcom/yanhua/femv2/activity/SplashActivity;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    const-string v1, "agreement_accepted"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Z)V

    .line 350
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/SplashActivity$4$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    new-instance v1, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1$1;-><init>(Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/SplashActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
