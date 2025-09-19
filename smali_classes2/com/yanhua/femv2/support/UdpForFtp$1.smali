.class Lcom/yanhua/femv2/support/UdpForFtp$1;
.super Ljava/lang/Object;
.source "UdpForFtp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/support/UdpForFtp;->startListener(ILjava/lang/String;ILcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/support/UdpForFtp;

.field final synthetic val$callback:Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/support/UdpForFtp;Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/yanhua/femv2/support/UdpForFtp$1;->this$0:Lcom/yanhua/femv2/support/UdpForFtp;

    iput-object p2, p0, Lcom/yanhua/femv2/support/UdpForFtp$1;->val$callback:Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 101
    iget-object v0, p0, Lcom/yanhua/femv2/support/UdpForFtp$1;->this$0:Lcom/yanhua/femv2/support/UdpForFtp;

    invoke-virtual {v0}, Lcom/yanhua/femv2/support/UdpForFtp;->getBindPort()I

    move-result v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/support/UdpForFtp;->access$100(Lcom/yanhua/femv2/support/UdpForFtp;I)Ljava/net/DatagramSocket;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/support/UdpForFtp;->access$002(Lcom/yanhua/femv2/support/UdpForFtp;Ljava/net/DatagramSocket;)Ljava/net/DatagramSocket;

    .line 102
    iget-object v0, p0, Lcom/yanhua/femv2/support/UdpForFtp$1;->this$0:Lcom/yanhua/femv2/support/UdpForFtp;

    invoke-static {v0}, Lcom/yanhua/femv2/support/UdpForFtp;->access$000(Lcom/yanhua/femv2/support/UdpForFtp;)Ljava/net/DatagramSocket;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 104
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/support/UdpForFtp$1;->this$0:Lcom/yanhua/femv2/support/UdpForFtp;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/yanhua/femv2/support/UdpForFtp;->access$202(Lcom/yanhua/femv2/support/UdpForFtp;Z)Z

    .line 105
    iget-object v0, p0, Lcom/yanhua/femv2/support/UdpForFtp$1;->this$0:Lcom/yanhua/femv2/support/UdpForFtp;

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/yanhua/femv2/support/UdpForFtp;->access$302(Lcom/yanhua/femv2/support/UdpForFtp;Z)Z

    const/16 v0, 0x1000

    new-array v0, v0, [B

    .line 107
    :cond_1
    :goto_0
    iget-object v2, p0, Lcom/yanhua/femv2/support/UdpForFtp$1;->this$0:Lcom/yanhua/femv2/support/UdpForFtp;

    invoke-static {v2}, Lcom/yanhua/femv2/support/UdpForFtp;->access$200(Lcom/yanhua/femv2/support/UdpForFtp;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 108
    new-instance v2, Ljava/net/DatagramPacket;

    array-length v3, v0

    invoke-direct {v2, v0, v3}, Ljava/net/DatagramPacket;-><init>([BI)V

    .line 110
    :try_start_0
    iget-object v3, p0, Lcom/yanhua/femv2/support/UdpForFtp$1;->this$0:Lcom/yanhua/femv2/support/UdpForFtp;

    invoke-static {v3}, Lcom/yanhua/femv2/support/UdpForFtp;->access$000(Lcom/yanhua/femv2/support/UdpForFtp;)Ljava/net/DatagramSocket;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V

    .line 111
    iget-object v3, p0, Lcom/yanhua/femv2/support/UdpForFtp$1;->this$0:Lcom/yanhua/femv2/support/UdpForFtp;

    invoke-static {v3}, Lcom/yanhua/femv2/support/UdpForFtp;->access$200(Lcom/yanhua/femv2/support/UdpForFtp;)Z

    move-result v3

    if-eqz v3, :cond_2

    return-void

    .line 113
    :cond_2
    iget-object v3, p0, Lcom/yanhua/femv2/support/UdpForFtp$1;->val$callback:Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;

    if-eqz v3, :cond_1

    .line 114
    iget-object v3, p0, Lcom/yanhua/femv2/support/UdpForFtp$1;->val$callback:Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;

    invoke-virtual {v2}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v4

    invoke-virtual {v2}, Ljava/net/DatagramPacket;->getLength()I

    move-result v5

    invoke-virtual {v2}, Ljava/net/DatagramPacket;->getAddress()Ljava/net/InetAddress;

    move-result-object v6

    invoke-virtual {v2}, Ljava/net/DatagramPacket;->getPort()I

    move-result v2

    invoke-interface {v3, v4, v5, v6, v2}, Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;->onRecvData([BILjava/net/InetAddress;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 116
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 117
    iget-object v3, p0, Lcom/yanhua/femv2/support/UdpForFtp$1;->val$callback:Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;

    if-eqz v3, :cond_1

    .line 118
    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;->onError(Ljava/lang/String;)V

    goto :goto_0

    .line 121
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/support/UdpForFtp$1;->this$0:Lcom/yanhua/femv2/support/UdpForFtp;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/support/UdpForFtp;->access$302(Lcom/yanhua/femv2/support/UdpForFtp;Z)Z

    return-void
.end method
