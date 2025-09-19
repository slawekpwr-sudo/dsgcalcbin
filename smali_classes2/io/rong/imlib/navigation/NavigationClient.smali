.class public Lio/rong/imlib/navigation/NavigationClient;
.super Ljava/lang/Object;
.source "NavigationClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imlib/navigation/NavigationClient$SingletonHolder;
    }
.end annotation


# static fields
.field private static final NAVIGATION_HTTPS_URL:Ljava/lang/String; = "https://nav.cn.ronghub.com/navi.xml"

.field private static final NAVIGATION_HTTP_IP_URL:Ljava/lang/String; = "http://%s/navi.xml"

.field private static final NAVIGATION_HTTP_URL:Ljava/lang/String; = "http://nav.cn.ronghub.com/navi.xml"

.field private static final TAG:Ljava/lang/String; = "NavigationClient"

.field private static naviUrl:Ljava/lang/String; = "http://nav.cn.ronghub.com/navi.xml"


# instance fields
.field private context:Landroid/content/Context;

.field private executor:Ljava/util/concurrent/ExecutorService;

.field private isRetrying:Z

.field private navigationObserver:Lio/rong/imlib/navigation/NavigationObserver;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 43
    iput-boolean v0, p0, Lio/rong/imlib/navigation/NavigationClient;->isRetrying:Z

    .line 46
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/navigation/NavigationClient;->executor:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method synthetic constructor <init>(Lio/rong/imlib/navigation/NavigationClient$1;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lio/rong/imlib/navigation/NavigationClient;-><init>()V

    return-void
.end method

.method static synthetic access$200(Lio/rong/imlib/navigation/NavigationClient;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2, p3}, Lio/rong/imlib/navigation/NavigationClient;->requestAndRetry(Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method private cacheLastSuccessIp()Ljava/lang/String;
    .locals 2

    .line 324
    sget-object v0, Lio/rong/imlib/navigation/NavigationClient;->naviUrl:Ljava/lang/String;

    invoke-static {v0}, Lio/rong/imlib/navigation/NavigationClient;->getHostIp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 325
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 326
    iget-object v1, p0, Lio/rong/imlib/navigation/NavigationClient;->context:Landroid/content/Context;

    invoke-static {v1, v0}, Lio/rong/imlib/navigation/NavigationCacheHelper;->updateLastSuccessIp(Landroid/content/Context;Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method

.method private createConnection(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 280
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "https"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 281
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https for navi: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NavigationClient"

    invoke-static {v1, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 283
    invoke-static {}, Lio/rong/common/SSLUtils;->getSSLContext()Ljavax/net/ssl/SSLContext;

    move-result-object p1

    .line 284
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    .line 285
    invoke-virtual {p1}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    goto :goto_0

    .line 288
    :cond_0
    new-instance p1, Ljava/net/URL;

    sget-object v0, Lio/rong/imlib/navigation/NavigationClient;->naviUrl:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 289
    invoke-virtual {p1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Ljava/net/HttpURLConnection;

    :goto_0
    const/16 p1, 0x7530

    .line 291
    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 292
    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 p1, 0x0

    .line 293
    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    const-string p1, "POST"

    .line 295
    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string p1, "Connection"

    const-string v1, "Close"

    .line 296
    invoke-virtual {v0, p1, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "User-Agent"

    const-string v1, "RongCloud"

    .line 297
    invoke-virtual {v0, p1, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 298
    invoke-static {}, Lio/rong/imlib/navigation/NavigationClient;->getNavHost()Ljava/lang/String;

    move-result-object p1

    .line 299
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "Host"

    .line 300
    invoke-virtual {v0, v1, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 303
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "token="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "UTF-8"

    invoke-static {p3, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 304
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&v=2.9.1"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 305
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&p=Android"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 306
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    const-string v2, "Content-Length"

    invoke-virtual {v0, v2, p3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string p3, "Content-type"

    const-string v2, "application/x-www-form-urlencoded"

    .line 307
    invoke-virtual {v0, p3, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string p3, "appId"

    .line 308
    invoke-virtual {v0, p3, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x1

    .line 310
    invoke-virtual {v0, p2}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 311
    invoke-virtual {v0, p2}, Ljava/net/HttpURLConnection;->setDoInput(Z)V

    .line 313
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p2

    .line 314
    new-instance p3, Ljava/io/BufferedWriter;

    new-instance v2, Ljava/io/OutputStreamWriter;

    invoke-direct {v2, p2, v1}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V

    invoke-direct {p3, v2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 315
    invoke-virtual {p3, p1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 316
    invoke-virtual {p3}, Ljava/io/BufferedWriter;->flush()V

    .line 317
    invoke-virtual {p3}, Ljava/io/BufferedWriter;->close()V

    .line 318
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    return-object v0
.end method

.method private static getHostIp(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    const-string v0, "catch"

    const-string v1, "L-dns_parse-F"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v4, 0x800

    const/4 v5, 0x2

    .line 348
    :try_start_0
    new-instance v6, Ljava/net/URL;

    invoke-direct {v6, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 349
    invoke-virtual {v6}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p0

    .line 350
    invoke-static {p0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object p0

    .line 351
    invoke-virtual {p0}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-array v0, v5, [Ljava/lang/Object;

    const-string v6, "Exception"

    aput-object v6, v0, v2

    .line 359
    invoke-static {p0}, Lio/rong/common/fwlog/FwLog;->stackToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    aput-object p0, v0, v3

    const-string p0, "catch|stacks"

    invoke-static {v5, v4, v1, p0, v0}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    :catch_1
    move-exception p0

    new-array v3, v3, [Ljava/lang/Object;

    const-string v6, "UnknownHostException"

    aput-object v6, v3, v2

    .line 356
    invoke-static {v5, v4, v1, v0, v3}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 357
    invoke-virtual {p0}, Ljava/net/UnknownHostException;->printStackTrace()V

    goto :goto_0

    :catch_2
    move-exception p0

    new-array v3, v3, [Ljava/lang/Object;

    const-string v6, "MalformedURLException"

    aput-object v6, v3, v2

    .line 353
    invoke-static {v5, v4, v1, v0, v3}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 354
    invoke-virtual {p0}, Ljava/net/MalformedURLException;->printStackTrace()V

    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getInstance()Lio/rong/imlib/navigation/NavigationClient;
    .locals 1

    .line 54
    invoke-static {}, Lio/rong/imlib/navigation/NavigationClient$SingletonHolder;->access$100()Lio/rong/imlib/navigation/NavigationClient;

    move-result-object v0

    return-object v0
.end method

.method private static getNavHost()Ljava/lang/String;
    .locals 4

    .line 333
    :try_start_0
    new-instance v0, Ljava/net/URL;

    sget-object v1, Lio/rong/imlib/navigation/NavigationClient;->naviUrl:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 334
    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v1

    .line 335
    invoke-virtual {v0}, Ljava/net/URL;->getPort()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    .line 336
    invoke-virtual {v0}, Ljava/net/URL;->getDefaultPort()I

    move-result v3

    invoke-virtual {v0}, Ljava/net/URL;->getPort()I

    move-result v0

    if-eq v3, v0, :cond_0

    .line 337
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-object v1

    :catch_0
    move-exception v0

    .line 341
    invoke-virtual {v0}, Ljava/net/MalformedURLException;->printStackTrace()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public static getNaviDomain()Ljava/lang/String;
    .locals 1

    .line 66
    sget-object v0, Lio/rong/imlib/navigation/NavigationClient;->naviUrl:Ljava/lang/String;

    return-object v0
.end method

.method private request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 20

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    const-string v5, ", force = "

    const-string v6, "request end: "

    const/4 v7, 0x2

    new-array v8, v7, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v0, v8, v9

    .line 201
    invoke-static/range {p1 .. p1}, Lio/rong/imlib/navigation/NavigationClient;->getHostIp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x1

    aput-object v10, v8, v11

    const/4 v10, 0x4

    const/16 v12, 0x10

    const-string v13, "L-get_navi-T"

    const-string v14, "url|ip"

    invoke-static {v10, v12, v13, v14, v8}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 202
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "[connect] request "

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, ", appKey:"

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, ", token: "

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, ", forceUpdate:"

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v13, "NavigationClient"

    invoke-static {v13, v8}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    .line 211
    :try_start_0
    invoke-direct/range {p0 .. p3}, Lio/rong/imlib/navigation/NavigationClient;->createConnection(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v16
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_5
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 212
    :try_start_1
    invoke-virtual/range {v16 .. v16}, Ljava/net/HttpURLConnection;->connect()V

    .line 214
    invoke-virtual/range {v16 .. v16}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v8
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    const/16 v10, 0xc8

    if-eq v8, v10, :cond_0

    .line 217
    :try_start_2
    invoke-virtual/range {v16 .. v16}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v10
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v2, v0

    const/4 v12, 0x0

    goto/16 :goto_b

    :catch_0
    move-exception v0

    move v9, v8

    move-object/from16 v8, v16

    const/4 v12, 0x0

    goto/16 :goto_8

    .line 219
    :cond_0
    :try_start_3
    invoke-virtual/range {v16 .. v16}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v10

    .line 222
    :goto_0
    new-instance v12, Ljava/io/BufferedInputStream;

    invoke-direct {v12, v10}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 223
    :try_start_4
    new-instance v10, Ljava/io/ByteArrayOutputStream;

    const/16 v7, 0x200

    invoke-direct {v10, v7}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 225
    :goto_1
    invoke-virtual {v12}, Ljava/io/BufferedInputStream;->read()I

    move-result v7

    const/4 v11, -0x1

    if-eq v7, v11, :cond_1

    .line 226
    invoke-virtual {v10, v7}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/4 v11, 0x1

    goto :goto_1

    .line 228
    :cond_1
    new-instance v7, Ljava/lang/String;

    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v10

    const-string v11, "utf-8"

    invoke-direct {v7, v10, v11}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 229
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    sub-long/2addr v10, v14

    const-string v14, "L-get_navi-R"

    const-string v15, "code|url|duration"

    const/4 v9, 0x3

    new-array v9, v9, [Ljava/lang/Object;

    .line 230
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    const/16 v18, 0x0

    aput-object v19, v9, v18

    const/16 v17, 0x1

    aput-object v0, v9, v17

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    const/4 v11, 0x2

    aput-object v10, v9, v11

    const/4 v10, 0x4

    const/16 v11, 0x10

    invoke-static {v10, v11, v14, v15, v9}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 231
    iget-object v9, v1, Lio/rong/imlib/navigation/NavigationClient;->context:Landroid/content/Context;

    invoke-static {v9, v7, v8}, Lio/rong/imlib/navigation/NavigationCacheHelper;->decode2File(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v9

    .line 232
    iget-object v10, v1, Lio/rong/imlib/navigation/NavigationClient;->context:Landroid/content/Context;

    invoke-static {v10}, Lio/rong/imlib/navigation/NavigationCacheHelper;->getUserId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v10
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    const-string v11, "L-decode_navi-S"

    if-nez v9, :cond_3

    :try_start_5
    const-string v7, "code"

    const/4 v14, 0x1

    new-array v15, v14, [Ljava/lang/Object;

    .line 234
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v14, 0x0

    aput-object v9, v15, v14

    const/4 v9, 0x4

    const/16 v14, 0x10

    invoke-static {v9, v14, v11, v7, v15}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 235
    iget-object v7, v1, Lio/rong/imlib/navigation/NavigationClient;->context:Landroid/content/Context;

    invoke-static {v7}, Lio/rong/imlib/navigation/NavigationCacheHelper;->clearComplexConnectionEntries(Landroid/content/Context;)V

    .line 236
    iget-object v7, v1, Lio/rong/imlib/navigation/NavigationClient;->navigationObserver:Lio/rong/imlib/navigation/NavigationObserver;

    if-eqz v7, :cond_2

    .line 237
    iget-object v7, v1, Lio/rong/imlib/navigation/NavigationClient;->context:Landroid/content/Context;

    invoke-static {v7}, Lio/rong/imlib/navigation/NavigationCacheHelper;->getSortedComplexConnectionEntries(Landroid/content/Context;)[Lio/rong/imlib/NativeObject$ConnectionEntry;

    move-result-object v7

    .line 238
    iget-object v9, v1, Lio/rong/imlib/navigation/NavigationClient;->navigationObserver:Lio/rong/imlib/navigation/NavigationObserver;

    invoke-interface {v9, v10, v7}, Lio/rong/imlib/navigation/NavigationObserver;->onSuccess(Ljava/lang/String;[Lio/rong/imlib/NativeObject$ConnectionEntry;)V

    .line 240
    :cond_2
    iget-object v7, v1, Lio/rong/imlib/navigation/NavigationClient;->context:Landroid/content/Context;

    invoke-static {v7, v2, v3}, Lio/rong/imlib/navigation/NavigationCacheHelper;->cacheRequest(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 241
    invoke-direct/range {p0 .. p0}, Lio/rong/imlib/navigation/NavigationClient;->cacheLastSuccessIp()Ljava/lang/String;

    .line 242
    iget-object v2, v1, Lio/rong/imlib/navigation/NavigationClient;->context:Landroid/content/Context;

    invoke-static {v2, v0}, Lio/rong/imlib/navigation/NavigationCacheHelper;->cacheLastSuccessNaviDomain(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    const-string v0, "code|data"

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Object;

    .line 244
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v14, 0x0

    aput-object v2, v3, v14

    const-string v2, "\\n"

    const-string v14, ""

    invoke-virtual {v7, v2, v14}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v14, 0x1

    aput-object v2, v3, v14

    const/16 v2, 0x10

    const/4 v14, 0x2

    invoke-static {v14, v2, v11, v0, v3}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 245
    iget-object v0, v1, Lio/rong/imlib/navigation/NavigationClient;->navigationObserver:Lio/rong/imlib/navigation/NavigationObserver;

    if-eqz v0, :cond_4

    .line 246
    iget-object v0, v1, Lio/rong/imlib/navigation/NavigationClient;->navigationObserver:Lio/rong/imlib/navigation/NavigationObserver;

    const/4 v2, 0x0

    invoke-interface {v0, v10, v2, v9}, Lio/rong/imlib/navigation/NavigationObserver;->onError(Ljava/lang/String;[Lio/rong/imlib/NativeObject$ConnectionEntry;I)V

    .line 248
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "request failure : "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", data = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Lio/rong/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 261
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 264
    :try_start_6
    invoke-virtual {v12}, Ljava/io/BufferedInputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1

    goto :goto_3

    :catch_1
    move-exception v0

    move-object v2, v0

    .line 266
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    :goto_3
    if-eqz v16, :cond_5

    .line 270
    invoke-virtual/range {v16 .. v16}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_5
    const/16 v17, 0x1

    goto/16 :goto_a

    :catchall_1
    move-exception v0

    goto :goto_6

    :catch_2
    move-exception v0

    goto :goto_4

    :catchall_2
    move-exception v0

    const/4 v2, 0x0

    move-object v12, v2

    goto :goto_6

    :catch_3
    move-exception v0

    const/4 v2, 0x0

    move-object v12, v2

    :goto_4
    move v9, v8

    move-object/from16 v8, v16

    goto :goto_8

    :catchall_3
    move-exception v0

    const/4 v2, 0x0

    move-object v12, v2

    goto :goto_5

    :catch_4
    move-exception v0

    const/4 v2, 0x0

    move-object v12, v2

    move-object/from16 v8, v16

    goto :goto_7

    :catchall_4
    move-exception v0

    const/4 v2, 0x0

    move-object v12, v2

    move-object/from16 v16, v12

    :goto_5
    const/4 v8, 0x0

    :goto_6
    move-object v2, v0

    goto/16 :goto_b

    :catch_5
    move-exception v0

    const/4 v2, 0x0

    move-object v8, v2

    move-object v12, v8

    :goto_7
    const/4 v9, 0x0

    :goto_8
    const/16 v2, 0x800

    :try_start_7
    const-string v3, "L-crash_ipc_ept-F"

    const-string v7, "stacks"

    const/4 v10, 0x1

    new-array v10, v10, [Ljava/lang/Object;

    .line 252
    invoke-static {v0}, Lio/rong/common/fwlog/FwLog;->stackToString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v11

    const/16 v18, 0x0

    aput-object v11, v10, v18

    const/4 v11, 0x2

    invoke-static {v11, v2, v3, v7, v10}, Lio/rong/common/fwlog/FwLog;->write(IILjava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 253
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 254
    iget-object v0, v1, Lio/rong/imlib/navigation/NavigationClient;->context:Landroid/content/Context;

    invoke-static {v0}, Lio/rong/imlib/navigation/NavigationCacheHelper;->getLastSuccessIp(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 255
    iget-object v2, v1, Lio/rong/imlib/navigation/NavigationClient;->navigationObserver:Lio/rong/imlib/navigation/NavigationObserver;

    if-eqz v2, :cond_7

    iget-boolean v2, v1, Lio/rong/imlib/navigation/NavigationClient;->isRetrying:Z

    if-nez v2, :cond_6

    if-nez v0, :cond_7

    .line 256
    :cond_6
    iget-object v0, v1, Lio/rong/imlib/navigation/NavigationClient;->context:Landroid/content/Context;

    invoke-static {v0}, Lio/rong/imlib/navigation/NavigationCacheHelper;->getUserId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 257
    iget-object v2, v1, Lio/rong/imlib/navigation/NavigationClient;->context:Landroid/content/Context;

    invoke-static {v2}, Lio/rong/imlib/navigation/NavigationCacheHelper;->getSortedComplexConnectionEntries(Landroid/content/Context;)[Lio/rong/imlib/NativeObject$ConnectionEntry;

    move-result-object v2

    .line 258
    iget-object v3, v1, Lio/rong/imlib/navigation/NavigationClient;->navigationObserver:Lio/rong/imlib/navigation/NavigationObserver;

    const/16 v7, 0x7534

    invoke-interface {v3, v0, v2, v7}, Lio/rong/imlib/navigation/NavigationObserver;->onError(Ljava/lang/String;[Lio/rong/imlib/NativeObject$ConnectionEntry;I)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 261
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v12, :cond_8

    .line 264
    :try_start_8
    invoke-virtual {v12}, Ljava/io/BufferedInputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_6

    goto :goto_9

    :catch_6
    move-exception v0

    move-object v2, v0

    .line 266
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    :cond_8
    :goto_9
    if-eqz v8, :cond_9

    .line 270
    invoke-virtual {v8}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_9
    const/16 v17, 0x0

    :goto_a
    return v17

    :catchall_5
    move-exception v0

    move-object v2, v0

    move-object/from16 v16, v8

    move v8, v9

    .line 261
    :goto_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Lio/rong/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v12, :cond_a

    .line 264
    :try_start_9
    invoke-virtual {v12}, Ljava/io/BufferedInputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_7

    goto :goto_c

    :catch_7
    move-exception v0

    move-object v3, v0

    .line 266
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    :cond_a
    :goto_c
    if-eqz v16, :cond_b

    .line 270
    invoke-virtual/range {v16 .. v16}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_b
    throw v2
.end method

.method private requestAndRetry(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 3

    const/4 v0, 0x0

    .line 188
    iput-boolean v0, p0, Lio/rong/imlib/navigation/NavigationClient;->isRetrying:Z

    .line 189
    sget-object v1, Lio/rong/imlib/navigation/NavigationClient;->naviUrl:Ljava/lang/String;

    invoke-direct {p0, v1, p1, p2, p3}, Lio/rong/imlib/navigation/NavigationClient;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    .line 191
    iget-object v1, p0, Lio/rong/imlib/navigation/NavigationClient;->context:Landroid/content/Context;

    invoke-static {v1}, Lio/rong/imlib/navigation/NavigationCacheHelper;->getLastSuccessIp(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 192
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    const/4 v2, 0x1

    .line 193
    iput-boolean v2, p0, Lio/rong/imlib/navigation/NavigationClient;->isRetrying:Z

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v0

    const-string v0, "http://%s/navi.xml"

    .line 194
    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 195
    invoke-direct {p0, v0, p1, p2, p3}, Lio/rong/imlib/navigation/NavigationClient;->request(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    :cond_0
    return-void
.end method


# virtual methods
.method public addObserver(Lio/rong/imlib/navigation/NavigationObserver;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lio/rong/imlib/navigation/NavigationClient;->navigationObserver:Lio/rong/imlib/navigation/NavigationObserver;

    return-void
.end method

.method public clearCache(Landroid/content/Context;)V
    .locals 0

    .line 160
    invoke-static {p1}, Lio/rong/imlib/navigation/NavigationCacheHelper;->clearCache(Landroid/content/Context;)V

    return-void
.end method

.method public clearCacheTime(Landroid/content/Context;)V
    .locals 2

    const-wide/16 v0, 0x0

    .line 164
    invoke-static {p1, v0, v1}, Lio/rong/imlib/navigation/NavigationCacheHelper;->updateTime(Landroid/content/Context;J)V

    return-void
.end method

.method public clearObserver()V
    .locals 1

    const/4 v0, 0x0

    .line 74
    iput-object v0, p0, Lio/rong/imlib/navigation/NavigationClient;->navigationObserver:Lio/rong/imlib/navigation/NavigationObserver;

    return-void
.end method

.method public getCMPServer()Ljava/lang/String;
    .locals 1

    .line 78
    iget-object v0, p0, Lio/rong/imlib/navigation/NavigationClient;->context:Landroid/content/Context;

    invoke-static {v0}, Lio/rong/imlib/navigation/NavigationCacheHelper;->getCMPServer(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCMPServerString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 86
    iput-object p1, p0, Lio/rong/imlib/navigation/NavigationClient;->context:Landroid/content/Context;

    .line 88
    sget-object v0, Lio/rong/imlib/navigation/NavigationClient;->naviUrl:Ljava/lang/String;

    invoke-static {p1, p2, p3, v0}, Lio/rong/imlib/navigation/NavigationCacheHelper;->isCacheValid(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const-string v1, "NavigationClient"

    if-eqz v0, :cond_0

    const-string p2, "[connect] isCacheValid:true"

    .line 89
    invoke-static {v1, p2}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    iget-object p2, p0, Lio/rong/imlib/navigation/NavigationClient;->navigationObserver:Lio/rong/imlib/navigation/NavigationObserver;

    if-eqz p2, :cond_1

    .line 91
    invoke-static {p1}, Lio/rong/imlib/navigation/NavigationCacheHelper;->getSortedComplexConnectionEntries(Landroid/content/Context;)[Lio/rong/imlib/NativeObject$ConnectionEntry;

    move-result-object p2

    .line 92
    invoke-static {p1}, Lio/rong/imlib/navigation/NavigationCacheHelper;->getUserId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    .line 93
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "[connect] cmp from cache: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lio/rong/imlib/NativeClient;->connectionEntryArrayToString([Lio/rong/imlib/NativeObject$ConnectionEntry;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v1, p3}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    iget-object p3, p0, Lio/rong/imlib/navigation/NavigationClient;->navigationObserver:Lio/rong/imlib/navigation/NavigationObserver;

    invoke-interface {p3, p1, p2}, Lio/rong/imlib/navigation/NavigationObserver;->onSuccess(Ljava/lang/String;[Lio/rong/imlib/NativeObject$ConnectionEntry;)V

    goto :goto_0

    :cond_0
    const-string p1, "[connect] isCacheValid:false"

    .line 97
    invoke-static {v1, p1}, Lio/rong/common/RLog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    iget-object p1, p0, Lio/rong/imlib/navigation/NavigationClient;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lio/rong/imlib/navigation/NavigationClient$1;

    invoke-direct {v0, p0, p2, p3}, Lio/rong/imlib/navigation/NavigationClient$1;-><init>(Lio/rong/imlib/navigation/NavigationClient;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    :cond_1
    :goto_0
    return-void
.end method

.method public getLastCachedTime()J
    .locals 2

    .line 82
    invoke-static {}, Lio/rong/imlib/navigation/NavigationCacheHelper;->getCachedTime()J

    move-result-wide v0

    return-wide v0
.end method

.method public getLocationConfig(Landroid/content/Context;)Lio/rong/imlib/navigation/LocationConfig;
    .locals 0

    .line 184
    invoke-static {p1}, Lio/rong/imlib/navigation/NavigationCacheHelper;->getLocationConfig(Landroid/content/Context;)Lio/rong/imlib/navigation/LocationConfig;

    move-result-object p1

    return-object p1
.end method

.method public getMediaServer(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 172
    invoke-static {p1}, Lio/rong/imlib/navigation/NavigationCacheHelper;->getMediaServer(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getUserId(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 141
    invoke-static {p1}, Lio/rong/imlib/navigation/NavigationCacheHelper;->getUserId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getVoIPCallInfo(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 168
    invoke-static {p1}, Lio/rong/imlib/navigation/NavigationCacheHelper;->getVoIPCallInfo(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public isChatroomHistoryEnabled(Landroid/content/Context;)Z
    .locals 0

    .line 180
    invoke-static {p1}, Lio/rong/imlib/navigation/NavigationCacheHelper;->isChatroomHistoryEnabled(Landroid/content/Context;)Z

    move-result p1

    return p1
.end method

.method public isGetRemoteHistoryEnabled(Landroid/content/Context;)Z
    .locals 0

    .line 176
    invoke-static {p1}, Lio/rong/imlib/navigation/NavigationCacheHelper;->isGetRemoteEnabled(Landroid/content/Context;)Z

    move-result p1

    return p1
.end method

.method public isJoinMChatroomEnabled(Landroid/content/Context;)Z
    .locals 0

    .line 137
    invoke-static {p1}, Lio/rong/imlib/navigation/NavigationCacheHelper;->isJoinMChatroomEnabled(Landroid/content/Context;)Z

    move-result p1

    return p1
.end method

.method public isMPOpened(Landroid/content/Context;)Z
    .locals 0

    .line 115
    invoke-static {p1}, Lio/rong/imlib/navigation/NavigationCacheHelper;->isMPOpened(Landroid/content/Context;)Z

    move-result p1

    return p1
.end method

.method public isUSOpened(Landroid/content/Context;)Z
    .locals 0

    .line 125
    invoke-static {p1}, Lio/rong/imlib/navigation/NavigationCacheHelper;->isUSOpened(Landroid/content/Context;)Z

    move-result p1

    return p1
.end method

.method public requestCmpIfNeed(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 149
    invoke-static {p1}, Lio/rong/imlib/navigation/NavigationCacheHelper;->isCacheTimeout(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 150
    iget-object p1, p0, Lio/rong/imlib/navigation/NavigationClient;->executor:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lio/rong/imlib/navigation/NavigationClient$2;

    invoke-direct {v0, p0, p2, p3}, Lio/rong/imlib/navigation/NavigationClient$2;-><init>(Lio/rong/imlib/navigation/NavigationClient;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    :cond_0
    return-void
.end method

.method public resetNaviDomain()V
    .locals 1

    const-string v0, "http://nav.cn.ronghub.com/navi.xml"

    .line 62
    sput-object v0, Lio/rong/imlib/navigation/NavigationClient;->naviUrl:Ljava/lang/String;

    return-void
.end method

.method public setNaviDomain(Ljava/lang/String;)V
    .locals 0

    .line 58
    sput-object p1, Lio/rong/imlib/navigation/NavigationClient;->naviUrl:Ljava/lang/String;

    return-void
.end method
