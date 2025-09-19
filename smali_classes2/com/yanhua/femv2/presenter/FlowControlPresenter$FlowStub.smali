.class public Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;
.super Ljava/lang/Object;
.source "FlowControlPresenter.java"

# interfaces
.implements Lcom/yanhua/femv2/device/business/IFlowStub;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/presenter/FlowControlPresenter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "FlowStub"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)V
    .locals 0

    .line 660
    iput-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public changeFlow(I)V
    .locals 0

    return-void
.end method

.method public changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V
    .locals 5

    .line 699
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$500()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "changeFlow 618 what: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "sendServerDataToJavascript"

    invoke-static {v0, v1, v3, v2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$600(Lcom/yanhua/femv2/presenter/FlowControlPresenter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 700
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->RUN_PROGRAM_DATA_RSP:Lcom/yanhua/femv2/device/business/FlowStep;

    const/4 v1, 0x1

    if-ne p1, v0, :cond_2

    .line 701
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$500()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u901a\u4fe1\u6a21\u5f0f\uff1a "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v4

    invoke-virtual {v4}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v0, v3, v2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$600(Lcom/yanhua/femv2/presenter/FlowControlPresenter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 703
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result p1

    if-ne p1, v1, :cond_0

    .line 705
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$800(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->stop()V

    .line 706
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$1000(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$900(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->setListener(Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V

    .line 707
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$900(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->start()V

    goto/16 :goto_0

    .line 708
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result p1

    const/16 v0, 0x15

    if-ne p1, v0, :cond_1

    .line 711
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$800(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->stop()V

    .line 713
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub$1;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub$1;-><init>(Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto/16 :goto_0

    .line 726
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result p1

    const/16 v0, 0x16

    if-ne p1, v0, :cond_7

    .line 729
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$800(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->stop()V

    .line 730
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$1000(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$900(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->setListener(Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V

    .line 731
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$900(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->start()V

    goto/16 :goto_0

    .line 733
    :cond_2
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->FINISH_BUSINESS:Lcom/yanhua/femv2/device/business/FlowStep;

    if-ne p1, v0, :cond_3

    .line 735
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$900(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->stop()V

    .line 736
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$1100(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/business/Flow;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/Flow;->start()V

    goto/16 :goto_0

    .line 737
    :cond_3
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->QUIT_DEVICE_RSP:Lcom/yanhua/femv2/device/business/FlowStep;

    if-ne p1, v0, :cond_4

    .line 738
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {p1}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$1100(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/business/Flow;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/Flow;->stop()V

    goto :goto_0

    .line 740
    :cond_4
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->FINISH:Lcom/yanhua/femv2/device/business/FlowStep;

    if-ne p1, v0, :cond_7

    const/4 p1, 0x0

    .line 741
    sput p1, Lcom/yanhua/femv2/acdp2tcp/ConstDefine;->LOAD_DEV_STATUE:I

    .line 742
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$800(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->stop()V

    .line 743
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$900(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/business/FlowFemBusiness;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/FlowFemBusiness;->stop()V

    .line 744
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$1100(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/business/Flow;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/Flow;->stop()V

    .line 745
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$1200(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 746
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->cleanAllTask()V

    .line 747
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v2, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub$2;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub$2;-><init>(Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 755
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->getBusinessTag()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 756
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->resetDevState()V

    .line 758
    :cond_5
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    if-ne v0, v1, :cond_6

    .line 759
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V

    .line 760
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->setBusinessTag(Z)V

    .line 762
    :cond_6
    invoke-virtual {p0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->notifyEndBusiness2Activity()V

    :cond_7
    :goto_0
    return-void
.end method

.method public device_exception(Lcom/yanhua/femv2/device/business/Business$CommunicationCode;)V
    .locals 4

    .line 664
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$500()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u53d1\u9001\u5f02\u5e38\u6570\u636e\u5230JS\uff1a\u6307\u4ee4:1007, \u63cf\u8ff0\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 665
    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->getDescription()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "device_exception"

    .line 664
    invoke-static {v0, v1, v3, v2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$600(Lcom/yanhua/femv2/presenter/FlowControlPresenter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 666
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    const/16 v1, 0x3ef

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/Business$CommunicationCode;->getDescription()Ljava/lang/String;

    move-result-object p1

    const-string v2, ""

    invoke-virtual {v0, v1, p1, v2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public device_exception(Ljava/lang/String;)V
    .locals 4

    .line 671
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$500()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u53d1\u9001\u5f02\u5e38\u6570\u636e\u5230JS\uff1a\u6307\u4ee4:1007, \u63cf\u8ff0\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "device_exception"

    invoke-static {v0, v1, v3, v2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$600(Lcom/yanhua/femv2/presenter/FlowControlPresenter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 673
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    const/16 v1, 0x3ef

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v0, v1, p1, v2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public getFunctionUrl()Lcom/yanhua/femv2/device/business/FunctionUrl;
    .locals 1

    .line 785
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$1300(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Lcom/yanhua/femv2/device/business/FunctionUrl;

    move-result-object v0

    return-object v0
.end method

.method public getType()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public notifyEndBusiness2Activity()V
    .locals 2

    .line 773
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$100(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 775
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$100(Lcom/yanhua/femv2/presenter/FlowControlPresenter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/activity/FlowControl;

    const/16 v1, -0x63

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/FlowControl;->endThis(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V
    .locals 4

    .line 678
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$500()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u53d1\u9001APP\u6570\u636e\u5230JS\uff1a\u6307\u4ee4:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", \u6570\u636e\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", \u9644\u52a0\u6570\u636e\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "sendAppDataToJavascript"

    invoke-static {v0, v1, v3, v2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$600(Lcom/yanhua/femv2/presenter/FlowControlPresenter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 680
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    :goto_0
    invoke-virtual {v0, p1, p2, p3}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->rspAppDataToJS(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public sendDeviceDataToJavascript(ILjava/lang/String;)V
    .locals 4

    .line 685
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$500()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u53d1\u9001\u8bbe\u5907\u6570\u636e\u5230JS\uff1a\u6307\u4ee4:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", \u6570\u636e\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "sendDeviceDataToJavascript"

    invoke-static {v0, v1, v3, v2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$600(Lcom/yanhua/femv2/presenter/FlowControlPresenter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 687
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {v0, p1, p2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$700(Lcom/yanhua/femv2/presenter/FlowControlPresenter;ILjava/lang/String;)V

    return-void
.end method

.method public sendServerDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 692
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$500()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u53d1\u9001\u670d\u52a1\u5668\u6570\u636e\u5230JS\uff1a\u6307\u4ee4:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", \u6570\u636e\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", callbackId:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "sendServerDataToJavascript"

    invoke-static {v0, v1, v3, v2}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$600(Lcom/yanhua/femv2/presenter/FlowControlPresenter;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 694
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/FlowControlPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/FlowControlPresenter;

    invoke-static {v0, p1, p2, p3}, Lcom/yanhua/femv2/presenter/FlowControlPresenter;->access$200(Lcom/yanhua/femv2/presenter/FlowControlPresenter;ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
