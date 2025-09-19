.class Lcom/yanhua/femv2/support/FtpService$2;
.super Ljava/lang/Object;
.source "FtpService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/support/FtpService;->onMessage(Lcom/yanhua/femv2/support/FtpServerMsg;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/support/FtpService;

.field final synthetic val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/support/FtpService;Lcom/yanhua/femv2/support/FtpServerMsg;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/yanhua/femv2/support/FtpService$2;->this$0:Lcom/yanhua/femv2/support/FtpService;

    iput-object p2, p0, Lcom/yanhua/femv2/support/FtpService$2;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 110
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/support/FtpServerMsg;->isFromServer()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 112
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/FtpServerMsg;->setFromServer(Z)V

    .line 113
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-virtual {v0}, Lcom/yanhua/femv2/support/FtpServerMsg;->getServerCtrl()I

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_c

    const/4 v3, -0x1

    if-eq v0, v1, :cond_9

    const/4 v4, 0x2

    if-eq v0, v4, :cond_7

    const/4 v5, 0x3

    if-eq v0, v5, :cond_5

    const/4 v5, 0x4

    if-eq v0, v5, :cond_1

    .line 168
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-virtual {v0, v3}, Lcom/yanhua/femv2/support/FtpServerMsg;->setServerStatus(I)V

    goto/16 :goto_1

    .line 155
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->this$0:Lcom/yanhua/femv2/support/FtpService;

    invoke-static {v0}, Lcom/yanhua/femv2/support/FtpService;->access$400(Lcom/yanhua/femv2/support/FtpService;)Lorg/apache/ftpserver/FtpServer;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->this$0:Lcom/yanhua/femv2/support/FtpService;

    invoke-static {v0}, Lcom/yanhua/femv2/support/FtpService;->access$400(Lcom/yanhua/femv2/support/FtpService;)Lorg/apache/ftpserver/FtpServer;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/ftpserver/FtpServer;->isStopped()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 158
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-static {}, Lcom/yanhua/femv2/support/FtpService;->access$200()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/support/FtpServerMsg;->setRootPath(Ljava/lang/String;)V

    .line 159
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    iget-object v2, p0, Lcom/yanhua/femv2/support/FtpService$2;->this$0:Lcom/yanhua/femv2/support/FtpService;

    invoke-static {v2}, Lcom/yanhua/femv2/support/FtpService;->access$300(Lcom/yanhua/femv2/support/FtpService;)Lorg/apache/ftpserver/listener/ListenerFactory;

    move-result-object v2

    invoke-virtual {v2}, Lorg/apache/ftpserver/listener/ListenerFactory;->getServerAddress()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/support/FtpServerMsg;->setBindAddress(Ljava/lang/String;)V

    .line 160
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    iget-object v2, p0, Lcom/yanhua/femv2/support/FtpService$2;->this$0:Lcom/yanhua/femv2/support/FtpService;

    invoke-static {v2}, Lcom/yanhua/femv2/support/FtpService;->access$300(Lcom/yanhua/femv2/support/FtpService;)Lorg/apache/ftpserver/listener/ListenerFactory;

    move-result-object v2

    invoke-virtual {v2}, Lorg/apache/ftpserver/listener/ListenerFactory;->getPort()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/support/FtpServerMsg;->setBindPort(I)V

    .line 161
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->this$0:Lcom/yanhua/femv2/support/FtpService;

    invoke-static {v0}, Lcom/yanhua/femv2/support/FtpService;->access$400(Lcom/yanhua/femv2/support/FtpService;)Lorg/apache/ftpserver/FtpServer;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/ftpserver/FtpServer;->isSuspended()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 162
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-virtual {v0, v4}, Lcom/yanhua/femv2/support/FtpServerMsg;->setServerStatus(I)V

    goto/16 :goto_1

    .line 164
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/FtpServerMsg;->setServerStatus(I)V

    goto/16 :goto_1

    .line 156
    :cond_4
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/support/FtpServerMsg;->setServerStatus(I)V

    goto/16 :goto_1

    .line 147
    :cond_5
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->this$0:Lcom/yanhua/femv2/support/FtpService;

    invoke-static {v0}, Lcom/yanhua/femv2/support/FtpService;->access$400(Lcom/yanhua/femv2/support/FtpService;)Lorg/apache/ftpserver/FtpServer;

    move-result-object v0

    if-nez v0, :cond_6

    .line 148
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/support/FtpServerMsg;->setServerStatus(I)V

    goto/16 :goto_1

    .line 150
    :cond_6
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->this$0:Lcom/yanhua/femv2/support/FtpService;

    invoke-static {v0}, Lcom/yanhua/femv2/support/FtpService;->access$400(Lcom/yanhua/femv2/support/FtpService;)Lorg/apache/ftpserver/FtpServer;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/ftpserver/FtpServer;->resume()V

    .line 151
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-virtual {v0, v5}, Lcom/yanhua/femv2/support/FtpServerMsg;->setServerStatus(I)V

    goto/16 :goto_1

    .line 139
    :cond_7
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->this$0:Lcom/yanhua/femv2/support/FtpService;

    invoke-static {v0}, Lcom/yanhua/femv2/support/FtpService;->access$400(Lcom/yanhua/femv2/support/FtpService;)Lorg/apache/ftpserver/FtpServer;

    move-result-object v0

    if-nez v0, :cond_8

    .line 140
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/support/FtpServerMsg;->setServerStatus(I)V

    goto :goto_1

    .line 142
    :cond_8
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->this$0:Lcom/yanhua/femv2/support/FtpService;

    invoke-static {v0}, Lcom/yanhua/femv2/support/FtpService;->access$400(Lcom/yanhua/femv2/support/FtpService;)Lorg/apache/ftpserver/FtpServer;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/ftpserver/FtpServer;->suspend()V

    .line 143
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-virtual {v0, v4}, Lcom/yanhua/femv2/support/FtpServerMsg;->setServerStatus(I)V

    goto :goto_1

    .line 126
    :cond_9
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->this$0:Lcom/yanhua/femv2/support/FtpService;

    invoke-static {v0}, Lcom/yanhua/femv2/support/FtpService;->access$400(Lcom/yanhua/femv2/support/FtpService;)Lorg/apache/ftpserver/FtpServer;

    move-result-object v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->this$0:Lcom/yanhua/femv2/support/FtpService;

    invoke-static {v0}, Lcom/yanhua/femv2/support/FtpService;->access$400(Lcom/yanhua/femv2/support/FtpService;)Lorg/apache/ftpserver/FtpServer;

    move-result-object v0

    invoke-interface {v0}, Lorg/apache/ftpserver/FtpServer;->isStopped()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 127
    :cond_a
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->this$0:Lcom/yanhua/femv2/support/FtpService;

    invoke-virtual {v0}, Lcom/yanhua/femv2/support/FtpService;->init()V

    .line 129
    :cond_b
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/FtpServerMsg;->setServerStatus(I)V

    .line 130
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-static {}, Lcom/yanhua/femv2/support/FtpService;->access$200()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/FtpServerMsg;->setRootPath(Ljava/lang/String;)V

    .line 131
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    iget-object v1, p0, Lcom/yanhua/femv2/support/FtpService$2;->this$0:Lcom/yanhua/femv2/support/FtpService;

    invoke-static {v1}, Lcom/yanhua/femv2/support/FtpService;->access$300(Lcom/yanhua/femv2/support/FtpService;)Lorg/apache/ftpserver/listener/ListenerFactory;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/ftpserver/listener/ListenerFactory;->getServerAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/FtpServerMsg;->setBindAddress(Ljava/lang/String;)V

    .line 132
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    iget-object v1, p0, Lcom/yanhua/femv2/support/FtpService$2;->this$0:Lcom/yanhua/femv2/support/FtpService;

    invoke-static {v1}, Lcom/yanhua/femv2/support/FtpService;->access$300(Lcom/yanhua/femv2/support/FtpService;)Lorg/apache/ftpserver/listener/ListenerFactory;

    move-result-object v1

    invoke-virtual {v1}, Lorg/apache/ftpserver/listener/ListenerFactory;->getPort()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/FtpServerMsg;->setBindPort(I)V
    :try_end_0
    .catch Lorg/apache/ftpserver/ftplet/FtpException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 134
    invoke-virtual {v0}, Lorg/apache/ftpserver/ftplet/FtpException;->printStackTrace()V

    .line 135
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-virtual {v0, v3}, Lcom/yanhua/femv2/support/FtpServerMsg;->setServerStatus(I)V

    goto :goto_1

    .line 115
    :cond_c
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/support/FtpService$2$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/support/FtpService$2$1;-><init>(Lcom/yanhua/femv2/support/FtpService$2;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 122
    iget-object v0, p0, Lcom/yanhua/femv2/support/FtpService$2;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-virtual {v0, v2}, Lcom/yanhua/femv2/support/FtpServerMsg;->setServerStatus(I)V

    .line 171
    :goto_1
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/support/FtpService$2;->val$msg:Lcom/yanhua/femv2/support/FtpServerMsg;

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method
