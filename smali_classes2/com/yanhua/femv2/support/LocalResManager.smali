.class public Lcom/yanhua/femv2/support/LocalResManager;
.super Ljava/lang/Object;
.source "LocalResManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/support/LocalResManager$Handler;
    }
.end annotation


# static fields
.field private static instance:Lcom/yanhua/femv2/support/LocalResManager;


# instance fields
.field private expireTime:J

.field private isUseCache:Z


# direct methods
.method private constructor <init>(Z)V
    .locals 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 30
    iput-boolean v0, p0, Lcom/yanhua/femv2/support/LocalResManager;->isUseCache:Z

    .line 35
    iput-boolean p1, p0, Lcom/yanhua/femv2/support/LocalResManager;->isUseCache:Z

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/support/LocalResManager;Ljava/util/List;ILcom/yanhua/femv2/support/LocalResManager$Handler;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/support/LocalResManager;->loadResFromServer(Ljava/util/List;ILcom/yanhua/femv2/support/LocalResManager$Handler;)V

    return-void
.end method

.method public static getInstance()Lcom/yanhua/femv2/support/LocalResManager;
    .locals 1

    .line 42
    sget-object v0, Lcom/yanhua/femv2/support/LocalResManager;->instance:Lcom/yanhua/femv2/support/LocalResManager;

    return-object v0
.end method

.method private getLocalFullPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const-string v0, "CCDP_Web"

    .line 168
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eqz v0, :cond_0

    const-string v0, ".using"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    new-array v4, v3, [Ljava/lang/String;

    aput-object v0, v4, v2

    aput-object p1, v4, v1

    .line 169
    invoke-static {v4}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_0
    new-array v0, v3, [Ljava/lang/String;

    const-string v3, "yanhua_acdp"

    .line 170
    invoke-static {v3}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    aput-object p1, v0, v1

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static getRelationPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 78
    invoke-static {p0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 80
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getRootPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_1

    .line 81
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getRootPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string v0, "yanhua_acdp"

    .line 82
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 83
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    :cond_2
    return-object p0
.end method

.method public static init(Z)V
    .locals 1

    .line 39
    new-instance v0, Lcom/yanhua/femv2/support/LocalResManager;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/support/LocalResManager;-><init>(Z)V

    sput-object v0, Lcom/yanhua/femv2/support/LocalResManager;->instance:Lcom/yanhua/femv2/support/LocalResManager;

    return-void
.end method

.method private loadResFromServer(Ljava/lang/String;Lcom/yanhua/femv2/support/LocalResManager$Handler;)V
    .locals 2

    .line 91
    new-instance v0, Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/support/LocalResManager;->getLocalFullPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 92
    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    .line 93
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/support/LocalResManager;->getRemoteFullPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 95
    :try_start_0
    new-instance v1, Lcom/yanhua/femv2/support/LocalResManager$1;

    invoke-direct {v1, p0, v0, p2}, Lcom/yanhua/femv2/support/LocalResManager$1;-><init>(Lcom/yanhua/femv2/support/LocalResManager;Ljava/io/File;Lcom/yanhua/femv2/support/LocalResManager$Handler;)V

    invoke-static {p1, v1}, Lcom/yanhua/femv2/net/HttpHelper;->downloadFile(Ljava/lang/String;Lcom/loopj/android/http/FileAsyncHttpResponseHandler;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 112
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 113
    invoke-virtual {p1}, Ljava/lang/Exception;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/yanhua/femv2/support/LocalResManager$Handler;->onError(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private loadResFromServer(Ljava/util/List;ILcom/yanhua/femv2/support/LocalResManager$Handler;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I",
            "Lcom/yanhua/femv2/support/LocalResManager$Handler;",
            ")V"
        }
    .end annotation

    .line 120
    new-instance v2, Ljava/io/File;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/support/LocalResManager;->getLocalFullPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 121
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->getFolderName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    .line 122
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/support/LocalResManager;->getRemoteFullPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 123
    new-instance v7, Lcom/yanhua/femv2/support/LocalResManager$2;

    move-object v0, v7

    move-object v1, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/yanhua/femv2/support/LocalResManager$2;-><init>(Lcom/yanhua/femv2/support/LocalResManager;Ljava/io/File;Ljava/util/List;ILcom/yanhua/femv2/support/LocalResManager$Handler;)V

    invoke-static {v6, v7}, Lcom/yanhua/femv2/net/HttpHelper;->downloadFile(Ljava/lang/String;Lcom/loopj/android/http/FileAsyncHttpResponseHandler;)V

    return-void
.end method


# virtual methods
.method public checkLocalResource(Ljava/lang/String;Lcom/yanhua/femv2/support/LocalResManager$Handler;)V
    .locals 1

    .line 47
    iget-boolean v0, p0, Lcom/yanhua/femv2/support/LocalResManager;->isUseCache:Z

    invoke-virtual {p0, p1, v0, p2}, Lcom/yanhua/femv2/support/LocalResManager;->checkLocalResource(Ljava/lang/String;ZLcom/yanhua/femv2/support/LocalResManager$Handler;)V

    return-void
.end method

.method public checkLocalResource(Ljava/lang/String;ZLcom/yanhua/femv2/support/LocalResManager$Handler;)V
    .locals 0

    if-eqz p2, :cond_0

    .line 50
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/support/LocalResManager;->getLocalFullPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/yanhua/femv2/utils/FileUtils;->isFileExist(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 51
    invoke-interface {p3}, Lcom/yanhua/femv2/support/LocalResManager$Handler;->onResult()V

    goto :goto_0

    .line 53
    :cond_0
    invoke-direct {p0, p1, p3}, Lcom/yanhua/femv2/support/LocalResManager;->loadResFromServer(Ljava/lang/String;Lcom/yanhua/femv2/support/LocalResManager$Handler;)V

    :goto_0
    return-void
.end method

.method public checkLocalResource(Ljava/util/List;Lcom/yanhua/femv2/support/LocalResManager$Handler;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/yanhua/femv2/support/LocalResManager$Handler;",
            ")V"
        }
    .end annotation

    .line 58
    iget-boolean v0, p0, Lcom/yanhua/femv2/support/LocalResManager;->isUseCache:Z

    invoke-virtual {p0, p1, v0, p2}, Lcom/yanhua/femv2/support/LocalResManager;->checkLocalResource(Ljava/util/List;ZLcom/yanhua/femv2/support/LocalResManager$Handler;)V

    return-void
.end method

.method public checkLocalResource(Ljava/util/List;ZLcom/yanhua/femv2/support/LocalResManager$Handler;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z",
            "Lcom/yanhua/femv2/support/LocalResManager$Handler;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_3

    .line 63
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 64
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 65
    invoke-direct {p0, v1}, Lcom/yanhua/femv2/support/LocalResManager;->getLocalFullPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/yanhua/femv2/utils/FileUtils;->isFileExist(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 66
    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 68
    :cond_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_2

    .line 69
    invoke-direct {p0, p2, v0, p3}, Lcom/yanhua/femv2/support/LocalResManager;->loadResFromServer(Ljava/util/List;ILcom/yanhua/femv2/support/LocalResManager$Handler;)V

    goto :goto_1

    .line 71
    :cond_2
    invoke-interface {p3}, Lcom/yanhua/femv2/support/LocalResManager$Handler;->onResult()V

    goto :goto_1

    .line 73
    :cond_3
    invoke-direct {p0, p1, v0, p3}, Lcom/yanhua/femv2/support/LocalResManager;->loadResFromServer(Ljava/util/List;ILcom/yanhua/femv2/support/LocalResManager$Handler;)V

    :goto_1
    return-void
.end method

.method public checkResSyn(Ljava/lang/String;)Z
    .locals 6

    .line 152
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/support/LocalResManager;->getLocalFullPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 153
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v1

    .line 154
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->isFileExist(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    const/4 p1, 0x1

    return p1

    .line 157
    :cond_0
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/support/LocalResManager;->getRemoteFullPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 158
    invoke-static {p1, v0}, Lcom/yanhua/femv2/net/HttpHelper;->downloadFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public checkResSyn(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 193
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->isFileExist(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 195
    :cond_0
    invoke-static {p2, p1}, Lcom/yanhua/femv2/net/HttpHelper;->downloadFile(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public checkResSynnew(Ljava/lang/String;)Z
    .locals 1

    .line 162
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/support/LocalResManager;->getLocalFullPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 163
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/support/LocalResManager;->getRemoteFullPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 164
    invoke-static {p1, v0}, Lcom/yanhua/femv2/net/HttpHelper;->downloadFilenew(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public getRemoteFullPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, ".using"

    .line 175
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, ""

    .line 176
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 177
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getRootPath()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    aput-object p1, v0, v1

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
