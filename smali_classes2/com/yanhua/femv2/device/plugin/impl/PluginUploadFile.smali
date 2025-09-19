.class public Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile;
.super Lcom/yanhua/femv2/device/plugin/Plugin;
.source "PluginUploadFile.java"


# instance fields
.field private callbackId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/plugin/Plugin;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile;->response(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private response(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 93
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "stringJson"

    .line 94
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "callbackId"

    .line 95
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0xbd8

    .line 96
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile;->sendCommandToUI(ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public bean(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    .line 85
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    .line 86
    new-instance v1, Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile$2;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile$2;-><init>(Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile;)V

    .line 87
    invoke-virtual {v1}, Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile$2;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    .line 88
    invoke-virtual {v0, p1, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginUploadFile$Req;

    return-object p1
.end method

.method public execute(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const/16 v0, 0xbd8

    if-eq p1, v0, :cond_0

    const-string p1, "F:Invalid action"

    return-object p1

    .line 38
    :cond_0
    iput-object p3, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile;->callbackId:Ljava/lang/String;

    .line 40
    :try_start_0
    invoke-virtual {p0, p2}, Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile;->bean(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginUploadFile$Req;

    .line 41
    new-instance p2, Ljava/io/File;

    iget-object v0, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginUploadFile$Req;->file:Ljava/lang/String;

    invoke-direct {p2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 43
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 44
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "DataType"

    .line 45
    iget-object p1, p1, Lcom/yanhua/femv2/device/plugin/bean/BeanPluginUploadFile$Req;->type:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "DataPack"

    .line 46
    invoke-virtual {v0, p1, p2}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/io/File;)V

    const-string p1, "EncryptType"

    const-string p2, "0001"

    .line 48
    invoke-virtual {v0, p1, p2}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile;->mURL:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "UserLogUpload.aspx"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lcom/yanhua/femv2/net/http/FileResponse;

    new-instance v1, Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile$1;

    invoke-direct {v1, p0, p3}, Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile$1;-><init>(Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile;->mContext:Landroid/content/Context;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p3, v3, v4

    invoke-direct {p2, v1, v2, v3}, Lcom/yanhua/femv2/net/http/FileResponse;-><init>(Lcom/yanhua/femv2/net/http/IFileResponseStub;Landroid/content/Context;[Ljava/lang/Object;)V

    invoke-static {p1, v0, p2}, Lcom/yanhua/femv2/net/http/HTTPClient;->post(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    goto :goto_0

    :cond_1
    const-string p1, "1"

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " not exist."

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/device/plugin/PluginResult;->json(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 74
    invoke-direct {p0, p1, p3}, Lcom/yanhua/femv2/device/plugin/impl/PluginUploadFile;->response(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    const-string p1, "OK"

    return-object p1

    :catch_0
    move-exception p1

    .line 77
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
