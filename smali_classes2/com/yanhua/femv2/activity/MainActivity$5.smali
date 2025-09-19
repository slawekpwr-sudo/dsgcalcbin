.class Lcom/yanhua/femv2/activity/MainActivity$5;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/MainActivity;->sendData2udpFtp(Lcom/yanhua/femv2/support/FtpServerMsg;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/MainActivity;

.field final synthetic val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/MainActivity;Lcom/yanhua/femv2/support/FtpServerMsg;)V
    .locals 0

    .line 515
    iput-object p1, p0, Lcom/yanhua/femv2/activity/MainActivity$5;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/MainActivity$5;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 519
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/activity/MainActivity;->generalFtpFilePathDesc()V

    .line 520
    iget-object v0, p0, Lcom/yanhua/femv2/activity/MainActivity$5;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/MainActivity;->access$1302(Lcom/yanhua/femv2/activity/MainActivity;Z)Z

    .line 521
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "cmd"

    .line 522
    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity$5;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {v3}, Lcom/yanhua/femv2/activity/MainActivity;->access$1500(Lcom/yanhua/femv2/activity/MainActivity;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "requestId"

    .line 523
    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity$5;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {v3}, Lcom/yanhua/femv2/activity/MainActivity;->access$1400(Lcom/yanhua/femv2/activity/MainActivity;)I

    move-result v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "responseId"

    .line 524
    invoke-static {}, Lcom/yanhua/femv2/utils/Util;->getRandomInt()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 525
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "result"

    .line 526
    iget-object v4, p0, Lcom/yanhua/femv2/activity/MainActivity$5;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-virtual {v4}, Lcom/yanhua/femv2/support/FtpServerMsg;->getServerStatus()I

    move-result v4

    const/4 v5, 0x1

    if-ne v5, v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 527
    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity$5;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-virtual {v3}, Lcom/yanhua/femv2/support/FtpServerMsg;->getServerStatus()I

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, "data"

    if-ne v5, v3, :cond_1

    const/4 v3, 0x2

    :try_start_1
    new-array v3, v3, [Ljava/lang/String;

    const-string v6, "cache"

    .line 528
    invoke-static {v6}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v3, v1

    const-string v1, "ftpPath.json"

    aput-object v1, v3, v5

    invoke-static {v3}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "path"

    .line 530
    invoke-virtual {v1, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "host"

    .line 531
    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity$5;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-virtual {v3}, Lcom/yanhua/femv2/support/FtpServerMsg;->getBindAddress()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "port"

    .line 532
    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity$5;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-virtual {v3}, Lcom/yanhua/femv2/support/FtpServerMsg;->getBindPort()I

    move-result v3

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 534
    :cond_1
    invoke-virtual {v0, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 535
    invoke-static {}, Lcom/yanhua/femv2/activity/MainActivity;->access$1200()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 536
    iget-object v1, p0, Lcom/yanhua/femv2/activity/MainActivity$5;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/MainActivity;->access$1100(Lcom/yanhua/femv2/activity/MainActivity;)Lcom/yanhua/femv2/support/UdpForFtp;

    move-result-object v1

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    iget-object v2, p0, Lcom/yanhua/femv2/activity/MainActivity$5;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {v2}, Lcom/yanhua/femv2/activity/MainActivity;->access$1600(Lcom/yanhua/femv2/activity/MainActivity;)Ljava/net/InetAddress;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/activity/MainActivity$5;->this$0:Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {v3}, Lcom/yanhua/femv2/activity/MainActivity;->access$1700(Lcom/yanhua/femv2/activity/MainActivity;)I

    move-result v3

    invoke-virtual {v1, v0, v2, v3}, Lcom/yanhua/femv2/support/UdpForFtp;->sendData([BLjava/net/InetAddress;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 538
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method
