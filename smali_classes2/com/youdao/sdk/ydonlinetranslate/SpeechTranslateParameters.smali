.class public final Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters$Builder;
    }
.end annotation


# instance fields
.field private final mFormat:Ljava/lang/String;

.field private final mFrom:Lcom/youdao/sdk/app/Language;

.field private final mRate:I

.field private final mSound:Ljava/lang/String;

.field private final mSource:Ljava/lang/String;

.field private final mTimeout:I

.field private final mTo:Lcom/youdao/sdk/app/Language;

.field private final mVoice:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters$Builder;)V
    .locals 1

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 110
    invoke-static {p1}, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters$Builder;->access$000(Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->mSource:Ljava/lang/String;

    .line 111
    invoke-static {p1}, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters$Builder;->access$100(Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters$Builder;)Lcom/youdao/sdk/app/Language;

    move-result-object v0

    iput-object v0, p0, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->mFrom:Lcom/youdao/sdk/app/Language;

    .line 112
    invoke-static {p1}, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters$Builder;->access$200(Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters$Builder;)Lcom/youdao/sdk/app/Language;

    move-result-object v0

    iput-object v0, p0, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->mTo:Lcom/youdao/sdk/app/Language;

    .line 113
    invoke-static {p1}, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters$Builder;->access$300(Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters$Builder;)I

    move-result v0

    iput v0, p0, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->mTimeout:I

    .line 114
    invoke-static {p1}, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters$Builder;->access$400(Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->mFormat:Ljava/lang/String;

    .line 115
    invoke-static {p1}, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters$Builder;->access$500(Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters$Builder;)I

    move-result v0

    iput v0, p0, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->mRate:I

    .line 116
    invoke-static {p1}, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters$Builder;->access$600(Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->mSound:Ljava/lang/String;

    .line 117
    invoke-static {p1}, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters$Builder;->access$700(Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters$Builder;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->mVoice:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final getAppKey()Ljava/lang/String;
    .locals 1

    .line 125
    sget-object v0, Lcom/youdao/sdk/app/YouDaoApplication;->mAppKey:Ljava/lang/String;

    return-object v0
.end method

.method public getFrom()Lcom/youdao/sdk/app/Language;
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->mFrom:Lcom/youdao/sdk/app/Language;

    return-object v0
.end method

.method public final getSource()Ljava/lang/String;
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->mSource:Ljava/lang/String;

    return-object v0
.end method

.method public final getTimeout()I
    .locals 2

    .line 137
    iget v0, p0, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->mTimeout:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_0

    const/16 v0, 0x2710

    :cond_0
    return v0
.end method

.method public getTo()Lcom/youdao/sdk/app/Language;
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->mTo:Lcom/youdao/sdk/app/Language;

    return-object v0
.end method

.method public paramString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 186
    invoke-virtual {p0, p1, p2}, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->params(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    .line 188
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, ""

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 189
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 190
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 191
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 192
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 193
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 194
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 195
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&"

    .line 196
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 199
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

    .line 145
    invoke-virtual {p0}, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->getAppKey()Ljava/lang/String;

    move-result-object v0

    .line 147
    new-instance v1, Lcom/youdao/sdk/common/YDUrlGenerator;

    invoke-direct {v1, p1}, Lcom/youdao/sdk/common/YDUrlGenerator;-><init>(Landroid/content/Context;)V

    .line 148
    invoke-virtual {v1, v0}, Lcom/youdao/sdk/common/YDUrlGenerator;->withAppKey(Ljava/lang/String;)Lcom/youdao/sdk/common/YDUrlGenerator;

    .line 149
    invoke-virtual {v1}, Lcom/youdao/sdk/common/YDUrlGenerator;->generateUrlMap()Ljava/util/Map;

    move-result-object v1

    .line 151
    invoke-virtual {p0}, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 152
    invoke-virtual {p0}, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v2

    invoke-virtual {v2}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v2

    const-string v3, "from"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    :cond_0
    invoke-virtual {p0}, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 156
    invoke-virtual {p0}, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v2

    invoke-virtual {v2}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v2

    const-string v3, "to"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 159
    :cond_1
    new-instance v2, Ljava/util/Random;

    invoke-direct {v2}, Ljava/util/Random;-><init>()V

    const/16 v3, 0x3e8

    .line 160
    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    .line 161
    new-instance v3, Lcom/youdao/sdk/ydtranslate/TranslateSdk;

    invoke-direct {v3}, Lcom/youdao/sdk/ydtranslate/TranslateSdk;-><init>()V

    .line 162
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, p1, v0, p2, v4}, Lcom/youdao/sdk/ydtranslate/TranslateSdk;->sign(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "q"

    .line 163
    invoke-interface {v1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    const-string v0, "salt"

    invoke-interface {v1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "signType"

    const-string v0, "v1"

    .line 165
    invoke-interface {v1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "docType"

    const-string v0, "json"

    .line 166
    invoke-interface {v1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "sign"

    .line 167
    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    iget-object p1, p0, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->mSource:Ljava/lang/String;

    const-string p2, "source"

    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    iget-object p1, p0, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->mFormat:Ljava/lang/String;

    const-string p2, "format"

    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 172
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget p2, p0, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->mRate:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ""

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "rate"

    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "1"

    const-string p2, "type"

    .line 173
    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "channel"

    .line 174
    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    iget-object p1, p0, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->mSound:Ljava/lang/String;

    const-string p2, "sound"

    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 176
    iget-object p1, p0, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->mVoice:Ljava/lang/String;

    const-string p2, "voice"

    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    iget p1, p0, Lcom/youdao/sdk/ydonlinetranslate/SpeechTranslateParameters;->mTimeout:I

    if-lez p1, :cond_2

    .line 179
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "timeout"

    invoke-interface {v1, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-object v1
.end method
