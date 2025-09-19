.class Lcom/yanhua/femv2/activity/MainActivity$3;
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

    .line 359
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$3;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 6

    .line 363
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "wifi_signal_trength_permision_action"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 365
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$3;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "\u8bfb\u53d6WIFI\u72b6\u6001\u6743\u9650\u672a\u83b7\u5f97"

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 367
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "wifi_signal_trength_action"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/16 p1, 0x63

    const-string v0, "wifi_signal_trength_level"

    .line 369
    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    if-ne p1, p2, :cond_1

    goto :goto_0

    .line 376
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$3;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/MainActivity;->access$102(Lcom/yanhua/femv2/activity/MainActivity;I)I

    .line 377
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$3;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/MainActivity;->access$700(Lcom/yanhua/femv2/activity/MainActivity;)Ljava/util/Timer;

    move-result-object p1

    if-nez p1, :cond_2

    .line 378
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$3;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    new-instance p2, Ljava/util/Timer;

    invoke-direct {p2}, Ljava/util/Timer;-><init>()V

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/MainActivity;->access$702(Lcom/yanhua/femv2/activity/MainActivity;Ljava/util/Timer;)Ljava/util/Timer;

    .line 379
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$3;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/MainActivity;->access$700(Lcom/yanhua/femv2/activity/MainActivity;)Ljava/util/Timer;

    move-result-object v0

    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$3;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/MainActivity;->access$900(Lcom/yanhua/femv2/activity/MainActivity;)Ljava/util/TimerTask;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/MainActivity;->access$802(Lcom/yanhua/femv2/activity/MainActivity;Ljava/util/TimerTask;)Ljava/util/TimerTask;

    move-result-object v1

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x1388

    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    :cond_2
    :goto_0
    return-void
.end method
