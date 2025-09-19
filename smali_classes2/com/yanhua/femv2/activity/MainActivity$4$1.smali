.class Lcom/yanhua/femv2/activity/MainActivity$4$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/MainActivity$4;->onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/MainActivity$4;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/MainActivity$4;)V
    .locals 0

    .line 418
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/MainActivity$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 1

    .line 475
    invoke-static {}, Lcom/yanhua/femv2/activity/MainActivity;->access$1200()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onRecvData([BILjava/net/InetAddress;I)V
    .locals 7

    const-string v0, "requestId"

    const-string v1, "cmd"

    .line 421
    invoke-static {}, Lcom/yanhua/femv2/activity/MainActivity;->access$1200()Ljava/lang/String;

    move-result-object v2

    const-string v3, "onRecvData"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 422
    new-instance v2, Ljava/lang/String;

    const/4 v3, 0x0

    invoke-direct {v2, p1, v3, p2}, Ljava/lang/String;-><init>([BII)V

    .line 424
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 425
    invoke-static {p1, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_0

    .line 427
    invoke-static {}, Lcom/yanhua/femv2/activity/MainActivity;->access$1200()Ljava/lang/String;

    move-result-object p1

    const-string p2, "udp-ftp cmd is null"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 430
    :cond_0
    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    .line 431
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 432
    invoke-virtual {v4, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 433
    invoke-virtual {v4, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "responseId"

    .line 434
    invoke-static {}, Lcom/yanhua/femv2/utils/Util;->getRandomInt()I

    move-result v1

    invoke-virtual {v4, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 435
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/MainActivity$4;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/MainActivity$4;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {v0, v3}, Lcom/yanhua/femv2/activity/MainActivity;->access$1302(Lcom/yanhua/femv2/activity/MainActivity;Z)Z

    const/4 v0, -0x1

    .line 436
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v5, -0x6d49eed8

    const/4 v6, 0x1

    if-eq v1, v5, :cond_2

    const v5, -0x36059a58    # -2051253.0f

    if-eq v1, v5, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "search"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    const-string v1, "ftpConnect"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v0, 0x1

    :cond_3
    :goto_0
    if-eqz v0, :cond_5

    if-eq v0, v6, :cond_4

    goto/16 :goto_1

    .line 446
    :cond_4
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/MainActivity$4;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/MainActivity$4;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p1, v2}, Lcom/yanhua/femv2/activity/MainActivity;->access$1402(Lcom/yanhua/femv2/activity/MainActivity;I)I

    .line 447
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/MainActivity$4;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/MainActivity$4;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/MainActivity;->access$1502(Lcom/yanhua/femv2/activity/MainActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 448
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/MainActivity$4;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/MainActivity$4;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p1, p3}, Lcom/yanhua/femv2/activity/MainActivity;->access$1602(Lcom/yanhua/femv2/activity/MainActivity;Ljava/net/InetAddress;)Ljava/net/InetAddress;

    .line 449
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/MainActivity$4;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/MainActivity$4;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p1, p4}, Lcom/yanhua/femv2/activity/MainActivity;->access$1702(Lcom/yanhua/femv2/activity/MainActivity;I)I

    .line 450
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/MainActivity$4;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/MainActivity$4;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p1, v6}, Lcom/yanhua/femv2/activity/MainActivity;->access$1302(Lcom/yanhua/femv2/activity/MainActivity;Z)Z

    .line 452
    new-instance p1, Landroid/content/Intent;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/MainActivity$4;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/MainActivity$4;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    const-class p3, Lcom/yanhua/femv2/support/FtpService;

    invoke-direct {p1, p2, p3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "root_path_key"

    .line 453
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 454
    iget-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/MainActivity$4;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/MainActivity$4;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/activity/MainActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 455
    new-instance p1, Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-direct {p1}, Lcom/yanhua/femv2/support/FtpServerMsg;-><init>()V

    .line 456
    invoke-virtual {p1, v3}, Lcom/yanhua/femv2/support/FtpServerMsg;->setFromServer(Z)V

    .line 457
    invoke-virtual {p1, v6}, Lcom/yanhua/femv2/support/FtpServerMsg;->setServerCtrl(I)V

    .line 458
    invoke-static {}, Lcom/yanhua/femv2/activity/MainActivity;->access$1200()Ljava/lang/String;

    move-result-object p2

    const-string p3, "onResume"

    const-string p4, "\u8bf7\u6c42\u6253\u5f00FTP\u670d\u52a1"

    invoke-static {p2, p3, p4}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 459
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p2

    invoke-virtual {p2, p1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto :goto_1

    .line 438
    :cond_5
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "hostName"

    const-string v1, "%s-%s"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    .line 439
    sget-object v5, Landroid/os/Build;->BRAND:Ljava/lang/String;

    aput-object v5, v2, v3

    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    aput-object v3, v2, v6

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "data"

    .line 441
    invoke-virtual {v4, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 442
    invoke-static {}, Lcom/yanhua/femv2/activity/MainActivity;->access$1200()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 443
    iget-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$4$1;->this$1:Lcom/yanhua/femv2/activity/MainActivity$4;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/MainActivity$4;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/MainActivity;->access$1100(Lcom/yanhua/femv2/activity/MainActivity;)Lcom/yanhua/femv2/support/UdpForFtp;

    move-result-object p1

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    invoke-virtual {p1, p2, p3, p4}, Lcom/yanhua/femv2/support/UdpForFtp;->sendData([BLjava/net/InetAddress;I)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 464
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    return-void
.end method

.method public onSendData([BLjava/net/InetAddress;I)V
    .locals 0

    .line 470
    invoke-static {}, Lcom/yanhua/femv2/activity/MainActivity;->access$1200()Ljava/lang/String;

    move-result-object p1

    const-string p2, "onSendData"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
