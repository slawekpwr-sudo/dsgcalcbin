.class Lcom/yanhua/femv2/support/UdpForFtp$2;
.super Ljava/lang/Object;
.source "UdpForFtp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/support/UdpForFtp;->sendData([BLjava/net/InetAddress;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/support/UdpForFtp;

.field final synthetic val$address:Ljava/net/InetAddress;

.field final synthetic val$data:[B

.field final synthetic val$port:I


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/support/UdpForFtp;[BLjava/net/InetAddress;I)V
    .locals 0

    .line 135
    iput-object p1, p0, Lcom/yanhua/femv2/support/UdpForFtp$2;->this$0:Lcom/yanhua/femv2/support/UdpForFtp;

    iput-object p2, p0, Lcom/yanhua/femv2/support/UdpForFtp$2;->val$data:[B

    iput-object p3, p0, Lcom/yanhua/femv2/support/UdpForFtp$2;->val$address:Ljava/net/InetAddress;

    iput p4, p0, Lcom/yanhua/femv2/support/UdpForFtp$2;->val$port:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 138
    new-instance v0, Ljava/net/DatagramPacket;

    iget-object v1, p0, Lcom/yanhua/femv2/support/UdpForFtp$2;->val$data:[B

    array-length v2, v1

    invoke-direct {v0, v1, v2}, Ljava/net/DatagramPacket;-><init>([BI)V

    .line 139
    iget-object v1, p0, Lcom/yanhua/femv2/support/UdpForFtp$2;->val$data:[B

    invoke-virtual {v0, v1}, Ljava/net/DatagramPacket;->setData([B)V

    .line 140
    iget-object v1, p0, Lcom/yanhua/femv2/support/UdpForFtp$2;->val$address:Ljava/net/InetAddress;

    invoke-virtual {v0, v1}, Ljava/net/DatagramPacket;->setAddress(Ljava/net/InetAddress;)V

    .line 141
    iget v1, p0, Lcom/yanhua/femv2/support/UdpForFtp$2;->val$port:I

    invoke-virtual {v0, v1}, Ljava/net/DatagramPacket;->setPort(I)V

    .line 143
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/support/UdpForFtp$2;->this$0:Lcom/yanhua/femv2/support/UdpForFtp;

    invoke-static {v1}, Lcom/yanhua/femv2/support/UdpForFtp;->access$000(Lcom/yanhua/femv2/support/UdpForFtp;)Ljava/net/DatagramSocket;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    .line 144
    iget-object v0, p0, Lcom/yanhua/femv2/support/UdpForFtp$2;->this$0:Lcom/yanhua/femv2/support/UdpForFtp;

    invoke-static {v0}, Lcom/yanhua/femv2/support/UdpForFtp;->access$400(Lcom/yanhua/femv2/support/UdpForFtp;)Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 145
    iget-object v0, p0, Lcom/yanhua/femv2/support/UdpForFtp$2;->this$0:Lcom/yanhua/femv2/support/UdpForFtp;

    invoke-static {v0}, Lcom/yanhua/femv2/support/UdpForFtp;->access$400(Lcom/yanhua/femv2/support/UdpForFtp;)Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/support/UdpForFtp$2;->val$data:[B

    iget-object v2, p0, Lcom/yanhua/femv2/support/UdpForFtp$2;->val$address:Ljava/net/InetAddress;

    iget v3, p0, Lcom/yanhua/femv2/support/UdpForFtp$2;->val$port:I

    invoke-interface {v0, v1, v2, v3}, Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;->onSendData([BLjava/net/InetAddress;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 147
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 148
    iget-object v1, p0, Lcom/yanhua/femv2/support/UdpForFtp$2;->this$0:Lcom/yanhua/femv2/support/UdpForFtp;

    invoke-static {v1}, Lcom/yanhua/femv2/support/UdpForFtp;->access$400(Lcom/yanhua/femv2/support/UdpForFtp;)Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 149
    iget-object v1, p0, Lcom/yanhua/femv2/support/UdpForFtp$2;->this$0:Lcom/yanhua/femv2/support/UdpForFtp;

    invoke-static {v1}, Lcom/yanhua/femv2/support/UdpForFtp;->access$400(Lcom/yanhua/femv2/support/UdpForFtp;)Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;

    move-result-object v1

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Lcom/yanhua/femv2/support/UdpForFtp$IUdpForFtpCallback;->onError(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method
