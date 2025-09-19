.class public Lcom/youdao/sdk/chdict/ChDictTranslate;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x1L


# instance fields
.field private errorCode:I

.field private phone:Ljava/lang/String;

.field private query:Ljava/lang/String;

.field private speakUrl:Ljava/lang/String;

.field private translations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/youdao/sdk/chdict/ChdictMeans;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getSerialversionuid()J
    .locals 2

    const-wide/16 v0, 0x1

    return-wide v0
.end method

.method private getSpeakUrl()Ljava/lang/String;
    .locals 2

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://dict.youdao.com/dictvoice?&rate=4&le=chn&channel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/youdao/sdk/app/YouDaoApplication;->mAppKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&audio="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/youdao/sdk/chdict/ChDictTranslate;->query:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getDictWebUrl()Ljava/lang/String;
    .locals 3

    .line 95
    iget-object v0, p0, Lcom/youdao/sdk/chdict/ChDictTranslate;->query:Ljava/lang/String;

    sget-object v1, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getVoiceCode()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2, v2}, Lcom/youdao/sdk/app/WordHelper;->getWordDetailUrl(Ljava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPhone()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/youdao/sdk/chdict/ChDictTranslate;->phone:Ljava/lang/String;

    return-object v0
.end method

.method public getQuery()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/youdao/sdk/chdict/ChDictTranslate;->query:Ljava/lang/String;

    return-object v0
.end method

.method public getTranslations()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/youdao/sdk/chdict/ChdictMeans;",
            ">;"
        }
    .end annotation

    .line 30
    iget-object v0, p0, Lcom/youdao/sdk/chdict/ChDictTranslate;->translations:Ljava/util/List;

    return-object v0
.end method

.method public openDict(Landroid/content/Context;)Z
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/youdao/sdk/chdict/ChDictTranslate;->query:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/youdao/sdk/app/WordHelper;->openDeepLink(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public openMore(Landroid/content/Context;)V
    .locals 10

    .line 87
    invoke-static {p1}, Lcom/youdao/sdk/app/Utils;->isChinese(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 88
    iget-object v0, p0, Lcom/youdao/sdk/chdict/ChDictTranslate;->query:Ljava/lang/String;

    sget-object v1, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getVoiceCode()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    sget-object v3, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-static {p1, v0, v1, v2, v3}, Lcom/youdao/sdk/app/WordHelper;->openMore(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)V

    goto :goto_0

    .line 90
    :cond_0
    iget-object v5, p0, Lcom/youdao/sdk/chdict/ChDictTranslate;->query:Ljava/lang/String;

    const/4 v6, 0x0

    sget-object v0, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/Language;->getVoiceCode()Ljava/lang/String;

    move-result-object v9

    const-string v7, "zh-CN"

    const-string v8, "en"

    move-object v4, p1

    invoke-static/range {v4 .. v9}, Lcom/youdao/sdk/app/WordHelper;->openMore_Foreigner(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public setErrorCode(I)V
    .locals 0

    .line 54
    iput p1, p0, Lcom/youdao/sdk/chdict/ChDictTranslate;->errorCode:I

    return-void
.end method

.method public setPhone(Ljava/lang/String;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/youdao/sdk/chdict/ChDictTranslate;->phone:Ljava/lang/String;

    return-void
.end method

.method public setQuery(Ljava/lang/String;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/youdao/sdk/chdict/ChDictTranslate;->query:Ljava/lang/String;

    return-void
.end method

.method public setSpeakUrl(Ljava/lang/String;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/youdao/sdk/chdict/ChDictTranslate;->speakUrl:Ljava/lang/String;

    return-void
.end method

.method public setTranslations(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/youdao/sdk/chdict/ChdictMeans;",
            ">;)V"
        }
    .end annotation

    .line 34
    iput-object p1, p0, Lcom/youdao/sdk/chdict/ChDictTranslate;->translations:Ljava/util/List;

    return-void
.end method

.method public success()Z
    .locals 1

    .line 82
    iget v0, p0, Lcom/youdao/sdk/chdict/ChDictTranslate;->errorCode:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
