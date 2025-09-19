.class Lcom/yanhua/femv2/activity/SplashActivity$4$1$1$1;
.super Ljava/lang/Object;
.source "SplashActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;)V
    .locals 0

    .line 350
    iput-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1$1;->this$3:Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 353
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1$1;->this$3:Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/SplashActivity$4$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$200(Lcom/yanhua/femv2/activity/SplashActivity;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    const-string v1, "FIRST_IN"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Z)Z

    move-result v0

    .line 355
    iget-object v3, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1$1;->this$3:Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/SplashActivity$4$1;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/SplashActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$4;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v3}, Lcom/yanhua/femv2/activity/SplashActivity;->access$200(Lcom/yanhua/femv2/activity/SplashActivity;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v3

    const-string v4, "load_res"

    invoke-virtual {v3, v4, v2}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Z)Z

    move-result v3

    .line 356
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

    .line 357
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

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    .line 359
    new-instance v4, Landroid/content/Intent;

    iget-object v5, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1$1;->this$3:Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;

    iget-object v5, v5, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/SplashActivity$4$1;

    iget-object v5, v5, Lcom/yanhua/femv2/activity/SplashActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$4;

    iget-object v5, v5, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    const-class v6, Lcom/yanhua/femv2/activity/GuideActivity;

    invoke-direct {v4, v5, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 360
    invoke-virtual {v4, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 361
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1$1;->this$3:Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/SplashActivity$4$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-virtual {v0, v4}, Lcom/yanhua/femv2/activity/SplashActivity;->startActivity(Landroid/content/Intent;)V

    .line 363
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1$1;->this$3:Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/SplashActivity$4$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0, v2}, Lcom/yanhua/femv2/activity/SplashActivity;->access$402(Lcom/yanhua/femv2/activity/SplashActivity;Z)Z

    .line 364
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1$1;->this$3:Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/SplashActivity$4$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    iput-object v3, v0, Lcom/yanhua/femv2/activity/SplashActivity;->authDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;

    .line 365
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1$1;->this$3:Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/SplashActivity$4$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->finish()V

    goto/16 :goto_0

    .line 367
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1$1;->this$3:Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/SplashActivity$4$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1$1;->this$3:Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/SplashActivity$4$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/SplashActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$4;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "data"

    invoke-static {v5}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "adimg/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/yanhua/femv2/activity/SplashActivity;->refreshFileList(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v0, Lcom/yanhua/femv2/activity/SplashActivity;->isAdimgexist:Z

    .line 368
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1$1;->this$3:Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/SplashActivity$4$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    iget-boolean v0, v0, Lcom/yanhua/femv2/activity/SplashActivity;->isAdimgexist:Z

    if-nez v0, :cond_1

    .line 369
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1$1;->this$3:Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/SplashActivity$4$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0, v2}, Lcom/yanhua/femv2/activity/SplashActivity;->access$402(Lcom/yanhua/femv2/activity/SplashActivity;Z)Z

    .line 370
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1$1;->this$3:Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/SplashActivity$4$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    const-class v1, Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/UIHelper;->showActivity(Landroid/content/Context;Ljava/lang/Class;)V

    .line 371
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1$1;->this$3:Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/SplashActivity$4$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    iput-object v3, v0, Lcom/yanhua/femv2/activity/SplashActivity;->authDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;

    .line 372
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1$1;->this$3:Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/SplashActivity$4$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->finish()V

    goto :goto_0

    .line 374
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1$1;->this$3:Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/SplashActivity$4$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0, v2}, Lcom/yanhua/femv2/activity/SplashActivity;->access$402(Lcom/yanhua/femv2/activity/SplashActivity;Z)Z

    .line 375
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1$1;->this$3:Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/SplashActivity$4$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    const-class v1, Lcom/yanhua/femv2/activity/AdvertisementActivity;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/UIHelper;->showActivity(Landroid/content/Context;Ljava/lang/Class;)V

    .line 376
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1$1;->this$3:Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/SplashActivity$4$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    iput-object v3, v0, Lcom/yanhua/femv2/activity/SplashActivity;->authDlg:Lcom/yanhua/femv2/ui/dlg/CommonAlertDlg$Builder;

    .line 377
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1$1;->this$3:Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1$1;->this$2:Lcom/yanhua/femv2/activity/SplashActivity$4$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/SplashActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/SplashActivity$4;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->finish()V

    :goto_0
    return-void
.end method
