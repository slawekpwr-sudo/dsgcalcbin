.class public Lcom/yanhua/femv2/common/AppFolderDef;
.super Ljava/lang/Object;
.source "AppFolderDef.java"


# static fields
.field public static final ALIYUN_DIR:Ljava/lang/String; = "aliyun"

.field public static final APK:Ljava/lang/String; = "apk"

.field public static final AT_MATCH:Ljava/lang/String; = "ATmatch"

.field public static final BUSINESS:Ljava/lang/String; = "Business"

.field public static final CACHE:Ljava/lang/String; = "cache"

.field public static final CAMERA:Ljava/lang/String; = "camera"

.field public static final CARTYPE:Ljava/lang/String; = "Business/images/carType/img/"

.field public static final CCDP_WEB:Ljava/lang/String; = "CCDP_Web"

.field public static final CSS:Ljava/lang/String; = "css"

.field public static final DATA_DIR:Ljava/lang/String; = "data"

.field public static final DEVELOPER_DIR:Ljava/lang/String; = "developer"

.field private static final DEV_FILES:Ljava/lang/String; = "DevFiles"

.field public static final DIAGMOSIS:Ljava/lang/String; = "Diagnosis"

.field public static final DOWNLOAD:Ljava/lang/String; = "download"

.field public static final FAQ:Ljava/lang/String; = "FAQ"

.field public static final FIRMWARE:Ljava/lang/String; = "firmware"

.field public static final HEX_DIR:Ljava/lang/String; = "ic"

.field public static final ICPROG:Ljava/lang/String; = "ICProg"

.field public static final IMAGES:Ljava/lang/String; = "images"

.field public static final JS_FILES:Ljava/lang/String; = "js_files"

.field public static final LICENSE:Ljava/lang/String; = "license"

.field public static final LOGIN_INFO:Ljava/lang/String; = "login.dat"

.field public static final LOG_APP_DIR:Ljava/lang/String; = "app_logs"

.field public static final LOG_DIR:Ljava/lang/String; = "logs"

.field public static final LOG_LOCAL_SERVER_DIR:Ljava/lang/String; = "local_server_logs"

.field public static final MINI_ACDP:Ljava/lang/String; = "Mini-Acdp"

.field public static final MINI_ACDP2:Ljava/lang/String; = "ACDP-II"

.field private static final MIN_BLOCK_SIZE:I = 0x40000000

.field public static final RES_DIR:Ljava/lang/String; = "CCDP_Web"

.field public static final RES_VER_DESC_FILE_NAME:Ljava/lang/String; = "version.txt"

.field public static final RES_VER_DOWN_FILE_NAME:Ljava/lang/String; = "ver_down.txt"

.field public static final ROOT_DIR:Ljava/lang/String; = "yanhua_acdp"

.field public static final SETTING:Ljava/lang/String; = "setting"

.field private static final TAG:Ljava/lang/String;

.field public static final TEMP:Ljava/lang/String; = "temp"

.field public static final UPDATE:Ljava/lang/String; = "update"

.field public static final UPLOAD:Ljava/lang/String; = "upload"

.field public static final USER_DIR_LIST:Ljava/lang/String; = "ftpPath.json"

.field public static final USING:Ljava/lang/String; = ".using"

.field public static final ZIP:Ljava/lang/String; = "Zip"

.field public static final ZONE:Ljava/lang/String; = "zone"

.field public static storagePath:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 18
    const-class v0, Lcom/yanhua/femv2/common/AppFolderDef;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/common/AppFolderDef;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static checkDirForExist()Z
    .locals 2

    .line 175
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    const-string v0, ".using"

    .line 176
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    const-string v0, "CCDP_Web"

    .line 177
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    const-string v0, "logs"

    .line 178
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    const-string v0, "app_logs"

    .line 179
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    const-string v0, "local_server_logs"

    .line 180
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    const-string v0, "ic"

    .line 181
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    const-string v0, "data"

    .line 182
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    const-string v0, "license"

    .line 183
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    const-string v0, "temp"

    .line 184
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    const-string v0, "download"

    .line 185
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    const-string v0, "upload"

    .line 186
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    const-string v0, "js_files"

    .line 187
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    const-string v0, "camera"

    .line 188
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    const-string v0, "cache"

    .line 189
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    .line 191
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    return v0
.end method

.method private static getLang()Ljava/lang/String;
    .locals 1

    .line 195
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/LanguageUtil;->getServerInitZipLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 16

    move-object/from16 v0, p0

    .line 107
    sget-object v1, Lcom/yanhua/femv2/common/AppFolderDef;->storagePath:Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    :cond_0
    const/4 v3, 0x3

    new-array v4, v3, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    const-string v1, "yanhua_acdp"

    const/4 v6, 0x1

    aput-object v1, v4, v6

    .line 111
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getServerPath()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x2

    aput-object v7, v4, v8

    invoke-static {v6, v6, v4}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath(ZZ[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 112
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->hashCode()I

    move-result v9

    const-string v10, "logs"

    const-string v11, "data"

    const/4 v12, 0x6

    const-string v13, "DevFiles"

    const/4 v14, 0x4

    const/4 v15, 0x5

    const-string v7, "CCDP_Web"

    const-string v2, ".using"

    sparse-switch v9, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v1, "local_server_logs"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x8

    goto/16 :goto_1

    :sswitch_1
    const-string v1, "js_files"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x12

    goto/16 :goto_1

    :sswitch_2
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    goto/16 :goto_1

    :sswitch_3
    const-string v1, "download"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x10

    goto/16 :goto_1

    :sswitch_4
    const-string v1, "app_logs"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x7

    goto/16 :goto_1

    :sswitch_5
    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0xa

    goto/16 :goto_1

    :sswitch_6
    const-string v1, "license"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0xe

    goto/16 :goto_1

    :sswitch_7
    const-string v1, "cache"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x15

    goto/16 :goto_1

    :sswitch_8
    const-string v1, "ATmatch"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x4

    goto/16 :goto_1

    :sswitch_9
    const-string v1, "zone"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x16

    goto/16 :goto_1

    :sswitch_a
    const-string v1, "temp"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0xf

    goto/16 :goto_1

    :sswitch_b
    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x2

    goto/16 :goto_1

    :sswitch_c
    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x5

    goto/16 :goto_1

    :sswitch_d
    const-string v1, "apk"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x14

    goto/16 :goto_1

    :sswitch_e
    const-string v1, "ic"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x3

    goto :goto_1

    :sswitch_f
    const-string v1, "ACDP-II"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0xd

    goto :goto_1

    :sswitch_10
    const-string v1, "upload"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x11

    goto :goto_1

    :sswitch_11
    const-string v1, "update"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x17

    goto :goto_1

    :sswitch_12
    const-string v1, "Diagnosis"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x9

    goto :goto_1

    :sswitch_13
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    :sswitch_14
    const-string v1, "camera"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0x13

    goto :goto_1

    :sswitch_15
    const-string v1, "Mini-Acdp"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0xc

    goto :goto_1

    :sswitch_16
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x6

    goto :goto_1

    :sswitch_17
    const-string v1, "ICProg"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v1, 0xb

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, -0x1

    :goto_1
    packed-switch v1, :pswitch_data_0

    const/4 v0, 0x0

    return-object v0

    :pswitch_0
    new-array v1, v3, [Ljava/lang/String;

    aput-object v4, v1, v5

    aput-object v11, v1, v6

    aput-object v0, v1, v8

    .line 144
    invoke-static {v6, v6, v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath(ZZ[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_1
    new-array v1, v12, [Ljava/lang/String;

    aput-object v4, v1, v5

    aput-object v2, v1, v6

    aput-object v7, v1, v8

    .line 133
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getLang()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    aput-object v13, v1, v14

    aput-object v0, v1, v15

    invoke-static {v6, v6, v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath(ZZ[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_2
    new-array v1, v12, [Ljava/lang/String;

    aput-object v4, v1, v5

    aput-object v2, v1, v6

    aput-object v7, v1, v8

    .line 131
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getLang()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    aput-object v13, v1, v14

    aput-object v0, v1, v15

    invoke-static {v6, v6, v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath(ZZ[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_3
    new-array v1, v15, [Ljava/lang/String;

    aput-object v4, v1, v5

    aput-object v2, v1, v6

    aput-object v7, v1, v8

    .line 129
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getLang()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v3

    aput-object v0, v1, v14

    invoke-static {v6, v6, v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath(ZZ[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_4
    new-array v1, v3, [Ljava/lang/String;

    aput-object v4, v1, v5

    aput-object v10, v1, v6

    aput-object v0, v1, v8

    .line 125
    invoke-static {v6, v6, v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath(ZZ[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_5
    new-array v1, v3, [Ljava/lang/String;

    aput-object v4, v1, v5

    aput-object v2, v1, v6

    aput-object v0, v1, v8

    .line 122
    invoke-static {v6, v6, v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath(ZZ[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_6
    new-array v1, v8, [Ljava/lang/String;

    aput-object v4, v1, v5

    aput-object v0, v1, v6

    .line 120
    invoke-static {v6, v6, v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath(ZZ[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_7
    return-object v4

    :sswitch_data_0
    .sparse-switch
        -0x7f97fc6c -> :sswitch_17
        -0x7f325a9f -> :sswitch_16
        -0x5b5bb81c -> :sswitch_15
        -0x51863cdb -> :sswitch_14
        -0x4f0a3f01 -> :sswitch_13
        -0x4135352f -> :sswitch_12
        -0x31ffc737 -> :sswitch_11
        -0x31fbf1ff -> :sswitch_10
        -0x1b52f4e1 -> :sswitch_f
        0xd1a -> :sswitch_e
        0x17a1c -> :sswitch_d
        0x2eefaa -> :sswitch_c
        0x32c5af -> :sswitch_b
        0x3643d4 -> :sswitch_a
        0x3923ac -> :sswitch_9
        0x3f9f972 -> :sswitch_8
        0x5a0af82 -> :sswitch_7
        0x9f08441 -> :sswitch_6
        0x440cef82 -> :sswitch_5
        0x4598310d -> :sswitch_4
        0x551ac888 -> :sswitch_3
        0x55258916 -> :sswitch_2
        0x6e945001 -> :sswitch_1
        0x77c4d657 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static getRootDir()Ljava/lang/String;
    .locals 1

    const-string v0, "yanhua_acdp"

    .line 99
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getServerPath()Ljava/lang/String;
    .locals 3

    .line 153
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object v0

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/common/AppContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    const-string v1, "switch_server"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "aliyun"

    return-object v0

    :cond_0
    const-string v0, "developer"

    return-object v0
.end method

.method public static init()Z
    .locals 4

    const/4 v0, 0x0

    .line 160
    invoke-static {v0}, Lcom/yanhua/femv2/utils/ToolsStorage;->getClassStorageDirectory(Z)Lcom/yanhua/femv2/utils/ToolsStorage;

    move-result-object v1

    const-wide/32 v2, 0x40000000

    .line 161
    invoke-virtual {v1, v2, v3}, Lcom/yanhua/femv2/utils/ToolsStorage;->setMinBlockSize(J)V

    .line 162
    invoke-virtual {v1}, Lcom/yanhua/femv2/utils/ToolsStorage;->hasAvailableDirectory()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 164
    invoke-virtual {v1}, Lcom/yanhua/femv2/utils/ToolsStorage;->getStorageDir()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/common/AppFolderDef;->storagePath:Ljava/lang/String;

    .line 166
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->checkDirForExist()Z

    move-result v0

    return v0

    .line 168
    :cond_0
    const-class v2, Lcom/yanhua/femv2/common/AppFolderDef;

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    .line 169
    invoke-virtual {v1}, Lcom/yanhua/femv2/utils/ToolsStorage;->getLastErrorString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "init()"

    .line 168
    invoke-static {v2, v3, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method
