.class public Lcom/yanhua/femv2/net/http/FileDownloader;
.super Ljava/lang/Object;
.source "FileDownloader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/net/http/FileDownloader$IDownloadCallback;
    }
.end annotation


# instance fields
.field private mCallback:Lcom/yanhua/femv2/net/http/FileDownloader$IDownloadCallback;

.field private mDownloadedFiles:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private mFileURL:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/net/http/FileDownloader$IDownloadCallback;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/yanhua/femv2/net/http/FileDownloader;->mCallback:Lcom/yanhua/femv2/net/http/FileDownloader$IDownloadCallback;

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/net/http/FileDownloader;[Ljava/lang/String;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/net/http/FileDownloader;->download([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/net/http/FileDownloader;)Lcom/yanhua/femv2/net/http/FileDownloader$IDownloadCallback;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/yanhua/femv2/net/http/FileDownloader;->mCallback:Lcom/yanhua/femv2/net/http/FileDownloader$IDownloadCallback;

    return-object p0
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/net/http/FileDownloader;)Ljava/util/ArrayList;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/yanhua/femv2/net/http/FileDownloader;->mDownloadedFiles:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$300(Lcom/yanhua/femv2/net/http/FileDownloader;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/yanhua/femv2/net/http/FileDownloader;->download()V

    return-void
.end method

.method private download()V
    .locals 7

    .line 87
    iget-object v0, p0, Lcom/yanhua/femv2/net/http/FileDownloader;->mFileURL:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_1

    .line 89
    iget-object v0, p0, Lcom/yanhua/femv2/net/http/FileDownloader;->mCallback:Lcom/yanhua/femv2/net/http/FileDownloader$IDownloadCallback;

    if-eqz v0, :cond_0

    .line 90
    iget-object v1, p0, Lcom/yanhua/femv2/net/http/FileDownloader;->mDownloadedFiles:Ljava/util/ArrayList;

    invoke-interface {v0, v1}, Lcom/yanhua/femv2/net/http/FileDownloader$IDownloadCallback;->success(Ljava/util/ArrayList;)V

    :cond_0
    return-void

    .line 96
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/net/http/FileDownloader;->mFileURL:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "/"

    .line 97
    invoke-virtual {v0, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 98
    new-instance v4, Ljava/io/File;

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/String;

    const-string v6, "temp"

    .line 99
    invoke-static {v6}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v1

    aput-object v2, v5, v3

    .line 98
    invoke-static {v5}, Lcom/yanhua/femv2/utils/FileUtils;->combinePath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v4, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 100
    new-instance v1, Lcom/yanhua/femv2/net/http/FileResponse;

    new-instance v2, Lcom/yanhua/femv2/net/http/FileDownloader$2;

    invoke-direct {v2, p0}, Lcom/yanhua/femv2/net/http/FileDownloader$2;-><init>(Lcom/yanhua/femv2/net/http/FileDownloader;)V

    invoke-direct {v1, v2, v4}, Lcom/yanhua/femv2/net/http/FileResponse;-><init>(Lcom/yanhua/femv2/net/http/IFileResponseStub;Ljava/io/File;)V

    invoke-static {v0, v1}, Lcom/yanhua/femv2/net/http/HTTPClient;->get(Ljava/lang/String;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void
.end method

.method private download([Ljava/lang/String;)V
    .locals 6

    if-eqz p1, :cond_1

    .line 79
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 80
    iget-object v3, p0, Lcom/yanhua/femv2/net/http/FileDownloader;->mFileURL:Ljava/util/ArrayList;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/yanhua/femv2/net/ServerConf;->getServerBaseUrl()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 82
    :cond_0
    invoke-direct {p0}, Lcom/yanhua/femv2/net/http/FileDownloader;->download()V

    :cond_1
    return-void
.end method


# virtual methods
.method public deleteFiles()V
    .locals 2

    .line 72
    iget-object v0, p0, Lcom/yanhua/femv2/net/http/FileDownloader;->mDownloadedFiles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 73
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method public download(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 47
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 48
    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object p2

    const/4 v1, 0x0

    invoke-static {p2, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p2

    const-string v1, "DataPack"

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "DataType"

    const-string v1, "0"

    .line 49
    invoke-interface {v0, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "ServerType"

    const-string v1, "8"

    .line 50
    invoke-interface {v0, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    new-instance p2, Lcom/loopj/android/http/RequestParams;

    invoke-direct {p2, v0}, Lcom/loopj/android/http/RequestParams;-><init>(Ljava/util/Map;)V

    .line 52
    new-instance v0, Lcom/yanhua/femv2/net/http/BinaryResponse;

    new-instance v1, Lcom/yanhua/femv2/net/http/FileDownloader$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/net/http/FileDownloader$1;-><init>(Lcom/yanhua/femv2/net/http/FileDownloader;)V

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/net/http/BinaryResponse;-><init>(Lcom/yanhua/femv2/net/http/IResponseStub;)V

    invoke-static {p1, p2, v0}, Lcom/yanhua/femv2/net/http/HTTPClient;->get(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/loopj/android/http/AsyncHttpResponseHandler;)V

    return-void
.end method
