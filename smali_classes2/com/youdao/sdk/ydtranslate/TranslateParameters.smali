.class public final Lcom/youdao/sdk/ydtranslate/TranslateParameters;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;
    }
.end annotation


# instance fields
.field private final mFrom:Lcom/youdao/sdk/app/Language;

.field private final mSound:Ljava/lang/String;

.field private final mSource:Ljava/lang/String;

.field private final mTimeout:I

.field private final mTo:Lcom/youdao/sdk/app/Language;

.field private final mVoice:Ljava/lang/String;

.field private final useAutoConvertLine:Z

.field private final useAutoConvertWord:Z


# direct methods
.method public constructor <init>(Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;)V
    .locals 1

    .line 106
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 107
    invoke-static {p1}, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->access$000(Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->mSource:Ljava/lang/String;

    .line 108
    invoke-static {p1}, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->access$100(Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;)Lcom/youdao/sdk/app/Language;

    move-result-object v0

    iput-object v0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->mFrom:Lcom/youdao/sdk/app/Language;

    .line 109
    invoke-static {p1}, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->access$200(Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;)Lcom/youdao/sdk/app/Language;

    move-result-object v0

    iput-object v0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->mTo:Lcom/youdao/sdk/app/Language;

    .line 110
    invoke-static {p1}, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->access$300(Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;)I

    move-result v0

    iput v0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->mTimeout:I

    .line 111
    invoke-static {p1}, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->access$400(Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->useAutoConvertLine:Z

    .line 112
    invoke-static {p1}, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->access$500(Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->useAutoConvertWord:Z

    .line 113
    invoke-static {p1}, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->access$600(Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->mSound:Ljava/lang/String;

    .line 114
    invoke-static {p1}, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->access$700(Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->mVoice:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getAppKey()Ljava/lang/String;
    .locals 1

    .line 122
    sget-object v0, Lcom/youdao/sdk/app/YouDaoApplication;->mAppKey:Ljava/lang/String;

    return-object v0
.end method

.method public getFrom()Lcom/youdao/sdk/app/Language;
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->mFrom:Lcom/youdao/sdk/app/Language;

    if-nez v0, :cond_0

    .line 127
    sget-object v0, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    :cond_0
    return-object v0
.end method

.method public final getSource()Ljava/lang/String;
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->mSource:Ljava/lang/String;

    return-object v0
.end method

.method public final getTimeout()I
    .locals 2

    .line 148
    iget v0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->mTimeout:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    const/16 v0, 0x2710

    :cond_0
    return v0
.end method

.method public getTo()Lcom/youdao/sdk/app/Language;
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->mTo:Lcom/youdao/sdk/app/Language;

    if-nez v0, :cond_0

    .line 134
    sget-object v0, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    :cond_0
    return-object v0
.end method

.method public getTranslateType()Ljava/lang/String;
    .locals 3

    .line 207
    iget-object v0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->mFrom:Lcom/youdao/sdk/app/Language;

    sget-object v1, Lcom/youdao/sdk/app/Language;->SPANISH:Lcom/youdao/sdk/app/Language;

    const-string v2, "-"

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->mTo:Lcom/youdao/sdk/app/Language;

    sget-object v1, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    if-ne v0, v1, :cond_0

    .line 208
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->mTo:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->mFrom:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 210
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->mFrom:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->mTo:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isUseAutoConvertLine()Z
    .locals 1

    .line 140
    iget-boolean v0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->useAutoConvertLine:Z

    return v0
.end method

.method public isUseAutoConvertWord()Z
    .locals 1

    .line 144
    iget-boolean v0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->useAutoConvertWord:Z

    return v0
.end method

.method public paramString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 191
    invoke-virtual {p0, p1, p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->params(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    .line 193
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, ""

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 194
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 195
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 196
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 197
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 198
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 199
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 200
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&"

    .line 201
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 204
    :cond_1
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method params(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 156
    invoke-virtual {p0}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getAppKey()Ljava/lang/String;

    move-result-object v0

    .line 158
    new-instance v1, Lcom/youdao/sdk/common/YDUrlGenerator;

    invoke-direct {v1, p1}, Lcom/youdao/sdk/common/YDUrlGenerator;-><init>(Landroid/content/Context;)V

    .line 159
    invoke-virtual {v1, v0}, Lcom/youdao/sdk/common/YDUrlGenerator;->withAppKey(Ljava/lang/String;)Lcom/youdao/sdk/common/YDUrlGenerator;

    .line 160
    invoke-virtual {v1}, Lcom/youdao/sdk/common/YDUrlGenerator;->generateUrlMap()Ljava/util/Map;

    move-result-object v1

    .line 162
    invoke-virtual {p0}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 163
    invoke-virtual {p0}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v2

    invoke-virtual {v2}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v2

    const-string v3, "from"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    :cond_0
    invoke-virtual {p0}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 167
    invoke-virtual {p0}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v2

    invoke-virtual {v2}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v2

    const-string v3, "to"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    :cond_1
    new-instance v2, Ljava/util/Random;

    invoke-direct {v2}, Ljava/util/Random;-><init>()V

    const/16 v3, 0x3e8

    .line 171
    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    .line 172
    new-instance v3, Lcom/youdao/sdk/ydtranslate/TranslateSdk;

    invoke-direct {v3}, Lcom/youdao/sdk/ydtranslate/TranslateSdk;-><init>()V

    .line 173
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, p1, v0, p2, v4}, Lcom/youdao/sdk/ydtranslate/TranslateSdk;->sign(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "q"

    .line 174
    invoke-interface {v1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    const-string v0, "salt"

    invoke-interface {v1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "signType"

    const-string v0, "v1"

    .line 176
    invoke-interface {v1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "docType"

    const-string v0, "json"

    .line 177
    invoke-interface {v1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "sign"

    .line 178
    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    iget-object p1, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->mSource:Ljava/lang/String;

    const-string p2, "source"

    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "offline"

    const-string p2, "0"

    .line 180
    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    iget-object p1, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->mSound:Ljava/lang/String;

    const-string p2, "sound"

    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    iget-object p1, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->mVoice:Ljava/lang/String;

    const-string p2, "voice"

    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 183
    iget p1, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->mTimeout:I

    if-lez p1, :cond_2

    .line 184
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "timeout"

    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-object v1
.end method
