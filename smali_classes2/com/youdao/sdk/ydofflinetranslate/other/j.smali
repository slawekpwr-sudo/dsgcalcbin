.class public Lcom/youdao/sdk/ydofflinetranslate/other/j;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(Lcom/youdao/dict/parser/YDLocalDictEntity;Lcom/youdao/sdk/ydtranslate/TranslateParameters;)Lcom/youdao/sdk/ydtranslate/Translate;
    .locals 2

    .line 26
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "nativeToTranslate"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->word:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/youdao/sdk/common/YouDaoLog;->d(Ljava/lang/String;)V

    .line 28
    new-instance v0, Lcom/youdao/sdk/ydtranslate/Translate;

    invoke-direct {v0}, Lcom/youdao/sdk/ydtranslate/Translate;-><init>()V

    .line 32
    :try_start_0
    iget-object v1, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->translations:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcom/youdao/sdk/ydtranslate/Translate;->setExplains(Ljava/util/List;)V

    .line 33
    iget-object v1, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->word:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/youdao/sdk/ydtranslate/Translate;->setQuery(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 34
    invoke-virtual {v0, v1}, Lcom/youdao/sdk/ydtranslate/Translate;->setErrorCode(I)V

    .line 42
    iget-object v1, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->phonetic:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/youdao/sdk/ydtranslate/Translate;->setPhonetic(Ljava/lang/String;)V

    .line 43
    iget-object v1, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->phoneticUK:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/youdao/sdk/ydtranslate/Translate;->setUkPhonetic(Ljava/lang/String;)V

    .line 44
    iget-object p0, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->phoneticUS:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/youdao/sdk/ydtranslate/Translate;->setUsPhonetic(Ljava/lang/String;)V

    .line 48
    invoke-virtual {p1}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object p0

    invoke-virtual {p0}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/youdao/sdk/ydtranslate/Translate;->setFrom(Ljava/lang/String;)V

    .line 49
    invoke-virtual {p1}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object p0

    invoke-virtual {p0}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/youdao/sdk/ydtranslate/Translate;->setTo(Ljava/lang/String;)V

    .line 50
    invoke-virtual {p1}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object p0

    sget-object v1, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    if-ne p0, v1, :cond_0

    .line 51
    invoke-virtual {p1}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object p0

    invoke-virtual {p0}, Lcom/youdao/sdk/app/Language;->getVoiceCode()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/youdao/sdk/ydtranslate/Translate;->setLe(Ljava/lang/String;)V

    goto :goto_0

    .line 53
    :cond_0
    invoke-virtual {p1}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object p0

    invoke-virtual {p0}, Lcom/youdao/sdk/app/Language;->getVoiceCode()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/youdao/sdk/ydtranslate/Translate;->setLe(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "json parse error"

    .line 56
    invoke-static {p1, p0}, Lcom/youdao/sdk/common/YouDaoLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-object v0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Lcom/youdao/localtransengine/LanguageConvert;)Lcom/youdao/sdk/ydtranslate/Translate;
    .locals 2

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "nativeToTranslate"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/youdao/sdk/common/YouDaoLog;->w(Ljava/lang/String;)V

    .line 69
    new-instance v0, Lcom/youdao/sdk/ydtranslate/Translate;

    invoke-direct {v0}, Lcom/youdao/sdk/ydtranslate/Translate;-><init>()V

    .line 73
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 74
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 75
    invoke-virtual {v0, v1}, Lcom/youdao/sdk/ydtranslate/Translate;->setTranslations(Ljava/util/List;)V

    .line 76
    invoke-virtual {v0, p0}, Lcom/youdao/sdk/ydtranslate/Translate;->setQuery(Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 77
    invoke-virtual {v0, p0}, Lcom/youdao/sdk/ydtranslate/Translate;->setErrorCode(I)V

    .line 80
    invoke-virtual {p2}, Lcom/youdao/localtransengine/LanguageConvert;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object p0

    invoke-virtual {p0}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/youdao/sdk/ydtranslate/Translate;->setFrom(Ljava/lang/String;)V

    .line 81
    invoke-virtual {p2}, Lcom/youdao/localtransengine/LanguageConvert;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object p0

    invoke-virtual {p0}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/youdao/sdk/ydtranslate/Translate;->setTo(Ljava/lang/String;)V

    .line 82
    invoke-virtual {p2}, Lcom/youdao/localtransengine/LanguageConvert;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object p0

    sget-object p1, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    if-ne p0, p1, :cond_0

    .line 83
    invoke-virtual {p2}, Lcom/youdao/localtransengine/LanguageConvert;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object p0

    invoke-virtual {p0}, Lcom/youdao/sdk/app/Language;->getVoiceCode()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/youdao/sdk/ydtranslate/Translate;->setLe(Ljava/lang/String;)V

    goto :goto_0

    .line 85
    :cond_0
    invoke-virtual {p2}, Lcom/youdao/localtransengine/LanguageConvert;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object p0

    invoke-virtual {p0}, Lcom/youdao/sdk/app/Language;->getVoiceCode()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/youdao/sdk/ydtranslate/Translate;->setLe(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    const-string p1, "json parse error"

    .line 92
    invoke-static {p1, p0}, Lcom/youdao/sdk/common/YouDaoLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-object v0
.end method
