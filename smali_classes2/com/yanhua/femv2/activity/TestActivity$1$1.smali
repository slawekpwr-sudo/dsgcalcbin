.class Lcom/yanhua/femv2/activity/TestActivity$1$1;
.super Ljava/lang/Object;
.source "TestActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/TestActivity$1;->onAvailable(Landroid/net/Network;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/TestActivity$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/TestActivity$1;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/yanhua/femv2/activity/TestActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/TestActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const-string v0, "192.168.88.88"

    .line 80
    iget-object v1, p0, Lcom/yanhua/femv2/activity/TestActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/TestActivity$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/TestActivity$1;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    iget v1, v1, Lcom/yanhua/femv2/activity/TestActivity;->connecteState:I

    if-lez v1, :cond_0

    return-void

    .line 82
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/activity/TestActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/TestActivity$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/TestActivity$1;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    const/4 v2, 0x1

    iput v2, v1, Lcom/yanhua/femv2/activity/TestActivity;->connecteState:I

    .line 83
    iget-object v1, p0, Lcom/yanhua/femv2/activity/TestActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/TestActivity$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/TestActivity$1;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    const-string v3, "\u4ee5\u592a\u7f51\u53ef\u7528"

    invoke-static {v1, v3}, Lcom/yanhua/femv2/activity/TestActivity;->access$000(Lcom/yanhua/femv2/activity/TestActivity;Ljava/lang/String;)V

    .line 85
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/activity/TestActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/TestActivity$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/TestActivity$1;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    const-string v3, "\u4ee5\u592a\u7f51\u65b0\u5efa\u7acbSOCKET \u5f00\u59cb"

    invoke-static {v1, v3}, Lcom/yanhua/femv2/activity/TestActivity;->access$000(Lcom/yanhua/femv2/activity/TestActivity;Ljava/lang/String;)V

    .line 86
    invoke-static {v0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    .line 87
    iget-object v1, p0, Lcom/yanhua/femv2/activity/TestActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/TestActivity$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/TestActivity$1;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/TestActivity;->socket:Ljava/net/Socket;

    const/4 v3, 0x2

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/yanhua/femv2/activity/TestActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/TestActivity$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/TestActivity$1;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/TestActivity;->socket:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/yanhua/femv2/activity/TestActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/TestActivity$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/TestActivity$1;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/TestActivity;->socket:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->isClosed()Z

    move-result v1

    if-nez v1, :cond_1

    .line 88
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TestActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/TestActivity$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/TestActivity$1;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    iput v3, v0, Lcom/yanhua/femv2/activity/TestActivity;->connecteState:I

    .line 89
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TestActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/TestActivity$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/TestActivity$1;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    const-string v1, "\u4ee5\u592a\u7f51SOCKET \u5df2\u7ecf\u5efa\u7acb\u8fc7"

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/TestActivity;->access$000(Lcom/yanhua/femv2/activity/TestActivity;Ljava/lang/String;)V

    return-void

    .line 92
    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/activity/TestActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/TestActivity$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/TestActivity$1;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    const-string v4, "\u4ee5\u592a\u7f51\u65b0\u5efa\u7acbSOCKET..."

    invoke-static {v1, v4}, Lcom/yanhua/femv2/activity/TestActivity;->access$000(Lcom/yanhua/femv2/activity/TestActivity;Ljava/lang/String;)V

    .line 94
    new-instance v1, Ljava/net/Socket;

    invoke-direct {v1}, Ljava/net/Socket;-><init>()V

    .line 95
    invoke-virtual {v1, v2}, Ljava/net/Socket;->setReuseAddress(Z)V

    .line 96
    new-instance v2, Ljava/net/InetSocketAddress;

    const/16 v4, 0x1772

    invoke-direct {v2, v0, v4}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    .line 97
    new-instance v0, Ljava/net/InetSocketAddress;

    iget-object v4, p0, Lcom/yanhua/femv2/activity/TestActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/TestActivity$1;

    iget-object v4, v4, Lcom/yanhua/femv2/activity/TestActivity$1;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    iget-object v4, v4, Lcom/yanhua/femv2/activity/TestActivity;->ip:Ljava/lang/String;

    iget-object v5, p0, Lcom/yanhua/femv2/activity/TestActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/TestActivity$1;

    iget-object v5, v5, Lcom/yanhua/femv2/activity/TestActivity$1;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    iget v5, v5, Lcom/yanhua/femv2/activity/TestActivity;->port:I

    invoke-direct {v0, v4, v5}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    .line 98
    invoke-virtual {v1, v2}, Ljava/net/Socket;->bind(Ljava/net/SocketAddress;)V

    const/16 v2, 0x2710

    .line 99
    invoke-virtual {v1, v0, v2}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 100
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TestActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/TestActivity$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/TestActivity$1;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    const-string v2, "\u4ee5\u592a\u7f51\u65b0\u5efa\u7acbSOCKET OK"

    invoke-static {v0, v2}, Lcom/yanhua/femv2/activity/TestActivity;->access$000(Lcom/yanhua/femv2/activity/TestActivity;Ljava/lang/String;)V

    .line 101
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TestActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/TestActivity$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/TestActivity$1;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    iput v3, v0, Lcom/yanhua/femv2/activity/TestActivity;->connecteState:I

    .line 102
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TestActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/TestActivity$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/TestActivity$1;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    iput-object v1, v0, Lcom/yanhua/femv2/activity/TestActivity;->socket:Ljava/net/Socket;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 106
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 107
    iget-object v1, p0, Lcom/yanhua/femv2/activity/TestActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/TestActivity$1;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/TestActivity$1;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u4ee5\u592a\u7f51\u5efa\u7acbSOCKET\u5931\u8d25:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/yanhua/femv2/activity/TestActivity;->access$000(Lcom/yanhua/femv2/activity/TestActivity;Ljava/lang/String;)V

    .line 108
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TestActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/TestActivity$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/TestActivity$1;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    const/4 v1, 0x0

    iput v1, v0, Lcom/yanhua/femv2/activity/TestActivity;->connecteState:I

    .line 109
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TestActivity$1$1;->this$1:Lcom/yanhua/femv2/activity/TestActivity$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/TestActivity$1;->this$0:Lcom/yanhua/femv2/activity/TestActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/TestActivity;->onDisconnect(Landroid/view/View;)V

    :goto_0
    return-void
.end method
