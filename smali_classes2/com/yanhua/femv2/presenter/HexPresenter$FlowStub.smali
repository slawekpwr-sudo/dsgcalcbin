.class public Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;
.super Ljava/lang/Object;
.source "HexPresenter.java"

# interfaces
.implements Lcom/yanhua/femv2/device/business/IFlowStub;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/presenter/HexPresenter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "FlowStub"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/presenter/HexPresenter;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/presenter/HexPresenter;)V
    .locals 0

    .line 225
    iput-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public changeFlow(I)V
    .locals 2

    .line 374
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "changeFlow:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/orhanobut/logger/Logger;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method public changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V
    .locals 2

    .line 314
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/yanhua/femv2/presenter/HexPresenter;->TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "---\u8bbe\u7f6e\u4e1a\u52a1\u72b6\u6001\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;)V

    .line 315
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->RUN_PROGRAM_DATA_RSP:Lcom/yanhua/femv2/device/business/FlowStep;

    if-ne p1, v0, :cond_2

    .line 317
    sget-object p1, Lcom/yanhua/femv2/presenter/HexPresenter;->TAG:Ljava/lang/String;

    const-string v0, "changeFlow()\uff1a\u88c5\u8f7d\u7a0b\u5e8f--\u300bRUN_PROGRAM_DATA_RSP"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 319
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 320
    sget-object p1, Lcom/yanhua/femv2/presenter/HexPresenter;->TAG:Ljava/lang/String;

    const-string v0, "changeFlow()\uff1a1\u4ee3\uff0c\u6267\u884c\u5b8cdev\u52a0\u8f7d\u6d41\u7a0b"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 323
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$400(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->stop()V

    .line 324
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$000(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$500(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->setListener(Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V

    .line 325
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$500(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->start()V

    goto/16 :goto_0

    .line 326
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result p1

    const/16 v0, 0x15

    if-ne p1, v0, :cond_1

    .line 327
    sget-object p1, Lcom/yanhua/femv2/presenter/HexPresenter;->TAG:Ljava/lang/String;

    const-string v0, "changeFlow UDPProcessor.mACDPConnectionModle == 21"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    sget-object p1, Lcom/yanhua/femv2/presenter/HexPresenter;->TAG:Ljava/lang/String;

    const-string v0, "changeFlow()\uff1a2\u4ee3\uff0c\u65e0\u7ebf\u6267\u884c\u5b8cdev\u52a0\u8f7d\u6d41\u7a0b\uff0c\u521b\u5efatcp 6004"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$400(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->stop()V

    .line 333
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$4;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$4;-><init>(Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto/16 :goto_0

    .line 346
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result p1

    const/16 v0, 0x16

    if-ne p1, v0, :cond_5

    .line 347
    sget-object p1, Lcom/yanhua/femv2/presenter/HexPresenter;->TAG:Ljava/lang/String;

    const-string v0, "changeFlow()\uff1a2\u4ee3\uff0c\u6709\u7ebf\u6267\u884c\u5b8cdev\u52a0\u8f7d\u6d41\u7a0b"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 350
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$400(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->stop()V

    .line 351
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$000(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$500(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->setListener(Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;)V

    .line 353
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$500(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->start()V

    goto :goto_0

    .line 356
    :cond_2
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->FINISH_BUSINESS:Lcom/yanhua/femv2/device/business/FlowStep;

    if-ne p1, v0, :cond_3

    .line 358
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$500(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->stop()V

    .line 359
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$600(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/business/FlowAfterBusiness;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->start()V

    goto :goto_0

    .line 360
    :cond_3
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->QUIT_DEVICE_RSP:Lcom/yanhua/femv2/device/business/FlowStep;

    if-ne p1, v0, :cond_4

    .line 361
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$600(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/business/FlowAfterBusiness;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->stop()V

    goto :goto_0

    .line 362
    :cond_4
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->FINISH:Lcom/yanhua/femv2/device/business/FlowStep;

    if-ne p1, v0, :cond_5

    .line 363
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$700(Lcom/yanhua/femv2/presenter/HexPresenter;)V

    .line 365
    :try_start_0
    iget-object p1, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {p1}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$200(Lcom/yanhua/femv2/presenter/HexPresenter;)Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->endBussinessState()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 367
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_5
    :goto_0
    return-void
.end method

.method public device_exception(Lcom/yanhua/femv2/device/business/Business$CommunicationCode;)V
    .locals 2

    .line 229
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$100(Lcom/yanhua/femv2/presenter/HexPresenter;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 230
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$300(Lcom/yanhua/femv2/presenter/HexPresenter;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$1;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$1;-><init>(Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;Lcom/yanhua/femv2/device/business/Business$CommunicationCode;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public device_exception(Ljava/lang/String;)V
    .locals 2

    .line 243
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$100(Lcom/yanhua/femv2/presenter/HexPresenter;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 244
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$300(Lcom/yanhua/femv2/presenter/HexPresenter;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$2;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$2;-><init>(Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public getFunctionUrl()Lcom/yanhua/femv2/device/business/FunctionUrl;
    .locals 1

    .line 389
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$800(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/business/FunctionUrl;

    move-result-object v0

    return-object v0
.end method

.method public getType()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public notifyEndBusiness2Activity()V
    .locals 1

    .line 379
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$400(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->stop()V

    .line 380
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$500(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/business/FlowHexBuiness;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/FlowHexBuiness;->stop()V

    .line 381
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$600(Lcom/yanhua/femv2/presenter/HexPresenter;)Lcom/yanhua/femv2/device/business/FlowAfterBusiness;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->stop()V

    .line 382
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$200(Lcom/yanhua/femv2/presenter/HexPresenter;)Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 383
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$200(Lcom/yanhua/femv2/presenter/HexPresenter;)Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    :cond_0
    return-void
.end method

.method public sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V
    .locals 2

    .line 257
    iget-object v0, p0, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;->this$0:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-static {v0}, Lcom/yanhua/femv2/presenter/HexPresenter;->access$300(Lcom/yanhua/femv2/presenter/HexPresenter;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub$3;-><init>(Lcom/yanhua/femv2/presenter/HexPresenter$FlowStub;ILjava/lang/String;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public sendDeviceDataToJavascript(ILjava/lang/String;)V
    .locals 0

    return-void
.end method

.method public sendServerDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method
