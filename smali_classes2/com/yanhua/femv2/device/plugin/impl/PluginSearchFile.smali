.class public Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile;
.super Lcom/yanhua/femv2/device/plugin/Plugin;
.source "PluginSearchFile.java"


# instance fields
.field private objFiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private rsp:Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$Rsp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/plugin/Plugin;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V

    .line 29
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile;->objFiles:Ljava/util/List;

    .line 30
    new-instance p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$Rsp;

    invoke-direct {p1}, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$Rsp;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile;->rsp:Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$Rsp;

    return-void
.end method

.method private checkFile(Ljava/io/File;Ljava/lang/String;JLjava/lang/String;)Ljava/lang/Boolean;
    .locals 3

    .line 138
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p5

    const/4 v0, 0x0

    if-eqz p5, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p5

    if-nez p5, :cond_0

    goto :goto_1

    :cond_0
    const/4 p5, 0x1

    if-eqz p2, :cond_1

    .line 143
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 v0, 0x1

    :cond_1
    const-wide/16 v1, 0x0

    cmp-long p2, v1, p3

    if-eqz p2, :cond_2

    .line 147
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide p1

    cmp-long v1, p1, p3

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    move p5, v0

    .line 155
    :goto_0
    invoke-static {p5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 139
    :cond_3
    :goto_1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method private recursion(Ljava/io/File;Ljava/lang/String;JLjava/lang/String;)V
    .locals 9

    .line 106
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 107
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 108
    array-length v0, p1

    if-lez v0, :cond_2

    .line 109
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 111
    aget-object v8, p1, v1

    if-eqz v8, :cond_1

    .line 113
    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v2, p0

    move-object v3, v8

    move-object v4, p2

    move-wide v5, p3

    move-object v7, p5

    .line 114
    invoke-direct/range {v2 .. v7}, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile;->checkFile(Ljava/io/File;Ljava/lang/String;JLjava/lang/String;)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 115
    iget-object v2, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile;->objFiles:Ljava/util/List;

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 117
    :cond_0
    invoke-virtual {v8}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_1

    move-object v2, p0

    move-object v3, v8

    move-object v4, p2

    move-wide v5, p3

    move-object v7, p5

    .line 118
    invoke-direct/range {v2 .. v7}, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile;->recursion(Ljava/io/File;Ljava/lang/String;JLjava/lang/String;)V

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private response(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 165
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "stringJson"

    .line 166
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "callbackId"

    .line 167
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0xbd1

    .line 168
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile;->sendCommandToUI(ILjava/lang/Object;)V

    return-void
.end method

.method private searchFiles(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;
    .locals 9

    if-nez p1, :cond_0

    if-nez p4, :cond_0

    const-wide/16 v0, 0x0

    cmp-long v2, v0, p2

    if-nez v2, :cond_0

    const-string p1, "F:Invalid parameters"

    return-object p1

    .line 69
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/common/AppFolderDef;->getRootDir()Ljava/lang/String;

    move-result-object v0

    .line 70
    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 71
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 72
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 73
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    move-object v5, p1

    move-object v0, v1

    goto :goto_0

    :cond_1
    move-object v5, p1

    .line 76
    :goto_0
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v3, p0

    move-wide v6, p2

    move-object v8, p4

    .line 78
    invoke-direct/range {v3 .. v8}, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile;->recursion(Ljava/io/File;Ljava/lang/String;JLjava/lang/String;)V

    .line 81
    iget-object p1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile;->objFiles:Ljava/util/List;

    if-eqz p1, :cond_3

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_3

    .line 82
    :goto_1
    iget-object p1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile;->objFiles:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge v2, p1, :cond_2

    .line 83
    new-instance p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$FileInfo;

    invoke-direct {p1}, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$FileInfo;-><init>()V

    .line 84
    iget-object p2, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile;->objFiles:Ljava/util/List;

    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$FileInfo;->filePath:Ljava/lang/String;

    .line 85
    iget-object p2, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile;->objFiles:Ljava/util/List;

    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide p2

    iput-wide p2, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$FileInfo;->fileSize:J

    .line 86
    iget-object p2, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile;->objFiles:Ljava/util/List;

    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide p2

    iput-wide p2, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$FileInfo;->lastModifyTime:J

    .line 88
    iget-object p2, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile;->rsp:Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$Rsp;

    iget-object p2, p2, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$Rsp;->files:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 90
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile;->rsp:Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$Rsp;

    iget-object p1, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$Rsp;->files:Ljava/util/ArrayList;

    const-string p2, "0"

    invoke-static {p2, p1}, Lcom/yanhua/femv2/device/plugin/PluginResult;->json(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    const-string p1, "F:No files"

    return-object p1
.end method


# virtual methods
.method public bean(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    .line 174
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 175
    new-instance v1, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile$1;-><init>(Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile;)V

    .line 176
    invoke-virtual {v1}, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    .line 177
    invoke-virtual {v0, p1, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$Req;

    return-object p1
.end method

.method public execute(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0xbd1

    if-eq p1, v0, :cond_0

    const-string p1, "F:Invalid action"

    return-object p1

    .line 44
    :cond_0
    :try_start_0
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile;->bean(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$Req;

    .line 45
    iget-object p2, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile;->objFiles:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 46
    iget-object p2, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile;->rsp:Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$Rsp;

    iget-object p2, p2, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$Rsp;->files:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    .line 47
    iget-object p2, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$Req;->fileName:Ljava/lang/String;

    iget-wide v0, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$Req;->fileSize:J

    iget-object p1, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSearchFile$Req;->fileType:Ljava/lang/String;

    invoke-direct {p0, p2, v0, v1, p1}, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile;->searchFiles(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p3}, Lcom/yanhua/femv2/device/plugin/impl/PluginSearchFile;->response(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string p1, "OK"

    return-object p1

    :catch_0
    move-exception p1

    .line 49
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
