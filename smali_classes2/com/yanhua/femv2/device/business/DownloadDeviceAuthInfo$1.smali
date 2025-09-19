.class Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$1;
.super Lcom/loopj/android/http/AsyncHttpResponseHandler;
.source "DownloadDeviceAuthInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo;->getAutoInfoListAsync(Ljava/lang/String;Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$listener:Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$1;->val$listener:Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;

    invoke-direct {p0}, Lcom/loopj/android/http/AsyncHttpResponseHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I[Lcz/msebera/android/httpclient/Header;[BLjava/lang/Throwable;)V
    .locals 0

    .line 99
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$1;->val$listener:Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;

    const/4 p2, -0x1

    const-string p3, "Load data failure"

    const/4 p4, 0x0

    invoke-static {p2, p3, p4, p1}, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo;->access$100(ILjava/lang/String;Ljava/util/List;Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;)V

    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;[B)V
    .locals 11

    .line 63
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, p3}, Ljava/lang/String;-><init>([B)V

    .line 65
    new-instance p2, Lcom/thoughtworks/xstream/XStream;

    invoke-direct {p2}, Lcom/thoughtworks/xstream/XStream;-><init>()V

    .line 66
    const-class p3, Lcom/yanhua/femv2/xml/mode/ServerRsp;

    invoke-virtual {p2, p3}, Lcom/thoughtworks/xstream/XStream;->processAnnotations(Ljava/lang/Class;)V

    .line 67
    invoke-virtual {p2, p1}, Lcom/thoughtworks/xstream/XStream;->fromXML(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/xml/mode/ServerRsp;

    const/4 p2, 0x0

    const/4 p3, -0x1

    if-eqz p1, :cond_2

    .line 69
    iget-object v0, p1, Lcom/yanhua/femv2/xml/mode/ServerRsp;->CodeType:Ljava/lang/String;

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 70
    new-instance v0, Ljava/lang/String;

    iget-object p1, p1, Lcom/yanhua/femv2/xml/mode/ServerRsp;->CodeData:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/loopj/android/http/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    invoke-static {p1, v1}, Lcom/loopj/android/http/Base64;->decode([BI)[B

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>([B)V

    const-string p1, "DownloadDeviceAuthInfo"

    .line 71
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "deviceId"

    .line 74
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    const-string v0, "modules"

    .line 75
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 76
    invoke-static {}, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo;->access$000()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ja.len:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    .line 78
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 79
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 80
    new-instance v10, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;

    const-string v4, "functionId"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v4, "functionName"

    .line 81
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v4, "authorizedTime"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v4, "functionNameEn"

    .line 82
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    move-object v4, v10

    invoke-direct/range {v4 .. v9}, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 83
    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const-string p1, "OK"

    .line 85
    iget-object v2, p0, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$1;->val$listener:Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;

    invoke-static {v1, p1, v0, v2}, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo;->access$100(ILjava/lang/String;Ljava/util/List;Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 87
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 88
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$1;->val$listener:Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;

    invoke-static {p3, p1, p2, v0}, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo;->access$100(ILjava/lang/String;Ljava/util/List;Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;)V

    goto :goto_1

    .line 91
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$1;->val$listener:Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;

    const-string v0, "Server return failed"

    invoke-static {p3, v0, p2, p1}, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo;->access$100(ILjava/lang/String;Ljava/util/List;Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;)V

    goto :goto_1

    .line 94
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$1;->val$listener:Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;

    const-string v0, "Parse data failed"

    invoke-static {p3, v0, p2, p1}, Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo;->access$100(ILjava/lang/String;Ljava/util/List;Lcom/yanhua/femv2/device/business/DownloadDeviceAuthInfo$DownloadDeviceAuthInfoListener;)V

    :goto_1
    return-void
.end method
