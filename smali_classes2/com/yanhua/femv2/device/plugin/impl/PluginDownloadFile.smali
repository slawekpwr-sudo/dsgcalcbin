.class public Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;
.super Lcom/yanhua/femv2/device/plugin/Plugin;
.source "PluginDownloadFile.java"


# static fields
.field private static final MARK_FILE_NAME:Ljava/lang/String; = "fileName"

.field private static final MARK_FILE_SIZE:Ljava/lang/String; = "fileSize"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/plugin/Plugin;-><init>(Landroid/content/Context;Lcom/yanhua/femv2/device/plugin/IPluginCallback;)V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;)Ljava/lang/String;
    .locals 0

    .line 26
    iget-object p0, p0, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;->mURL:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2}, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;->response(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private response(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 128
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "stringJson"

    .line 129
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "callbackId"

    .line 130
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0xbb9

    .line 131
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;->sendCommandToUI(ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public execute(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const-string v0, "fileSize"

    const-string v1, "fileName"

    const/16 v2, 0xbb9

    if-eq p1, v2, :cond_0

    const-string p1, "F:Invalid action"

    return-object p1

    .line 48
    :cond_0
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 51
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 52
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 54
    :cond_1
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2

    .line 55
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    .line 58
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 59
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "DataType"

    const-string v3, "0"

    .line 60
    invoke-virtual {v0, v1, v3}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "ServerType"

    const-string v3, "8"

    .line 61
    invoke-virtual {v0, v1, v3}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "DataPack"

    .line 64
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-static {p1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    .line 63
    invoke-virtual {v0, v1, p1}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 65
    invoke-virtual {v0, p1}, Lcom/loopj/android/http/RequestParams;->setHttpEntityIsRepeatable(Z)V

    .line 69
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getCCDP2server()Ljava/lang/String;

    move-result-object v1

    .line 70
    invoke-static {}, Lcom/yanhua/femv2/net/http/HTTPClient;->getClient()Lcom/loopj/android/http/AsyncHttpClient;

    move-result-object v3

    const v4, 0x493e0

    invoke-virtual {v3, v4}, Lcom/loopj/android/http/AsyncHttpClient;->setTimeout(I)V

    .line 71
    new-instance v3, Lcom/yanhua/femv2/net/http/BinaryResponse;

    new-instance v4, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;

    invoke-direct {v4, p0, p2, p3}, Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile$1;-><init>(Lcom/yanhua/femv2/device/plugin/impl/PluginDownloadFile;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object p3, v5, v2

    aput-object p2, v5, p1

    invoke-direct {v3, v4, v5}, Lcom/yanhua/femv2/net/http/BinaryResponse;-><init>(Lcom/yanhua/femv2/net/http/IResponseStub;[Ljava/lang/Object;)V

    invoke-static {v1, v0, v3}, Lcom/yanhua/femv2/net/http/HTTPClient;->post(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string p1, "OK"

    goto :goto_1

    :catch_0
    move-exception p1

    .line 115
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "F:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    return-object p1
.end method
