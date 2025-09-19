.class Lcom/yanhua/femv2/activity/MainActivity$1;
.super Ljava/util/TimerTask;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/MainActivity;->createWifiCheckTimerTask()Ljava/util/TimerTask;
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

    .line 211
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$1;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 214
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$1;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/MainActivity;->access$000(Lcom/yanhua/femv2/activity/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 215
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-boolean v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    if-eqz v0, :cond_2

    .line 216
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 217
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getBusinessTag()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$1;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    .line 218
    invoke-static {v0}, Lcom/yanhua/femv2/activity/MainActivity;->access$100(Lcom/yanhua/femv2/activity/MainActivity;)I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_2

    .line 220
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$1;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/MainActivity$1;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    const v2, 0x7f1005c5

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/activity/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 221
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$1;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "vibrator"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    if-eqz v0, :cond_0

    const-wide/16 v1, 0x3e8

    .line 223
    invoke-virtual {v0, v1, v2}, Landroid/os/Vibrator;->vibrate(J)V

    .line 224
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/activity/MainActivity;->access$200()Landroid/media/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/yanhua/femv2/activity/MainActivity;->access$200()Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v0, :cond_1

    .line 226
    :try_start_1
    invoke-static {}, Lcom/yanhua/femv2/activity/MainActivity;->access$200()Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_0
    move-exception v0

    .line 228
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 230
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$1;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/MainActivity;->startAlarm(Landroid/content/Context;)V
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 232
    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->printStackTrace()V

    :cond_2
    :goto_1
    return-void
.end method
