.class public Lcom/yanhua/femv2/device/plugin/impl/PluginSaveFileInfo;
.super Lcom/yanhua/femv2/device/plugin/Plugin;
.source "PluginSaveFileInfo.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/plugin/Plugin;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V

    return-void
.end method


# virtual methods
.method public bean(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    .line 56
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 57
    new-instance v1, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveFileInfo$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveFileInfo$1;-><init>(Lcom/yanhua/femv2/device/plugin/impl/PluginSaveFileInfo;)V

    .line 58
    invoke-virtual {v1}, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveFileInfo$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    .line 59
    invoke-virtual {v0, p1, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$Req;

    return-object p1
.end method

.method public execute(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/16 p3, 0xbd2

    if-eq p1, p3, :cond_0

    const-string p1, "F:Invalid action"

    return-object p1

    .line 36
    :cond_0
    :try_start_0
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/device/plugin/impl/PluginSaveFileInfo;->bean(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$Req;

    if-eqz p1, :cond_2

    .line 39
    iget-object p1, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$Req;->arrays:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$SaveFileInfo;

    .line 40
    iget p3, p2, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$SaveFileInfo;->pathType:I

    const/4 v0, 0x1

    if-ne p3, v0, :cond_1

    const/4 p3, 0x2

    new-array p3, p3, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "temp"

    .line 41
    invoke-static {v2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, p3, v1

    iget-object v1, p2, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$SaveFileInfo;->filePath:Ljava/lang/String;

    aput-object v1, p3, v0

    invoke-static {p3}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p2, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$SaveFileInfo;->filePath:Ljava/lang/String;

    .line 44
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/net/http/SaveUserFileMap;->wrap()Lcom/yanhua/femv2/net/http/SaveUserFileMap;

    move-result-object p3

    iget v0, p2, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$SaveFileInfo;->index:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0, p2}, Lcom/yanhua/femv2/net/http/SaveUserFileMap;->put(Ljava/lang/String;Lcom/yanhua/femv2/device/plugin/bean/BeanPluginSaveFileInfo$SaveFileInfo;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_2
    const-string p1, "OK"

    return-object p1

    :catch_0
    move-exception p1

    .line 48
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
