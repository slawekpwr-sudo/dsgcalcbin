.class public Lcom/yanhua/femv2/net/http/FileResponse;
.super Lcom/loopj/android/http/FileAsyncHttpResponseHandler;
.source "FileResponse.java"


# instance fields
.field private mObjects:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private mStub:Lcom/yanhua/femv2/net/http/IFileResponseStub;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/net/http/IFileResponseStub;Landroid/content/Context;)V
    .locals 0

    .line 21
    invoke-direct {p0, p2}, Lcom/loopj/android/http/FileAsyncHttpResponseHandler;-><init>(Landroid/content/Context;)V

    .line 22
    iput-object p1, p0, Lcom/yanhua/femv2/net/http/FileResponse;->mStub:Lcom/yanhua/femv2/net/http/IFileResponseStub;

    return-void
.end method

.method public varargs constructor <init>(Lcom/yanhua/femv2/net/http/IFileResponseStub;Landroid/content/Context;[Ljava/lang/Object;)V
    .locals 2

    .line 26
    invoke-direct {p0, p2}, Lcom/loopj/android/http/FileAsyncHttpResponseHandler;-><init>(Landroid/content/Context;)V

    .line 27
    iput-object p1, p0, Lcom/yanhua/femv2/net/http/FileResponse;->mStub:Lcom/yanhua/femv2/net/http/IFileResponseStub;

    .line 28
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/net/http/FileResponse;->mObjects:Ljava/util/ArrayList;

    .line 29
    array-length p1, p3

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p1, :cond_0

    aget-object v0, p3, p2

    .line 30
    iget-object v1, p0, Lcom/yanhua/femv2/net/http/FileResponse;->mObjects:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public constructor <init>(Lcom/yanhua/femv2/net/http/IFileResponseStub;Ljava/io/File;)V
    .locals 0

    .line 35
    invoke-direct {p0, p2}, Lcom/loopj/android/http/FileAsyncHttpResponseHandler;-><init>(Ljava/io/File;)V

    .line 36
    iput-object p1, p0, Lcom/yanhua/femv2/net/http/FileResponse;->mStub:Lcom/yanhua/femv2/net/http/IFileResponseStub;

    return-void
.end method

.method public varargs constructor <init>(Lcom/yanhua/femv2/net/http/IFileResponseStub;Ljava/io/File;[Ljava/lang/Object;)V
    .locals 2

    .line 40
    invoke-direct {p0, p2}, Lcom/loopj/android/http/FileAsyncHttpResponseHandler;-><init>(Ljava/io/File;)V

    .line 41
    iput-object p1, p0, Lcom/yanhua/femv2/net/http/FileResponse;->mStub:Lcom/yanhua/femv2/net/http/IFileResponseStub;

    .line 42
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/net/http/FileResponse;->mObjects:Ljava/util/ArrayList;

    .line 43
    array-length p1, p3

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p1, :cond_0

    aget-object v0, p3, p2

    .line 44
    iget-object v1, p0, Lcom/yanhua/femv2/net/http/FileResponse;->mObjects:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private error(Ljava/lang/String;)V
    .locals 1

    .line 49
    iget-object p1, p0, Lcom/yanhua/femv2/net/http/FileResponse;->mStub:Lcom/yanhua/femv2/net/http/IFileResponseStub;

    if-eqz p1, :cond_0

    const-string v0, "no data for response."

    .line 50
    invoke-interface {p1, v0}, Lcom/yanhua/femv2/net/http/IFileResponseStub;->error(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private file(Ljava/io/File;)V
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/yanhua/femv2/net/http/FileResponse;->mStub:Lcom/yanhua/femv2/net/http/IFileResponseStub;

    if-eqz v0, :cond_0

    .line 62
    invoke-interface {v0, p1}, Lcom/yanhua/femv2/net/http/IFileResponseStub;->file(Ljava/io/File;)V

    :cond_0
    return-void
.end method

.method private progress(JJ)V
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/yanhua/femv2/net/http/FileResponse;->mStub:Lcom/yanhua/femv2/net/http/IFileResponseStub;

    if-eqz v0, :cond_0

    .line 68
    invoke-interface {v0, p1, p2, p3, p4}, Lcom/yanhua/femv2/net/http/IFileResponseStub;->progress(JJ)V

    :cond_0
    return-void
.end method

.method private success(Ljava/lang/String;)V
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/yanhua/femv2/net/http/FileResponse;->mStub:Lcom/yanhua/femv2/net/http/IFileResponseStub;

    if-eqz v0, :cond_0

    .line 56
    invoke-interface {v0, p1}, Lcom/yanhua/femv2/net/http/IFileResponseStub;->success(Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public onFailure(I[Lcz/msebera/android/httpclient/Header;Ljava/lang/Throwable;Ljava/io/File;)V
    .locals 0

    .line 90
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "request file failure with code "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/net/http/FileResponse;->error(Ljava/lang/String;)V

    return-void
.end method

.method public onProgress(JJ)V
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/yanhua/femv2/net/http/FileResponse;->progress(JJ)V

    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;Ljava/io/File;)V
    .locals 0

    const/16 p2, 0xc8

    if-eq p2, p1, :cond_0

    const/4 p1, 0x0

    .line 80
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/net/http/FileResponse;->error(Ljava/lang/String;)V

    return-void

    :cond_0
    const-string p1, ""

    .line 83
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/net/http/FileResponse;->success(Ljava/lang/String;)V

    .line 84
    invoke-direct {p0, p3}, Lcom/yanhua/femv2/net/http/FileResponse;->file(Ljava/io/File;)V

    return-void
.end method
