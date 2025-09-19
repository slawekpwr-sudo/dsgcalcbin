.class public Lcom/yanhua/femv2/support/DevAuthFileManager;
.super Ljava/lang/Object;
.source "DevAuthFileManager.java"


# static fields
.field public static final DEV_AUTH_LS_INFO_FILE_NAME:Ljava/lang/String; = "dev_auth_ls.inf"

.field private static final FILE_PATH_ROOT:Ljava/lang/String;

.field private static daiLs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "license"

    .line 36
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/support/DevAuthFileManager;->FILE_PATH_ROOT:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 32
    sget-object v0, Lcom/yanhua/femv2/support/DevAuthFileManager;->FILE_PATH_ROOT:Ljava/lang/String;

    return-object v0
.end method

.method private static checkDir(Ljava/lang/String;)V
    .locals 3

    .line 226
    sget-object v0, Lcom/yanhua/femv2/support/DevAuthFileManager;->FILE_PATH_ROOT:Ljava/lang/String;

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    .line 227
    sget-object v1, Lcom/yanhua/femv2/support/DevAuthFileManager;->FILE_PATH_ROOT:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    aput-object p0, v0, v1

    sget-object p0, Ljava/io/File;->separator:Ljava/lang/String;

    const/4 v1, 0x2

    aput-object p0, v0, v1

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    return-void
.end method

.method public static delete(Ljava/lang/String;)V
    .locals 1

    .line 129
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 132
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/yanhua/femv2/support/DevAuthFileManager;->deleteFile(Ljava/io/File;)V

    return-void
.end method

.method public static deleteAuthFile()V
    .locals 2

    .line 107
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/support/DevAuthFileManager$1;

    invoke-direct {v1}, Lcom/yanhua/femv2/support/DevAuthFileManager$1;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static deleteFile(Ljava/io/File;)V
    .locals 6

    if-eqz p0, :cond_4

    .line 137
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 140
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 141
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, v0, v2

    .line 142
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 143
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, ".lic"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 144
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    goto :goto_1

    .line 146
    :cond_1
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 147
    invoke-static {v3}, Lcom/yanhua/femv2/support/DevAuthFileManager;->deleteFile(Ljava/io/File;)V

    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 152
    :cond_3
    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_4
    :goto_2
    return-void
.end method

.method public static doManageAuto(Ljava/lang/String;)Z
    .locals 8

    .line 39
    invoke-static {p0}, Lcom/yanhua/femv2/support/DevAuthFileManager;->checkDir(Ljava/lang/String;)V

    .line 40
    invoke-static {p0}, Lcom/yanhua/femv2/net/HttpHelper;->getDevAuthInfoList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/support/DevAuthFileManager;->daiLs:Ljava/util/List;

    .line 41
    sget-object v0, Lcom/yanhua/femv2/support/DevAuthFileManager;->daiLs:Ljava/util/List;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 43
    :cond_0
    invoke-static {p0}, Lcom/yanhua/femv2/net/HttpHelper;->getDevAuthFileLoadInfo(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    const/4 v2, 0x0

    .line 47
    :goto_0
    :try_start_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_4

    .line 48
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/json/JSONObject;

    const-string v5, "path"

    .line 49
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 52
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 57
    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v5

    add-int/2addr v5, v4

    invoke-virtual {v3, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    const-string v5, "."

    .line 58
    invoke-virtual {v3, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 59
    sget-object v5, Lcom/yanhua/femv2/support/DevAuthFileManager;->daiLs:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;

    .line 60
    invoke-virtual {v6}, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->getFuncId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 61
    invoke-virtual {v6, v4}, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;->setStatus(I)V

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 69
    :cond_4
    new-instance v0, Lcom/yanhua/femv2/device/mode/DeviceAuthInfoList;

    sget-object v2, Lcom/yanhua/femv2/support/DevAuthFileManager;->daiLs:Ljava/util/List;

    invoke-direct {v0, v2}, Lcom/yanhua/femv2/device/mode/DeviceAuthInfoList;-><init>(Ljava/util/List;)V

    invoke-static {p0, v0}, Lcom/yanhua/femv2/support/DevAuthFileManager;->writeDescInfo(Ljava/lang/String;Lcom/yanhua/femv2/device/mode/DeviceAuthInfoList;)Z

    .line 70
    invoke-static {}, Lcom/yanhua/femv2/support/DevAuthFileManager;->deleteAuthFile()V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return v4

    :catch_0
    move-exception p0

    .line 73
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    return v1
.end method

.method public static downloadFile(Ljava/lang/String;)[B
    .locals 0

    .line 84
    invoke-static {p0}, Lcom/yanhua/femv2/net/HttpHelper;->getAuthFile(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method public static getDescriptionList(Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;",
            ">;"
        }
    .end annotation

    .line 78
    invoke-static {p0}, Lcom/yanhua/femv2/net/HttpHelper;->getDevAuthInfoList(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static getDevAuthFileLoadInfo(Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 0

    .line 81
    invoke-static {p0}, Lcom/yanhua/femv2/net/HttpHelper;->getDevAuthFileLoadInfo(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    return-object p0
.end method

.method public static getDevAuthInfoLsPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    .line 230
    sget-object v1, Lcom/yanhua/femv2/support/DevAuthFileManager;->FILE_PATH_ROOT:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    aput-object p0, v0, v1

    const/4 p0, 0x2

    const-string v1, "dev_auth_ls.inf"

    aput-object v1, v0, p0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static readDescInfo(Ljava/lang/String;)Lcom/yanhua/femv2/device/mode/DeviceAuthInfoList;
    .locals 3

    .line 160
    invoke-static {p0}, Lcom/yanhua/femv2/support/DevAuthFileManager;->getDevAuthInfoLsPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    .line 162
    :try_start_0
    invoke-static {p0}, Lcom/yanhua/femv2/utils/FileUtils;->isFileExist(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 163
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_2

    .line 164
    :try_start_1
    new-instance p0, Ljava/io/ObjectInputStream;

    invoke-direct {p0, v1}, Ljava/io/ObjectInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_2

    .line 165
    :try_start_2
    invoke-virtual {p0}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/device/mode/DeviceAuthInfoList;

    .line 166
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 167
    invoke-virtual {p0}, Ljava/io/ObjectInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_2} :catch_2

    return-object v2

    :catch_0
    move-exception v2

    goto :goto_0

    :catch_1
    move-exception v2

    move-object p0, v0

    goto :goto_0

    :catch_2
    move-exception p0

    .line 185
    invoke-virtual {p0}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    goto :goto_2

    :catch_3
    move-exception v2

    move-object p0, v0

    move-object v1, p0

    .line 171
    :goto_0
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    if-eqz v1, :cond_0

    .line 174
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_4

    goto :goto_1

    :catch_4
    move-exception v1

    .line 176
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_1
    if-eqz p0, :cond_1

    .line 180
    :try_start_4
    invoke-virtual {p0}, Ljava/io/ObjectInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_5

    goto :goto_2

    :catch_5
    move-exception p0

    .line 182
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_1
    :goto_2
    return-object v0
.end method

.method public static saveFile(Ljava/lang/String;Ljava/lang/String;[B)Z
    .locals 6

    .line 87
    invoke-static {p0}, Lcom/yanhua/femv2/support/DevAuthFileManager;->checkDir(Ljava/lang/String;)V

    .line 88
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    .line 89
    sget-object v3, Lcom/yanhua/femv2/support/DevAuthFileManager;->FILE_PATH_ROOT:Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    aput-object p0, v2, v1

    const/4 v3, 0x2

    aput-object v0, v2, v3

    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    const-string p0, "saveFile"

    const-string p1, "path is null"

    .line 91
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v4

    .line 96
    :cond_0
    :try_start_0
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 97
    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 98
    new-instance v5, Ljava/io/File;

    new-array p0, v3, [Ljava/lang/String;

    sget-object p1, Lcom/yanhua/femv2/support/DevAuthFileManager;->FILE_PATH_ROOT:Ljava/lang/String;

    aput-object p1, p0, v4

    aput-object v0, p0, v1

    invoke-static {p0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v5, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 99
    :cond_1
    invoke-static {p2, v5}, Lcom/yanhua/femv2/utils/FileUtils;->write([BLjava/io/File;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    .line 101
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    return v4
.end method

.method public static writeDescInfo(Ljava/lang/String;Lcom/yanhua/femv2/device/mode/DeviceAuthInfoList;)Z
    .locals 3

    .line 192
    invoke-static {p0}, Lcom/yanhua/femv2/support/DevAuthFileManager;->getDevAuthInfoLsPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    if-eqz p1, :cond_2

    const/4 v1, 0x0

    .line 197
    :try_start_0
    invoke-virtual {p1}, Lcom/yanhua/femv2/device/mode/DeviceAuthInfoList;->getDeviceAuthInfoList()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 200
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2

    .line 201
    :try_start_1
    new-instance p0, Ljava/io/ObjectOutputStream;

    invoke-direct {p0, v2}, Ljava/io/ObjectOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 202
    :try_start_2
    invoke-virtual {p0, p1}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 203
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    .line 204
    invoke-virtual {p0}, Ljava/io/ObjectOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    move-exception p1

    move-object v1, p0

    goto :goto_0

    :catch_1
    move-exception p1

    goto :goto_0

    :catch_2
    move-exception p1

    move-object v2, v1

    .line 208
    :goto_0
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    if-eqz v2, :cond_1

    .line 211
    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_1

    :catch_3
    move-exception p0

    .line 213
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_1
    :goto_1
    if-eqz v1, :cond_2

    .line 217
    :try_start_4
    invoke-virtual {v1}, Ljava/io/ObjectOutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_4

    goto :goto_2

    :catch_4
    move-exception p0

    .line 219
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_2
    :goto_2
    return v0
.end method
