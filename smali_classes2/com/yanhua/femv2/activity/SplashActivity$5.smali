.class Lcom/yanhua/femv2/activity/SplashActivity$5;
.super Ljava/lang/Object;
.source "SplashActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/SplashActivity;->startMMMActivity()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/SplashActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/SplashActivity;)V
    .locals 0

    .line 417
    iput-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$5;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 420
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$5;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$200(Lcom/yanhua/femv2/activity/SplashActivity;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    const-string v1, "FIRST_IN"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Z)Z

    move-result v0

    .line 422
    iget-object v3, p0, Lcom/yanhua/femv2/activity/SplashActivity$5;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v3}, Lcom/yanhua/femv2/activity/SplashActivity;->access$200(Lcom/yanhua/femv2/activity/SplashActivity;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v3

    const-string v4, "load_res"

    invoke-virtual {v3, v4, v2}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Z)Z

    move-result v3

    .line 423
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/yanhua/femv2/activity/SplashActivity;->access$300()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "-isFirstIn:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;)V

    .line 424
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/yanhua/femv2/activity/SplashActivity;->access$300()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "-isNeedLoadRes:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;)V

    if-eqz v0, :cond_0

    .line 427
    new-instance v3, Landroid/content/Intent;

    iget-object v4, p0, Lcom/yanhua/femv2/activity/SplashActivity$5;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    const-class v5, Lcom/yanhua/femv2/activity/GuideActivity;

    invoke-direct {v3, v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 428
    invoke-virtual {v3, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 429
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$5;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$200(Lcom/yanhua/femv2/activity/SplashActivity;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;Z)V

    .line 430
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$5;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0, v2}, Lcom/yanhua/femv2/activity/SplashActivity;->access$402(Lcom/yanhua/femv2/activity/SplashActivity;Z)Z

    .line 431
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$5;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-virtual {v0, v3}, Lcom/yanhua/femv2/activity/SplashActivity;->startActivity(Landroid/content/Intent;)V

    .line 432
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$5;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->finish()V

    goto :goto_0

    .line 434
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$5;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "data"

    invoke-static {v3}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "adimg/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/SplashActivity;->refreshFileList(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v0, Lcom/yanhua/femv2/activity/SplashActivity;->isAdimgexist:Z

    .line 435
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$5;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    iget-boolean v0, v0, Lcom/yanhua/femv2/activity/SplashActivity;->isAdimgexist:Z

    if-nez v0, :cond_1

    .line 436
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$5;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    const-class v1, Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/UIHelper;->showActivity(Landroid/content/Context;Ljava/lang/Class;)V

    .line 437
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$5;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0, v2}, Lcom/yanhua/femv2/activity/SplashActivity;->access$402(Lcom/yanhua/femv2/activity/SplashActivity;Z)Z

    .line 438
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$5;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->finish()V

    goto :goto_0

    .line 440
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$5;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    const-class v1, Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/UIHelper;->showActivity(Landroid/content/Context;Ljava/lang/Class;)V

    .line 441
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$5;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0, v2}, Lcom/yanhua/femv2/activity/SplashActivity;->access$402(Lcom/yanhua/femv2/activity/SplashActivity;Z)Z

    .line 442
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$5;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->finish()V

    :goto_0
    return-void
.end method
