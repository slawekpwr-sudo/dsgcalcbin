.class public Lcom/yanhua/femv2/support/Update;
.super Ljava/lang/Object;
.source "Update.java"

# interfaces
.implements Lcom/yanhua/femv2/utils/ZipFiles$ZipCallback;


# static fields
.field private static final END_ZIP_FLAG:Ljava/lang/String; = "end_zip_flag"

.field private static final TAG:Ljava/lang/String;

.field private static instance:Lcom/yanhua/femv2/support/Update;

.field private static isErrOccur:Z

.field private static versionKey:Ljava/lang/String;

.field private static zipQueue:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 49
    const-class v0, Lcom/yanhua/femv2/support/Update;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/support/Update;->TAG:Ljava/lang/String;

    const-string v0, ""

    .line 50
    sput-object v0, Lcom/yanhua/femv2/support/Update;->versionKey:Ljava/lang/String;

    const/4 v0, 0x0

    .line 51
    sput-boolean v0, Lcom/yanhua/femv2/support/Update;->isErrOccur:Z

    .line 54
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/support/Update;->zipQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 56
    new-instance v0, Lcom/yanhua/femv2/support/Update;

    invoke-direct {v0}, Lcom/yanhua/femv2/support/Update;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/support/Update;->instance:Lcom/yanhua/femv2/support/Update;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 48
    sget-object v0, Lcom/yanhua/femv2/support/Update;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$100()Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 1

    .line 48
    sget-object v0, Lcom/yanhua/femv2/support/Update;->zipQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object v0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/support/UpdateDownloadResInfo;Ljava/util/List;ILjava/lang/String;)V
    .locals 0

    .line 48
    invoke-static {p0, p1, p2, p3}, Lcom/yanhua/femv2/support/Update;->downloadResFile(Lcom/yanhua/femv2/support/UpdateDownloadResInfo;Ljava/util/List;ILjava/lang/String;)V

    return-void
.end method

.method static synthetic access$300()Lcom/yanhua/femv2/support/Update;
    .locals 1

    .line 48
    sget-object v0, Lcom/yanhua/femv2/support/Update;->instance:Lcom/yanhua/femv2/support/Update;

    return-object v0
.end method

.method static synthetic access$400()Z
    .locals 1

    .line 48
    sget-boolean v0, Lcom/yanhua/femv2/support/Update;->isErrOccur:Z

    return v0
.end method

.method public static checkAndUpdateRes()Z
    .locals 8

    .line 199
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "CCDP_Web"

    .line 200
    invoke-static {v1}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    new-array v3, v2, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v1, 0x1

    aput-object v0, v3, v1

    const/4 v5, 0x2

    const-string v6, "version.txt"

    aput-object v6, v3, v5

    .line 201
    invoke-static {v3}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x0

    .line 202
    invoke-static {v0, v6}, Lcom/yanhua/femv2/net/ServerConf;->getUpdateStmtPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-array v2, v2, [Ljava/lang/String;

    const-string v7, "update"

    .line 203
    invoke-static {v7}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v4

    aput-object v0, v2, v1

    const-string v7, "maxVer.txt"

    aput-object v7, v2, v5

    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 205
    invoke-static {v3}, Lcom/yanhua/femv2/utils/Util;->getResVersionNumber(Ljava/lang/String;)I

    move-result v3

    .line 207
    :goto_0
    invoke-static {v6, v2}, Lcom/yanhua/femv2/net/HttpHelper;->downloadFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_0

    .line 209
    :cond_0
    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->readTxtFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    return v4

    :cond_1
    :try_start_0
    const-string v5, "="

    .line 214
    invoke-virtual {v2, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-ge v3, v2, :cond_2

    .line 223
    invoke-static {v3, v2, v0}, Lcom/yanhua/femv2/support/Update;->updateRes4(IILjava/lang/String;)Z

    move-result v0

    return v0

    :cond_2
    return v1

    :catch_0
    move-exception v0

    .line 216
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return v4
.end method

.method public static checkApk()V
    .locals 2

    .line 230
    new-instance v0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    invoke-direct {v0}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;-><init>()V

    .line 231
    new-instance v1, Lcom/yanhua/femv2/support/Update$2;

    invoke-direct {v1, v0}, Lcom/yanhua/femv2/support/Update$2;-><init>(Lcom/yanhua/femv2/support/UpdateCheckApkInfo;)V

    invoke-static {v1}, Lcom/yanhua/femv2/net/HttpHelper;->apkUpdateInfoAsyn(Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void
.end method

.method public static checkApkOurServer()V
    .locals 4

    const-string v0, "apk"

    .line 263
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    .line 265
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 267
    invoke-static {v1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 271
    :cond_0
    new-instance v1, Ljava/io/File;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    const-string v3, "ourServer.ver"

    aput-object v3, v2, v0

    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 273
    new-instance v0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    invoke-direct {v0}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;-><init>()V

    .line 274
    new-instance v2, Lcom/yanhua/femv2/support/Update$3;

    invoke-direct {v2, v1, v0}, Lcom/yanhua/femv2/support/Update$3;-><init>(Ljava/io/File;Lcom/yanhua/femv2/support/UpdateCheckApkInfo;)V

    const-string v0, "http://www.acdpmaster.com/img/ACDP_exe/version/android.txt"

    invoke-static {v0, v2}, Lcom/yanhua/femv2/net/HttpHelper;->downloadFile(Ljava/lang/String;Lcom/loopj/android/http/FileAsyncHttpResponseHandler;)V

    return-void
.end method

.method public static checkRes()V
    .locals 5

    .line 62
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    .line 63
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/yanhua/femv2/utils/Util;->getVersionKey(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/yanhua/femv2/support/Update;->versionKey:Ljava/lang/String;

    .line 64
    sget-object v1, Lcom/yanhua/femv2/support/Update;->versionKey:Ljava/lang/String;

    invoke-static {v1}, Lcom/yanhua/femv2/utils/Util;->getVersion(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    .line 69
    sget-object v0, Lcom/yanhua/femv2/support/Update;->TAG:Ljava/lang/String;

    const-string v1, "\u5f53\u524d\u7248\u672c\u4e3a\u7a7a"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    new-instance v0, Lcom/yanhua/femv2/support/UpdateCheckResInfo;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/support/UpdateCheckResInfo;-><init>(I)V

    const/4 v1, -0x1

    .line 71
    iput v1, v0, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->errorNumber:I

    .line 72
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void

    .line 75
    :cond_0
    new-instance v2, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v2}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v3, "WebVersion"

    .line 76
    invoke-virtual {v2, v3, v1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "zip"

    .line 77
    invoke-virtual {v2, v1, v1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    invoke-static {v0}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerUpdateResLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "lang"

    .line 79
    invoke-virtual {v2, v1, v0}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, ""

    const-string v3, "deviceId"

    .line 80
    invoke-virtual {v2, v3, v1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "deviceName"

    .line 81
    invoke-virtual {v2, v3, v1}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "appVersion"

    const-string v3, "3.0.106"

    .line 82
    invoke-virtual {v2, v1, v3}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "appType"

    const-string v3, "android"

    .line 83
    invoke-virtual {v2, v1, v3}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    const-class v1, Lcom/yanhua/femv2/support/Update;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "urlLang:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getHttpServerChkUpdateResUrl()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcom/yanhua/femv2/support/Update$1;

    invoke-direct {v3, v0}, Lcom/yanhua/femv2/support/Update$1;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v2, v3}, Lcom/yanhua/femv2/net/HttpHelper;->getReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void
.end method

.method private static downloadResFile(Lcom/yanhua/femv2/support/UpdateDownloadResInfo;Ljava/util/List;ILjava/lang/String;)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/yanhua/femv2/support/UpdateDownloadResInfo;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;",
            ">;I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object v8, p0

    move v0, p2

    move-object/from16 v7, p3

    const-string v1, "temp"

    const-string v2, "end_zip_flag"

    const/4 v9, -0x1

    const/4 v10, 0x2

    .line 603
    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x0

    if-le v3, v0, :cond_2

    .line 604
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;

    new-array v2, v10, [Ljava/lang/String;

    .line 605
    invoke-static {v1}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    iget-object v3, v5, Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;->path:Ljava/lang/String;

    .line 606
    invoke-static {v3}, Lcom/yanhua/femv2/utils/FileUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x1

    aput-object v3, v2, v6

    .line 605
    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setLoadingFile(Ljava/lang/String;)V

    .line 607
    iget-object v2, v5, Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;->appType:Ljava/lang/String;

    const-string v3, "android"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "3.0.106"

    .line 608
    iget-object v3, v5, Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;->appVersion:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/yanhua/femv2/utils/Util;->compareVersion(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_0

    new-array v2, v10, [Ljava/lang/String;

    aput-object v7, v2, v4

    .line 610
    iget-object v3, v5, Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;->path:Ljava/lang/String;

    aput-object v3, v2, v6

    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-array v2, v10, [Ljava/lang/String;

    .line 611
    invoke-static {v1}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v4

    .line 612
    invoke-virtual {p0}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->getLoadingFile()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v6

    .line 611
    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 613
    new-instance v12, Lcom/yanhua/femv2/support/Update$8;

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v1, v12

    move-object v3, p0

    move v4, p2

    move-object v6, p1

    move-object/from16 v7, p3

    invoke-direct/range {v1 .. v7}, Lcom/yanhua/femv2/support/Update$8;-><init>(Ljava/io/File;Lcom/yanhua/femv2/support/UpdateDownloadResInfo;ILcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;Ljava/util/List;Ljava/lang/String;)V

    invoke-static {v11, v12}, Lcom/yanhua/femv2/net/HttpHelper;->downloadFile(Ljava/lang/String;Lcom/loopj/android/http/FileAsyncHttpResponseHandler;)V

    goto/16 :goto_0

    .line 701
    :cond_0
    invoke-virtual {p0, v10}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setStatus(I)V

    .line 702
    invoke-virtual {p0, v9}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setErrorNumber(I)V

    const-string v0, "needUpdateApp"

    .line 703
    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setErrorMessage(Ljava/lang/String;)V

    .line 704
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 707
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5347\u7ea7\u8d44\u6e90\u6709\u9519\u8bef\uff0candroid\u8bf7\u6c42\u8fd4\u56de\u542b\u6709iOS\u8d44\u6e90(\u5df2\u8df3\u8fc7)\uff0c\u4ee5\u4e0b\u662f\u9519\u8bef\u5305\u4fe1\u606f\uff1a\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 708
    invoke-virtual {v5}, Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 707
    invoke-static {v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;)V

    add-int/2addr v0, v6

    move-object v1, p1

    .line 709
    invoke-static {p0, p1, v0, v7}, Lcom/yanhua/femv2/support/Update;->downloadResFile(Lcom/yanhua/femv2/support/UpdateDownloadResInfo;Ljava/util/List;ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 713
    :cond_2
    :try_start_1
    sget-object v0, Lcom/yanhua/femv2/support/Update;->zipQueue:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/LinkedBlockingQueue;->put(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 724
    :try_start_2
    invoke-virtual {p0, v4}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setStatus(I)V

    .line 725
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto :goto_0

    :catch_0
    move-exception v0

    .line 717
    sget-object v1, Lcom/yanhua/femv2/support/Update;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u6dfb\u52a0\u89e3\u538b\u5931\u8d25\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 718
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 719
    invoke-virtual {p0, v9}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setErrorNumber(I)V

    .line 720
    invoke-virtual {p0, v10}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setStatus(I)V

    .line 721
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    return-void

    :catch_1
    move-exception v0

    .line 728
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 729
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u66f4\u65b0\u8d44\u6e90\u5f02\u5e38\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;)V

    .line 730
    invoke-virtual {p0, v9}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setErrorNumber(I)V

    .line 731
    invoke-virtual {p0, v10}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setStatus(I)V

    .line 732
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private static localBinFilePath2ServerPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 581
    invoke-static {p0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 584
    :cond_0
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 585
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 586
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    const-string v4, "000\\d"

    .line 587
    invoke-static {v4}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v4

    .line 588
    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->matches()Z

    move-result v4

    if-nez v4, :cond_1

    .line 589
    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 590
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 593
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v1, 0x1

    if-le p0, v1, :cond_3

    .line 594
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 595
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static unzipFiles(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 740
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/support/Update$9;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/support/Update$9;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static updateApk(Lcom/yanhua/femv2/support/UpdateCheckApkInfo;)V
    .locals 7

    .line 325
    new-instance v0, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "apk"

    .line 326
    invoke-static {v2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v1, v4

    const/4 v3, 0x1

    new-array v5, v3, [Ljava/lang/Object;

    .line 327
    invoke-virtual {p0}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->getBuildVersion()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v4

    const-string v4, "acdp_%s.apk"

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v3

    .line 326
    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x10

    invoke-direct {v0, v3, v1}, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;-><init>(ILjava/lang/String;)V

    .line 328
    invoke-static {v2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    .line 329
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;->getSaveApkFilePath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 330
    invoke-virtual {p0}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->getDownloadUrl()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Lcom/yanhua/femv2/support/Update$4;

    invoke-direct {v2, v1, v0}, Lcom/yanhua/femv2/support/Update$4;-><init>(Ljava/io/File;Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;)V

    invoke-static {p0, v2}, Lcom/yanhua/femv2/net/HttpHelper;->downloadApkFile(Ljava/lang/String;Lcom/loopj/android/http/FileAsyncHttpResponseHandler;)V

    return-void
.end method

.method public static updateApkOurServer(Lcom/yanhua/femv2/support/UpdateCheckApkInfo;)V
    .locals 7

    .line 364
    new-instance v0, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "apk"

    .line 365
    invoke-static {v2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v1, v4

    const/4 v3, 0x1

    new-array v5, v3, [Ljava/lang/Object;

    .line 366
    invoke-virtual {p0}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->getBuildVersion()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v4

    const-string v4, "acdp_%s.apk"

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v3

    .line 365
    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x10

    invoke-direct {v0, v3, v1}, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;-><init>(ILjava/lang/String;)V

    .line 367
    invoke-static {v2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    .line 368
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;->getSaveApkFilePath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 369
    invoke-virtual {p0}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->getDownloadUrl()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Lcom/yanhua/femv2/support/Update$5;

    invoke-direct {v2, v1, v0}, Lcom/yanhua/femv2/support/Update$5;-><init>(Ljava/io/File;Lcom/yanhua/femv2/support/UpdateDownloadApkInfo;)V

    invoke-static {p0, v2}, Lcom/yanhua/femv2/net/HttpHelper;->downloadApkFile(Ljava/lang/String;Lcom/loopj/android/http/FileAsyncHttpResponseHandler;)V

    return-void
.end method

.method public static updateRes(Lcom/yanhua/femv2/support/UpdateCheckResInfo;)V
    .locals 4

    .line 402
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getHttpServerUpdateResUrl()Ljava/lang/String;

    move-result-object v0

    .line 403
    new-instance v1, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    invoke-direct {v1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;-><init>()V

    .line 405
    iget-object v2, p0, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->versions:Ljava/util/List;

    new-instance v3, Lcom/yanhua/femv2/support/Update$6;

    invoke-direct {v3}, Lcom/yanhua/femv2/support/Update$6;-><init>()V

    invoke-static {v2, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 411
    iget-object v2, p0, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->versions:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setTotalFileCount(I)V

    .line 412
    invoke-virtual {p0}, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->getUpdateSize()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setTotalSize(J)V

    .line 413
    iget-object p0, p0, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->versions:Ljava/util/List;

    const/4 v2, 0x0

    invoke-static {v1, p0, v2, v0}, Lcom/yanhua/femv2/support/Update;->downloadResFile(Lcom/yanhua/femv2/support/UpdateDownloadResInfo;Ljava/util/List;ILjava/lang/String;)V

    :try_start_0
    const-string p0, "temp"

    .line 422
    invoke-static {p0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "CCDP_Web"

    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/yanhua/femv2/support/Update;->unzipFiles(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 424
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 425
    sget-object v0, Lcom/yanhua/femv2/support/Update;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u521d\u59cb\u5316\u89e3\u538b\u7ebf\u7a0b\u5931\u8d25:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, -0x1

    .line 426
    invoke-virtual {v1, p0}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setErrorNumber(I)V

    const/4 p0, 0x2

    .line 427
    invoke-virtual {v1, p0}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setStatus(I)V

    .line 428
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p0

    invoke-virtual {p0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public static updateRes2(Ljava/util/List;I)V
    .locals 4

    .line 437
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getHttpServerUpdateResUrl()Ljava/lang/String;

    move-result-object v0

    .line 438
    new-instance v1, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;

    invoke-direct {v1}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;-><init>()V

    .line 440
    new-instance v2, Lcom/yanhua/femv2/support/Update$7;

    invoke-direct {v2}, Lcom/yanhua/femv2/support/Update$7;-><init>()V

    invoke-static {p0, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 446
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setTotalFileCount(I)V

    int-to-long v2, p1

    .line 447
    invoke-virtual {v1, v2, v3}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setTotalSize(J)V

    const/4 p1, 0x0

    .line 448
    invoke-static {v1, p0, p1, v0}, Lcom/yanhua/femv2/support/Update;->downloadResFile(Lcom/yanhua/femv2/support/UpdateDownloadResInfo;Ljava/util/List;ILjava/lang/String;)V

    :try_start_0
    const-string p0, "temp"

    .line 457
    invoke-static {p0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "CCDP_Web"

    invoke-static {p1}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/yanhua/femv2/support/Update;->unzipFiles(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 459
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 460
    sget-object p1, Lcom/yanhua/femv2/support/Update;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u521d\u59cb\u5316\u89e3\u538b\u7ebf\u7a0b\u5931\u8d25:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, -0x1

    .line 461
    invoke-virtual {v1, p0}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setErrorNumber(I)V

    const/4 p0, 0x2

    .line 462
    invoke-virtual {v1, p0}, Lcom/yanhua/femv2/support/UpdateDownloadResInfo;->setStatus(I)V

    .line 463
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p0

    invoke-virtual {p0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public static updateRes3(IILjava/lang/String;)Z
    .locals 19

    move-object/from16 v0, p2

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "update"

    .line 523
    invoke-static {v3}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const/4 v3, 0x1

    aput-object v0, v2, v3

    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-array v5, v1, [Ljava/lang/String;

    .line 524
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getFullResBasePath()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v4

    aput-object v0, v5, v3

    invoke-static {v5}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    add-int/lit8 v6, p0, 0x1

    move v7, v6

    move/from16 v6, p1

    :goto_0
    if-gt v7, v6, :cond_6

    .line 526
    sget-object v8, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    new-array v9, v3, [Ljava/lang/Object;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v9, v4

    const-string v10, "%d.txt"

    invoke-static {v8, v10, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    .line 527
    invoke-static {v0, v8}, Lcom/yanhua/femv2/net/ServerConf;->getUpdateStmtPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-array v10, v1, [Ljava/lang/String;

    aput-object v2, v10, v4

    aput-object v8, v10, v3

    .line 528
    invoke-static {v10}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 531
    :goto_1
    invoke-static {v9, v8}, Lcom/yanhua/femv2/net/HttpHelper;->downloadFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_0

    goto :goto_1

    .line 533
    :cond_0
    invoke-static {v8}, Lcom/yanhua/femv2/utils/FileUtils;->readTxtFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_5

    const-string v9, "\r\n"

    .line 535
    invoke-virtual {v8, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    .line 536
    array-length v10, v8

    if-lez v10, :cond_4

    new-array v10, v1, [Ljava/lang/String;

    aput-object v2, v10, v4

    .line 539
    invoke-static {v7}, Lcom/yanhua/femv2/utils/Util;->getUpdateResVerFolderName(I)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v10, v3

    .line 538
    invoke-static {v10}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 540
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v10, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 541
    invoke-static {v10}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    .line 543
    array-length v11, v8

    const/4 v12, 0x0

    :goto_2
    if-ge v12, v11, :cond_4

    aget-object v13, v8, v12

    .line 544
    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_3

    new-array v14, v1, [Ljava/lang/String;

    aput-object v10, v14, v4

    aput-object v13, v14, v3

    .line 545
    invoke-static {v14}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    new-array v15, v1, [Ljava/lang/String;

    aput-object v5, v15, v4

    aput-object v13, v15, v3

    .line 546
    invoke-static {v15}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 548
    :goto_3
    invoke-static {v15, v14}, Lcom/yanhua/femv2/net/HttpHelper;->downloadFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v16

    if-nez v16, :cond_1

    goto :goto_3

    :cond_1
    const-string v15, "firmware/update.txt"

    .line 550
    invoke-virtual {v13, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_3

    .line 551
    invoke-static {v14}, Lcom/yanhua/femv2/utils/FileUtils;->readTxtFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_3

    .line 553
    invoke-virtual {v13, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    new-array v14, v1, [Ljava/lang/String;

    aput-object v10, v14, v4

    const-string v15, "fw_bin"

    aput-object v15, v14, v3

    .line 554
    invoke-static {v14}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 555
    array-length v15, v13

    const/4 v3, 0x0

    :goto_4
    if-ge v3, v15, :cond_3

    aget-object v17, v13, v3

    .line 557
    invoke-static/range {v17 .. v17}, Lcom/yanhua/femv2/support/Update;->localBinFilePath2ServerPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 556
    invoke-static/range {v18 .. v18}, Lcom/yanhua/femv2/net/ServerConf;->getDownloadBinPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v18, v5

    new-array v5, v1, [Ljava/lang/String;

    aput-object v14, v5, v4

    const/16 v16, 0x1

    aput-object v17, v5, v16

    .line 558
    invoke-static {v5}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 559
    :goto_5
    invoke-static {v0, v5}, Lcom/yanhua/femv2/net/HttpHelper;->downloadFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v17

    if-nez v17, :cond_2

    goto :goto_5

    :cond_2
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p2

    move-object/from16 v5, v18

    goto :goto_4

    :cond_3
    move-object/from16 v18, v5

    add-int/lit8 v12, v12, 0x1

    move-object/from16 v0, p2

    move-object/from16 v5, v18

    const/4 v3, 0x1

    goto :goto_2

    :cond_4
    move-object/from16 v18, v5

    new-array v0, v1, [Ljava/lang/String;

    aput-object v2, v0, v4

    const-string v3, "ver_down.txt"

    const/4 v5, 0x1

    aput-object v3, v0, v5

    .line 567
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 569
    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 567
    invoke-static {v0, v3}, Lcom/yanhua/femv2/utils/FileUtils;->writeFile(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_6

    :cond_5
    move-object/from16 v18, v5

    const/4 v5, 0x1

    :goto_6
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, p2

    move-object/from16 v5, v18

    const/4 v3, 0x1

    goto/16 :goto_0

    :cond_6
    const/4 v5, 0x1

    return v5
.end method

.method public static updateRes4(IILjava/lang/String;)Z
    .locals 10

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "CCDP_Web"

    .line 481
    invoke-static {v2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object p2, v1, v2

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-array v4, v0, [Ljava/lang/String;

    const-string v5, "update"

    .line 482
    invoke-static {v5}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v4, v3

    aput-object p2, v4, v2

    invoke-static {v4}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-array v5, v0, [Ljava/lang/String;

    .line 484
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getFullResBasePath()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v3

    aput-object p2, v5, v2

    invoke-static {v5}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    add-int/2addr p0, v2

    :goto_0
    if-gt p0, p1, :cond_4

    .line 486
    sget-object v5, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    new-array v6, v2, [Ljava/lang/Object;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v3

    const-string v7, "%d.txt"

    invoke-static {v5, v7, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 487
    invoke-static {p2, v5}, Lcom/yanhua/femv2/net/ServerConf;->getUpdateStmtPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-array v7, v0, [Ljava/lang/String;

    aput-object v4, v7, v3

    aput-object v5, v7, v2

    .line 488
    invoke-static {v7}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 490
    :goto_1
    invoke-static {v6, v5}, Lcom/yanhua/femv2/net/HttpHelper;->downloadFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    goto :goto_1

    .line 492
    :cond_0
    invoke-static {v5}, Lcom/yanhua/femv2/utils/FileUtils;->readTxtFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_3

    const-string v6, "\r\n"

    .line 494
    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 495
    array-length v6, v5

    if-lez v6, :cond_2

    .line 496
    array-length v6, v5

    const/4 v7, 0x0

    :goto_2
    if-ge v7, v6, :cond_2

    aget-object v8, v5, v7

    .line 497
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_1

    new-array v9, v0, [Ljava/lang/String;

    aput-object v1, v9, v3

    aput-object v8, v9, v2

    .line 498
    invoke-static {v9}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 499
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 500
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_1

    .line 501
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_2
    new-array v5, v0, [Ljava/lang/String;

    aput-object v4, v5, v3

    const-string v6, "ver_down.txt"

    aput-object v6, v5, v2

    .line 507
    invoke-static {v5}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 509
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    .line 507
    invoke-static {v5, v6}, Lcom/yanhua/femv2/utils/FileUtils;->writeFile(Ljava/lang/String;Ljava/lang/String;)Z

    new-array v5, v0, [Ljava/lang/String;

    aput-object v1, v5, v3

    const-string v6, "version.txt"

    aput-object v6, v5, v2

    .line 510
    invoke-static {v5}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 512
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    .line 510
    invoke-static {v5, v6}, Lcom/yanhua/femv2/utils/FileUtils;->writeFile(Ljava/lang/String;Ljava/lang/String;)Z

    :cond_3
    add-int/lit8 p0, p0, 0x1

    goto/16 :goto_0

    :cond_4
    return v2
.end method


# virtual methods
.method public error(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const/4 p1, 0x1

    .line 783
    sput-boolean p1, Lcom/yanhua/femv2/support/Update;->isErrOccur:Z

    .line 784
    sget-object p1, Lcom/yanhua/femv2/support/Update;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u89e3\u538b\u6587\u4ef6\u5931\u8d25\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public status(IIILjava/lang/String;)V
    .locals 0

    return-void
.end method

.method public success(Ljava/lang/String;)V
    .locals 4

    const/4 v0, 0x0

    .line 789
    sput-boolean v0, Lcom/yanhua/femv2/support/Update;->isErrOccur:Z

    .line 790
    sget-object v0, Lcom/yanhua/femv2/support/Update;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u89e3\u538b\u6587\u4ef6\u6210\u529f\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 792
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->getFileNameWithoutExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 793
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object v0

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    sget-object v1, Lcom/yanhua/femv2/support/Update;->versionKey:Ljava/lang/String;

    const-string v2, "1.0"

    .line 794
    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 795
    sget-object v1, Lcom/yanhua/femv2/support/Update;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u65e7\u7248\u672c\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 797
    sget-object v0, Lcom/yanhua/femv2/support/Update;->versionKey:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/yanhua/femv2/utils/Util;->setVersion(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
