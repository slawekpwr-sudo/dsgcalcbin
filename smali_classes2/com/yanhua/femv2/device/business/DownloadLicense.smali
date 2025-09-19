.class public Lcom/yanhua/femv2/device/business/DownloadLicense;
.super Ljava/lang/Object;
.source "DownloadLicense.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/device/business/DownloadLicense$DownloadLicenseListener;
    }
.end annotation


# static fields
.field public static final CODE_ERROR:I = -0x1

.field public static final CODE_OTHER:I = 0x1

.field public static final CODE_SUCCESS:I

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mDeviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

.field private mListener:Lcom/yanhua/femv2/device/business/DownloadLicense$DownloadLicenseListener;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 47
    const-class v0, Lcom/yanhua/femv2/device/business/DevAccess;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/device/business/DownloadLicense;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/yanhua/femv2/device/mode/DeviceInfo;Lcom/yanhua/femv2/device/business/DownloadLicense$DownloadLicenseListener;)V
    .locals 0

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/DownloadLicense;->mDeviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    .line 57
    iput-object p2, p0, Lcom/yanhua/femv2/device/business/DownloadLicense;->mListener:Lcom/yanhua/femv2/device/business/DownloadLicense$DownloadLicenseListener;

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 46
    sget-object v0, Lcom/yanhua/femv2/device/business/DownloadLicense;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method private callback(ILjava/lang/String;)V
    .locals 1

    .line 283
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/DownloadLicense;->mListener:Lcom/yanhua/femv2/device/business/DownloadLicense$DownloadLicenseListener;

    if-eqz v0, :cond_0

    .line 284
    invoke-interface {v0, p1, p2}, Lcom/yanhua/femv2/device/business/DownloadLicense$DownloadLicenseListener;->DLLresult(ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method private getJSONObjectArgs(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 2

    .line 69
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v0, "deviceId"

    .line 71
    iget-object v1, p0, Lcom/yanhua/femv2/device/business/DownloadLicense;->mDeviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 74
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method

.method private getPostEntity(Ljava/lang/String;)Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;
    .locals 5

    .line 80
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/device/business/DownloadLicense;->getJSONObjectArgs(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 83
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 84
    new-instance v2, Lcz/msebera/android/httpclient/message/BasicNameValuePair;

    const-string v3, "DataType"

    const-string v4, "0"

    invoke-direct {v2, v3, v4}, Lcz/msebera/android/httpclient/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 85
    new-instance v2, Lcz/msebera/android/httpclient/message/BasicNameValuePair;

    const-string v3, "ServerType"

    const-string v4, "9"

    invoke-direct {v2, v3, v4}, Lcz/msebera/android/httpclient/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 86
    new-instance v2, Lcz/msebera/android/httpclient/message/BasicNameValuePair;

    .line 87
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    const/4 v3, 0x0

    invoke-static {p1, v3}, Lcom/loopj/android/http/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    const-string v3, "DataPack"

    invoke-direct {v2, v3, p1}, Lcz/msebera/android/httpclient/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 89
    :try_start_0
    new-instance p1, Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;

    const-string v2, "utf-8"

    invoke-direct {p1, v1, v2}, Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;-><init>(Ljava/util/List;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 91
    invoke-virtual {p1}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    return-object v0
.end method

.method private isDevInfoValidate()Z
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/yanhua/femv2/device/business/DownloadLicense;->mDeviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getDeviceID()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/device/business/DownloadLicense;->mDeviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isFolderValidate(Ljava/lang/String;)Z
    .locals 0

    .line 65
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method


# virtual methods
.method public go()V
    .locals 5

    .line 149
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/DownloadLicense;->isDevInfoValidate()Z

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_0

    const-string v0, "Device info invalidate"

    .line 150
    invoke-direct {p0, v1, v0}, Lcom/yanhua/femv2/device/business/DownloadLicense;->callback(ILjava/lang/String;)V

    return-void

    .line 153
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "license"

    invoke-static {v2}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/yanhua/femv2/device/business/DownloadLicense;->mDeviceInfo:Lcom/yanhua/femv2/device/mode/DeviceInfo;

    invoke-virtual {v2}, Lcom/yanhua/femv2/device/mode/DeviceInfo;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 154
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/device/business/DownloadLicense;->isFolderValidate(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v0, "Create device folder failed"

    .line 155
    invoke-direct {p0, v1, v0}, Lcom/yanhua/femv2/device/business/DownloadLicense;->callback(ILjava/lang/String;)V

    return-void

    .line 158
    :cond_1
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->getFirstFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    const-string v0, "Device folder not exist"

    .line 161
    invoke-direct {p0, v1, v0}, Lcom/yanhua/femv2/device/business/DownloadLicense;->callback(ILjava/lang/String;)V

    return-void

    .line 165
    :cond_2
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getCCDP2server()Ljava/lang/String;

    .line 166
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const-string v3, "DataType"

    const-string v4, "0"

    .line 167
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "ServerType"

    const-string v4, "10"

    .line 168
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 169
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/device/business/DownloadLicense;->getJSONObjectArgs(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_3

    const-string v0, "Prepare args for server failed"

    .line 172
    invoke-direct {p0, v1, v0}, Lcom/yanhua/femv2/device/business/DownloadLicense;->callback(ILjava/lang/String;)V

    return-void

    .line 175
    :cond_3
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/loopj/android/http/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    const-string v1, "DataPack"

    invoke-interface {v2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 176
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0, v2}, Lcom/loopj/android/http/RequestParams;-><init>(Ljava/util/Map;)V

    .line 178
    invoke-static {}, Lcom/yanhua/http/HttpServerReq;->getInstance()Lcom/yanhua/http/HttpServerReq;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getServerRelativeBaseUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 179
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getCCDPServerOnlySubUrl()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/yanhua/femv2/device/business/DownloadLicense$1;

    invoke-direct {v3, p0}, Lcom/yanhua/femv2/device/business/DownloadLicense$1;-><init>(Lcom/yanhua/femv2/device/business/DownloadLicense;)V

    .line 178
    invoke-virtual {v1, v2, v0, v3}, Lcom/yanhua/http/HttpServerReq;->postReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void
.end method

.method public goSyn()Z
    .locals 8

    .line 97
    invoke-direct {p0}, Lcom/yanhua/femv2/device/business/DownloadLicense;->isDevInfoValidate()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const-string v0, "license"

    .line 99
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 100
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/device/business/DownloadLicense;->isFolderValidate(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    return v1

    .line 102
    :cond_1
    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->getFirstFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2

    return v1

    .line 107
    :cond_2
    :try_start_0
    invoke-direct {p0, v2}, Lcom/yanhua/femv2/device/business/DownloadLicense;->getPostEntity(Ljava/lang/String;)Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;

    move-result-object v2

    .line 109
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getCCDP2server()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v3, v2, v4}, Lcom/yanhua/femv2/net/http/HTTPClientSyn;->postRetString(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 110
    invoke-static {v2}, Lcz/msebera/android/httpclient/util/EntityUtils;->consume(Lcz/msebera/android/httpclient/HttpEntity;)V

    if-eqz v3, :cond_5

    .line 112
    new-instance v2, Lcom/thoughtworks/xstream/XStream;

    invoke-direct {v2}, Lcom/thoughtworks/xstream/XStream;-><init>()V

    .line 113
    const-class v4, Lcom/yanhua/femv2/xml/mode/ServerRsp;

    invoke-virtual {v2, v4}, Lcom/thoughtworks/xstream/XStream;->processAnnotations(Ljava/lang/Class;)V

    .line 114
    invoke-virtual {v2, v3}, Lcom/thoughtworks/xstream/XStream;->fromXML(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/xml/mode/ServerRsp;

    if-eqz v2, :cond_5

    .line 116
    iget-object v3, v2, Lcom/yanhua/femv2/xml/mode/ServerRsp;->CodeType:Ljava/lang/String;

    const-string v4, "0"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 117
    new-instance v3, Ljava/lang/String;

    iget-object v2, v2, Lcom/yanhua/femv2/xml/mode/ServerRsp;->CodeData:Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/loopj/android/http/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v2

    invoke-static {v2, v1}, Lcom/loopj/android/http/Base64;->decode([BI)[B

    move-result-object v2

    invoke-direct {v3, v2}, Ljava/lang/String;-><init>([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 119
    :try_start_1
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "modules"

    .line 120
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    const/4 v3, 0x0

    .line 121
    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_4

    .line 122
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;

    const-string v5, "path"

    .line 123
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 125
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getServerBaseUrl()Ljava/lang/String;

    move-result-object v5

    .line 126
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/yanhua/femv2/net/http/HTTPClientSyn;->getRetBytes(Ljava/lang/String;)[B

    move-result-object v5

    if-eqz v5, :cond_3

    .line 129
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 130
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 131
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    .line 132
    invoke-static {v5, v6}, Lcom/yanhua/femv2/utils/FileUtils;->write([BLjava/io/File;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v0

    .line 137
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 143
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_5
    :goto_1
    return v1
.end method
