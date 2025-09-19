.class public Lcom/yanhua/femv2/device/plugin/impl/PluginMD5;
.super Lcom/yanhua/femv2/device/plugin/Plugin;
.source "PluginMD5.java"


# instance fields
.field private rsp:Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Rsp;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/plugin/Plugin;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V

    .line 27
    new-instance p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Rsp;

    invoke-direct {p1}, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Rsp;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginMD5;->rsp:Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Rsp;

    return-void
.end method

.method private response(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 41
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "stringJson"

    .line 42
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "callbackId"

    .line 43
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0xbd4

    .line 45
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/plugin/impl/PluginMD5;->sendCommandToUI(ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public CalculateMD5(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 104
    new-instance v0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Md5Info;

    invoke-direct {v0}, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Md5Info;-><init>()V

    .line 105
    iput-object p1, v0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Md5Info;->Data:Ljava/lang/String;

    .line 106
    iput-object p2, v0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Md5Info;->Type:Ljava/lang/String;

    .line 108
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    const-string v2, "file"

    .line 113
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 114
    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5(Ljava/lang/String;)[B

    move-result-object v1

    goto :goto_0

    :cond_1
    const-string v2, "string"

    .line 115
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 116
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/ToolsMD5;->md5([B)[B

    move-result-object v1

    .line 118
    :cond_2
    :goto_0
    invoke-static {v1}, Lcom/yanhua/femv2/utils/ToolsHexString;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Md5Info;->md5:Ljava/lang/String;

    .line 119
    iget-object p1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginMD5;->rsp:Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Rsp;

    iget-object p1, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Rsp;->md5s:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 109
    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginMD5;->rsp:Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Rsp;

    iget-object p1, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Rsp;->md5s:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public bean(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    .line 89
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 90
    new-instance v1, Lcom/yanhua/femv2/device/plugin/impl/PluginMD5$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/device/plugin/impl/PluginMD5$1;-><init>(Lcom/yanhua/femv2/device/plugin/impl/PluginMD5;)V

    .line 91
    invoke-virtual {v1}, Lcom/yanhua/femv2/device/plugin/impl/PluginMD5$1;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    .line 92
    invoke-virtual {v0, p1, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Req;

    return-object p1
.end method

.method public execute(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0xbd4

    if-eq p1, v0, :cond_0

    const-string p1, "F:Invalid action"

    return-object p1

    .line 57
    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginMD5;->rsp:Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Rsp;

    iget-object p1, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Rsp;->md5s:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 58
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/device/plugin/impl/PluginMD5;->bean(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Req;

    .line 62
    iget-object p2, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Req;->Data:Ljava/lang/String;

    .line 63
    iget-object v0, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Req;->Type:Ljava/lang/String;

    .line 65
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 66
    invoke-virtual {p0, p2, v0}, Lcom/yanhua/femv2/device/plugin/impl/PluginMD5;->CalculateMD5(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    :cond_1
    iget-object p2, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Req;->arrays:Ljava/util/ArrayList;

    if-eqz p2, :cond_2

    iget-object p2, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Req;->arrays:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_2

    const/4 p2, 0x0

    .line 70
    :goto_0
    iget-object v0, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Req;->arrays:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p2, v0, :cond_2

    .line 71
    iget-object v0, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Req;->arrays:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Md5Info;

    iget-object v0, v0, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Md5Info;->Data:Ljava/lang/String;

    .line 72
    iget-object v1, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Req;->arrays:Ljava/util/ArrayList;

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Md5Info;

    iget-object v1, v1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Md5Info;->Type:Ljava/lang/String;

    .line 73
    invoke-virtual {p0, v0, v1}, Lcom/yanhua/femv2/device/plugin/impl/PluginMD5;->CalculateMD5(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_2
    const-string p1, "0"

    .line 76
    iget-object p2, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginMD5;->rsp:Lcom/yanhua/femv2/device/plugin/bean/BeanPluginMd5$Rsp;

    invoke-static {p1, p2}, Lcom/yanhua/femv2/device/plugin/PluginResult;->json(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 77
    invoke-direct {p0, p1, p3}, Lcom/yanhua/femv2/device/plugin/impl/PluginMD5;->response(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string p1, "OK"

    return-object p1

    :catch_0
    move-exception p1

    .line 80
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
