.class Lcom/yanhua/femv2/device/udp/UDPProcessor$4;
.super Ljava/lang/Object;
.source "UDPProcessor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V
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

    .line 686
    iput-object p1, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 689
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$300(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    .line 690
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$400(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 691
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1200(Lcom/yanhua/femv2/device/udp/UDPProcessor;)V

    .line 692
    invoke-static {}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1300()I

    move-result v0

    const-wide/16 v2, 0x3e8

    if-eqz v0, :cond_7

    const-wide/16 v4, 0xbb8

    const/4 v6, 0x1

    if-eq v0, v6, :cond_6

    const/4 v7, 0x2

    if-eq v0, v7, :cond_5

    const/4 v7, 0x3

    if-eq v0, v7, :cond_4

    const/4 v7, 0x4

    if-eq v0, v7, :cond_2

    .line 741
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0, v4, v5}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1400(Lcom/yanhua/femv2/device/udp/UDPProcessor;J)V

    goto :goto_0

    .line 722
    :cond_2
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1908(Lcom/yanhua/femv2/device/udp/UDPProcessor;)I

    .line 723
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1900(Lcom/yanhua/femv2/device/udp/UDPProcessor;)I

    move-result v0

    const/16 v4, 0x14

    if-le v0, v4, :cond_3

    .line 724
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    const-string v4, "\u83b7\u53d6\u8bbe\u5907\u9a8c\u8bc1\u7801\u5931\u8d25\u3002"

    invoke-static {v0, v4}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 725
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 726
    invoke-static {v6}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1302(I)I

    .line 727
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    const/4 v4, 0x0

    const-string v5, "udp_dev_get_code_event"

    invoke-static {v0, v5, v4}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$2000(Lcom/yanhua/femv2/device/udp/UDPProcessor;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 729
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0, v2, v3}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1400(Lcom/yanhua/femv2/device/udp/UDPProcessor;J)V

    .line 730
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$2100(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 731
    invoke-static {v6}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1302(I)I

    goto :goto_0

    .line 735
    :cond_4
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iput-boolean v1, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    .line 736
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0, v4, v5}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1400(Lcom/yanhua/femv2/device/udp/UDPProcessor;J)V

    .line 737
    invoke-static {v6}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1302(I)I

    .line 738
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1700(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto :goto_0

    .line 717
    :cond_5
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iput-boolean v1, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    .line 719
    invoke-static {v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1302(I)I

    goto/16 :goto_0

    .line 707
    :cond_6
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iput-boolean v6, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    .line 708
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0, v4, v5}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1400(Lcom/yanhua/femv2/device/udp/UDPProcessor;J)V

    .line 709
    invoke-static {}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1300()I

    move-result v0

    if-ne v0, v6, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1700(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 710
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1700(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 711
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1800(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Lcom/my/timer/MyTimer;

    move-result-object v0

    const-wide/32 v2, 0x75bcd15

    invoke-virtual {v0, v2, v3}, Lcom/my/timer/MyTimer;->reStart(J)J

    goto/16 :goto_0

    .line 694
    :cond_7
    sget-boolean v0, Lcom/yanhua/femv2/acdp2serialport/SerialPortDataCilent;->connected:Z

    if-nez v0, :cond_8

    .line 695
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iput-boolean v1, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mConnected:Z

    .line 697
    :cond_8
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0, v2, v3}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1400(Lcom/yanhua/femv2/device/udp/UDPProcessor;J)V

    .line 698
    invoke-static {}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1300()I

    move-result v0

    if-nez v0, :cond_9

    .line 699
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)V

    .line 701
    :cond_9
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$1600(Lcom/yanhua/femv2/device/udp/UDPProcessor;)V

    goto/16 :goto_0

    .line 746
    :cond_a
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u7ed3\u675f\u51c6\u5907\u53d1\u9001\u7684\u6570\u636e,isFinish:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    .line 747
    invoke-static {v4}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$300(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", isRun:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v5}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$400(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", isNetEnable:"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v6}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 746
    invoke-static {v0, v2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 748
    sget-object v0, Lcom/yanhua/femv2/device/udp/UDPProcessor;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    .line 749
    invoke-static {v3}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$300(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v3}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$400(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v3}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$500(Lcom/yanhua/femv2/device/udp/UDPProcessor;)Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 748
    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 750
    iget-object v0, p0, Lcom/yanhua/femv2/device/udp/UDPProcessor$4;->this$0:Lcom/yanhua/femv2/device/udp/UDPProcessor;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->access$402(Lcom/yanhua/femv2/device/udp/UDPProcessor;Z)Z

    return-void
.end method
