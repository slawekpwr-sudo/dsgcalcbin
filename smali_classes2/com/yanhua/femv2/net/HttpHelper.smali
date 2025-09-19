.class public Lcom/yanhua/femv2/net/HttpHelper;
.super Ljava/lang/Object;
.source "HttpHelper.java"


# static fields
.field private static mFileSize:J

.field private static final mGetFileSizeLock:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 298
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/net/HttpHelper;->mGetFileSizeLock:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()J
    .locals 2

    .line 44
    sget-wide v0, Lcom/yanhua/femv2/net/HttpHelper;->mFileSize:J

    return-wide v0
.end method

.method static synthetic access$002(J)J
    .locals 0

    .line 44
    sput-wide p0, Lcom/yanhua/femv2/net/HttpHelper;->mFileSize:J

    return-wide p0
.end method

.method static synthetic access$100()Ljava/lang/Object;
    .locals 1

    .line 44
    sget-object v0, Lcom/yanhua/femv2/net/HttpHelper;->mGetFileSizeLock:Ljava/lang/Object;

    return-object v0
.end method

.method public static apkUpdateInfoAsyn(Lcom/loopj/android/http/AsyncHttpResponseHandler;)V
    .locals 3

    .line 193
    new-instance v0, Lcom/loopj/android/http/RequestParams;

    invoke-direct {v0}, Lcom/loopj/android/http/RequestParams;-><init>()V

    const-string v1, "_api_key"

    const-string v2, "d91f54bceea8e02aa48d431ef336ad9e"

    .line 194
    invoke-virtual {v0, v1, v2}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "appKey"

    const-string v2, "d1de6caafbbe8040cd5f016daa77a9f6"

    .line 195
    invoke-virtual {v0, v1, v2}, Lcom/loopj/android/http/RequestParams;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 196
    invoke-static {}, Lcom/yanhua/http/HttpServerReq;->getInstance()Lcom/yanhua/http/HttpServerReq;

    move-result-object v1

    const-string v2, "https://www.pgyer.com/apiv2/app/check"

    invoke-virtual {v1, v2, v0, p0}, Lcom/yanhua/http/HttpServerReq;->postReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void
.end method

.method public static cancelHttpReq(Z)V
    .locals 1

    .line 283
    invoke-static {}, Lcom/yanhua/http/HttpServerReq;->getInstance()Lcom/yanhua/http/HttpServerReq;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/http/HttpServerReq;->cancelReq(Z)V

    return-void
.end method

.method public static downloadApkFile(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const-string v0, "apk"

    .line 202
    invoke-static {p0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    :try_start_0
    new-array v1, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    .line 205
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v3

    const/4 v3, 0x1

    aput-object p1, v1, v3

    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 206
    invoke-static {}, Lcom/yanhua/http/HttpServerReq;->getInstance()Lcom/yanhua/http/HttpServerReq;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/yanhua/http/HttpServerReq;->getReqSyn(Ljava/lang/String;)[B

    move-result-object p0

    if-eqz p0, :cond_1

    .line 208
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->deleteFile(Ljava/lang/String;)Z

    .line 209
    invoke-static {v0}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/FileUtils;->makeDirs(Ljava/lang/String;)Z

    .line 210
    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/FileUtils;->write([BLjava/lang/String;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p0, :cond_1

    return-object p1

    :catch_0
    move-exception p0

    .line 215
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-object v2
.end method

.method public static downloadApkFile(Ljava/lang/String;Lcom/loopj/android/http/FileAsyncHttpResponseHandler;)V
    .locals 2

    .line 269
    new-instance v0, Lcom/yanhua/http/HttpConfig;

    invoke-direct {v0}, Lcom/yanhua/http/HttpConfig;-><init>()V

    const/4 v1, 0x0

    .line 270
    invoke-virtual {v0, v1}, Lcom/yanhua/http/HttpConfig;->setEncodeEnable(Z)V

    .line 271
    invoke-static {}, Lcom/yanhua/http/HttpServerReq;->getInstance()Lcom/yanhua/http/HttpServerReq;

    move-result-object v1

    invoke-virtual {v1, p0, p1, v0}, Lcom/yanhua/http/HttpServerReq;->getReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/AsyncHttpResponseHandler;Lcom/yanhua/http/HttpConfig;)V

    return-void
.end method

.method public static downloadFile(Ljava/lang/String;Lcom/loopj/android/http/FileAsyncHttpResponseHandler;)V
    .locals 1

    const/4 v0, 0x0

    .line 276
    invoke-static {p0, p1, v0}, Lcom/yanhua/femv2/net/HttpHelper;->downloadFile(Ljava/lang/String;Lcom/loopj/android/http/FileAsyncHttpResponseHandler;Lcom/yanhua/http/HttpConfig;)V

    return-void
.end method

.method public static downloadFile(Ljava/lang/String;Lcom/loopj/android/http/FileAsyncHttpResponseHandler;Lcom/yanhua/http/HttpConfig;)V
    .locals 1

    .line 279
    invoke-static {}, Lcom/yanhua/http/HttpServerReq;->getInstance()Lcom/yanhua/http/HttpServerReq;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lcom/yanhua/http/HttpServerReq;->getReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/AsyncHttpResponseHandler;Lcom/yanhua/http/HttpConfig;)V

    return-void
.end method

.method public static downloadFile(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 227
    invoke-static {p0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 231
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/yanhua/http/HttpServerReq;->getInstance()Lcom/yanhua/http/HttpServerReq;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/http/HttpServerReq;->getReqSyn(Ljava/lang/String;)[B

    move-result-object p0

    if-eqz p0, :cond_1

    .line 235
    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/FileUtils;->write([BLjava/lang/String;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0

    :catch_0
    move-exception p0

    .line 240
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_0
    return v1
.end method

.method public static downloadFilenew(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 251
    invoke-static {p0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    invoke-static {p1}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 255
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/yanhua/http/HttpServerReq;->getInstance()Lcom/yanhua/http/HttpServerReq;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/http/HttpServerReq;->getReqSyn(Ljava/lang/String;)[B

    move-result-object p0

    if-eqz p0, :cond_1

    .line 259
    invoke-static {p0, p1}, Lcom/yanhua/femv2/utils/FileUtils;->write([BLjava/lang/String;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :cond_1
    return v1

    :catch_0
    move-exception p0

    .line 264
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_0
    return v1
.end method

.method public static getAuthFile(Ljava/lang/String;)[B
    .locals 4

    .line 103
    invoke-static {}, Lcom/yanhua/http/HttpServerReq;->getInstance()Lcom/yanhua/http/HttpServerReq;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    .line 104
    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getServerRelativeBaseUrl()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    aput-object p0, v1, v2

    .line 103
    invoke-static {v1}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/yanhua/http/HttpServerReq;->getReqSyn(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method public static getCheckApkUpdateInfo()Lcom/yanhua/femv2/support/UpdateCheckApkInfo;
    .locals 10

    .line 150
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 151
    new-instance v1, Lcz/msebera/android/httpclient/message/BasicNameValuePair;

    const-string v2, "_api_key"

    const-string v3, "d91f54bceea8e02aa48d431ef336ad9e"

    invoke-direct {v1, v2, v3}, Lcz/msebera/android/httpclient/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 152
    new-instance v1, Lcz/msebera/android/httpclient/message/BasicNameValuePair;

    const-string v2, "appKey"

    const-string v3, "d1de6caafbbe8040cd5f016daa77a9f6"

    invoke-direct {v1, v2, v3}, Lcz/msebera/android/httpclient/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 155
    :try_start_0
    new-instance v1, Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;

    const-string v2, "utf-8"

    invoke-direct {v1, v0, v2}, Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;-><init>(Ljava/util/List;Ljava/lang/String;)V

    .line 156
    invoke-static {}, Lcom/yanhua/http/HttpServerReq;->getInstance()Lcom/yanhua/http/HttpServerReq;

    move-result-object v0

    const-string v2, "https://www.pgyer.com/apiv2/app/check"

    invoke-virtual {v0, v2, v1}, Lcom/yanhua/http/HttpServerReq;->postReqSynStr(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v0, :cond_1

    .line 162
    :try_start_1
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "data"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 167
    new-instance v0, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;

    const-string v2, "buildVersion"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v2, "buildVersionNo"

    .line 168
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v2, "buildBuildVersion"

    .line 169
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    const-string v2, "buildUpdateDescription"

    .line 170
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v2, "buildShortcutUrl"

    .line 171
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v2, "downloadURL"

    .line 172
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v9}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const-string v1, "3.0.106"

    .line 174
    invoke-virtual {v0}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->getBuildVersion()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/femv2/utils/Util;->compareVersion(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/support/UpdateCheckApkInfo;->setHaveNewVersion(Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1 .. :try_end_1} :catch_1

    return-object v0

    :catch_0
    move-exception v0

    .line 177
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 181
    invoke-virtual {v0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    :cond_1
    :goto_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public static getDevAuthFileLoadInfo(Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 3

    .line 80
    invoke-static {}, Lcom/yanhua/http/HttpServerReq;->getInstance()Lcom/yanhua/http/HttpServerReq;

    move-result-object v0

    const-string v1, "9"

    .line 81
    invoke-static {p0, v1}, Lcom/yanhua/femv2/net/HttpHelper;->getPostEntity(Ljava/lang/String;Ljava/lang/String;)Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;

    move-result-object p0

    const-string v1, "CCDPWebServer/CCDP2Server.aspx"

    .line 80
    invoke-virtual {v0, v1, p0}, Lcom/yanhua/http/HttpServerReq;->postReqSynStr(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 84
    :cond_0
    new-instance v1, Lcom/thoughtworks/xstream/XStream;

    invoke-direct {v1}, Lcom/thoughtworks/xstream/XStream;-><init>()V

    .line 85
    const-class v2, Lcom/yanhua/femv2/xml/mode/ServerRsp;

    invoke-virtual {v1, v2}, Lcom/thoughtworks/xstream/XStream;->processAnnotations(Ljava/lang/Class;)V

    .line 86
    invoke-virtual {v1, p0}, Lcom/thoughtworks/xstream/XStream;->fromXML(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/yanhua/femv2/xml/mode/ServerRsp;

    if-eqz p0, :cond_1

    .line 88
    iget-object v1, p0, Lcom/yanhua/femv2/xml/mode/ServerRsp;->CodeType:Ljava/lang/String;

    const-string v2, "0"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 89
    new-instance v1, Ljava/lang/String;

    iget-object p0, p0, Lcom/yanhua/femv2/xml/mode/ServerRsp;->CodeData:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {p0, v2}, Lcom/loopj/android/http/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    invoke-static {p0, v2}, Lcom/loopj/android/http/Base64;->decode([BI)[B

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/String;-><init>([B)V

    .line 91
    :try_start_0
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "modules"

    .line 92
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 94
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    return-object v0
.end method

.method public static getDevAuthInfoList(Ljava/lang/String;)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;",
            ">;"
        }
    .end annotation

    .line 47
    invoke-static {}, Lcom/yanhua/http/HttpServerReq;->getInstance()Lcom/yanhua/http/HttpServerReq;

    move-result-object v0

    const-string v1, "10"

    .line 48
    invoke-static {p0, v1}, Lcom/yanhua/femv2/net/HttpHelper;->getPostEntity(Ljava/lang/String;Ljava/lang/String;)Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;

    move-result-object p0

    const-string v1, "CCDPWebServer/CCDP2Server.aspx"

    .line 47
    invoke-virtual {v0, v1, p0}, Lcom/yanhua/http/HttpServerReq;->postReqSyn(Ljava/lang/String;Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;)[B

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 51
    :cond_0
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p0}, Ljava/lang/String;-><init>([B)V

    .line 52
    new-instance p0, Lcom/thoughtworks/xstream/XStream;

    invoke-direct {p0}, Lcom/thoughtworks/xstream/XStream;-><init>()V

    .line 53
    const-class v2, Lcom/yanhua/femv2/xml/mode/ServerRsp;

    invoke-virtual {p0, v2}, Lcom/thoughtworks/xstream/XStream;->processAnnotations(Ljava/lang/Class;)V

    .line 54
    invoke-virtual {p0, v1}, Lcom/thoughtworks/xstream/XStream;->fromXML(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/yanhua/femv2/xml/mode/ServerRsp;

    if-eqz p0, :cond_2

    .line 56
    iget-object v1, p0, Lcom/yanhua/femv2/xml/mode/ServerRsp;->CodeType:Ljava/lang/String;

    const-string v2, "0"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 57
    new-instance v1, Ljava/lang/String;

    iget-object p0, p0, Lcom/yanhua/femv2/xml/mode/ServerRsp;->CodeData:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {p0, v2}, Lcom/loopj/android/http/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    invoke-static {p0, v2}, Lcom/loopj/android/http/Base64;->decode([BI)[B

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/String;-><init>([B)V

    .line 59
    :try_start_0
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "modules"

    .line 60
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 61
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 62
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 63
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 64
    new-instance v10, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;

    const-string v4, "functionId"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v4, "functionName"

    .line 65
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v4, "authorizedTime"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v4, "functionNameEn"

    .line 66
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    move-object v4, v10

    invoke-direct/range {v4 .. v9}, Lcom/yanhua/femv2/device/mode/DeviceAuthInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 67
    invoke-interface {v1, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1

    :catch_0
    move-exception p0

    .line 71
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    return-object v0
.end method

.method public static getFileBytes(Ljava/lang/String;)[B
    .locals 1

    .line 332
    invoke-static {}, Lcom/yanhua/http/HttpServerReq;->getInstance()Lcom/yanhua/http/HttpServerReq;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/yanhua/http/HttpServerReq;->getReqSyn(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method public static getFileSize(Ljava/lang/String;I)J
    .locals 3

    const-string v0, "HttpHelper"

    const-string v1, "getFileSize"

    .line 300
    invoke-static {v0, v1, p0}, Lcom/yanhua/log/FLog;->log(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 v0, 0x0

    .line 302
    :try_start_0
    sput-wide v0, Lcom/yanhua/femv2/net/HttpHelper;->mFileSize:J

    .line 303
    invoke-static {}, Lcom/yanhua/femv2/common/AppContext;->getExecutorService()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/net/HttpHelper$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/net/HttpHelper$1;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 320
    sget-object p0, Lcom/yanhua/femv2/net/HttpHelper;->mGetFileSizeLock:Ljava/lang/Object;

    monitor-enter p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 321
    :try_start_1
    sget-object v0, Lcom/yanhua/femv2/net/HttpHelper;->mGetFileSizeLock:Ljava/lang/Object;

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Ljava/lang/Object;->wait(J)V

    .line 322
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 323
    :try_start_2
    sget-wide p0, Lcom/yanhua/femv2/net/HttpHelper;->mFileSize:J
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-wide p0

    :catchall_0
    move-exception p1

    .line 322
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p0

    .line 325
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const-wide/16 p0, -0x1

    return-wide p0
.end method

.method private static getJSONObjectArgs(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    .locals 1

    .line 108
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 110
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    .line 112
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static getPostEntity(Ljava/lang/String;Ljava/lang/String;)Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;
    .locals 2

    const-string v0, "0"

    const/4 v1, 0x0

    .line 118
    invoke-static {p0, v0, p1, v1}, Lcom/yanhua/femv2/net/HttpHelper;->getPostEntity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;

    move-result-object p0

    return-object p0
.end method

.method private static getPostEntity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;
    .locals 1

    const-string v0, "0"

    .line 121
    invoke-static {p0, v0, p1, p2}, Lcom/yanhua/femv2/net/HttpHelper;->getPostEntity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;

    move-result-object p0

    return-object p0
.end method

.method private static getPostEntity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;
    .locals 4

    const-string v0, "deviceId"

    .line 126
    invoke-static {v0, p0}, Lcom/yanhua/femv2/net/HttpHelper;->getJSONObjectArgs(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 129
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 130
    new-instance v2, Lcz/msebera/android/httpclient/message/BasicNameValuePair;

    const-string v3, "DataType"

    invoke-direct {v2, v3, p1}, Lcz/msebera/android/httpclient/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 131
    new-instance p1, Lcz/msebera/android/httpclient/message/BasicNameValuePair;

    const-string v2, "ServerType"

    invoke-direct {p1, v2, p2}, Lcz/msebera/android/httpclient/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 132
    new-instance p1, Lcz/msebera/android/httpclient/message/BasicNameValuePair;

    .line 133
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    const/4 p2, 0x0

    invoke-static {p0, p2}, Lcom/loopj/android/http/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0

    const-string p2, "DataPack"

    invoke-direct {p1, p2, p0}, Lcz/msebera/android/httpclient/message/BasicNameValuePair;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 135
    :try_start_0
    new-instance p0, Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;

    if-nez p3, :cond_1

    const-string p3, "utf-8"

    :cond_1
    invoke-direct {p0, v1, p3}, Lcz/msebera/android/httpclient/client/entity/UrlEncodedFormEntity;-><init>(Ljava/util/List;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 137
    invoke-virtual {p0}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    return-object v0
.end method

.method public static getReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V
    .locals 1

    .line 288
    invoke-static {}, Lcom/yanhua/http/HttpServerReq;->getInstance()Lcom/yanhua/http/HttpServerReq;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lcom/yanhua/http/HttpServerReq;->getReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void
.end method

.method public static postReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V
    .locals 1

    const/4 v0, 0x0

    .line 294
    invoke-static {p0, p1, v0, p2}, Lcom/yanhua/femv2/net/HttpHelper;->postReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/http/HttpConfig;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void
.end method

.method public static postReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/http/HttpConfig;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V
    .locals 1

    .line 291
    invoke-static {}, Lcom/yanhua/http/HttpServerReq;->getInstance()Lcom/yanhua/http/HttpServerReq;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p3, p2}, Lcom/yanhua/http/HttpServerReq;->postReqAsyn(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;Lcom/yanhua/http/HttpConfig;)V

    return-void
.end method
