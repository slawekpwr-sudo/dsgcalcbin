.class Lcom/yanhua/femv2/support/FtpService$1;
.super Ljava/lang/Object;
.source "FtpService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/support/FtpService;->onStartCommand(Landroid/content/Intent;II)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/support/FtpService;

.field final synthetic val$intent:Landroid/content/Intent;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/support/FtpService;Landroid/content/Intent;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/yanhua/femv2/support/FtpService$1;->this$0:Lcom/yanhua/femv2/support/FtpService;

    iput-object p2, p0, Lcom/yanhua/femv2/support/FtpService$1;->val$intent:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 65
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$1;->this$0:Lcom/yanhua/femv2/support/FtpService;

    invoke-static {v0}, Lcom/yanhua/femv2/support/FtpService;->access$000(Lcom/yanhua/femv2/support/FtpService;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->isWifiEnable()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 66
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$1;->this$0:Lcom/yanhua/femv2/support/FtpService;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/support/FtpService;->access$002(Lcom/yanhua/femv2/support/FtpService;Z)Z

    .line 67
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$1;->val$intent:Landroid/content/Intent;

    const-string v2, "\u542f\u52a8ftp\u670d\u52a1\u5931\u8d25"

    if-nez v0, :cond_0

    .line 69
    invoke-static {}, Lcom/yanhua/femv2/support/FtpService;->access$100()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    const-string v3, "root_path_key"

    .line 72
    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/support/FtpService;->access$202(Ljava/lang/String;)Ljava/lang/String;

    .line 73
    invoke-static {}, Lcom/yanhua/femv2/support/FtpService;->access$200()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 74
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/support/FtpService;->access$202(Ljava/lang/String;)Ljava/lang/String;

    .line 75
    :cond_1
    new-instance v0, Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-direct {v0}, Lcom/yanhua/femv2/support/FtpServerMsg;-><init>()V

    .line 76
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/FtpServerMsg;->setFromServer(Z)V

    .line 77
    invoke-static {}, Lcom/yanhua/femv2/support/FtpService;->access$200()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/yanhua/femv2/support/FtpServerMsg;->setRootPath(Ljava/lang/String;)V

    .line 79
    :try_start_0
    iget-object v3, p0, Lcom/yanhua/femv2/support/FtpService$1;->this$0:Lcom/yanhua/femv2/support/FtpService;

    invoke-virtual {v3}, Lcom/yanhua/femv2/support/FtpService;->init()V

    .line 80
    invoke-static {}, Lcom/yanhua/femv2/support/FtpService;->access$100()Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u542f\u52a8ftp\u670d\u52a1\u6210\u529f"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 81
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/FtpServerMsg;->setServerStatus(I)V

    .line 82
    iget-object v1, p0, Lcom/yanhua/femv2/support/FtpService$1;->this$0:Lcom/yanhua/femv2/support/FtpService;

    invoke-static {v1}, Lcom/yanhua/femv2/support/FtpService;->access$300(Lcom/yanhua/femv2/support/FtpService;)Lorg/apache/ftpserver/listener/ListenerFactory;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/ftpserver/listener/ListenerFactory;->getServerAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/FtpServerMsg;->setBindAddress(Ljava/lang/String;)V

    .line 83
    iget-object v1, p0, Lcom/yanhua/femv2/support/FtpService$1;->this$0:Lcom/yanhua/femv2/support/FtpService;

    invoke-static {v1}, Lcom/yanhua/femv2/support/FtpService;->access$300(Lcom/yanhua/femv2/support/FtpService;)Lorg/apache/ftpserver/listener/ListenerFactory;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/ftpserver/listener/ListenerFactory;->getPort()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/FtpServerMsg;->setBindPort(I)V

    .line 84
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    :try_end_0
    .catch Lorg/apache/ftpserver/ftplet/FtpException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 86
    invoke-virtual {v1}, Lorg/apache/ftpserver/ftplet/FtpException;->printStackTrace()V

    .line 87
    invoke-static {}, Lcom/yanhua/femv2/support/FtpService;->access$100()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    .line 88
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/FtpServerMsg;->setServerStatus(I)V

    .line 89
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :cond_2
    :goto_0
    return-void
.end method
