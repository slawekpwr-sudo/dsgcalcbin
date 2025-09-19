.class public Lcom/umeng/message/utils/HttpRequest;
.super Ljava/lang/Object;
.source "HttpRequest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/message/utils/HttpRequest$e;,
        Lcom/umeng/message/utils/HttpRequest$c;,
        Lcom/umeng/message/utils/HttpRequest$b;,
        Lcom/umeng/message/utils/HttpRequest$d;,
        Lcom/umeng/message/utils/HttpRequest$HttpRequestException;,
        Lcom/umeng/message/utils/HttpRequest$a;,
        Lcom/umeng/message/utils/HttpRequest$ConnectionFactory;
    }
.end annotation


# static fields
.field private static final BOUNDARY:Ljava/lang/String; = "00content0boundary00"

.field public static final CHARSET_UTF8:Ljava/lang/String; = "UTF-8"

.field private static CONNECTION_FACTORY:Lcom/umeng/message/utils/HttpRequest$ConnectionFactory; = null

.field public static final CONTENT_TYPE_FORM:Ljava/lang/String; = "application/x-www-form-urlencoded"

.field public static final CONTENT_TYPE_JSON:Ljava/lang/String; = "application/json"

.field private static final CONTENT_TYPE_MULTIPART:Ljava/lang/String; = "multipart/form-data; boundary=00content0boundary00"

.field public static final CONTENT_TYPE_THRIFT:Ljava/lang/String; = "application/thrift"

.field private static final CRLF:Ljava/lang/String; = "\r\n"

.field private static final EMPTY_STRINGS:[Ljava/lang/String;

.field public static final ENCODING_GZIP:Ljava/lang/String; = "gzip"

.field public static final HEADER_ACCEPT:Ljava/lang/String; = "Accept"

.field public static final HEADER_ACCEPT_CHARSET:Ljava/lang/String; = "Accept-Charset"

.field public static final HEADER_ACCEPT_ENCODING:Ljava/lang/String; = "Accept-Encoding"

.field public static final HEADER_AUTHORIZATION:Ljava/lang/String; = "Authorization"

.field public static final HEADER_CACHE_CONTROL:Ljava/lang/String; = "Cache-Control"

.field public static final HEADER_CONTENT_ENCODING:Ljava/lang/String; = "Content-Encoding"

.field public static final HEADER_CONTENT_LENGTH:Ljava/lang/String; = "Content-Length"

.field public static final HEADER_CONTENT_TYPE:Ljava/lang/String; = "Content-Type"

.field public static final HEADER_DATE:Ljava/lang/String; = "Date"

.field public static final HEADER_ETAG:Ljava/lang/String; = "ETag"

.field public static final HEADER_EXPIRES:Ljava/lang/String; = "Expires"

.field public static final HEADER_IF_NONE_MATCH:Ljava/lang/String; = "If-None-Match"

.field public static final HEADER_LAST_MODIFIED:Ljava/lang/String; = "Last-Modified"

.field public static final HEADER_LOCATION:Ljava/lang/String; = "Location"

.field public static final HEADER_PROXY_AUTHORIZATION:Ljava/lang/String; = "Proxy-Authorization"

.field public static final HEADER_REFERER:Ljava/lang/String; = "Referer"

.field public static final HEADER_SERVER:Ljava/lang/String; = "Server"

.field public static final HEADER_USER_AGENT:Ljava/lang/String; = "User-Agent"

.field public static final METHOD_DELETE:Ljava/lang/String; = "DELETE"

.field public static final METHOD_GET:Ljava/lang/String; = "GET"

.field public static final METHOD_HEAD:Ljava/lang/String; = "HEAD"

.field public static final METHOD_OPTIONS:Ljava/lang/String; = "OPTIONS"

.field public static final METHOD_POST:Ljava/lang/String; = "POST"

.field public static final METHOD_PUT:Ljava/lang/String; = "PUT"

.field public static final METHOD_TRACE:Ljava/lang/String; = "TRACE"

.field public static final PARAM_CHARSET:Ljava/lang/String; = "charset"

.field private static TRUSTED_VERIFIER:Ljavax/net/ssl/HostnameVerifier; = null

.field private static connectTimeout:I = 0xea60

.field private static readTimeOut:I = 0xea60


# instance fields
.field private bufferSize:I

.field private connection:Ljava/net/HttpURLConnection;

.field private form:Z

.field private httpProxyHost:Ljava/lang/String;

.field private httpProxyPort:I

.field private ignoreCloseExceptions:Z

.field private multipart:Z

.field private output:Lcom/umeng/message/utils/HttpRequest$e;

.field private final requestMethod:Ljava/lang/String;

.field private uncompress:Z

.field private final url:Ljava/net/URL;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    .line 248
    sput-object v0, Lcom/umeng/message/utils/HttpRequest;->EMPTY_STRINGS:[Ljava/lang/String;

    .line 384
    sget-object v0, Lcom/umeng/message/utils/HttpRequest$ConnectionFactory;->DEFAULT:Lcom/umeng/message/utils/HttpRequest$ConnectionFactory;

    sput-object v0, Lcom/umeng/message/utils/HttpRequest;->CONNECTION_FACTORY:Lcom/umeng/message/utils/HttpRequest$ConnectionFactory;

    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1352
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1322
    iput-object v0, p0, Lcom/umeng/message/utils/HttpRequest;->connection:Ljava/net/HttpURLConnection;

    const/4 v0, 0x1

    .line 1334
    iput-boolean v0, p0, Lcom/umeng/message/utils/HttpRequest;->ignoreCloseExceptions:Z

    const/4 v0, 0x0

    .line 1336
    iput-boolean v0, p0, Lcom/umeng/message/utils/HttpRequest;->uncompress:Z

    const/16 v0, 0x2000

    .line 1338
    iput v0, p0, Lcom/umeng/message/utils/HttpRequest;->bufferSize:I

    .line 1354
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/umeng/message/utils/HttpRequest;->url:Ljava/net/URL;
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1358
    iput-object p2, p0, Lcom/umeng/message/utils/HttpRequest;->requestMethod:Ljava/lang/String;

    return-void

    :catch_0
    move-exception p1

    .line 1356
    new-instance p2, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;

    invoke-direct {p2, p1}, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method public constructor <init>(Ljava/net/URL;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1369
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 1322
    iput-object v0, p0, Lcom/umeng/message/utils/HttpRequest;->connection:Ljava/net/HttpURLConnection;

    const/4 v0, 0x1

    .line 1334
    iput-boolean v0, p0, Lcom/umeng/message/utils/HttpRequest;->ignoreCloseExceptions:Z

    const/4 v0, 0x0

    .line 1336
    iput-boolean v0, p0, Lcom/umeng/message/utils/HttpRequest;->uncompress:Z

    const/16 v0, 0x2000

    .line 1338
    iput v0, p0, Lcom/umeng/message/utils/HttpRequest;->bufferSize:I

    .line 1370
    iput-object p1, p0, Lcom/umeng/message/utils/HttpRequest;->url:Ljava/net/URL;

    .line 1371
    iput-object p2, p0, Lcom/umeng/message/utils/HttpRequest;->requestMethod:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 84
    invoke-static {p0}, Lcom/umeng/message/utils/HttpRequest;->getValidCharset(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lcom/umeng/message/utils/HttpRequest;)I
    .locals 0

    .line 84
    iget p0, p0, Lcom/umeng/message/utils/HttpRequest;->bufferSize:I

    return p0
.end method

.method private static addParamPrefix(Ljava/lang/String;Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;
    .locals 4

    const/16 v0, 0x3f

    .line 339
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 340
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    const/4 v3, -0x1

    if-ne v1, v3, :cond_0

    .line 342
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    if-ge v1, v2, :cond_1

    .line 343
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v0, 0x26

    if-eq p0, v0, :cond_1

    .line 344
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    :goto_0
    return-object p1
.end method

.method private static addPathSeparator(Ljava/lang/String;Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;
    .locals 2

    const/16 v0, 0x3a

    .line 331
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    add-int/lit8 v0, v0, 0x2

    const/16 v1, 0x2f

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result p0

    if-ne v0, p0, :cond_0

    .line 332
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_0
    return-object p1
.end method

.method public static append(Ljava/lang/CharSequence;Ljava/util/Map;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "Ljava/util/Map<",
            "**>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 834
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    if-eqz p1, :cond_3

    .line 835
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 838
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 840
    invoke-static {p0, v0}, Lcom/umeng/message/utils/HttpRequest;->addPathSeparator(Ljava/lang/String;Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    .line 841
    invoke-static {p0, v0}, Lcom/umeng/message/utils/HttpRequest;->addParamPrefix(Ljava/lang/String;Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    .line 845
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    .line 846
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    .line 847
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x3d

    .line 848
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 849
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 851
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 853
    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    const/16 p1, 0x26

    .line 854
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 855
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    .line 856
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 857
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 858
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 860
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 863
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_3
    :goto_1
    return-object p0
.end method

.method public static varargs append(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;
    .locals 3

    .line 877
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    if-eqz p1, :cond_5

    .line 878
    array-length v0, p1

    if-nez v0, :cond_0

    goto :goto_1

    .line 881
    :cond_0
    array-length v0, p1

    const/4 v1, 0x2

    rem-int/2addr v0, v1

    if-nez v0, :cond_4

    .line 885
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 887
    invoke-static {p0, v0}, Lcom/umeng/message/utils/HttpRequest;->addPathSeparator(Ljava/lang/String;Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    .line 888
    invoke-static {p0, v0}, Lcom/umeng/message/utils/HttpRequest;->addParamPrefix(Ljava/lang/String;Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    const/4 p0, 0x0

    .line 891
    aget-object p0, p1, p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x3d

    .line 892
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    .line 893
    aget-object v2, p1, v2

    if-eqz v2, :cond_1

    .line 895
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 897
    :cond_1
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_3

    const/16 v2, 0x26

    .line 898
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 899
    aget-object v2, p1, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 900
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v1, 0x1

    .line 901
    aget-object v2, p1, v2

    if-eqz v2, :cond_2

    .line 903
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :cond_2
    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    .line 906
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 882
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Must specify an even number of parameter names/values"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    :goto_1
    return-object p0
.end method

.method private createConnection()Ljava/net/HttpURLConnection;
    .locals 3

    .line 1381
    :try_start_0
    iget-object v0, p0, Lcom/umeng/message/utils/HttpRequest;->httpProxyHost:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1382
    sget-object v0, Lcom/umeng/message/utils/HttpRequest;->CONNECTION_FACTORY:Lcom/umeng/message/utils/HttpRequest$ConnectionFactory;

    iget-object v1, p0, Lcom/umeng/message/utils/HttpRequest;->url:Ljava/net/URL;

    invoke-direct {p0}, Lcom/umeng/message/utils/HttpRequest;->createProxy()Ljava/net/Proxy;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/umeng/message/utils/HttpRequest$ConnectionFactory;->create(Ljava/net/URL;Ljava/net/Proxy;)Ljava/net/HttpURLConnection;

    move-result-object v0

    goto :goto_0

    .line 1384
    :cond_0
    sget-object v0, Lcom/umeng/message/utils/HttpRequest;->CONNECTION_FACTORY:Lcom/umeng/message/utils/HttpRequest$ConnectionFactory;

    iget-object v1, p0, Lcom/umeng/message/utils/HttpRequest;->url:Ljava/net/URL;

    invoke-interface {v0, v1}, Lcom/umeng/message/utils/HttpRequest$ConnectionFactory;->create(Ljava/net/URL;)Ljava/net/HttpURLConnection;

    move-result-object v0

    .line 1385
    :goto_0
    iget-object v1, p0, Lcom/umeng/message/utils/HttpRequest;->requestMethod:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 1388
    new-instance v1, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;

    invoke-direct {v1, v0}, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private createProxy()Ljava/net/Proxy;
    .locals 5

    .line 1375
    new-instance v0, Ljava/net/Proxy;

    sget-object v1, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;

    new-instance v2, Ljava/net/InetSocketAddress;

    iget-object v3, p0, Lcom/umeng/message/utils/HttpRequest;->httpProxyHost:Ljava/lang/String;

    iget v4, p0, Lcom/umeng/message/utils/HttpRequest;->httpProxyPort:I

    invoke-direct {v2, v3, v4}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-direct {v0, v1, v2}, Ljava/net/Proxy;-><init>(Ljava/net/Proxy$Type;Ljava/net/SocketAddress;)V

    return-object v0
.end method

.method public static delete(Ljava/lang/CharSequence;)Lcom/umeng/message/utils/HttpRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1088
    new-instance v0, Lcom/umeng/message/utils/HttpRequest;

    const-string v1, "DELETE"

    invoke-direct {v0, p0, v1}, Lcom/umeng/message/utils/HttpRequest;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;)V

    return-object v0
.end method

.method public static delete(Ljava/lang/CharSequence;Ljava/util/Map;Z)Lcom/umeng/message/utils/HttpRequest;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "Ljava/util/Map<",
            "**>;Z)",
            "Lcom/umeng/message/utils/HttpRequest;"
        }
    .end annotation

    .line 1114
    invoke-static {p0, p1}, Lcom/umeng/message/utils/HttpRequest;->append(Ljava/lang/CharSequence;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 1115
    invoke-static {p0}, Lcom/umeng/message/utils/HttpRequest;->encode(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    :cond_0
    invoke-static {p0}, Lcom/umeng/message/utils/HttpRequest;->delete(Ljava/lang/CharSequence;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p0

    return-object p0
.end method

.method public static varargs delete(Ljava/lang/CharSequence;Z[Ljava/lang/Object;)Lcom/umeng/message/utils/HttpRequest;
    .locals 0

    .line 1130
    invoke-static {p0, p2}, Lcom/umeng/message/utils/HttpRequest;->append(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    if-eqz p1, :cond_0

    .line 1131
    invoke-static {p0}, Lcom/umeng/message/utils/HttpRequest;->encode(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    :cond_0
    invoke-static {p0}, Lcom/umeng/message/utils/HttpRequest;->delete(Ljava/lang/CharSequence;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p0

    return-object p0
.end method

.method public static delete(Ljava/net/URL;)Lcom/umeng/message/utils/HttpRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1099
    new-instance v0, Lcom/umeng/message/utils/HttpRequest;

    const-string v1, "DELETE"

    invoke-direct {v0, p0, v1}, Lcom/umeng/message/utils/HttpRequest;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    return-object v0
.end method

.method public static encode(Ljava/lang/CharSequence;)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 798
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 803
    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p0

    .line 804
    invoke-virtual {v0}, Ljava/net/URL;->getPort()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 806
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x3a

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_0
    move-object v3, p0

    .line 809
    :try_start_1
    new-instance p0, Ljava/net/URI;

    invoke-virtual {v0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v4

    .line 810
    invoke-virtual {v0}, Ljava/net/URL;->getQuery()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Ljava/net/URI;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/net/URI;->toASCIIString()Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x3f

    .line 811
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_1

    add-int/lit8 v0, v0, 0x1

    .line 812
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 813
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 814
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "+"

    const-string v2, "%2B"

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catch Ljava/net/URISyntaxException; {:try_start_1 .. :try_end_1} :catch_0

    :cond_1
    return-object p0

    :catch_0
    move-exception p0

    .line 817
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Parsing URI failed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 818
    invoke-virtual {v0, p0}, Ljava/io/IOException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 819
    new-instance p0, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;

    invoke-direct {p0, v0}, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;-><init>(Ljava/lang/Throwable;)V

    throw p0

    :catch_1
    move-exception p0

    .line 800
    new-instance v0, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;

    invoke-direct {v0, p0}, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static get(Ljava/lang/CharSequence;)Lcom/umeng/message/utils/HttpRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 918
    new-instance v0, Lcom/umeng/message/utils/HttpRequest;

    const-string v1, "GET"

    invoke-direct {v0, p0, v1}, Lcom/umeng/message/utils/HttpRequest;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;)V

    return-object v0
.end method

.method public static get(Ljava/lang/CharSequence;Ljava/util/Map;Z)Lcom/umeng/message/utils/HttpRequest;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "Ljava/util/Map<",
            "**>;Z)",
            "Lcom/umeng/message/utils/HttpRequest;"
        }
    .end annotation

    .line 944
    invoke-static {p0, p1}, Lcom/umeng/message/utils/HttpRequest;->append(Ljava/lang/CharSequence;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 945
    invoke-static {p0}, Lcom/umeng/message/utils/HttpRequest;->encode(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    :cond_0
    invoke-static {p0}, Lcom/umeng/message/utils/HttpRequest;->get(Ljava/lang/CharSequence;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p0

    return-object p0
.end method

.method public static varargs get(Ljava/lang/CharSequence;Z[Ljava/lang/Object;)Lcom/umeng/message/utils/HttpRequest;
    .locals 0

    .line 960
    invoke-static {p0, p2}, Lcom/umeng/message/utils/HttpRequest;->append(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    if-eqz p1, :cond_0

    .line 961
    invoke-static {p0}, Lcom/umeng/message/utils/HttpRequest;->encode(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    :cond_0
    invoke-static {p0}, Lcom/umeng/message/utils/HttpRequest;->get(Ljava/lang/CharSequence;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p0

    return-object p0
.end method

.method public static get(Ljava/net/URL;)Lcom/umeng/message/utils/HttpRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 929
    new-instance v0, Lcom/umeng/message/utils/HttpRequest;

    const-string v1, "GET"

    invoke-direct {v0, p0, v1}, Lcom/umeng/message/utils/HttpRequest;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    return-object v0
.end method

.method private static getTrustedVerifier(Ljavax/net/ssl/HttpsURLConnection;)Ljavax/net/ssl/HostnameVerifier;
    .locals 1

    .line 310
    sget-object v0, Lcom/umeng/message/utils/HttpRequest;->TRUSTED_VERIFIER:Ljavax/net/ssl/HostnameVerifier;

    if-nez v0, :cond_0

    .line 311
    new-instance v0, Lcom/umeng/message/utils/HttpRequest$1;

    invoke-direct {v0, p0}, Lcom/umeng/message/utils/HttpRequest$1;-><init>(Ljavax/net/ssl/HttpsURLConnection;)V

    sput-object v0, Lcom/umeng/message/utils/HttpRequest;->TRUSTED_VERIFIER:Ljavax/net/ssl/HostnameVerifier;

    .line 322
    :cond_0
    sget-object p0, Lcom/umeng/message/utils/HttpRequest;->TRUSTED_VERIFIER:Ljavax/net/ssl/HostnameVerifier;

    return-object p0
.end method

.method private static getValidCharset(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_0

    .line 259
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "UTF-8"

    return-object p0
.end method

.method public static head(Ljava/lang/CharSequence;)Lcom/umeng/message/utils/HttpRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1143
    new-instance v0, Lcom/umeng/message/utils/HttpRequest;

    const-string v1, "HEAD"

    invoke-direct {v0, p0, v1}, Lcom/umeng/message/utils/HttpRequest;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;)V

    return-object v0
.end method

.method public static head(Ljava/lang/CharSequence;Ljava/util/Map;Z)Lcom/umeng/message/utils/HttpRequest;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "Ljava/util/Map<",
            "**>;Z)",
            "Lcom/umeng/message/utils/HttpRequest;"
        }
    .end annotation

    .line 1169
    invoke-static {p0, p1}, Lcom/umeng/message/utils/HttpRequest;->append(Ljava/lang/CharSequence;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 1170
    invoke-static {p0}, Lcom/umeng/message/utils/HttpRequest;->encode(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    :cond_0
    invoke-static {p0}, Lcom/umeng/message/utils/HttpRequest;->head(Ljava/lang/CharSequence;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p0

    return-object p0
.end method

.method public static varargs head(Ljava/lang/CharSequence;Z[Ljava/lang/Object;)Lcom/umeng/message/utils/HttpRequest;
    .locals 0

    .line 1185
    invoke-static {p0, p2}, Lcom/umeng/message/utils/HttpRequest;->append(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    if-eqz p1, :cond_0

    .line 1186
    invoke-static {p0}, Lcom/umeng/message/utils/HttpRequest;->encode(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    :cond_0
    invoke-static {p0}, Lcom/umeng/message/utils/HttpRequest;->head(Ljava/lang/CharSequence;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p0

    return-object p0
.end method

.method public static head(Ljava/net/URL;)Lcom/umeng/message/utils/HttpRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1154
    new-instance v0, Lcom/umeng/message/utils/HttpRequest;

    const-string v1, "HEAD"

    invoke-direct {v0, p0, v1}, Lcom/umeng/message/utils/HttpRequest;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    return-object v0
.end method

.method public static keepAlive(Z)V
    .locals 1

    .line 1243
    invoke-static {p0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object p0

    const-string v0, "http.keepAlive"

    invoke-static {v0, p0}, Lcom/umeng/message/utils/HttpRequest;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public static varargs nonProxyHosts([Ljava/lang/String;)V
    .locals 5

    const-string v0, "http.nonProxyHosts"

    if-eqz p0, :cond_1

    .line 1283
    array-length v1, p0

    if-lez v1, :cond_1

    .line 1284
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1285
    array-length v2, p0

    add-int/lit8 v2, v2, -0x1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    .line 1287
    aget-object v4, p0, v3

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0x7c

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1288
    :cond_0
    aget-object p0, p0, v2

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1289
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/umeng/message/utils/HttpRequest;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    .line 1291
    invoke-static {v0, p0}, Lcom/umeng/message/utils/HttpRequest;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    :goto_1
    return-void
.end method

.method public static options(Ljava/lang/CharSequence;)Lcom/umeng/message/utils/HttpRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1198
    new-instance v0, Lcom/umeng/message/utils/HttpRequest;

    const-string v1, "OPTIONS"

    invoke-direct {v0, p0, v1}, Lcom/umeng/message/utils/HttpRequest;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;)V

    return-object v0
.end method

.method public static options(Ljava/net/URL;)Lcom/umeng/message/utils/HttpRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1209
    new-instance v0, Lcom/umeng/message/utils/HttpRequest;

    const-string v1, "OPTIONS"

    invoke-direct {v0, p0, v1}, Lcom/umeng/message/utils/HttpRequest;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    return-object v0
.end method

.method public static post(Ljava/lang/CharSequence;)Lcom/umeng/message/utils/HttpRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 973
    new-instance v0, Lcom/umeng/message/utils/HttpRequest;

    const-string v1, "POST"

    invoke-direct {v0, p0, v1}, Lcom/umeng/message/utils/HttpRequest;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;)V

    .line 974
    invoke-virtual {v0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object p0

    sget v1, Lcom/umeng/message/utils/HttpRequest;->connectTimeout:I

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 975
    invoke-virtual {v0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object p0

    sget v1, Lcom/umeng/message/utils/HttpRequest;->readTimeOut:I

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    return-object v0
.end method

.method public static post(Ljava/lang/CharSequence;Ljava/util/Map;Z)Lcom/umeng/message/utils/HttpRequest;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "Ljava/util/Map<",
            "**>;Z)",
            "Lcom/umeng/message/utils/HttpRequest;"
        }
    .end annotation

    .line 1004
    invoke-static {p0, p1}, Lcom/umeng/message/utils/HttpRequest;->append(Ljava/lang/CharSequence;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 1005
    invoke-static {p0}, Lcom/umeng/message/utils/HttpRequest;->encode(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    :cond_0
    invoke-static {p0}, Lcom/umeng/message/utils/HttpRequest;->post(Ljava/lang/CharSequence;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p0

    return-object p0
.end method

.method public static varargs post(Ljava/lang/CharSequence;Z[Ljava/lang/Object;)Lcom/umeng/message/utils/HttpRequest;
    .locals 0

    .line 1020
    invoke-static {p0, p2}, Lcom/umeng/message/utils/HttpRequest;->append(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    if-eqz p1, :cond_0

    .line 1021
    invoke-static {p0}, Lcom/umeng/message/utils/HttpRequest;->encode(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    :cond_0
    invoke-static {p0}, Lcom/umeng/message/utils/HttpRequest;->post(Ljava/lang/CharSequence;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p0

    return-object p0
.end method

.method public static post(Ljava/net/URL;)Lcom/umeng/message/utils/HttpRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 986
    new-instance v0, Lcom/umeng/message/utils/HttpRequest;

    const-string v1, "POST"

    invoke-direct {v0, p0, v1}, Lcom/umeng/message/utils/HttpRequest;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    .line 987
    invoke-virtual {v0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object p0

    sget v1, Lcom/umeng/message/utils/HttpRequest;->connectTimeout:I

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 988
    invoke-virtual {v0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object p0

    sget v1, Lcom/umeng/message/utils/HttpRequest;->readTimeOut:I

    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    return-object v0
.end method

.method public static proxyHost(Ljava/lang/String;)V
    .locals 1

    const-string v0, "http.proxyHost"

    .line 1255
    invoke-static {v0, p0}, Lcom/umeng/message/utils/HttpRequest;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    const-string v0, "https.proxyHost"

    .line 1256
    invoke-static {v0, p0}, Lcom/umeng/message/utils/HttpRequest;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public static proxyPort(I)V
    .locals 1

    .line 1268
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "http.proxyPort"

    .line 1269
    invoke-static {v0, p0}, Lcom/umeng/message/utils/HttpRequest;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    const-string v0, "https.proxyPort"

    .line 1270
    invoke-static {v0, p0}, Lcom/umeng/message/utils/HttpRequest;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public static put(Ljava/lang/CharSequence;)Lcom/umeng/message/utils/HttpRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1033
    new-instance v0, Lcom/umeng/message/utils/HttpRequest;

    const-string v1, "PUT"

    invoke-direct {v0, p0, v1}, Lcom/umeng/message/utils/HttpRequest;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;)V

    return-object v0
.end method

.method public static put(Ljava/lang/CharSequence;Ljava/util/Map;Z)Lcom/umeng/message/utils/HttpRequest;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "Ljava/util/Map<",
            "**>;Z)",
            "Lcom/umeng/message/utils/HttpRequest;"
        }
    .end annotation

    .line 1059
    invoke-static {p0, p1}, Lcom/umeng/message/utils/HttpRequest;->append(Ljava/lang/CharSequence;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 1060
    invoke-static {p0}, Lcom/umeng/message/utils/HttpRequest;->encode(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    :cond_0
    invoke-static {p0}, Lcom/umeng/message/utils/HttpRequest;->put(Ljava/lang/CharSequence;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p0

    return-object p0
.end method

.method public static varargs put(Ljava/lang/CharSequence;Z[Ljava/lang/Object;)Lcom/umeng/message/utils/HttpRequest;
    .locals 0

    .line 1075
    invoke-static {p0, p2}, Lcom/umeng/message/utils/HttpRequest;->append(Ljava/lang/CharSequence;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    if-eqz p1, :cond_0

    .line 1076
    invoke-static {p0}, Lcom/umeng/message/utils/HttpRequest;->encode(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    :cond_0
    invoke-static {p0}, Lcom/umeng/message/utils/HttpRequest;->put(Ljava/lang/CharSequence;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p0

    return-object p0
.end method

.method public static put(Ljava/net/URL;)Lcom/umeng/message/utils/HttpRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1044
    new-instance v0, Lcom/umeng/message/utils/HttpRequest;

    const-string v1, "PUT"

    invoke-direct {v0, p0, v1}, Lcom/umeng/message/utils/HttpRequest;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    return-object v0
.end method

.method public static setConnectionFactory(Lcom/umeng/message/utils/HttpRequest$ConnectionFactory;)V
    .locals 0

    if-nez p0, :cond_0

    .line 391
    sget-object p0, Lcom/umeng/message/utils/HttpRequest$ConnectionFactory;->DEFAULT:Lcom/umeng/message/utils/HttpRequest$ConnectionFactory;

    sput-object p0, Lcom/umeng/message/utils/HttpRequest;->CONNECTION_FACTORY:Lcom/umeng/message/utils/HttpRequest$ConnectionFactory;

    goto :goto_0

    .line 393
    :cond_0
    sput-object p0, Lcom/umeng/message/utils/HttpRequest;->CONNECTION_FACTORY:Lcom/umeng/message/utils/HttpRequest$ConnectionFactory;

    :goto_0
    return-void
.end method

.method private static setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_0

    .line 1306
    new-instance v0, Lcom/umeng/message/utils/HttpRequest$2;

    invoke-direct {v0, p0, p1}, Lcom/umeng/message/utils/HttpRequest$2;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 1313
    :cond_0
    new-instance v0, Lcom/umeng/message/utils/HttpRequest$3;

    invoke-direct {v0, p0}, Lcom/umeng/message/utils/HttpRequest$3;-><init>(Ljava/lang/String;)V

    .line 1319
    :goto_0
    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public static trace(Ljava/lang/CharSequence;)Lcom/umeng/message/utils/HttpRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1221
    new-instance v0, Lcom/umeng/message/utils/HttpRequest;

    const-string v1, "TRACE"

    invoke-direct {v0, p0, v1}, Lcom/umeng/message/utils/HttpRequest;-><init>(Ljava/lang/CharSequence;Ljava/lang/String;)V

    return-object v0
.end method

.method public static trace(Ljava/net/URL;)Lcom/umeng/message/utils/HttpRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1232
    new-instance v0, Lcom/umeng/message/utils/HttpRequest;

    const-string v1, "TRACE"

    invoke-direct {v0, p0, v1}, Lcom/umeng/message/utils/HttpRequest;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public accept(Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;
    .locals 1

    const-string v0, "Accept"

    .line 2458
    invoke-virtual {p0, v0, p1}, Lcom/umeng/message/utils/HttpRequest;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p1

    return-object p1
.end method

.method public acceptCharset(Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;
    .locals 1

    const-string v0, "Accept-Charset"

    .line 2247
    invoke-virtual {p0, v0, p1}, Lcom/umeng/message/utils/HttpRequest;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p1

    return-object p1
.end method

.method public acceptEncoding(Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;
    .locals 1

    const-string v0, "Accept-Encoding"

    .line 2227
    invoke-virtual {p0, v0, p1}, Lcom/umeng/message/utils/HttpRequest;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p1

    return-object p1
.end method

.method public acceptGzipEncoding()Lcom/umeng/message/utils/HttpRequest;
    .locals 1

    const-string v0, "gzip"

    .line 2237
    invoke-virtual {p0, v0}, Lcom/umeng/message/utils/HttpRequest;->acceptEncoding(Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object v0

    return-object v0
.end method

.method public acceptJson()Lcom/umeng/message/utils/HttpRequest;
    .locals 1

    const-string v0, "application/json"

    .line 2467
    invoke-virtual {p0, v0}, Lcom/umeng/message/utils/HttpRequest;->accept(Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object v0

    return-object v0
.end method

.method public authorization(Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;
    .locals 1

    const-string v0, "Authorization"

    .line 2329
    invoke-virtual {p0, v0, p1}, Lcom/umeng/message/utils/HttpRequest;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p1

    return-object p1
.end method

.method public badRequest()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1498
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->code()I

    move-result v0

    const/16 v1, 0x190

    if-ne v1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public body(Ljava/util/concurrent/atomic/AtomicReference;)Lcom/umeng/message/utils/HttpRequest;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/umeng/message/utils/HttpRequest;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1662
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->body()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public body(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/umeng/message/utils/HttpRequest;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1676
    invoke-virtual {p0, p2}, Lcom/umeng/message/utils/HttpRequest;->body(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public body()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1650
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->charset()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/umeng/message/utils/HttpRequest;->body(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public body(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1633
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->byteStream()Ljava/io/ByteArrayOutputStream;

    move-result-object v0

    .line 1635
    :try_start_0
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->buffer()Ljava/io/BufferedInputStream;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lcom/umeng/message/utils/HttpRequest;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)Lcom/umeng/message/utils/HttpRequest;

    .line 1636
    invoke-static {p1}, Lcom/umeng/message/utils/HttpRequest;->getValidCharset(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 1638
    new-instance v0, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;

    invoke-direct {v0, p1}, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public buffer()Ljava/io/BufferedInputStream;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1715
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->stream()Ljava/io/InputStream;

    move-result-object v1

    iget v2, p0, Lcom/umeng/message/utils/HttpRequest;->bufferSize:I

    invoke-direct {v0, v1, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    return-object v0
.end method

.method public bufferSize()I
    .locals 1

    .line 1583
    iget v0, p0, Lcom/umeng/message/utils/HttpRequest;->bufferSize:I

    return v0
.end method

.method public bufferSize(I)Lcom/umeng/message/utils/HttpRequest;
    .locals 1

    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    .line 1571
    iput p1, p0, Lcom/umeng/message/utils/HttpRequest;->bufferSize:I

    return-object p0

    .line 1570
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Size must be greater than zero"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public bufferedReader()Ljava/io/BufferedReader;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1805
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->charset()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/umeng/message/utils/HttpRequest;->bufferedReader(Ljava/lang/String;)Ljava/io/BufferedReader;

    move-result-object v0

    return-object v0
.end method

.method public bufferedReader(Ljava/lang/String;)Ljava/io/BufferedReader;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1793
    new-instance v0, Ljava/io/BufferedReader;

    invoke-virtual {p0, p1}, Lcom/umeng/message/utils/HttpRequest;->reader(Ljava/lang/String;)Ljava/io/InputStreamReader;

    move-result-object p1

    iget v1, p0, Lcom/umeng/message/utils/HttpRequest;->bufferSize:I

    invoke-direct {v0, p1, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    return-object v0
.end method

.method protected byteStream()Ljava/io/ByteArrayOutputStream;
    .locals 2

    .line 1615
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->contentLength()I

    move-result v0

    if-lez v0, :cond_0

    .line 1617
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1, v0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    return-object v1

    .line 1619
    :cond_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    return-object v0
.end method

.method public bytes()[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1698
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->byteStream()Ljava/io/ByteArrayOutputStream;

    move-result-object v0

    .line 1700
    :try_start_0
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->buffer()Ljava/io/BufferedInputStream;

    move-result-object v1

    invoke-virtual {p0, v1, v0}, Lcom/umeng/message/utils/HttpRequest;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)Lcom/umeng/message/utils/HttpRequest;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1704
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0

    :catch_0
    move-exception v0

    .line 1702
    new-instance v1, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;

    invoke-direct {v1, v0}, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public cacheControl()Ljava/lang/String;
    .locals 1

    const-string v0, "Cache-Control"

    .line 2283
    invoke-virtual {p0, v0}, Lcom/umeng/message/utils/HttpRequest;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public charset()Ljava/lang/String;
    .locals 2

    const-string v0, "Content-Type"

    const-string v1, "charset"

    .line 2186
    invoke-virtual {p0, v0, v1}, Lcom/umeng/message/utils/HttpRequest;->parameter(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public chunk(I)Lcom/umeng/message/utils/HttpRequest;
    .locals 1

    .line 1553
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setChunkedStreamingMode(I)V

    return-object p0
.end method

.method protected closeOutput()Lcom/umeng/message/utils/HttpRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2524
    iget-object v0, p0, Lcom/umeng/message/utils/HttpRequest;->output:Lcom/umeng/message/utils/HttpRequest$e;

    if-nez v0, :cond_0

    return-object p0

    .line 2526
    :cond_0
    iget-boolean v1, p0, Lcom/umeng/message/utils/HttpRequest;->multipart:Z

    if-eqz v1, :cond_1

    const-string v1, "\r\n--00content0boundary00--\r\n"

    .line 2527
    invoke-virtual {v0, v1}, Lcom/umeng/message/utils/HttpRequest$e;->a(Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest$e;

    .line 2528
    :cond_1
    iget-boolean v0, p0, Lcom/umeng/message/utils/HttpRequest;->ignoreCloseExceptions:Z

    if-eqz v0, :cond_2

    .line 2530
    :try_start_0
    iget-object v0, p0, Lcom/umeng/message/utils/HttpRequest;->output:Lcom/umeng/message/utils/HttpRequest$e;

    invoke-virtual {v0}, Lcom/umeng/message/utils/HttpRequest$e;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 2535
    :cond_2
    iget-object v0, p0, Lcom/umeng/message/utils/HttpRequest;->output:Lcom/umeng/message/utils/HttpRequest$e;

    invoke-virtual {v0}, Lcom/umeng/message/utils/HttpRequest$e;->close()V

    :catch_0
    :goto_0
    const/4 v0, 0x0

    .line 2536
    iput-object v0, p0, Lcom/umeng/message/utils/HttpRequest;->output:Lcom/umeng/message/utils/HttpRequest$e;

    return-object p0
.end method

.method protected closeOutputQuietly()Lcom/umeng/message/utils/HttpRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 2549
    :try_start_0
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->closeOutput()Lcom/umeng/message/utils/HttpRequest;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 2551
    new-instance v1, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;

    invoke-direct {v1, v0}, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public code()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1440
    :try_start_0
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->closeOutput()Lcom/umeng/message/utils/HttpRequest;

    .line 1441
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    .line 1443
    new-instance v1, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;

    invoke-direct {v1, v0}, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public code(Ljava/util/concurrent/atomic/AtomicInteger;)Lcom/umeng/message/utils/HttpRequest;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1457
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->code()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-object p0
.end method

.method public connectTimeout(I)Lcom/umeng/message/utils/HttpRequest;
    .locals 1

    .line 1921
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    return-object p0
.end method

.method public contentEncoding()Ljava/lang/String;
    .locals 1

    const-string v0, "Content-Encoding"

    .line 2256
    invoke-virtual {p0, v0}, Lcom/umeng/message/utils/HttpRequest;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public contentLength()I
    .locals 1

    const-string v0, "Content-Length"

    .line 2427
    invoke-virtual {p0, v0}, Lcom/umeng/message/utils/HttpRequest;->intHeader(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public contentLength(I)Lcom/umeng/message/utils/HttpRequest;
    .locals 1

    .line 2447
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    return-object p0
.end method

.method public contentType(Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;
    .locals 1

    const/4 v0, 0x0

    .line 2394
    invoke-virtual {p0, p1, v0}, Lcom/umeng/message/utils/HttpRequest;->contentType(Ljava/lang/String;Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p1

    return-object p1
.end method

.method public contentType(Ljava/lang/String;Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;
    .locals 2

    const-string v0, "Content-Type"

    if-eqz p2, :cond_0

    .line 2405
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 2407
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "; charset="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/umeng/message/utils/HttpRequest;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p1

    return-object p1

    .line 2409
    :cond_0
    invoke-virtual {p0, v0, p1}, Lcom/umeng/message/utils/HttpRequest;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p1

    return-object p1
.end method

.method public contentType()Ljava/lang/String;
    .locals 1

    const-string v0, "Content-Type"

    .line 2418
    invoke-virtual {p0, v0}, Lcom/umeng/message/utils/HttpRequest;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method protected copy(Ljava/io/InputStream;Ljava/io/OutputStream;)Lcom/umeng/message/utils/HttpRequest;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2480
    new-instance v6, Lcom/umeng/message/utils/HttpRequest$7;

    iget-boolean v3, p0, Lcom/umeng/message/utils/HttpRequest;->ignoreCloseExceptions:Z

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/umeng/message/utils/HttpRequest$7;-><init>(Lcom/umeng/message/utils/HttpRequest;Ljava/io/Closeable;ZLjava/io/InputStream;Ljava/io/OutputStream;)V

    .line 2490
    invoke-virtual {v6}, Lcom/umeng/message/utils/HttpRequest$7;->call()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/umeng/message/utils/HttpRequest;

    return-object p1
.end method

.method protected copy(Ljava/io/Reader;Ljava/io/Writer;)Lcom/umeng/message/utils/HttpRequest;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2503
    new-instance v6, Lcom/umeng/message/utils/HttpRequest$8;

    iget-boolean v3, p0, Lcom/umeng/message/utils/HttpRequest;->ignoreCloseExceptions:Z

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/umeng/message/utils/HttpRequest$8;-><init>(Lcom/umeng/message/utils/HttpRequest;Ljava/io/Closeable;ZLjava/io/Reader;Ljava/io/Writer;)V

    .line 2513
    invoke-virtual {v6}, Lcom/umeng/message/utils/HttpRequest$8;->call()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/umeng/message/utils/HttpRequest;

    return-object p1
.end method

.method public created()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1478
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->code()I

    move-result v0

    const/16 v1, 0xc9

    if-ne v1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public date()J
    .locals 2

    const-string v0, "Date"

    .line 2274
    invoke-virtual {p0, v0}, Lcom/umeng/message/utils/HttpRequest;->dateHeader(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public dateHeader(Ljava/lang/String;)J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    const-wide/16 v0, -0x1

    .line 2004
    invoke-virtual {p0, p1, v0, v1}, Lcom/umeng/message/utils/HttpRequest;->dateHeader(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public dateHeader(Ljava/lang/String;J)J
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 2018
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->closeOutputQuietly()Lcom/umeng/message/utils/HttpRequest;

    .line 2019
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3}, Ljava/net/HttpURLConnection;->getHeaderFieldDate(Ljava/lang/String;J)J

    move-result-wide p1

    return-wide p1
.end method

.method public disconnect()Lcom/umeng/message/utils/HttpRequest;
    .locals 1

    .line 1542
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object p0
.end method

.method public eTag()Ljava/lang/String;
    .locals 1

    const-string v0, "ETag"

    .line 2292
    invoke-virtual {p0, v0}, Lcom/umeng/message/utils/HttpRequest;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public expires()J
    .locals 2

    const-string v0, "Expires"

    .line 2301
    invoke-virtual {p0, v0}, Lcom/umeng/message/utils/HttpRequest;->dateHeader(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public getConnection()Ljava/net/HttpURLConnection;
    .locals 1

    .line 1403
    iget-object v0, p0, Lcom/umeng/message/utils/HttpRequest;->connection:Ljava/net/HttpURLConnection;

    if-nez v0, :cond_0

    .line 1404
    invoke-direct {p0}, Lcom/umeng/message/utils/HttpRequest;->createConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    iput-object v0, p0, Lcom/umeng/message/utils/HttpRequest;->connection:Ljava/net/HttpURLConnection;

    .line 1405
    :cond_0
    iget-object v0, p0, Lcom/umeng/message/utils/HttpRequest;->connection:Ljava/net/HttpURLConnection;

    return-object v0
.end method

.method protected getParam(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    .line 2145
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 2148
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x3b

    .line 2149
    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    const/4 v4, 0x1

    add-int/2addr v3, v4

    if-eqz v3, :cond_5

    if-ne v3, v1, :cond_1

    goto :goto_1

    .line 2153
    :cond_1
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v5

    const/4 v6, -0x1

    if-ne v5, v6, :cond_2

    :goto_0
    move v5, v1

    :cond_2
    if-ge v3, v5, :cond_5

    const/16 v7, 0x3d

    .line 2158
    invoke-virtual {p1, v7, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v7

    if-eq v7, v6, :cond_4

    if-ge v7, v5, :cond_4

    .line 2160
    invoke-virtual {p1, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    add-int/lit8 v7, v7, 0x1

    .line 2161
    invoke-virtual {p1, v7, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 2162
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    if-eqz v7, :cond_4

    const/4 p1, 0x2

    if-le v7, p1, :cond_3

    const/4 p1, 0x0

    .line 2164
    invoke-virtual {v3, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 p2, 0x22

    if-ne p2, p1, :cond_3

    sub-int/2addr v7, v4

    .line 2165
    invoke-virtual {v3, v7}, Ljava/lang/String;->charAt(I)C

    move-result p1

    if-ne p2, p1, :cond_3

    .line 2166
    invoke-virtual {v3, v4, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_3
    return-object v3

    :cond_4
    add-int/lit8 v3, v5, 0x1

    .line 2172
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v5

    if-ne v5, v6, :cond_2

    goto :goto_0

    :cond_5
    :goto_1
    return-object v0
.end method

.method protected getParams(Ljava/lang/String;)Ljava/util/Map;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_8

    .line 2099
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 2102
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x3b

    .line 2103
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    if-eqz v2, :cond_7

    if-ne v2, v0, :cond_1

    goto :goto_2

    .line 2107
    :cond_1
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_2

    move v4, v0

    .line 2111
    :cond_2
    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    :cond_3
    :goto_0
    if-ge v2, v4, :cond_6

    const/16 v7, 0x3d

    .line 2113
    invoke-virtual {p1, v7, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v7

    if-eq v7, v5, :cond_5

    if-ge v7, v4, :cond_5

    .line 2115
    invoke-virtual {p1, v2, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 2116
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_5

    add-int/lit8 v7, v7, 0x1

    .line 2117
    invoke-virtual {p1, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 2118
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    if-eqz v8, :cond_5

    const/4 v9, 0x2

    if-le v8, v9, :cond_4

    const/4 v9, 0x0

    .line 2120
    invoke-virtual {v7, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v10, 0x22

    if-ne v10, v9, :cond_4

    add-int/lit8 v8, v8, -0x1

    .line 2121
    invoke-virtual {v7, v8}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-ne v10, v9, :cond_4

    .line 2122
    invoke-virtual {v7, v3, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 2124
    :cond_4
    invoke-interface {v6, v2, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    :goto_1
    add-int/lit8 v2, v4, 0x1

    .line 2129
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    if-ne v4, v5, :cond_3

    move v4, v0

    goto :goto_0

    :cond_6
    return-object v6

    .line 2105
    :cond_7
    :goto_2
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object p1

    return-object p1

    .line 2100
    :cond_8
    :goto_3
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method public header(Ljava/lang/String;Ljava/lang/Number;)Lcom/umeng/message/utils/HttpRequest;
    .locals 0

    if-eqz p2, :cond_0

    .line 1945
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/umeng/message/utils/HttpRequest;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p1

    return-object p1
.end method

.method public header(Ljava/lang/String;Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;
    .locals 1

    .line 1933
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public header(Ljava/util/Map$Entry;)Lcom/umeng/message/utils/HttpRequest;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/umeng/message/utils/HttpRequest;"
        }
    .end annotation

    .line 1969
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, v0, p1}, Lcom/umeng/message/utils/HttpRequest;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p1

    return-object p1
.end method

.method public header(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1980
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->closeOutputQuietly()Lcom/umeng/message/utils/HttpRequest;

    .line 1981
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public headers(Ljava/util/Map;)Lcom/umeng/message/utils/HttpRequest;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/umeng/message/utils/HttpRequest;"
        }
    .end annotation

    .line 1956
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1957
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 1958
    invoke-virtual {p0, v0}, Lcom/umeng/message/utils/HttpRequest;->header(Ljava/util/Map$Entry;)Lcom/umeng/message/utils/HttpRequest;

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public headers()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1991
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->closeOutputQuietly()Lcom/umeng/message/utils/HttpRequest;

    .line 1992
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public headers(Ljava/lang/String;)[Ljava/lang/String;
    .locals 2

    .line 2057
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->headers()Ljava/util/Map;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2058
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 2061
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_1

    .line 2062
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 2063
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    return-object p1

    .line 2065
    :cond_1
    sget-object p1, Lcom/umeng/message/utils/HttpRequest;->EMPTY_STRINGS:[Ljava/lang/String;

    return-object p1

    .line 2059
    :cond_2
    :goto_0
    sget-object p1, Lcom/umeng/message/utils/HttpRequest;->EMPTY_STRINGS:[Ljava/lang/String;

    return-object p1
.end method

.method public ignoreCloseExceptions(Z)Lcom/umeng/message/utils/HttpRequest;
    .locals 0

    .line 1418
    iput-boolean p1, p0, Lcom/umeng/message/utils/HttpRequest;->ignoreCloseExceptions:Z

    return-object p0
.end method

.method public ignoreCloseExceptions()Z
    .locals 1

    .line 1429
    iget-boolean v0, p0, Lcom/umeng/message/utils/HttpRequest;->ignoreCloseExceptions:Z

    return v0
.end method

.method public intHeader(Ljava/lang/String;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    const/4 v0, -0x1

    .line 2031
    invoke-virtual {p0, p1, v0}, Lcom/umeng/message/utils/HttpRequest;->intHeader(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public intHeader(Ljava/lang/String;I)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 2046
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->closeOutputQuietly()Lcom/umeng/message/utils/HttpRequest;

    .line 2047
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Ljava/net/HttpURLConnection;->getHeaderFieldInt(Ljava/lang/String;I)I

    move-result p1

    return p1
.end method

.method public isBodyEmpty()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1688
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->contentLength()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public lastModified()J
    .locals 2

    const-string v0, "Last-Modified"

    .line 2310
    invoke-virtual {p0, v0}, Lcom/umeng/message/utils/HttpRequest;->dateHeader(Ljava/lang/String;)J

    move-result-wide v0

    return-wide v0
.end method

.method public location()Ljava/lang/String;
    .locals 1

    const-string v0, "Location"

    .line 2319
    invoke-virtual {p0, v0}, Lcom/umeng/message/utils/HttpRequest;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public message()Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1529
    :try_start_0
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->closeOutput()Lcom/umeng/message/utils/HttpRequest;

    .line 1530
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseMessage()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 1532
    new-instance v1, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;

    invoke-direct {v1, v0}, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public method()Ljava/lang/String;
    .locals 1

    .line 3078
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getRequestMethod()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public notFound()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1508
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->code()I

    move-result v0

    const/16 v1, 0x194

    if-ne v1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public notModified()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1518
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->code()I

    move-result v0

    const/16 v1, 0x130

    if-ne v1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public ok()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1468
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->code()I

    move-result v0

    const/16 v1, 0xc8

    if-ne v1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected openOutput()Lcom/umeng/message/utils/HttpRequest;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2562
    iget-object v0, p0, Lcom/umeng/message/utils/HttpRequest;->output:Lcom/umeng/message/utils/HttpRequest$e;

    if-eqz v0, :cond_0

    return-object p0

    .line 2564
    :cond_0
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 2566
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    const-string v1, "Content-Type"

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->getRequestProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "charset"

    .line 2565
    invoke-virtual {p0, v0, v1}, Lcom/umeng/message/utils/HttpRequest;->getParam(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2567
    new-instance v1, Lcom/umeng/message/utils/HttpRequest$e;

    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    iget v3, p0, Lcom/umeng/message/utils/HttpRequest;->bufferSize:I

    invoke-direct {v1, v2, v0, v3}, Lcom/umeng/message/utils/HttpRequest$e;-><init>(Ljava/io/OutputStream;Ljava/lang/String;I)V

    iput-object v1, p0, Lcom/umeng/message/utils/HttpRequest;->output:Lcom/umeng/message/utils/HttpRequest$e;

    return-object p0
.end method

.method public parameter(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 2076
    invoke-virtual {p0, p1}, Lcom/umeng/message/utils/HttpRequest;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/umeng/message/utils/HttpRequest;->getParam(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public parameters(Ljava/lang/String;)Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 2089
    invoke-virtual {p0, p1}, Lcom/umeng/message/utils/HttpRequest;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/umeng/message/utils/HttpRequest;->getParams(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method public proxyAuthorization(Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;
    .locals 1

    const-string v0, "Proxy-Authorization"

    .line 2339
    invoke-virtual {p0, v0, p1}, Lcom/umeng/message/utils/HttpRequest;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p1

    return-object p1
.end method

.method public readTimeout(I)Lcom/umeng/message/utils/HttpRequest;
    .locals 1

    .line 1910
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    return-object p0
.end method

.method public reader()Ljava/io/InputStreamReader;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1779
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->charset()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/umeng/message/utils/HttpRequest;->reader(Ljava/lang/String;)Ljava/io/InputStreamReader;

    move-result-object v0

    return-object v0
.end method

.method public reader(Ljava/lang/String;)Ljava/io/InputStreamReader;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1765
    :try_start_0
    new-instance v0, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->stream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {p1}, Lcom/umeng/message/utils/HttpRequest;->getValidCharset(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p1

    .line 1767
    new-instance v0, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;

    invoke-direct {v0, p1}, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public receive(Ljava/io/File;)Lcom/umeng/message/utils/HttpRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1818
    :try_start_0
    new-instance v0, Ljava/io/BufferedOutputStream;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    iget p1, p0, Lcom/umeng/message/utils/HttpRequest;->bufferSize:I

    invoke-direct {v0, v1, p1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1822
    new-instance p1, Lcom/umeng/message/utils/HttpRequest$4;

    iget-boolean v1, p0, Lcom/umeng/message/utils/HttpRequest;->ignoreCloseExceptions:Z

    invoke-direct {p1, p0, v0, v1, v0}, Lcom/umeng/message/utils/HttpRequest$4;-><init>(Lcom/umeng/message/utils/HttpRequest;Ljava/io/Closeable;ZLjava/io/OutputStream;)V

    .line 1828
    invoke-virtual {p1}, Lcom/umeng/message/utils/HttpRequest$4;->call()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/umeng/message/utils/HttpRequest;

    return-object p1

    :catch_0
    move-exception p1

    .line 1820
    new-instance v0, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;

    invoke-direct {v0, p1}, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public receive(Ljava/io/OutputStream;)Lcom/umeng/message/utils/HttpRequest;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1841
    :try_start_0
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->buffer()Ljava/io/BufferedInputStream;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/umeng/message/utils/HttpRequest;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 1843
    new-instance v0, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;

    invoke-direct {v0, p1}, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public receive(Ljava/io/PrintStream;)Lcom/umeng/message/utils/HttpRequest;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1856
    invoke-virtual {p0, p1}, Lcom/umeng/message/utils/HttpRequest;->receive(Ljava/io/OutputStream;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p1

    return-object p1
.end method

.method public receive(Ljava/io/Writer;)Lcom/umeng/message/utils/HttpRequest;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1893
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->bufferedReader()Ljava/io/BufferedReader;

    move-result-object v4

    .line 1894
    new-instance v6, Lcom/umeng/message/utils/HttpRequest$6;

    iget-boolean v3, p0, Lcom/umeng/message/utils/HttpRequest;->ignoreCloseExceptions:Z

    move-object v0, v6

    move-object v1, p0

    move-object v2, v4

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/umeng/message/utils/HttpRequest$6;-><init>(Lcom/umeng/message/utils/HttpRequest;Ljava/io/Closeable;ZLjava/io/BufferedReader;Ljava/io/Writer;)V

    .line 1900
    invoke-virtual {v6}, Lcom/umeng/message/utils/HttpRequest$6;->call()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/umeng/message/utils/HttpRequest;

    return-object p1
.end method

.method public receive(Ljava/lang/Appendable;)Lcom/umeng/message/utils/HttpRequest;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1868
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->bufferedReader()Ljava/io/BufferedReader;

    move-result-object v4

    .line 1869
    new-instance v6, Lcom/umeng/message/utils/HttpRequest$5;

    iget-boolean v3, p0, Lcom/umeng/message/utils/HttpRequest;->ignoreCloseExceptions:Z

    move-object v0, v6

    move-object v1, p0

    move-object v2, v4

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/umeng/message/utils/HttpRequest$5;-><init>(Lcom/umeng/message/utils/HttpRequest;Ljava/io/Closeable;ZLjava/io/BufferedReader;Ljava/lang/Appendable;)V

    .line 1882
    invoke-virtual {v6}, Lcom/umeng/message/utils/HttpRequest$5;->call()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/umeng/message/utils/HttpRequest;

    return-object p1
.end method

.method public referer(Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;
    .locals 1

    const-string v0, "Referer"

    .line 2206
    invoke-virtual {p0, v0, p1}, Lcom/umeng/message/utils/HttpRequest;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p1

    return-object p1
.end method

.method public send(Ljava/lang/CharSequence;)Lcom/umeng/message/utils/HttpRequest;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 2879
    :try_start_0
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->openOutput()Lcom/umeng/message/utils/HttpRequest;

    .line 2880
    iget-object v0, p0, Lcom/umeng/message/utils/HttpRequest;->output:Lcom/umeng/message/utils/HttpRequest$e;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/umeng/message/utils/HttpRequest$e;->a(Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest$e;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p1

    .line 2882
    new-instance v0, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;

    invoke-direct {v0, p1}, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public send([B)Lcom/umeng/message/utils/HttpRequest;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 2889
    :try_start_0
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->openOutput()Lcom/umeng/message/utils/HttpRequest;

    .line 2890
    iget-object v0, p0, Lcom/umeng/message/utils/HttpRequest;->output:Lcom/umeng/message/utils/HttpRequest$e;

    invoke-virtual {v0, p1}, Lcom/umeng/message/utils/HttpRequest$e;->write([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p1

    .line 2892
    new-instance v0, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;

    invoke-direct {v0, p1}, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method public server()Ljava/lang/String;
    .locals 1

    const-string v0, "Server"

    .line 2265
    invoke-virtual {p0, v0}, Lcom/umeng/message/utils/HttpRequest;->header(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public serverError()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1488
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->code()I

    move-result v0

    const/16 v1, 0x1f4

    if-ne v1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected startPart()Lcom/umeng/message/utils/HttpRequest;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2579
    iget-boolean v0, p0, Lcom/umeng/message/utils/HttpRequest;->multipart:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 2580
    iput-boolean v0, p0, Lcom/umeng/message/utils/HttpRequest;->multipart:Z

    const-string v0, "multipart/form-data; boundary=00content0boundary00"

    .line 2581
    invoke-virtual {p0, v0}, Lcom/umeng/message/utils/HttpRequest;->contentType(Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/message/utils/HttpRequest;->openOutput()Lcom/umeng/message/utils/HttpRequest;

    .line 2582
    iget-object v0, p0, Lcom/umeng/message/utils/HttpRequest;->output:Lcom/umeng/message/utils/HttpRequest$e;

    const-string v1, "--00content0boundary00\r\n"

    invoke-virtual {v0, v1}, Lcom/umeng/message/utils/HttpRequest$e;->a(Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest$e;

    goto :goto_0

    .line 2584
    :cond_0
    iget-object v0, p0, Lcom/umeng/message/utils/HttpRequest;->output:Lcom/umeng/message/utils/HttpRequest$e;

    const-string v1, "\r\n--00content0boundary00\r\n"

    invoke-virtual {v0, v1}, Lcom/umeng/message/utils/HttpRequest$e;->a(Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest$e;

    :goto_0
    return-object p0
.end method

.method public stream()Ljava/io/InputStream;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;
        }
    .end annotation

    .line 1726
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->code()I

    move-result v0

    const/16 v1, 0x190

    if-ge v0, v1, :cond_0

    .line 1728
    :try_start_0
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1730
    new-instance v1, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;

    invoke-direct {v1, v0}, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 1733
    :cond_0
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1736
    :try_start_1
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    .line 1738
    new-instance v1, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;

    invoke-direct {v1, v0}, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 1742
    :cond_1
    :goto_0
    iget-boolean v1, p0, Lcom/umeng/message/utils/HttpRequest;->uncompress:Z

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->contentEncoding()Ljava/lang/String;

    move-result-object v1

    const-string v2, "gzip"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    .line 1746
    :cond_2
    :try_start_2
    new-instance v1, Ljava/util/zip/GZIPInputStream;

    invoke-direct {v1, v0}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    return-object v1

    :catch_2
    move-exception v0

    .line 1748
    new-instance v1, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;

    invoke-direct {v1, v0}, Lcom/umeng/message/utils/HttpRequest$HttpRequestException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_3
    :goto_1
    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1394
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->method()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->url()Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public trustHosts()Lcom/umeng/message/utils/HttpRequest;
    .locals 2

    .line 3056
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    .line 3057
    instance-of v1, v0, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz v1, :cond_0

    .line 3058
    check-cast v0, Ljavax/net/ssl/HttpsURLConnection;

    .line 3059
    invoke-static {v0}, Lcom/umeng/message/utils/HttpRequest;->getTrustedVerifier(Ljavax/net/ssl/HttpsURLConnection;)Ljavax/net/ssl/HostnameVerifier;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljavax/net/ssl/HttpsURLConnection;->setHostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)V

    :cond_0
    return-object p0
.end method

.method public uncompress(Z)Lcom/umeng/message/utils/HttpRequest;
    .locals 0

    .line 1605
    iput-boolean p1, p0, Lcom/umeng/message/utils/HttpRequest;->uncompress:Z

    return-object p0
.end method

.method public url()Ljava/net/URL;
    .locals 1

    .line 3069
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v0

    return-object v0
.end method

.method public useCaches(Z)Lcom/umeng/message/utils/HttpRequest;
    .locals 1

    .line 2216
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest;->getConnection()Ljava/net/HttpURLConnection;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    return-object p0
.end method

.method public useProxy(Ljava/lang/String;I)Lcom/umeng/message/utils/HttpRequest;
    .locals 1

    .line 3089
    iget-object v0, p0, Lcom/umeng/message/utils/HttpRequest;->connection:Ljava/net/HttpURLConnection;

    if-nez v0, :cond_0

    .line 3092
    iput-object p1, p0, Lcom/umeng/message/utils/HttpRequest;->httpProxyHost:Ljava/lang/String;

    .line 3093
    iput p2, p0, Lcom/umeng/message/utils/HttpRequest;->httpProxyPort:I

    return-object p0

    .line 3090
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "The connection has already been created. This method must be called before reading or writing to the request."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public userAgent(Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;
    .locals 1

    const-string v0, "User-Agent"

    .line 2196
    invoke-virtual {p0, v0, p1}, Lcom/umeng/message/utils/HttpRequest;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object p1

    return-object p1
.end method
