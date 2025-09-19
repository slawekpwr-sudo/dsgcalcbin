.class public Lcom/yanhua/femv2/device/business/FlowAfterBusiness;
.super Lcom/yanhua/femv2/device/business/Flow;
.source "FlowAfterBusiness.java"


# instance fields
.field private URL:Ljava/lang/String;

.field private URL_ROOT:Ljava/lang/String;

.field mDeviceLogFile:Lcom/yanhua/femv2/device/business/DeviceFileReader;

.field private mTimer:Ljava/util/Timer;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/business/Flow;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;)V

    .line 48
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getCCDP2server()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->URL:Ljava/lang/String;

    .line 49
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getServerBaseUrl()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->URL_ROOT:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;Lcom/yanhua/femv2/presenter/HexPresenter;)V
    .locals 0

    .line 53
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/business/Flow;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;)V

    .line 55
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getCCDP2server()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->URL:Ljava/lang/String;

    .line 56
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getServerBaseUrl()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->URL_ROOT:Ljava/lang/String;

    .line 57
    iput-object p3, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/device/business/FlowAfterBusiness;)Ljava/lang/String;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->URL:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/device/business/FlowAfterBusiness;[B)V
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->req_QueryFixedDeductPoint([B)V

    return-void
.end method

.method private postApplicationLog()V
    .locals 0

    return-void
.end method

.method private postDeductPoint([B)V
    .locals 3

    .line 513
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->POST_DEDUCT_POINT_REQ:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    .line 518
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "ServerType"

    const-string v2, "1"

    .line 519
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "DataType"

    const-string v2, "0"

    .line 520
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x0

    .line 521
    invoke-static {p1, v1}, Lcom/loopj/android/http/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    const-string v1, "DataPack"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 522
    new-instance p1, Lcom/loopj/android/http/RequestParams;

    invoke-direct {p1, v0}, Lcom/loopj/android/http/RequestParams;-><init>(Ljava/util/Map;)V

    .line 524
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowAfterBusiness$1;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness$1;-><init>(Lcom/yanhua/femv2/device/business/FlowAfterBusiness;Lcom/loopj/android/http/RequestParams;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private postDeviceLog()V
    .locals 0

    return-void
.end method

.method private postLogout()V
    .locals 4

    .line 564
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->POST_LOGOUT_REQ:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    .line 570
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "ServerType"

    const-string v2, "7"

    .line 571
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "\u65e0\u7528"

    const-string v2, "DataType"

    .line 572
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "DataPack"

    .line 573
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 574
    new-instance v1, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v1, v0}, Lcom/loopj/android/http/RequestParams;-><init>(Ljava/util/Map;)V

    .line 575
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->URL:Ljava/lang/String;

    new-instance v2, Lcom/yanhua/femv2/net/http/BinaryResponse;

    new-instance v3, Lcom/yanhua/femv2/device/business/FlowAfterBusiness$2;

    invoke-direct {v3, p0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness$2;-><init>(Lcom/yanhua/femv2/device/business/FlowAfterBusiness;)V

    invoke-direct {v2, v3}, Lcom/yanhua/femv2/net/http/BinaryResponse;-><init>(Lcom/yanhua/femv2/net/http/IResponseStub;)V

    invoke-static {v0, v1, v2}, Lcom/yanhua/femv2/net/http/HTTPClient;->post(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void
.end method

.method private quitToUDP()V
    .locals 2

    .line 503
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    sget-object v1, Lcom/yanhua/femv2/device/business/FlowStep;->FINISH:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-interface {v0, v1}, Lcom/yanhua/femv2/device/business/IFlowStub;->changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V

    return-void
.end method

.method private req_DisconnectModule()V
    .locals 2

    const/4 v0, 0x3

    new-array v0, v0, [B

    .line 311
    fill-array-data v0, :array_0

    const/16 v1, 0xc

    .line 312
    invoke-virtual {p0, v1, v0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->sendToDevice(B[B)V

    .line 314
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->QUIT_MODULE_REQ:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    return-void

    nop

    :array_0
    .array-data 1
        0x31t
        0x9t
        0x2t
    .end array-data
.end method

.method private req_DisconnectOBD()V
    .locals 2

    const/4 v0, 0x3

    new-array v0, v0, [B

    .line 326
    fill-array-data v0, :array_0

    const/16 v1, 0xc

    .line 327
    invoke-virtual {p0, v1, v0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->sendToDevice(B[B)V

    .line 329
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->QUIT_OBD_REQ:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    return-void

    nop

    :array_0
    .array-data 1
        0x31t
        0x9t
        -0x1t
    .end array-data
.end method

.method private req_DoneDeviceLog()V
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [B

    .line 437
    fill-array-data v0, :array_0

    const/16 v1, -0x40

    .line 439
    invoke-virtual {p0, v1, v0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->sendToDevice(B[B)V

    .line 441
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->SAVE_DEVICE_LOG_REQ:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    return-void

    nop

    :array_0
    .array-data 1
        0x62t
        0x1t
    .end array-data
.end method

.method private req_QueryFixedDeductPoint([B)V
    .locals 3

    if-eqz p1, :cond_0

    .line 263
    array-length v0, p1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    add-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/16 v1, -0x60

    .line 264
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v2, -0x7a

    .line 265
    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/4 v2, 0x2

    .line 266
    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 267
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 268
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 270
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->sendToDevice(B[B)V

    .line 272
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowStep;->FIXED_DEDUCT_POINT_REQ:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    const/16 p1, 0x3ea

    .line 273
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f1005e0

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private req_QuitToBoot()V
    .locals 2

    const/4 v0, 0x3

    new-array v0, v0, [B

    .line 341
    fill-array-data v0, :array_0

    const/16 v1, -0x40

    .line 342
    invoke-virtual {p0, v1, v0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->sendToDevice(B[B)V

    .line 343
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->QUIT_BIOS_REQ:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    return-void

    nop

    :array_0
    .array-data 1
        0x11t
        0x1t
        0x1t
    .end array-data
.end method

.method private req_ReadyForDeviceLog()V
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [B

    .line 398
    fill-array-data v0, :array_0

    const/16 v1, -0x40

    .line 400
    invoke-virtual {p0, v1, v0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->sendToDevice(B[B)V

    .line 402
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->QUERY_DEVICE_LOG_REQ:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    return-void

    nop

    :array_0
    .array-data 1
        0x61t
        0x7t
    .end array-data
.end method

.method private req_UploadDeviceLog()V
    .locals 2

    const/4 v0, 0x6

    new-array v0, v0, [B

    .line 476
    fill-array-data v0, :array_0

    const/16 v1, -0x40

    .line 477
    invoke-virtual {p0, v1, v0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->sendToDevice(B[B)V

    const/4 v0, 0x2

    new-array v0, v0, [B

    .line 480
    fill-array-data v0, :array_1

    .line 481
    invoke-virtual {p0, v1, v0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->sendToDevice(B[B)V

    .line 483
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->QUIT_DEVICE_REQ:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    return-void

    :array_0
    .array-data 1
        0x7ft
        0x22t
        0x2t
        0x7ft
        0x1et
        0x78t
    .end array-data

    nop

    :array_1
    .array-data 1
        0x62t
        0x2t
    .end array-data
.end method

.method private rsp_DisconnectModule([B)V
    .locals 0

    .line 319
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowStep;->QUIT_MODULE_RSP:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    .line 321
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->req_DisconnectOBD()V

    return-void
.end method

.method private rsp_DisconnectOBD([B)V
    .locals 0

    .line 334
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowStep;->QUIT_OBD_RSP:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    .line 336
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->req_QueryDeductPoint()V

    return-void
.end method

.method private rsp_DoneDeviceLog([B)V
    .locals 4

    .line 458
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mDeviceLogFile:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->finish()V

    .line 459
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f1005d0

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3ea

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x10

    new-array v1, v0, [B

    const/16 v2, 0x26

    const/4 v3, 0x0

    .line 461
    invoke-static {p1, v2, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 462
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mDeviceLogFile:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mDeviceLogFile:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    iget-object v0, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5(Ljava/lang/String;)[B

    move-result-object p1

    .line 463
    invoke-static {p1, v1}, Lcom/yanhua/femv2/utils/ToolsMD5;->compare([B[B)Z

    .line 464
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->req_UploadDeviceLog()V

    .line 465
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowStep;->SAVE_DEVICE_LOG_RSP:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    return-void
.end method

.method private rsp_QueryDeductPoint([B)V
    .locals 4

    const/16 v0, 0x80

    new-array v1, v0, [B

    const/4 v2, 0x4

    const/4 v3, 0x0

    .line 236
    invoke-static {p1, v2, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 238
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowStep;->QUERY_DEDUCT_POINT_RSP:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    .line 239
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mContext:Landroid/content/Context;

    const v0, 0x7f1005e4

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x3ea

    const/4 v2, 0x0

    invoke-virtual {p0, v0, p1, v2}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    .line 240
    invoke-direct {p0, v1}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->postDeductPoint([B)V

    return-void
.end method

.method private rsp_QueryFixedDeductPoint([B)V
    .locals 4

    const/16 v0, 0x80

    new-array v1, v0, [B

    const/16 v2, 0x8

    const/4 v3, 0x0

    .line 296
    invoke-static {p1, v2, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 298
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowStep;->FIXED_DEDUCT_POINT_RSP:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    .line 300
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->req_QuitToBoot()V

    return-void
.end method

.method private rsp_QuitToBoot([B)V
    .locals 6

    .line 365
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mDeviceLogFile:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 366
    iput-object v1, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mDeviceLogFile:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    .line 368
    :cond_0
    new-instance v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-direct {v0}, Lcom/yanhua/femv2/device/business/DeviceFileReader;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mDeviceLogFile:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    .line 370
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    const/4 v0, 0x2

    .line 371
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/16 v0, 0x20

    new-array v0, v0, [B

    .line 373
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 374
    new-instance v2, Ljava/lang/String;

    const-string v3, "US-ASCII"

    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 375
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyyMMddHHmmss"

    invoke-direct {v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 376
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mDeviceLogFile:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v3, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileName:Ljava/lang/String;

    .line 377
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mDeviceLogFile:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/yanhua/femv2/utils/Storage;->ROOT:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "yanhua"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "log"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFilePath:Ljava/lang/String;

    .line 379
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mDeviceLogFile:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v2

    iput v2, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileSize:I

    .line 380
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mDeviceLogFile:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    const/16 v2, 0x10

    new-array v2, v2, [B

    iput-object v2, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    .line 381
    iget-object v0, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->md5:[B

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 382
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mDeviceLogFile:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result v2

    iput-short v2, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mEncryptType:S

    .line 383
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mDeviceLogFile:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->getShort()S

    move-result p1

    iput-short p1, v0, Lcom/yanhua/femv2/device/business/DeviceFileReader;->mFileType:S

    .line 385
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mDeviceLogFile:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->prepare()Z

    .line 387
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowStep;->QUIT_BIOS_RSP:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    const/16 p1, 0x3ea

    .line 388
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mContext:Landroid/content/Context;

    const v2, 0x7f1005d1

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0, v1}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    .line 389
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->req_ReadyForDeviceLog()V

    return-void
.end method

.method private rsp_ReadyForDeviceLog([B)V
    .locals 4

    .line 418
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x2

    .line 419
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 420
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v1

    .line 421
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v0

    .line 423
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mDeviceLogFile:Lcom/yanhua/femv2/device/business/DeviceFileReader;

    if-eqz v2, :cond_0

    const/16 v3, 0xa

    .line 424
    invoke-virtual {v2, v1, p1, v3, v0}, Lcom/yanhua/femv2/device/business/DeviceFileReader;->write(I[BII)Z

    .line 427
    :cond_0
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowStep;->QUERY_DEVICE_LOG_RSP:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    .line 429
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->req_DoneDeviceLog()V

    return-void
.end method

.method private rsp_UploadDeviceLog([B)V
    .locals 0

    .line 493
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowStep;->QUIT_DEVICE_RSP:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    .line 495
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->quitToUDP()V

    return-void
.end method


# virtual methods
.method public goon(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public req_QueryDeductPoint()V
    .locals 3

    const/4 v0, 0x4

    .line 205
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/16 v1, -0x60

    .line 206
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/16 v2, -0x7a

    .line 207
    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    const/4 v2, 0x1

    .line 208
    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 209
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 211
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->sendToDevice(B[B)V

    .line 213
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->QUERY_DEDUCT_POINT_REQ:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    .line 214
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f1005d8

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3ea

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public start()V
    .locals 3

    .line 62
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 63
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->setBusinessTag(Z)V

    .line 64
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V

    .line 65
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->resetDevState()V

    return-void

    .line 68
    :cond_0
    invoke-super {p0}, Lcom/yanhua/femv2/device/business/Flow;->initialization()V

    const/4 v0, 0x0

    .line 70
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    if-eqz v2, :cond_1

    .line 71
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    invoke-interface {v0}, Lcom/yanhua/femv2/device/business/IFlowStub;->getFunctionUrl()Lcom/yanhua/femv2/device/business/FunctionUrl;

    move-result-object v0

    .line 73
    :cond_1
    invoke-virtual {v0}, Lcom/yanhua/femv2/device/business/FunctionUrl;->isOnline()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 75
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->req_QueryDeductPoint()V

    goto :goto_0

    .line 77
    :cond_2
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->req_QuitToBoot()V

    .line 79
    :goto_0
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    iput-boolean v1, v0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mIsAfterBusiness:Z

    return-void
.end method

.method public stop()V
    .locals 2

    .line 85
    invoke-super {p0}, Lcom/yanhua/femv2/device/business/Flow;->finalize()V

    .line 86
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->setBusinessTag(Z)V

    .line 87
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V

    .line 88
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->resetDevState()V

    .line 89
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/yanhua/femv2/acdp2tcp/Controller;->mIsAfterBusiness:Z

    .line 90
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 91
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceVersionType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 93
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mHost:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 94
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowAfterBusiness;->req_QuitToBoot()V

    .line 95
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->gc()V

    :cond_0
    return-void
.end method
