.class public Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles;
.super Lcom/yanhua/femv2/device/plugin/Plugin;
.source "PluginListFiles.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    const-class v0, Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/plugin/Plugin;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V

    return-void
.end method

.method private listFiles(Ljava/lang/String;I)Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Rsp;
    .locals 3

    if-eqz p2, :cond_2

    const/4 v0, 0x1

    if-eq p2, v0, :cond_0

    goto :goto_0

    .line 136
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    sub-int/2addr p2, v0

    .line 137
    invoke-virtual {p1, p2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x2f

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    .line 138
    invoke-virtual {p1, v2, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    :cond_1
    const-string p2, "/"

    .line 140
    invoke-virtual {p1, p2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, v2, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 144
    :cond_2
    :goto_0
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles;->init(Ljava/io/File;)Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Rsp;

    move-result-object p1

    return-object p1
.end method

.method private response(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 124
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "stringJson"

    .line 125
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "callbackId"

    .line 126
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0xbd5

    .line 127
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles;->sendCommandToUI(ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public bean(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    .line 150
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 151
    new-instance v1, Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles$2;-><init>(Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles;)V

    .line 152
    invoke-virtual {v1}, Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles$2;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    .line 153
    invoke-virtual {v0, p1, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Req;

    return-object p1
.end method

.method public execute(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0xbd5

    if-eq p1, v0, :cond_0

    const-string p1, "F:Invalid action"

    return-object p1

    .line 45
    :cond_0
    :try_start_0
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles;->bean(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Req;

    const-string p2, "upload"

    .line 47
    invoke-static {p2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    const-string v1, "/"

    .line 49
    invoke-virtual {p2, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    .line 52
    iget v0, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Req;->ope:I

    .line 53
    iget-object v1, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Req;->curdir:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 56
    :cond_1
    iget-object p2, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Req;->curdir:Ljava/lang/String;

    .line 59
    :goto_0
    invoke-direct {p0, p2, v0}, Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles;->listFiles(Ljava/lang/String;I)Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Rsp;

    move-result-object p1

    const-string p2, "0"

    .line 61
    invoke-static {p2, p1}, Lcom/yanhua/femv2/device/plugin/PluginResult;->json(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 62
    invoke-direct {p0, p1, p3}, Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles;->response(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string p1, "OK"

    return-object p1

    :catch_0
    move-exception p1

    .line 64
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "F:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public init(Ljava/io/File;)Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Rsp;
    .locals 7

    .line 75
    new-instance v0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Rsp;

    invoke-direct {v0}, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Rsp;-><init>()V

    .line 77
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    const/4 v2, 0x0

    .line 78
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 79
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Rsp;->curdir:Ljava/lang/String;

    .line 80
    iget-object p1, v0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Rsp;->curdir:Ljava/lang/String;

    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 81
    iput v2, v0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Rsp;->hasparent:I

    goto :goto_0

    .line 83
    :cond_0
    iput v3, v0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Rsp;->hasparent:I

    .line 85
    :goto_0
    sget-object p1, Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5f53\u524d\u76ee\u5f55\u4e3a\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Rsp;->curdir:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 86
    :goto_1
    array-length v4, v1

    if-ge p1, v4, :cond_3

    .line 87
    new-instance v4, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;

    invoke-direct {v4}, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;-><init>()V

    .line 88
    aget-object v5, v1, p1

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;->file:Ljava/lang/String;

    .line 89
    aget-object v5, v1, p1

    invoke-virtual {v5}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    iput-wide v5, v4, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;->lastModified:J

    .line 90
    aget-object v5, v1, p1

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 91
    iput v3, v4, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;->isdir:I

    .line 92
    aget-object v5, v1, p1

    invoke-static {v5}, Lorg/apache/commons/io/FileUtils;->sizeOf(Ljava/io/File;)J

    move-result-wide v5

    iput-wide v5, v4, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;->filesize:J

    .line 93
    iget-object v5, v4, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;->file:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    const-string v6, ".bin"

    .line 94
    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 96
    iget-object v5, v0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Rsp;->files:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 99
    :cond_1
    iput v2, v4, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$FileInfo;->isdir:I

    .line 100
    iget-object v5, v0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Rsp;->files:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    .line 103
    :cond_3
    iget-object p1, v0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginListFiles$Rsp;->files:Ljava/util/ArrayList;

    new-instance v1, Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles$1;-><init>(Lcom/yanhua/femv2/device/plugin/impl/PluginListFiles;)V

    invoke-static {p1, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_4
    return-object v0
.end method
