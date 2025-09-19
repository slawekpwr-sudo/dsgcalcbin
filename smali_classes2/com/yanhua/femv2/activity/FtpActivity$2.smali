.class Lcom/yanhua/femv2/activity/FtpActivity$2;
.super Ljava/lang/Object;
.source "FtpActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/FtpActivity;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/FtpActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/FtpActivity;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FtpActivity$2;->this$0:Lcom/yanhua/femv2/activity/FtpActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 76
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->isWifiEnable()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 80
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/activity/FtpActivity$2;->this$0:Lcom/yanhua/femv2/activity/FtpActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/utils/NetworkUtil;->getWifiName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 81
    iget-object v2, p0, Lcom/yanhua/femv2/activity/FtpActivity$2;->this$0:Lcom/yanhua/femv2/activity/FtpActivity;

    new-instance v3, Lcom/yanhua/femv2/activity/FtpActivity$2$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/yanhua/femv2/activity/FtpActivity$2$1;-><init>(Lcom/yanhua/femv2/activity/FtpActivity$2;ZLjava/lang/String;)V

    invoke-virtual {v2, v3}, Lcom/yanhua/femv2/activity/FtpActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 88
    new-instance v1, Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-direct {v1}, Lcom/yanhua/femv2/support/FtpServerMsg;-><init>()V

    const/4 v2, 0x0

    .line 89
    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/support/FtpServerMsg;->setFromServer(Z)V

    if-eqz v0, :cond_1

    const/4 v0, 0x4

    .line 91
    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/support/FtpServerMsg;->setServerCtrl(I)V

    .line 92
    invoke-static {}, Lcom/yanhua/femv2/activity/FtpActivity;->access$200()Ljava/lang/String;

    move-result-object v0

    const-string v2, "onResume"

    const-string v3, "\u8bf7\u6c42FTP\u670d\u52a1\u72b6\u6001"

    invoke-static {v0, v2, v3}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 94
    :cond_1
    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/support/FtpServerMsg;->setServerCtrl(I)V

    .line 96
    :goto_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method
