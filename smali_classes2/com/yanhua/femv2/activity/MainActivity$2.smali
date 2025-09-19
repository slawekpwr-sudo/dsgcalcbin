.class Lcom/yanhua/femv2/activity/MainActivity$2;
.super Landroid/content/BroadcastReceiver;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/activity/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/MainActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/MainActivity;)V
    .locals 0

    .line 333
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$2;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .line 336
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "user_forced_offline_event"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 337
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->setRongLogin(Z)V

    .line 338
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$2;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/MainActivity;->access$300(Lcom/yanhua/femv2/activity/MainActivity;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 339
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$2;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p1, v1}, Lcom/yanhua/femv2/activity/MainActivity;->access$402(Lcom/yanhua/femv2/activity/MainActivity;Z)Z

    .line 340
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$2;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/MainActivity;->access$500(Lcom/yanhua/femv2/activity/MainActivity;)V

    goto :goto_0

    .line 342
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$2;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/MainActivity;->access$402(Lcom/yanhua/femv2/activity/MainActivity;Z)Z

    goto :goto_0

    .line 344
    :cond_1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v2, "rong_cloud_login_event"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 345
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$2;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/MainActivity;->dismissProcessState()V

    .line 346
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->setRongLogin(Z)V

    .line 347
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$2;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/MainActivity;->access$600(Lcom/yanhua/femv2/activity/MainActivity;)V

    goto :goto_0

    .line 348
    :cond_2
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "rong_cloud_logout_event"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 349
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->setRongLogin(Z)V

    .line 350
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$2;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/MainActivity;->access$600(Lcom/yanhua/femv2/activity/MainActivity;)V

    goto :goto_0

    .line 351
    :cond_3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "user_login_event"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 352
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "user_logout_event"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 354
    :cond_4
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p2, Lcom/yanhua/femv2/support/RefreshWebView;

    invoke-direct {p2}, Lcom/yanhua/femv2/support/RefreshWebView;-><init>()V

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :cond_5
    :goto_0
    return-void
.end method
