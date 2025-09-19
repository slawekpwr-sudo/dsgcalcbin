.class public Lcom/yanhua/femv2/net/http/BinaryResponse;
.super Lcom/loopj/android/http/BinaryHttpResponseHandler;
.source "BinaryResponse.java"


# instance fields
.field protected mObjects:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field protected mStub:Lcom/yanhua/femv2/net/http/IResponseStub;


# direct methods
.method public constructor <init>(Lcom/yanhua/femv2/net/http/IResponseStub;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/loopj/android/http/BinaryHttpResponseHandler;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/yanhua/femv2/net/http/BinaryResponse;->mStub:Lcom/yanhua/femv2/net/http/IResponseStub;

    return-void
.end method

.method public varargs constructor <init>(Lcom/yanhua/femv2/net/http/IResponseStub;[Ljava/lang/Object;)V
    .locals 3

    .line 25
    invoke-direct {p0}, Lcom/loopj/android/http/BinaryHttpResponseHandler;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/yanhua/femv2/net/http/BinaryResponse;->mStub:Lcom/yanhua/femv2/net/http/IResponseStub;

    .line 27
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/yanhua/femv2/net/http/BinaryResponse;->mObjects:Ljava/util/ArrayList;

    .line 28
    array-length p1, p2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    aget-object v1, p2, v0

    .line 29
    iget-object v2, p0, Lcom/yanhua/femv2/net/http/BinaryResponse;->mObjects:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private error(Ljava/lang/String;)V
    .locals 1

    .line 34
    iget-object v0, p0, Lcom/yanhua/femv2/net/http/BinaryResponse;->mStub:Lcom/yanhua/femv2/net/http/IResponseStub;

    if-eqz v0, :cond_0

    .line 35
    invoke-interface {v0, p1}, Lcom/yanhua/femv2/net/http/IResponseStub;->error(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private success(Ljava/lang/String;)V
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/yanhua/femv2/net/http/BinaryResponse;->mStub:Lcom/yanhua/femv2/net/http/IResponseStub;

    if-eqz v0, :cond_0

    .line 41
    invoke-interface {v0, p1}, Lcom/yanhua/femv2/net/http/IResponseStub;->success(Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public getAllowedContentTypes()[Ljava/lang/String;
    .locals 1

    const-string v0, ".*"

    .line 49
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onFailure(I[Lcz/msebera/android/httpclient/Header;[BLjava/lang/Throwable;)V
    .locals 0

    const-string p1, "\u83b7\u53d6\u670d\u52a1\u5668\u6570\u636e\u5931\u8d25\u3002"

    .line 93
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/net/http/BinaryResponse;->error(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;[B)V
    .locals 2

    if-nez p3, :cond_0

    const-string p1, "\u83b7\u53d6\u670d\u52a1\u5668\u6570\u636e\u5931\u8d25\uff08\u8fd4\u56de\u4e3a\u7a7a\uff09\u3002"

    .line 55
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/net/http/BinaryResponse;->error(Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 p1, 0x0

    .line 61
    :try_start_0
    invoke-static {p3}, Lcom/yanhua/femv2/net/http/exchange/ResponseParser;->parse([B)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p2, "\u89e3\u91ca\u6570\u636e\u5931\u8d25\u3002"

    .line 63
    invoke-direct {p0, p2}, Lcom/yanhua/femv2/net/http/BinaryResponse;->error(Ljava/lang/String;)V

    :goto_0
    if-nez p1, :cond_1

    return-void

    .line 70
    :cond_1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/yanhua/femv2/net/http/exchange/Response;

    .line 71
    iget p3, p2, Lcom/yanhua/femv2/net/http/exchange/Response;->type:I

    const-string v0, ""

    if-eqz p3, :cond_3

    const/4 v1, 0x1

    if-eq p3, v1, :cond_2

    .line 85
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p2, Lcom/yanhua/femv2/net/http/exchange/Response;->type:I

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/yanhua/femv2/net/http/BinaryResponse;->error(Ljava/lang/String;)V

    goto :goto_1

    .line 82
    :cond_2
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p2, Lcom/yanhua/femv2/net/http/exchange/Response;->data:Ljava/lang/String;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/yanhua/femv2/net/http/BinaryResponse;->error(Ljava/lang/String;)V

    goto :goto_1

    .line 73
    :cond_3
    iget-object p3, p2, Lcom/yanhua/femv2/net/http/exchange/Response;->data:Ljava/lang/String;

    if-eqz p3, :cond_5

    iget-object p3, p2, Lcom/yanhua/femv2/net/http/exchange/Response;->data:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4

    goto :goto_2

    .line 78
    :cond_4
    iget-object p2, p2, Lcom/yanhua/femv2/net/http/exchange/Response;->data:Ljava/lang/String;

    invoke-direct {p0, p2}, Lcom/yanhua/femv2/net/http/BinaryResponse;->success(Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    :goto_2
    const-string p2, "\u6570\u636e\u5305\u542b\u7a7a\u9879\u3002"

    .line 74
    invoke-direct {p0, p2}, Lcom/yanhua/femv2/net/http/BinaryResponse;->error(Ljava/lang/String;)V

    goto :goto_1

    :cond_6
    return-void
.end method
