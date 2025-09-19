.class Lcom/yanhua/femv2/device/udp/UDPProcessor$8;
.super Ljava/lang/Object;
.source "UDPProcessor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/udp/UDPProcessor;->initRunnable_ForACDP2_6003()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/udp/UDPProcessor;)V
    .locals 0

    .line 1661
    iput-object p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1664
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$300(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    iget-boolean v0, v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isinittcp6003:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1666
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    iget-boolean v0, v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isFirstSendTimeTotcp6003:Z

    if-nez v0, :cond_0

    .line 1667
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isFirstSendTimeTotcp6003:Z

    .line 1669
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$2500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/net/Socket;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/Socket;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$2500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/net/Socket;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/Socket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1670
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$3100(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/io/OutputStream;

    move-result-object v0

    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v2}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$3000(Lcom/yanhua/femv2/device/udp/UDPProcessor;)[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/OutputStream;->write([B)V

    .line 1671
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$3100(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 1675
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$2500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/net/Socket;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/Socket;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$2500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/net/Socket;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/Socket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1676
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "6003\u53d1\u9001 \u5fc3\u8df3\u5305AAAA\uff1a1539 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v3}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$3200(Lcom/yanhua/femv2/device/udp/UDPProcessor;)[B

    move-result-object v3

    invoke-static {v3}, Lcom/yanhua/femv2/utils/HexUtils;->encodeHexStr([B)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ",mSocket_6003.isConnected() "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v3}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$2500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/net/Socket;

    move-result-object v3

    invoke-virtual {v3}, Ljava/net/Socket;->isConnected()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ",mSocket_6003.isClosed() "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v3}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$2500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/net/Socket;

    move-result-object v3

    invoke-virtual {v3}, Ljava/net/Socket;->isClosed()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1677
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$3100(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/io/OutputStream;

    move-result-object v0

    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v2}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$3200(Lcom/yanhua/femv2/device/udp/UDPProcessor;)[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/OutputStream;->write([B)V

    .line 1678
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$3100(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V

    .line 1680
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-boolean v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    if-eqz v0, :cond_2

    .line 1681
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    const-wide/16 v2, 0xbb8

    invoke-static {v0, v2, v3}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1400(Lcom/yanhua/femv2/device/udp/UDPProcessor;J)V

    goto/16 :goto_0

    .line 1683
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    const-wide/16 v2, 0x96

    invoke-static {v0, v2, v3}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1400(Lcom/yanhua/femv2/device/udp/UDPProcessor;J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    .line 1687
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1688
    iget-object v2, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    iput-boolean v1, v2, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isFirstSendTimeTotcp6003:Z

    .line 1689
    iput-boolean v1, v2, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isinittcp6003:Z

    .line 1690
    sget-object v1, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5f02\u5e38 1573 3\u79d2\u65f6\u95f4\u5230 \u91cd\u8054TCP6003 \uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 1691
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$2800(Lcom/yanhua/femv2/device/udp/UDPProcessor;)V

    goto/16 :goto_0

    .line 1694
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->closeTcp6003()V

    .line 1695
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$8;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    iput-boolean v1, v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->isFirstSendTimeTotcp6003:Z

    return-void
.end method
