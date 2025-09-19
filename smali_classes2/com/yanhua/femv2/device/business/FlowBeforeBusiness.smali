.class public Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;
.super Lcom/yanhua/femv2/device/business/Flow;
.source "FlowBeforeBusiness.java"

# interfaces
.implements Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper$TcpCallback;


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field countforsend:I

.field currentPacketDataSize:I

.field dataMaxSize:I

.field private dlg:Lcom/yanhua/femv2/ui/dlg/AlertDlg;

.field endtime:J

.field private isAlreadyStart:Z

.field private isLog:Z

.field mFileSize:I

.field private mIsUpdatingLicense:Ljava/util/concurrent/atomic/AtomicBoolean;

.field mOffset:I

.field mRemain:I

.field mRequestBlockSize:I

.field private mTcpEvent:I

.field relationPathfordevdownload:Ljava/lang/String;

.field private send2devFileData:[B

.field starttime:J

.field protected tag:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 55
    const-class v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/business/Flow;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/business/IFlowStub;)V

    const/4 p1, 0x0

    .line 56
    iput-boolean p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->tag:Z

    .line 58
    iput-boolean p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->isLog:Z

    .line 60
    iput-boolean p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->isAlreadyStart:Z

    .line 65
    new-instance p2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p2, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mIsUpdatingLicense:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/16 p2, 0x400

    .line 324
    iput p2, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mRequestBlockSize:I

    const/4 p2, -0x1

    .line 325
    iput p2, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->currentPacketDataSize:I

    .line 326
    iput p2, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->dataMaxSize:I

    .line 330
    iput p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->countforsend:I

    const-string p1, ""

    .line 331
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->relationPathfordevdownload:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 54
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;Ljava/lang/String;)V
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->showDlg(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mIsUpdatingLicense:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;[B)V
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->readAndSendDevFile([B)V

    return-void
.end method

.method static synthetic access$400(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->dlg:Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    return-object p0
.end method

.method static synthetic access$402(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;Lcom/yanhua/femv2/ui/dlg/AlertDlg;)Lcom/yanhua/femv2/ui/dlg/AlertDlg;
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->dlg:Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    return-object p1
.end method

.method static synthetic access$500(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;Ljava/lang/String;Ljava/lang/String;[B)V
    .locals 0

    .line 54
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->checkResAndContinue(Ljava/lang/String;Ljava/lang/String;[B)V

    return-void
.end method

.method static synthetic access$600(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;)[B
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->send2devFileData:[B

    return-object p0
.end method

.method static synthetic access$602(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;[B)[B
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->send2devFileData:[B

    return-object p1
.end method

.method static synthetic access$700(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->loadProgramData()V

    return-void
.end method

.method private checkLoadLicenseFile(Lcom/yanhua/femv2/device/mode/DeviceInfo;Ljava/lang/String;)V
    .locals 3

    .line 232
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v0, "\u4e0b\u8f7d\u6388\u6743\u6587\u4ef6"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v0, 0x7f10051e

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    const/16 v2, 0x3ea

    invoke-virtual {p0, v2, p1, v1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    .line 235
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x3e9

    invoke-virtual {p0, v0, p1, v1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    .line 237
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mIsUpdatingLicense:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 241
    :cond_0
    invoke-direct {p0, p2}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->loadLicensePathNew(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 257
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$1;-><init>(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private checkResAndContinue(Ljava/lang/String;Ljava/lang/String;[B)V
    .locals 2

    .line 629
    invoke-static {}, Lcom/yanhua/femv2/support/LocalResManager;->getInstance()Lcom/yanhua/femv2/support/LocalResManager;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;

    invoke-direct {v1, p0, p2, p3, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$5;-><init>(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;Ljava/lang/String;[BLjava/lang/String;)V

    invoke-virtual {v0, p1, v1}, Lcom/yanhua/femv2/support/LocalResManager;->checkLocalResource(Ljava/lang/String;Lcom/yanhua/femv2/support/LocalResManager$Handler;)V

    return-void
.end method

.method private loadLicense(Ljava/lang/String;)[B
    .locals 7

    .line 282
    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 284
    :cond_0
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "license"

    invoke-static {v3}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 285
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v4

    iget-object v4, v4, Lcom/yanhua/femv2/device/DeviceManager$Device;->sDeviceID:Ljava/lang/String;

    const-string v5, " "

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".lic"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 287
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    .line 288
    new-instance v0, Ljava/io/File;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v5, 0x0

    invoke-static {v3}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v5

    const/4 v3, 0x1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v3

    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 291
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->getFileByte(Ljava/io/File;)[B

    move-result-object v1

    :cond_2
    return-object v1
.end method

.method private loadLicensePath(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 295
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->sDeviceID:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/net/HttpHelper;->getDevAuthFileLoadInfo(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 296
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_0

    const-string p1, "does not auth"

    return-object p1

    :cond_0
    const/4 v1, 0x0

    .line 299
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 302
    :try_start_0
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    const-string v3, "functionId"

    .line 303
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 304
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string p1, "path"

    .line 305
    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, " "

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 309
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method private loadLicensePathNew(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 316
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->sDeviceID:Ljava/lang/String;

    const-string v1, " "

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 317
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "devFileTmp/license/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".lic"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private loadProgramData()V
    .locals 9

    .line 399
    :cond_0
    :goto_0
    :try_start_0
    iget v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mRemain:I

    const/16 v1, 0x3ea

    const/4 v2, 0x0

    if-lez v0, :cond_7

    .line 401
    iget v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mRequestBlockSize:I

    if-lez v0, :cond_1

    iget v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mRequestBlockSize:I

    goto :goto_1

    :cond_1
    const/16 v0, 0x400

    .line 403
    :goto_1
    iget v3, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mRemain:I

    div-int/2addr v3, v0

    if-nez v3, :cond_2

    .line 404
    iget v3, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mRemain:I

    rem-int/2addr v3, v0

    int-to-short v0, v3

    .line 406
    :cond_2
    new-array v3, v0, [B

    .line 407
    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->send2devFileData:[B

    iget v5, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mOffset:I

    const/4 v6, 0x0

    invoke-static {v4, v5, v3, v6, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 408
    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->send2devFileData:[B

    array-length v4, v4

    iget v5, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mOffset:I

    add-int/2addr v5, v0

    if-ge v4, v5, :cond_3

    const/16 v0, 0x3ef

    .line 409
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v2, 0x7f1005d2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {p0, v0, v1, v2}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 413
    :cond_3
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v4

    invoke-virtual {v4}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v4

    const/16 v5, -0x40

    const/4 v7, 0x1

    if-ne v4, v7, :cond_4

    .line 414
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v4

    iget v8, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mOffset:I

    invoke-static {v8, v3}, Lcom/yanhua/femv2/device/cmd/Cmd;->getExeLoadDevFile(I[B)[B

    move-result-object v3

    invoke-virtual {v4, v5, v3, v6}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[BZ)V

    goto :goto_2

    .line 415
    :cond_4
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v4

    invoke-virtual {v4}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v4

    const/16 v8, 0x15

    if-eq v4, v8, :cond_5

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v4

    invoke-virtual {v4}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v4

    const/16 v8, 0x16

    if-ne v4, v8, :cond_6

    .line 416
    :cond_5
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v4

    iget v8, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mOffset:I

    invoke-static {v8, v3}, Lcom/yanhua/femv2/device/cmd/Cmd;->getExeLoadDevFile(I[B)[B

    move-result-object v3

    invoke-virtual {v4, v5, v3, v6}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send_foracdp2_6002(B[BZ)V

    .line 418
    :cond_6
    :goto_2
    iget v3, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mOffset:I

    add-int/2addr v3, v0

    iput v3, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mOffset:I

    .line 419
    iget v3, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mRemain:I

    sub-int/2addr v3, v0

    iput v3, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mRemain:I

    .line 420
    iget v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mOffset:I

    mul-int/lit8 v0, v0, 0x64

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->send2devFileData:[B

    array-length v3, v3

    div-int/2addr v0, v3

    .line 421
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    if-eqz v3, :cond_0

    .line 422
    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    iget-object v4, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v5, 0x7f1005d9

    new-array v7, v7, [Ljava/lang/Object;

    .line 423
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v7, v6

    invoke-virtual {v4, v5, v7}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 422
    invoke-interface {v3, v1, v0, v2}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto/16 :goto_0

    :cond_7
    const-wide/16 v3, 0x64

    .line 427
    :try_start_1
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 429
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 431
    :goto_3
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v3, 0x7f10050d

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0, v2}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x3e9

    .line 434
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, v2}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    .line 436
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->req_CheckProgramData()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_4

    :catch_1
    move-exception v0

    .line 438
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 439
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f10020d

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->showDlg(Ljava/lang/String;)V

    :goto_4
    return-void
.end method

.method private loadProgramDataACDP2()V
    .locals 9

    .line 334
    :try_start_0
    iget v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mRemain:I

    const/16 v1, 0x3ea

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-lez v0, :cond_6

    .line 335
    iget v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->countforsend:I

    const/4 v4, 0x1

    add-int/2addr v0, v4

    iput v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->countforsend:I

    .line 337
    iget v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->currentPacketDataSize:I

    if-ne v0, v2, :cond_0

    .line 338
    iget v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mRequestBlockSize:I

    iput v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->dataMaxSize:I

    .line 339
    iget v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->dataMaxSize:I

    iput v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->currentPacketDataSize:I

    .line 340
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iput-wide v5, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->starttime:J

    .line 342
    :cond_0
    iget v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mRemain:I

    iget v5, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->dataMaxSize:I

    div-int/2addr v0, v5

    if-nez v0, :cond_1

    .line 343
    iget v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mRemain:I

    iget v5, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->dataMaxSize:I

    rem-int/2addr v0, v5

    int-to-short v0, v0

    iput v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->currentPacketDataSize:I

    .line 346
    :cond_1
    iget v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->currentPacketDataSize:I

    new-array v0, v0, [B

    .line 347
    iget-object v5, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->send2devFileData:[B

    iget v6, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mOffset:I

    iget v7, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->currentPacketDataSize:I

    const/4 v8, 0x0

    invoke-static {v5, v6, v0, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 348
    iget-object v5, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->send2devFileData:[B

    array-length v5, v5

    iget v6, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mOffset:I

    iget v7, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->currentPacketDataSize:I

    add-int/2addr v6, v7

    if-ge v5, v6, :cond_2

    const/16 v0, 0x3ef

    .line 349
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v2, 0x7f1005d2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {p0, v0, v1, v2}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    return-void

    .line 353
    :cond_2
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v5

    invoke-virtual {v5}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v5

    const/16 v6, -0x40

    if-ne v5, v4, :cond_3

    .line 354
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v5

    iget v7, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mOffset:I

    invoke-static {v7, v0}, Lcom/yanhua/femv2/device/cmd/Cmd;->getExeLoadDevFile(I[B)[B

    move-result-object v0

    invoke-virtual {v5, v6, v0, v8}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[BZ)V

    goto :goto_0

    .line 355
    :cond_3
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v5

    invoke-virtual {v5}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v5

    const/16 v7, 0x15

    if-eq v5, v7, :cond_4

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v5

    invoke-virtual {v5}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v5

    const/16 v7, 0x16

    if-ne v5, v7, :cond_5

    .line 356
    :cond_4
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v5

    iget v7, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mOffset:I

    invoke-static {v7, v0}, Lcom/yanhua/femv2/device/cmd/Cmd;->getExeLoadDevFile(I[B)[B

    move-result-object v0

    invoke-virtual {v5, v6, v0, v8}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send_foracdp2_6002(B[BZ)V

    .line 358
    :cond_5
    :goto_0
    iget v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mOffset:I

    iget v5, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->currentPacketDataSize:I

    add-int/2addr v0, v5

    iput v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mOffset:I

    .line 359
    iget v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mRemain:I

    iget v5, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->currentPacketDataSize:I

    sub-int/2addr v0, v5

    iput v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mRemain:I

    .line 360
    iget v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mOffset:I

    mul-int/lit8 v0, v0, 0x64

    iget-object v5, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->send2devFileData:[B

    array-length v5, v5

    div-int/2addr v0, v5

    .line 362
    iget-object v5, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    iget-object v6, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v7, 0x7f1005d9

    new-array v4, v4, [Ljava/lang/Object;

    .line 363
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v4, v8

    invoke-virtual {v6, v7, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 362
    invoke-interface {v5, v1, v0, v3}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    .line 365
    :cond_6
    iget v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mRemain:I

    if-nez v0, :cond_7

    .line 366
    iput v2, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mRemain:I

    .line 367
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->endtime:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const-wide/16 v4, 0x64

    .line 369
    :try_start_1
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 371
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 373
    :goto_1
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v2, 0x7f10050d

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0, v3}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x3e9

    .line 376
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, v3}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    .line 378
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v1, "\u4e0b\u53d1\u5b8cdev"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 379
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->req_CheckProgramData()V

    .line 380
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getNetWorkStatus()I

    move-result v0

    if-lez v0, :cond_7

    .line 381
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$2;-><init>(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 388
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    .line 392
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 393
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f10020d

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->showDlg(Ljava/lang/String;)V

    :cond_7
    :goto_2
    return-void
.end method

.method private log(Ljava/lang/String;)V
    .locals 1

    .line 823
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->isLog:Z

    if-eqz v0, :cond_0

    .line 824
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    return-void
.end method

.method private readAndSendDevFile([B)V
    .locals 4

    .line 585
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f10021b

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3e9

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    .line 586
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v3, 0x7f1005d6

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0, v2}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    .line 587
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v3, 0x7f1005db

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0, v2}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    .line 589
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f1005da

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x3ea

    invoke-virtual {p0, v1, v0, v2}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    .line 592
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    instance-of v0, v0, Lcom/yanhua/femv2/activity/FlowControl;

    if-eqz v0, :cond_0

    .line 593
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/yanhua/femv2/activity/FlowControl;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/FlowControl;->getDevArg()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 594
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    instance-of v0, v0, Lcom/yanhua/femv2/activity/HexEditorActivity;

    if-eqz v0, :cond_1

    .line 595
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/HexEditorActivity;->getHexCarArg()Lcom/yanhua/femv2/support/HexCarArg;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/support/HexCarArg;->getDev()Ljava/lang/String;

    move-result-object v2

    .line 597
    :cond_1
    :goto_0
    invoke-static {v2}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 598
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v0, 0x7f100059

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->showDlg(Ljava/lang/String;)V

    return-void

    :cond_2
    const-string v0, ".dev"

    .line 601
    invoke-virtual {v2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 602
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 606
    :cond_3
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v1, 0x15

    if-eq v0, v1, :cond_5

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v1, 0x16

    if-ne v0, v1, :cond_4

    goto :goto_1

    :cond_4
    const-string v0, "Mini-Acdp"

    goto :goto_2

    :cond_5
    :goto_1
    const-string v0, "ACDP-II"

    :goto_2
    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    .line 609
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v3

    const/4 v0, 0x1

    aput-object v2, v1, v0

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 610
    invoke-static {v0}, Lcom/yanhua/femv2/support/LocalResManager;->getRelationPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_6

    .line 612
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v0, 0x7f10024d

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->showDlg(Ljava/lang/String;)V

    return-void

    .line 616
    :cond_6
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    if-ne v2, v3, :cond_7

    .line 617
    invoke-direct {p0, v1, v0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->checkResAndContinue(Ljava/lang/String;Ljava/lang/String;[B)V

    goto :goto_3

    .line 619
    :cond_7
    sget-object v2, Lcom/yanhua/femv2/common/AppContext;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$4;

    invoke-direct {v3, p0, v1, v0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$4;-><init>(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;Ljava/lang/String;Ljava/lang/String;[B)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_3
    return-void
.end method

.method private req_Change2BIOS()V
    .locals 3

    .line 159
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v1, -0x60

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    .line 160
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    invoke-static {}, Lcom/yanhua/femv2/device/cmd/Cmd;->getChang2bios()[B

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V

    goto :goto_0

    .line 161
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v2, 0x15

    if-eq v0, v2, :cond_1

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v2, 0x16

    if-ne v0, v2, :cond_2

    .line 162
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    invoke-static {}, Lcom/yanhua/femv2/device/cmd/Cmd;->getChang2bios()[B

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send_foracdp2_6002(B[B)V

    :cond_2
    :goto_0
    return-void
.end method

.method private req_CheckProgramData()V
    .locals 4

    .line 450
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v1, "\u7a0b\u5e8f\u6821\u9a8c\u5b8c\u6574\u6027"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 451
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/4 v1, 0x0

    const/16 v2, -0x40

    const/4 v3, 0x1

    if-ne v0, v3, :cond_0

    .line 452
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->send2devFileData:[B

    array-length v3, v3

    invoke-static {v3, v1}, Lcom/yanhua/femv2/device/cmd/Cmd;->getCheckLoadDevFile(II)[B

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V

    goto :goto_0

    .line 453
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v3, 0x15

    if-eq v0, v3, :cond_1

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v3, 0x16

    if-ne v0, v3, :cond_2

    .line 454
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->send2devFileData:[B

    array-length v3, v3

    invoke-static {v3, v1}, Lcom/yanhua/femv2/device/cmd/Cmd;->getCheckLoadDevFile(II)[B

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send_foracdp2_6002(B[B)V

    .line 456
    :cond_2
    :goto_0
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->CHECK_PROGRAM_DATA_REQ:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    return-void
.end method

.method private req_QueryDeviceID()V
    .locals 3

    .line 172
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v1, "\u8bfb\u8bbe\u5907\uff08ID\uff09\u4fe1\u606f"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->isLog:Z

    if-eqz v0, :cond_0

    .line 174
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v1, "\u8bfb\u53d6\u8bbe\u5907ID"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 175
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/4 v1, 0x1

    const/16 v2, -0x40

    if-ne v0, v1, :cond_1

    .line 176
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    invoke-static {}, Lcom/yanhua/femv2/device/cmd/Cmd;->getDevInfo()[B

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V

    goto :goto_0

    .line 177
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v1, 0x15

    if-eq v0, v1, :cond_2

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v1, 0x16

    if-ne v0, v1, :cond_3

    .line 178
    :cond_2
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    invoke-static {}, Lcom/yanhua/femv2/device/cmd/Cmd;->getDevInfo()[B

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send_foracdp2_6002(B[B)V

    .line 180
    :cond_3
    :goto_0
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->QUERY_DEVICE_ID_REQ:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    return-void
.end method

.method private req_QueryDeviceInformation()V
    .locals 3

    .line 111
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v1, "\u8bfb\u5b89\u5168\u5361\uff08ID\uff09\u4fe1\u606f"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->QUERY_DEVICE_REQ:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    .line 113
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->isLog:Z

    if-eqz v0, :cond_0

    .line 114
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/4 v1, 0x1

    const/16 v2, -0x60

    if-ne v0, v1, :cond_1

    .line 116
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    invoke-static {}, Lcom/yanhua/femv2/device/cmd/Cmd;->getSCInfo()[B

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[B)V

    goto :goto_0

    .line 117
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v1, 0x15

    if-eq v0, v1, :cond_2

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v1, 0x16

    if-ne v0, v1, :cond_3

    .line 119
    :cond_2
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    invoke-static {}, Lcom/yanhua/femv2/device/cmd/Cmd;->getSCInfo()[B

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send_foracdp2_6002(B[B)V

    :cond_3
    :goto_0
    return-void
.end method

.method private rsp_CheckProgramData([B)V
    .locals 4

    .line 467
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "req_CheckProgramData == data :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v2, p1

    const/4 v3, 0x0

    invoke-static {p1, v3, v2}, Lcom/yanhua/femv2/utils/StringConverter;->toHexString([BII)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_8

    .line 468
    array-length v0, p1

    const/16 v1, 0xa

    if-ge v0, v1, :cond_0

    goto/16 :goto_1

    .line 474
    :cond_0
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->CHECK_PROGRAM_DATA_RSP:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    const/4 v0, 0x2

    .line 475
    aget-byte p1, p1, v0

    if-eqz p1, :cond_6

    const/4 v1, 0x1

    if-eq p1, v1, :cond_5

    if-eq p1, v0, :cond_4

    const/4 v0, 0x3

    if-eq p1, v0, :cond_3

    const/4 v0, 0x4

    if-eq p1, v0, :cond_2

    const/4 v0, 0x5

    if-eq p1, v0, :cond_1

    .line 512
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v0, "rsp_CheckProgramData --->\u672a\u77e5\u9519\u8bef"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 513
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v0, 0x7f100579

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->showDlg(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 507
    :cond_1
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v0, "rsp_CheckProgramData():5=bin\u6587\u4ef6MD5\u6821\u9a8c\u5931\u8d25"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 508
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v0, 0x7f100070

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->showDlg(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 502
    :cond_2
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v0, "rsp_CheckProgramData():4=lic\u6a21\u5757\u53f7\u8ddfdev\u4e0d\u4e00\u81f4"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 503
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v0, 0x7f100207

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->showDlg(Ljava/lang/String;)V

    goto :goto_0

    .line 497
    :cond_3
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v0, "rsp_CheckProgramData():3=lic\u6587\u4ef6\u4e0d\u662f\u672c\u673a\u7684"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 498
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v0, 0x7f100208

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->showDlg(Ljava/lang/String;)V

    goto :goto_0

    .line 492
    :cond_4
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v0, "rsp_CheckProgramData():2=dev \u5934\u6821\u9a8c\u5931\u8d25"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 493
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v0, 0x7f100124

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->showDlg(Ljava/lang/String;)V

    goto :goto_0

    .line 488
    :cond_5
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v0, "rsp_CheckProgramData():1=lic \u6821\u9a8c\u5931\u8d25"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 489
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v0, 0x7f100206

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->showDlg(Ljava/lang/String;)V

    goto :goto_0

    :cond_6
    const/16 p1, 0x3ea

    .line 477
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f1005dc

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v0, v2}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x3e9

    .line 479
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0, v2}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    .line 481
    iget-boolean p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->isLog:Z

    if-eqz p1, :cond_7

    .line 482
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v0, "rsp_CheckProgramData"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 485
    :cond_7
    invoke-virtual {p0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->req_RunProgramData()V

    :goto_0
    return-void

    .line 469
    :cond_8
    :goto_1
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v0, 0x7f10050e

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->showDlg(Ljava/lang/String;)V

    .line 470
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v0, "\u8bbe\u5907\u8fd4\u56de\u6570\u636e\u9519\u8bef"

    invoke-static {p1, v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 471
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private rsp_QueryDeviceID([B)V
    .locals 6

    .line 185
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v1, "\u8bbe\u5907\u8fd4\u56de\u8bfb\u8bbe\u5907\uff08ID\uff09\u4fe1\u606f"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 186
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 187
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    const/16 v2, 0x3e9

    iget-object v3, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v4, 0x7f1005d3

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3, v1}, Lcom/yanhua/femv2/device/business/IFlowStub;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/Object;)V

    :cond_0
    const/4 v0, 0x2

    .line 191
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v2

    iget-object v2, v2, Lcom/yanhua/femv2/device/DeviceManager$Device;->mDeviceID:[B

    const/16 v3, 0x10

    const/4 v4, 0x0

    invoke-static {p1, v0, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v0, 0x12

    .line 195
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v2

    iget-object v2, v2, Lcom/yanhua/femv2/device/DeviceManager$Device;->mDeviceVersion:[B

    const/4 v5, 0x6

    invoke-static {p1, v0, v2, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 197
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p1

    .line 198
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mDeviceVersion:[B

    .line 197
    invoke-static {v0, v5}, Lcom/yanhua/femv2/utils/ToolsHexString;->ByteArrayToHexString4([BI)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/yanhua/femv2/device/DeviceManager$Device;->sDeviceVersion:Ljava/lang/String;

    .line 199
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object p1

    .line 200
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mDeviceID:[B

    .line 199
    invoke-static {v0, v3}, Lcom/yanhua/femv2/utils/ToolsHexString;->ByteArrayToHexString4([BI)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/yanhua/femv2/device/DeviceManager$Device;->sDeviceID:Ljava/lang/String;

    .line 201
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowStep;->QUERY_DEVICE_ID_RSP:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    .line 206
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    instance-of p1, p1, Lcom/yanhua/femv2/activity/FlowControl;

    if-eqz p1, :cond_1

    .line 207
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/yanhua/femv2/activity/FlowControl;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/FlowControl;->getLicArg()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 210
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    instance-of p1, p1, Lcom/yanhua/femv2/activity/HexEditorActivity;

    if-eqz p1, :cond_3

    .line 211
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->getHexCarArg()Lcom/yanhua/femv2/support/HexCarArg;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 212
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    check-cast p1, Lcom/yanhua/femv2/activity/HexEditorActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/HexEditorActivity;->getHexCarArg()Lcom/yanhua/femv2/support/HexCarArg;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/support/HexCarArg;->getLic()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_2
    return-void

    .line 221
    :cond_3
    :goto_0
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->getInstance()Lcom/yanhua/femv2/device/DeviceManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/DeviceManager;->getDeviceInfo()Lcom/yanhua/femv2/device/mode/DeviceInfo;

    move-result-object p1

    invoke-direct {p0, p1, v1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->checkLoadLicenseFile(Lcom/yanhua/femv2/device/mode/DeviceInfo;Ljava/lang/String;)V

    return-void
.end method

.method private rsp_QueryDeviceInformation([B)V
    .locals 6

    .line 126
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v1, "\u8bfb\u5b89\u5168\u5361\uff08ID\uff09\u4fe1\u606f(\u8bbe\u5907\u8fd4\u56de)"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mDeviceID:[B

    const/16 v1, 0x10

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-static {p1, v3, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 133
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mDeviceVersion:[B

    const/16 v3, 0x12

    const/4 v4, 0x6

    invoke-static {p1, v3, v0, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 137
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    iget-object v0, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->mSecurityVersion:[B

    const/16 v5, 0x18

    invoke-static {p1, v5, v0, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 139
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    .line 140
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v5

    iget-object v5, v5, Lcom/yanhua/femv2/device/DeviceManager$Device;->mDeviceID:[B

    .line 139
    invoke-static {v5, v1}, Lcom/yanhua/femv2/utils/ToolsHexString;->ByteArrayToHexString4([BI)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->sDeviceID:Ljava/lang/String;

    .line 141
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    .line 142
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v1

    iget-object v1, v1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mDeviceVersion:[B

    .line 141
    invoke-static {v1, v4}, Lcom/yanhua/femv2/utils/ToolsHexString;->ByteArrayToHexString4([BI)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->sDeviceVersion:Ljava/lang/String;

    .line 143
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v0

    .line 144
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->device()Lcom/yanhua/femv2/device/DeviceManager$Device;

    move-result-object v1

    iget-object v1, v1, Lcom/yanhua/femv2/device/DeviceManager$Device;->mSecurityVersion:[B

    .line 143
    invoke-static {v1, v4}, Lcom/yanhua/femv2/utils/ToolsHexString;->ByteArrayToHexString4([BI)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/yanhua/femv2/device/DeviceManager$Device;->sSecurityVersion:Ljava/lang/String;

    .line 147
    aget-byte v0, p1, v3

    const/16 v1, -0x50

    if-eq v0, v1, :cond_0

    aget-byte p1, p1, v3

    const/16 v0, -0x4f

    if-ne p1, v0, :cond_1

    :cond_0
    const/4 v2, 0x1

    :cond_1
    if-eqz v2, :cond_3

    .line 150
    iget-boolean p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->isLog:Z

    if-eqz p1, :cond_2

    .line 151
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v0, "rsp_QueryDeviceInformation \u8bfb\u53d6\u8bbe\u5907ID"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 152
    :cond_2
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->req_QueryDeviceID()V

    :cond_3
    return-void
.end method

.method private rsp_RunProgramData([B)V
    .locals 3

    .line 568
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v0, "\u8fd4\u56de\u542f\u52a8\u7a0b\u5e8f\u7ed3\u679c\uff0c\u5f00\u59cb\u4e1a\u52a1"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 569
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowStep;->RUN_PROGRAM_DATA_RSP:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->setStep(Lcom/yanhua/femv2/device/business/FlowStep;)V

    .line 571
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v0, 0x7f1005e1

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    const/16 v2, 0x3ea

    invoke-virtual {p0, v2, p1, v1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    .line 572
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x3e9

    invoke-virtual {p0, v0, p1, v1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    .line 573
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    if-eqz p1, :cond_0

    .line 574
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    sget-object v0, Lcom/yanhua/femv2/device/business/FlowStep;->RUN_PROGRAM_DATA_RSP:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-interface {p1, v0}, Lcom/yanhua/femv2/device/business/IFlowStub;->changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V

    .line 575
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->dlg:Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    if-eqz p1, :cond_0

    .line 576
    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 577
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->dlg:Lcom/yanhua/femv2/ui/dlg/AlertDlg;

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/AlertDlg;->dismiss()V

    :cond_0
    return-void
.end method

.method private showDlg(Ljava/lang/String;)V
    .locals 2

    .line 519
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness$3;-><init>(Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public idle()V
    .locals 2

    .line 883
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->isLog:Z

    if-eqz v0, :cond_0

    .line 884
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v1, "idleTcp\u7a7a\u95f2\u542f\u52a8UDP\u53ef\u4ee5\u53d1\u9001\u5fc3\u8df3"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 885
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 886
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V

    :cond_1
    return-void
.end method

.method public req_RunProgramData()V
    .locals 8

    .line 541
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v1, "\u542f\u52a8\u7a0b\u5e8f"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 543
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v1, -0x40

    const/16 v2, 0x3e9

    const/16 v3, 0x3ea

    const/4 v4, 0x0

    const/4 v5, 0x0

    const v6, 0x7f100523

    const/4 v7, 0x1

    if-ne v0, v7, :cond_0

    .line 545
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v3, v0, v5}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    .line 547
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v2, v0, v5}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    .line 550
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    invoke-static {v4}, Lcom/yanhua/femv2/device/cmd/Cmd;->getRunProgram(I)[B

    move-result-object v2

    invoke-virtual {v0, v1, v2, v4}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send(B[BZ)V

    goto :goto_0

    .line 551
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v7, 0x15

    if-eq v0, v7, :cond_1

    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v7, 0x16

    if-ne v0, v7, :cond_2

    .line 552
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v3, v0, v5}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    .line 554
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v2, v0, v5}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    .line 556
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    invoke-static {v4}, Lcom/yanhua/femv2/device/cmd/Cmd;->getRunProgram(I)[B

    move-result-object v2

    invoke-virtual {v0, v1, v2, v4}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->send_foracdp2_6002(B[BZ)V

    :cond_2
    :goto_0
    return-void
.end method

.method public resendcountnull(Lcom/yanhua/femv2/acdp2tcp/SendDataObject;)V
    .locals 0

    return-void
.end method

.method protected rsp_ChangeBIOS([B)V
    .locals 0

    .line 167
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->req_QueryDeviceID()V

    return-void
.end method

.method public start()V
    .locals 5

    .line 72
    invoke-super {p0}, Lcom/yanhua/femv2/device/business/Flow;->initialization()V

    const/4 v0, 0x1

    .line 73
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mIsInBeforeBusiness:Z

    .line 74
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v1

    iput-boolean v0, v1, Lcom/yanhua/femv2/acdp2tcp/Controller;->mIsBeforeBusiness:Z

    .line 75
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->stop()V

    const/16 v1, 0x3ea

    .line 77
    :try_start_0
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v3, 0x7f1005d7

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0x3e9

    .line 78
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v4, 0x7f1005c9

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2, v3}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 86
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v1

    if-ne v1, v0, :cond_0

    .line 87
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->connect()V

    goto :goto_0

    .line 88
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v1, 0x15

    if-ne v0, v1, :cond_1

    .line 89
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->connect_ACDP2_Net_6002()V

    goto :goto_0

    .line 90
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/16 v1, 0x16

    if-ne v0, v1, :cond_2

    .line 92
    invoke-static {}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->getInstance()Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/tcp/DeviceTcpHelper;->connect_ACDP2_SerialPort()V

    :cond_2
    :goto_0
    return-void

    :catch_0
    move-exception v0

    .line 80
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/16 v1, 0x3ef

    .line 81
    invoke-virtual {v0}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v0

    const-string v2, ""

    invoke-virtual {p0, v1, v0, v2}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public stop()V
    .locals 2

    .line 98
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->isLog:Z

    if-eqz v0, :cond_0

    .line 99
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v1, "\u505c\u6b62"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    :cond_0
    invoke-super {p0}, Lcom/yanhua/femv2/device/business/Flow;->finalize()V

    const/4 v0, 0x0

    .line 102
    iput v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mTcpEvent:I

    .line 103
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mIsInBeforeBusiness:Z

    .line 104
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v1

    iput-boolean v0, v1, Lcom/yanhua/femv2/acdp2tcp/Controller;->mIsBeforeBusiness:Z

    .line 105
    iput-boolean v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->isAlreadyStart:Z

    const/4 v0, 0x0

    .line 106
    iput-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->send2devFileData:[B

    return-void
.end method

.method public tcpConnected()V
    .locals 4

    const/4 v0, 0x1

    .line 683
    iput v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mTcpEvent:I

    .line 684
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v1, "\u8fde\u63a5\u8bbe\u5907\u6210\u529f"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 689
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v1, 0x7f1005cc

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x3e9

    invoke-virtual {p0, v2, v0, v1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    .line 690
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v3, 0x7f1005d7

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v2, v0, v1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    .line 691
    invoke-static {}, Lcom/yanhua/femv2/utils/AppBuildUtils;->isHardWareDbg()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 692
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mStub:Lcom/yanhua/femv2/device/business/IFlowStub;

    sget-object v1, Lcom/yanhua/femv2/device/business/FlowStep;->RUN_PROGRAM_DATA_RSP:Lcom/yanhua/femv2/device/business/FlowStep;

    invoke-interface {v0, v1}, Lcom/yanhua/femv2/device/business/IFlowStub;->changeFlow(Lcom/yanhua/femv2/device/business/FlowStep;)V

    goto :goto_0

    .line 694
    :cond_0
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->req_QueryDeviceInformation()V

    :goto_0
    return-void
.end method

.method public tcpDisconnected()V
    .locals 2

    .line 699
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v1, "\u8bbe\u5907\u8fde\u63a5\u65ad\u5f00"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 701
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->isLog:Z

    if-eqz v0, :cond_0

    .line 702
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v1, "tcpDisconnected"

    invoke-static {v0, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 703
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V

    return-void
.end method

.method public tcpError(ILjava/lang/String;)V
    .locals 5

    .line 858
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 859
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V

    .line 861
    :cond_0
    iget p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mTcpEvent:I

    const-string v1, ""

    const/16 v2, 0x3ef

    if-eqz p1, :cond_2

    .line 870
    iget-boolean p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->isLog:Z

    if-eqz p1, :cond_1

    .line 871
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "tcpError Tcp\u5f02\u5e38\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 873
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result p1

    if-ne p1, v0, :cond_4

    .line 874
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const p2, 0x7f100121

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v2, p1, v1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 863
    :cond_2
    iget-boolean p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->isLog:Z

    if-eqz p1, :cond_3

    .line 864
    sget-object p1, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string p2, "tcpError\u8fde\u63a5\u8bbe\u5907\u5931\u8d25"

    invoke-static {p1, p2}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 865
    :cond_3
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const p2, 0x7f1005ca

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v2, p1, v1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public tcpReceive([BI)V
    .locals 5

    .line 710
    invoke-static {p1}, Lcom/yanhua/femv2/device/pkg/DevicePackageParser;->parse([B)Lcom/yanhua/femv2/device/pkg/DevicePackage;

    move-result-object p1

    if-eqz p1, :cond_f

    .line 712
    iget-object p2, p1, Lcom/yanhua/femv2/device/pkg/DevicePackage;->buffer:[B

    if-eqz p2, :cond_f

    .line 714
    array-length v0, p2

    if-lez v0, :cond_f

    const/4 v0, 0x0

    .line 715
    aget-byte v0, p2, v0

    and-int/lit16 v0, v0, 0xff

    const/16 v1, 0x7f

    if-ne v1, v0, :cond_0

    const/16 p1, 0x3ef

    .line 717
    iget-object p2, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v0, 0x7f100160

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    const-string v0, ""

    invoke-virtual {p0, p1, p2, v0}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 720
    aget-byte v1, p2, v0

    .line 731
    iget-byte p1, p1, Lcom/yanhua/femv2/device/pkg/DevicePackage;->command:B

    const/16 v2, -0x60

    const/16 v3, 0x11

    const/16 v4, -0x65

    if-eq p1, v2, :cond_6

    const/16 v0, -0x40

    if-eq p1, v0, :cond_1

    const-string p1, "\u9519\u8bef\u6307\u4ee4(default)"

    .line 814
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->log(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_1
    const/16 p1, -0x7b

    if-eq v1, p1, :cond_5

    if-eq v1, v4, :cond_4

    if-eq v1, v3, :cond_3

    const/16 p1, 0x2e

    if-eq v1, p1, :cond_f

    const/16 p1, 0x31

    if-eq v1, p1, :cond_2

    const-string p1, "\u9519\u8bef\u6307\u4ee4(C0/default)"

    .line 808
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->log(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_2
    const-string p1, "\u6821\u9a8c\u6587\u4ef6"

    .line 784
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->log(Ljava/lang/String;)V

    .line 785
    invoke-direct {p0, p2}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->rsp_CheckProgramData([B)V

    goto/16 :goto_0

    :cond_3
    const-string p1, "\u542f\u52a8\u4e1a\u52a1"

    .line 779
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->log(Ljava/lang/String;)V

    .line 780
    invoke-direct {p0, p2}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->rsp_RunProgramData([B)V

    goto/16 :goto_0

    :cond_4
    const-string p1, "\u8bf7\u6c42\u8bbe\u5907id"

    .line 803
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->log(Ljava/lang/String;)V

    .line 804
    invoke-direct {p0, p2}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->rsp_QueryDeviceID([B)V

    goto/16 :goto_0

    :cond_5
    const-string p1, "\u5e94\u7528\u6587\u4ef6"

    .line 798
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->log(Ljava/lang/String;)V

    goto :goto_0

    :cond_6
    const/16 p1, -0x7a

    const/4 v2, 0x2

    if-eq v1, p1, :cond_c

    if-eq v1, v4, :cond_b

    if-eq v1, v3, :cond_a

    const/16 p1, 0x27

    if-eq v1, p1, :cond_7

    const-string p1, "\u9519\u8bef\u6307\u4ee4(A0/default)"

    .line 771
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->log(Ljava/lang/String;)V

    goto :goto_0

    .line 740
    :cond_7
    aget-byte p1, p2, v2

    and-int/lit16 p1, p1, 0xff

    const/4 p2, 0x6

    if-ne p1, p2, :cond_8

    const-string p1, "\u83b7\u53d6\u8bbe\u5907RSA"

    .line 742
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->log(Ljava/lang/String;)V

    goto :goto_0

    :cond_8
    const/16 p2, 0x8

    if-ne p1, p2, :cond_9

    const-string p1, "\u83b7\u53d6\u8bbe\u5907AES"

    .line 745
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->log(Ljava/lang/String;)V

    goto :goto_0

    :cond_9
    const-string p1, "\u9519\u8bef\u6307\u4ee4(A0/27)"

    .line 748
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->log(Ljava/lang/String;)V

    goto :goto_0

    :cond_a
    const-string p1, "\u91cd\u7f6e\u8bbe\u5907\u72b6\u6001"

    .line 735
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->log(Ljava/lang/String;)V

    .line 736
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->rsp_ChangeBIOS([B)V

    goto :goto_0

    :cond_b
    const-string p1, "\u83b7\u53d6\u8bbe\u5907\u4fe1\u606f"

    .line 766
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->log(Ljava/lang/String;)V

    .line 767
    invoke-direct {p0, p2}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->rsp_QueryDeviceInformation([B)V

    goto :goto_0

    .line 753
    :cond_c
    aget-byte p1, p2, v2

    const/4 v1, 0x3

    aget-byte p2, p2, v1

    or-int/2addr p1, p2

    if-ne v0, p1, :cond_d

    const-string p1, "\u83b7\u53d6\u8bbe\u5907\u6263\u70b9"

    .line 755
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->log(Ljava/lang/String;)V

    goto :goto_0

    :cond_d
    if-ne v2, p1, :cond_e

    const-string p1, "\u6e05\u9664\u6807\u5fd7\u6b63\u54cd\u5e94"

    .line 758
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->log(Ljava/lang/String;)V

    goto :goto_0

    :cond_e
    const-string p1, "\u9519\u8bef\u6307\u4ee4(A0/86)"

    .line 761
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->log(Ljava/lang/String;)V

    :cond_f
    :goto_0
    return-void
.end method

.method public tcpSendOk()V
    .locals 0

    return-void
.end method

.method public tcpTimeout()V
    .locals 4

    .line 833
    invoke-static {}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getInstance()Lcom/yanhua/femv2/acdp2tcp/Controller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/acdp2tcp/Controller;->getCurrentConnectMode()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 834
    invoke-static {}, Lcom/yanhua/femv2/device/DeviceManager;->UDP()Lcom/yanhua/femv2/device/udp/UDPProcessor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/udp/UDPProcessor;->start()V

    .line 836
    :cond_0
    iget v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mTcpEvent:I

    const-string v1, ""

    const/16 v2, 0x3ef

    if-eqz v0, :cond_2

    .line 846
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->isLog:Z

    if-eqz v0, :cond_1

    .line 847
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v3, "tcpTimeoutTcp\u8d85\u65f6"

    invoke-static {v0, v3}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 850
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v3, 0x7f100122

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v2, v0, v1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 838
    :cond_2
    iget-boolean v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->isLog:Z

    if-eqz v0, :cond_3

    .line 839
    sget-object v0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->TAG:Ljava/lang/String;

    const-string v3, "tcpTimeout\u8fde\u63a5\u8bbe\u5907\u8d85\u65f6"

    invoke-static {v0, v3}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 841
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->mContext:Landroid/content/Context;

    const v3, 0x7f1000d3

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v2, v0, v1}, Lcom/yanhua/femv2/device/business/FlowBeforeBusiness;->sendAppDataToJavascript(ILjava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
