.class public Lcom/yanhua/femv2/support/InitResource;
.super Ljava/lang/Object;
.source "InitResource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/support/InitResource$Callback;,
        Lcom/yanhua/femv2/support/InitResource$Args;
    }
.end annotation


# static fields
.field private static isErrOccur:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$200()Z
    .locals 1

    .line 27
    sget-boolean v0, Lcom/yanhua/femv2/support/InitResource;->isErrOccur:Z

    return v0
.end method

.method static synthetic access$202(Z)Z
    .locals 0

    .line 27
    sput-boolean p0, Lcom/yanhua/femv2/support/InitResource;->isErrOccur:Z

    return p0
.end method

.method static synthetic access$400(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;Ljava/lang/String;)V
    .locals 0

    .line 27
    invoke-static {p0, p1, p2}, Lcom/yanhua/femv2/support/InitResource;->unzipErr(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;)V
    .locals 0

    .line 27
    invoke-static {p0, p1}, Lcom/yanhua/femv2/support/InitResource;->unzipSuccess(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;)V

    return-void
.end method

.method static synthetic access$600(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;IIILjava/lang/String;)V
    .locals 0

    .line 27
    invoke-static/range {p0 .. p5}, Lcom/yanhua/femv2/support/InitResource;->unzipStatus(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;IIILjava/lang/String;)V

    return-void
.end method

.method public static getFetchUrl()Ljava/lang/String;
    .locals 1

    .line 30
    invoke-static {}, Lcom/yanhua/femv2/support/InitResource$Args;->access$000()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getUnzipInputDir()Ljava/lang/String;
    .locals 1

    .line 243
    invoke-static {}, Lcom/yanhua/femv2/support/InitResource$Args;->access$100()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getVersion()Ljava/lang/String;
    .locals 8

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "CCDP_Web"

    .line 190
    invoke-static {v1}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 191
    invoke-static {}, Lcom/yanhua/femv2/support/InitResource$Args;->access$700()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const/4 v1, 0x2

    const-string v4, "ZipAll.ver"

    aput-object v4, v0, v1

    .line 190
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 192
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->readTxtFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 193
    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    const/4 v4, 0x0

    if-eqz v1, :cond_0

    return-object v4

    .line 200
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    .line 201
    array-length v1, v0

    new-array v1, v1, [B

    const/4 v5, 0x0

    .line 203
    :goto_0
    array-length v6, v0

    if-ge v2, v6, :cond_3

    .line 204
    aget-byte v6, v0, v2

    const/16 v7, 0x2e

    if-eq v6, v7, :cond_1

    aget-byte v6, v0, v2

    const/16 v7, 0x30

    if-lt v6, v7, :cond_2

    aget-byte v6, v0, v2

    const/16 v7, 0x39

    if-le v6, v7, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v6, v5, 0x1

    .line 206
    aget-byte v7, v0, v2

    aput-byte v7, v1, v5

    move v5, v6

    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    if-ge v5, v3, :cond_4

    return-object v4

    .line 211
    :cond_4
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 214
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-object v4
.end method

.method public static initResGo(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;)V
    .locals 5

    .line 38
    const-class v0, Lcom/yanhua/femv2/support/InitResource;

    const/4 v1, 0x0

    sput-boolean v1, Lcom/yanhua/femv2/support/InitResource;->isErrOccur:Z

    .line 40
    :try_start_0
    invoke-static {}, Lcom/yanhua/femv2/support/InitResource$Args;->access$000()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/yanhua/femv2/support/InitResource$1;

    new-instance v3, Ljava/io/File;

    .line 41
    invoke-static {}, Lcom/yanhua/femv2/support/InitResource$Args;->access$100()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3, p1, p0}, Lcom/yanhua/femv2/support/InitResource$1;-><init>(Ljava/io/File;Lcom/yanhua/femv2/support/InitResource$Callback;Landroid/content/Context;)V

    .line 40
    invoke-static {v1, v2}, Lcom/yanhua/femv2/net/HttpHelper;->downloadApkFile(Ljava/lang/String;Lcom/loopj/android/http/FileAsyncHttpResponseHandler;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 105
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "initResGo()------>>>"

    invoke-static {p1, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    .line 107
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    const-string v1, "initResGo: \u5f02\u5e38\u4fe1\u606f:"

    invoke-static {p1, v1, p0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "initResGo()<<<------"

    invoke-static {p0, p1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static refreshFetchUrl()V
    .locals 0

    .line 34
    invoke-static {}, Lcom/yanhua/femv2/support/InitResource$Args;->refreshArgs()V

    return-void
.end method

.method public static setInputPath(Ljava/lang/String;)V
    .locals 0

    .line 237
    invoke-static {p0}, Lcom/yanhua/femv2/support/InitResource$Args;->access$102(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public static setOutputPath(Ljava/lang/String;)V
    .locals 0

    .line 240
    invoke-static {p0}, Lcom/yanhua/femv2/support/InitResource$Args;->access$302(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method private static unzipErr(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;Ljava/lang/String;)V
    .locals 1

    .line 155
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 156
    check-cast p0, Landroid/app/Activity;

    new-instance v0, Lcom/yanhua/femv2/support/InitResource$3;

    invoke-direct {v0, p1, p2}, Lcom/yanhua/femv2/support/InitResource$3;-><init>(Lcom/yanhua/femv2/support/InitResource$Callback;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 163
    :cond_0
    invoke-interface {p1, p2}, Lcom/yanhua/femv2/support/InitResource$Callback;->error(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static unzipGo(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;)V
    .locals 2

    .line 113
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/support/InitResource$2;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/support/InitResource$2;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static unzipStatus(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;IIILjava/lang/String;)V
    .locals 15

    move-object v0, p0

    .line 179
    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_0

    .line 180
    check-cast v0, Landroid/app/Activity;

    new-instance v7, Lcom/yanhua/femv2/support/InitResource$5;

    move-object v1, v7

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/yanhua/femv2/support/InitResource$5;-><init>(Lcom/yanhua/femv2/support/InitResource$Callback;IIILjava/lang/String;)V

    invoke-virtual {v0, v7}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    const-wide/16 v9, 0x0

    move-object/from16 v8, p1

    move/from16 v11, p2

    move/from16 v12, p3

    move/from16 v13, p4

    move-object/from16 v14, p5

    .line 187
    invoke-interface/range {v8 .. v14}, Lcom/yanhua/femv2/support/InitResource$Callback;->progress(JIIILjava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static unzipSuccess(Landroid/content/Context;Lcom/yanhua/femv2/support/InitResource$Callback;)V
    .locals 1

    .line 166
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 167
    check-cast p0, Landroid/app/Activity;

    new-instance v0, Lcom/yanhua/femv2/support/InitResource$4;

    invoke-direct {v0, p1}, Lcom/yanhua/femv2/support/InitResource$4;-><init>(Lcom/yanhua/femv2/support/InitResource$Callback;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 174
    :cond_0
    invoke-interface {p1}, Lcom/yanhua/femv2/support/InitResource$Callback;->finished()V

    :goto_0
    return-void
.end method
