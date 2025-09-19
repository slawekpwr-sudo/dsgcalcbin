.class public Lcom/yanhua/femv2/net/http/FileUploader;
.super Ljava/lang/Object;
.source "FileUploader.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static upload(Landroid/content/Context;Ljava/lang/String;IILcom/yanhua/femv2/net/http/IFileResponseStub;)Z
    .locals 2

    .line 18
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 19
    new-instance p1, Lcom/loopj/android/http/RequestParams;

    invoke-direct {p1}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "DataType"

    .line 20
    invoke-static {p3}, Lcom/yanhua/femv2/utils/ToolsHexString;->IntToHexString4(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, v1, p3}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string p3, "DataPack"

    .line 21
    invoke-virtual {p1, p3, v0}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/io/File;)V

    const-string p3, "EncryptType"

    .line 22
    invoke-static {p2}, Lcom/yanhua/femv2/utils/ToolsHexString;->IntToHexString4(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p3, p2}, Lcom/loopj/android/http/RequestParams;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x1

    .line 23
    invoke-virtual {p1, p2}, Lcom/loopj/android/http/RequestParams;->setHttpEntityIsRepeatable(Z)V

    .line 25
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getUserLogUploadURL()Ljava/lang/String;

    move-result-object p3

    new-instance v0, Lcom/yanhua/femv2/net/http/FileResponse;

    invoke-direct {v0, p4, p0}, Lcom/yanhua/femv2/net/http/FileResponse;-><init>(Lcom/yanhua/femv2/net/http/IFileResponseStub;Landroid/content/Context;)V

    invoke-static {p3, p1, v0}, Lcom/yanhua/femv2/net/http/HTTPClient;->post(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p2

    :catch_0
    const/4 p0, 0x0

    return p0
.end method
