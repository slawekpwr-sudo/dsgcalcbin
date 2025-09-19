.class public Lcom/yanhua/femv2/net/ServerConf;
.super Ljava/lang/Object;
.source "ServerConf.java"


# static fields
.field private static final ALY_IP:Ljava/lang/String; = "112.124.26.243"

.field public static final AUTH_FILES_PATH:Ljava/lang/String; = "CCDPWebServer/CCDP2Server.aspx"

.field public static final AUTH_INFO_LS_PATH:Ljava/lang/String; = "CCDPWebServer/CCDP2Server.aspx"

.field private static final CCDP2SERVER:Ljava/lang/String; = "CCDP2Server.aspx"

.field public static final CCDP_WEB:Ljava/lang/String; = "CCDP_Web"

.field private static final CHK_UPDATE_RES_ROOT_PATH:Ljava/lang/String; = "CCDPWebServer/GetWebVersion_Old.aspx"

.field public static final DEVFILETMP_LICENSE_PATH:Ljava/lang/String; = "devFileTmp/license/"

.field private static final DEV_IP:Ljava/lang/String; = "192.168.1.37"

.field private static final DOWNLOAD_BIN_PATH:Ljava/lang/String; = "CCDPWebServer/DevFileTmp/"

.field private static final GXTC_IP:Ljava/lang/String; = "180.136.156.186"

.field private static final INIT_ZIP_END_PATH:Ljava/lang/String; = "Zip/0.zip"

.field public static final INIT_ZIP_FILE_NAME:Ljava/lang/String; = "0.zip"

.field private static final RES_BASE_PATH:Ljava/lang/String; = "CCDPWebServer/CCDP_Web"

.field private static final ROOT_PATH:Ljava/lang/String; = "CCDPWebServer/"

.field private static final UPDATE_MIDDLE_RELATION:Ljava/lang/String; = "Version/online"

.field private static final UPDATE_RES_ROOT_PATH:Ljava/lang/String; = "CCDPWebServer/"

.field private static final UPDATE_STMT_FILE:Ljava/lang/String; = "0.txt"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCCDP2server()Ljava/lang/String;
    .locals 2

    .line 139
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getServerBaseUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "CCDP2Server.aspx"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getCCDPServerOnlySubUrl()Ljava/lang/String;
    .locals 1

    const-string v0, "CCDP2Server.aspx"

    return-object v0
.end method

.method private static getConnUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 212
    invoke-static {}, Lcom/yanhua/femv2/utils/SharedDataManager;->crop()Lcom/yanhua/femv2/utils/SharedDataManager;

    move-result-object v0

    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getInstance()Lcom/yanhua/femv2/common/AppContext;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/common/AppContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/utils/SharedDataManager;->getSharedData(Landroid/content/Context;)Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    const/4 v1, 0x1

    const-string v2, "switch_server"

    invoke-virtual {v0, v2, v1}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->get(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "112.124.26.243"

    const-string v2, "8090"

    goto :goto_0

    :cond_0
    const-string v0, "192.168.1.37"

    const-string v2, "8091"

    :goto_0
    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    aput-object v2, v3, v1

    const/4 v0, 0x2

    if-nez p0, :cond_1

    const-string p0, ""

    :cond_1
    aput-object p0, v3, v0

    const-string p0, "http://%s:%s/%s"

    .line 220
    invoke-static {p0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getDownloadBinPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "CCDPWebServer/DevFileTmp/"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    aput-object p0, v0, v1

    .line 147
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/yanhua/femv2/net/ServerConf;->getConnUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getDownloadInitZipUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "CCDPWebServer/CCDP_Web"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    aput-object p0, v0, v1

    const/4 p0, 0x2

    const-string v1, "Zip/0.zip"

    aput-object v1, v0, p0

    const-string p0, "%s/%s/%s"

    .line 84
    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/yanhua/femv2/net/ServerConf;->getConnUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getFullResBasePath()Ljava/lang/String;
    .locals 1

    const-string v0, "CCDPWebServer/CCDP_Web"

    .line 171
    invoke-static {v0}, Lcom/yanhua/femv2/net/ServerConf;->getConnUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getHttpServerChkUpdateResUrl()Ljava/lang/String;
    .locals 1

    const-string v0, "CCDPWebServer/GetWebVersion_Old.aspx"

    .line 111
    invoke-static {v0}, Lcom/yanhua/femv2/net/ServerConf;->getConnUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getHttpServerUpdateResUrl()Ljava/lang/String;
    .locals 1

    const-string v0, "CCDPWebServer/"

    .line 94
    invoke-static {v0}, Lcom/yanhua/femv2/net/ServerConf;->getConnUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getLearningFullUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 193
    const-class v0, Lcom/yanhua/femv2/net/ServerConf;

    :try_start_0
    const-string v1, "%s/article/frontIndex?userId=%s&lang=%s"

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    .line 194
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v4

    invoke-virtual {v4}, Lcom/yanhua/rong_yun_server/RongYunServer;->getRootUrl()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    aput-object p1, v2, v3

    const/4 v3, 0x2

    aput-object p0, v2, v3

    .line 193
    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v1

    .line 196
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 197
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getResFullUrl:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getResFullUrl:language:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", userId:"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getLocalServerRemoteResBasePath(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    .line 174
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getFullResBasePath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    aput-object p0, v0, v1

    const/4 p0, 0x2

    const-string v1, "Diagnosis"

    aput-object v1, v0, p0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getRemoteServerResBasePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    .line 177
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getFullResBasePath()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    aput-object p0, v0, v1

    const/4 p0, 0x2

    aput-object p1, v0, p0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getResFullUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 181
    const-class v0, Lcom/yanhua/femv2/net/ServerConf;

    const/4 v1, 0x3

    :try_start_0
    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getFullResBasePath()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    aput-object p0, v1, v2

    const/4 v2, 0x2

    aput-object p1, v1, v2

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v1

    .line 183
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 184
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getResFullUrl:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    .line 185
    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getResFullUrl:language:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", relationPath:"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getRootPath()Ljava/lang/String;
    .locals 1

    const-string v0, "CCDPWebServer/"

    .line 206
    invoke-static {v0}, Lcom/yanhua/femv2/net/ServerConf;->getConnUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getServerBaseUrl()Ljava/lang/String;
    .locals 1

    const-string v0, "CCDPWebServer/"

    .line 126
    invoke-static {v0}, Lcom/yanhua/femv2/net/ServerConf;->getConnUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getServerHost()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 103
    invoke-static {v0}, Lcom/yanhua/femv2/net/ServerConf;->getConnUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getServerName(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 73
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f030014

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    .line 74
    invoke-static {}, Lcom/yanhua/femv2/utils/AppBuildUtils;->isResAliyunNew()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    aget-object p0, p0, v0

    return-object p0
.end method

.method public static getServerRelativeBaseUrl()Ljava/lang/String;
    .locals 1

    const-string v0, "CCDPWebServer/"

    return-object v0
.end method

.method public static getUpdateStmtPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "CCDPWebServer/CCDP_Web"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    aput-object p0, v0, v1

    const/4 p0, 0x2

    const-string v1, "Version/online"

    aput-object v1, v0, p0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "0.txt"

    :goto_0
    const/4 p0, 0x3

    aput-object p1, v0, p0

    .line 157
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/yanhua/femv2/net/ServerConf;->getConnUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getUpdateStmtPathnew(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "CCDPWebServer/CCDP_Web"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    aput-object p0, v0, v1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "0.txt"

    :goto_0
    const/4 p0, 0x2

    aput-object p1, v0, p0

    .line 162
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/yanhua/femv2/net/ServerConf;->getConnUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getUserLogUploadURL()Ljava/lang/String;
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    .line 119
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getServerBaseUrl()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-string v2, "UserLogUpload.aspx"

    aput-object v2, v0, v1

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
