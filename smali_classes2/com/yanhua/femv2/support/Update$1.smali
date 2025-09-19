.class Lcom/yanhua/femv2/support/Update$1;
.super Lcom/loopj/android/http/AsyncHttpResponseHandler;
.source "Update.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/support/Update;->checkRes()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$urlLang:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/yanhua/femv2/support/Update$1;->val$urlLang:Ljava/lang/String;

    invoke-direct {p0}, Lcom/loopj/android/http/AsyncHttpResponseHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I[Lcz/msebera/android/httpclient/Header;[BLjava/lang/Throwable;)V
    .locals 0

    .line 134
    new-instance p1, Lcom/yanhua/femv2/support/UpdateCheckResInfo;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Lcom/yanhua/femv2/support/UpdateCheckResInfo;-><init>(I)V

    const/4 p2, -0x1

    .line 135
    iput p2, p1, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->errorNumber:I

    .line 136
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p2

    invoke-virtual {p2, p1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;[B)V
    .locals 4

    .line 89
    invoke-static {}, Lcom/yanhua/femv2/json/Json;->get()Lcom/yanhua/femv2/json/Json;

    move-result-object p1

    new-instance p2, Ljava/lang/String;

    const-string v0, "UTF-8"

    .line 90
    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-direct {p2, p3, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-class p3, Lcom/yanhua/femv2/support/UpdateCheckResInfo;

    .line 89
    invoke-virtual {p1, p2, p3}, Lcom/yanhua/femv2/json/Json;->toObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/support/UpdateCheckResInfo;

    const/4 p2, -0x1

    const/4 p3, 0x1

    if-eqz p1, :cond_6

    .line 92
    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->setUpdateType(I)V

    .line 93
    iget v0, p1, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->Resault:I

    if-eqz v0, :cond_2

    if-eq v0, p3, :cond_0

    const/4 p3, 0x3

    if-eq v0, p3, :cond_7

    .line 116
    iput p2, p1, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->errorNumber:I

    goto :goto_3

    .line 109
    :cond_0
    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->setErrorNumber(I)V

    .line 110
    iget-object p2, p0, Lcom/yanhua/femv2/support/Update$1;->val$urlLang:Ljava/lang/String;

    const-string p3, "en"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 111
    iget-object p2, p1, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->MessageEn:Ljava/lang/String;

    goto :goto_0

    :cond_1
    iget-object p2, p1, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->Message:Ljava/lang/String;

    .line 110
    :goto_0
    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->setErrorMessage(Ljava/lang/String;)V

    goto :goto_3

    .line 96
    :cond_2
    invoke-static {}, Lcom/yanhua/femv2/utils/Util;->getVersionDbgMaxUpdate()Ljava/lang/String;

    move-result-object p2

    .line 97
    invoke-static {p2}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_4

    const/4 v0, 0x0

    .line 98
    :goto_1
    iget-object v2, p1, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->versions:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_4

    .line 99
    iget-object v2, p1, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->versions:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;

    .line 100
    iget-object v3, v2, Lcom/yanhua/femv2/support/UpdateCheckResInfo$VersionsEntity;->path:Ljava/lang/String;

    invoke-static {v3}, Lorg/apache/commons/io/FilenameUtils;->getBaseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, p2}, Lcom/yanhua/femv2/utils/Util;->compareVersion(Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-lez v3, :cond_3

    .line 101
    iget-object v3, p1, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->versions:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, -0x1

    :cond_3
    add-int/2addr v0, p3

    goto :goto_1

    .line 105
    :cond_4
    iget-object p2, p1, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->versions:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-lez p2, :cond_5

    goto :goto_2

    :cond_5
    const/4 p3, 0x0

    :goto_2
    invoke-virtual {p1, p3}, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->setHaveNewVersion(Z)V

    goto :goto_3

    .line 122
    :cond_6
    new-instance p1, Lcom/yanhua/femv2/support/UpdateCheckResInfo;

    invoke-direct {p1, p3}, Lcom/yanhua/femv2/support/UpdateCheckResInfo;-><init>(I)V

    .line 123
    iput p2, p1, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->errorNumber:I

    .line 127
    :cond_7
    :goto_3
    iget p2, p1, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->Resault:I

    if-nez p2, :cond_8

    .line 128
    invoke-virtual {p1}, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->getUpdateSize()J

    move-result-wide p2

    iput-wide p2, p1, Lcom/yanhua/femv2/support/UpdateCheckResInfo;->totalSize:J

    .line 130
    :cond_8
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p2

    invoke-virtual {p2, p1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method
