.class public Lcom/youdao/sdk/ydonlinetranslate/other/g;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(Ljava/lang/String;Ljava/lang/String;)Lcom/youdao/sdk/ydtranslate/Translate;
    .locals 7

    const-string v0, "web"

    const-string v1, "basic"

    .line 120
    new-instance v2, Lcom/youdao/sdk/ydtranslate/Translate;

    invoke-direct {v2}, Lcom/youdao/sdk/ydtranslate/Translate;-><init>()V

    .line 123
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "translation"

    .line 125
    invoke-static {v3, p0}, Lcom/youdao/sdk/app/JsonHelper;->parseList(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/youdao/sdk/ydtranslate/Translate;->setTranslations(Ljava/util/List;)V

    const-string p0, "errorCode"

    .line 126
    sget-object v4, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->JSON_PARSE_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-virtual {v4}, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->getCode()I

    move-result v4

    invoke-static {v3, p0, v4}, Lcom/youdao/sdk/app/JsonHelper;->parseValue(Lorg/json/JSONObject;Ljava/lang/String;I)I

    move-result p0

    invoke-virtual {v2, p0}, Lcom/youdao/sdk/ydtranslate/Translate;->setErrorCode(I)V

    const-string p0, "query"

    .line 127
    invoke-static {v3, p0, p1}, Lcom/youdao/sdk/app/JsonHelper;->parseValue(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/youdao/sdk/ydtranslate/Translate;->setQuery(Ljava/lang/String;)V

    const-string p0, "webdict"

    .line 129
    invoke-static {v3, p0}, Lcom/youdao/sdk/app/JsonHelper;->parseJSONObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string p1, "url"

    const-string v4, ""

    if-eqz p0, :cond_0

    .line 131
    :try_start_1
    invoke-static {p0, p1, v4}, Lcom/youdao/sdk/app/JsonHelper;->parseValue(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/youdao/sdk/ydtranslate/Translate;->setDeeplink(Ljava/lang/String;)V

    :cond_0
    const-string p0, "dict"

    .line 134
    invoke-static {v3, p0}, Lcom/youdao/sdk/app/JsonHelper;->parseJSONObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 136
    invoke-static {p0, p1, v4}, Lcom/youdao/sdk/app/JsonHelper;->parseValue(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/youdao/sdk/ydtranslate/Translate;->setDictDeeplink(Ljava/lang/String;)V

    :cond_1
    const-string p0, "l"

    .line 138
    invoke-static {v3, p0, v4}, Lcom/youdao/sdk/app/JsonHelper;->parseValue(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 139
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 v5, 0x0

    if-nez p1, :cond_4

    const-string p1, "2"

    .line 140
    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 141
    array-length p1, p0

    const/4 v6, 0x2

    if-ne p1, v6, :cond_4

    .line 142
    aget-object p1, p0, v5

    invoke-virtual {v2, p1}, Lcom/youdao/sdk/ydtranslate/Translate;->setFrom(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 143
    aget-object p0, p0, p1

    invoke-virtual {v2, p0}, Lcom/youdao/sdk/ydtranslate/Translate;->setTo(Ljava/lang/String;)V

    .line 144
    invoke-virtual {v2}, Lcom/youdao/sdk/ydtranslate/Translate;->getFrom()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/youdao/sdk/app/Language;->getLanguage(Ljava/lang/String;)Lcom/youdao/sdk/app/Language;

    move-result-object p0

    .line 145
    invoke-virtual {v2}, Lcom/youdao/sdk/ydtranslate/Translate;->getTo()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/youdao/sdk/app/Language;->getLanguage(Ljava/lang/String;)Lcom/youdao/sdk/app/Language;

    move-result-object p1

    .line 147
    sget-object v6, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    if-ne p0, v6, :cond_3

    .line 148
    sget-object p0, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    if-ne p1, p0, :cond_2

    .line 149
    sget-object p0, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {p0}, Lcom/youdao/sdk/app/Language;->getVoiceCode()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/youdao/sdk/ydtranslate/Translate;->setLe(Ljava/lang/String;)V

    goto :goto_0

    .line 151
    :cond_2
    invoke-virtual {p1}, Lcom/youdao/sdk/app/Language;->getVoiceCode()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/youdao/sdk/ydtranslate/Translate;->setLe(Ljava/lang/String;)V

    goto :goto_0

    .line 154
    :cond_3
    invoke-virtual {p0}, Lcom/youdao/sdk/app/Language;->getVoiceCode()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/youdao/sdk/ydtranslate/Translate;->setLe(Ljava/lang/String;)V

    :cond_4
    :goto_0
    const-string p0, "speakUrl"

    .line 159
    invoke-static {v3, p0, v4}, Lcom/youdao/sdk/app/JsonHelper;->parseValue(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/youdao/sdk/ydtranslate/Translate;->setSpeakUrl(Ljava/lang/String;)V

    const-string p0, "tSpeakUrl"

    .line 161
    invoke-static {v3, p0, v4}, Lcom/youdao/sdk/app/JsonHelper;->parseValue(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/youdao/sdk/ydtranslate/Translate;->setResultSpeakUrl(Ljava/lang/String;)V

    .line 166
    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_5

    .line 167
    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "phonetic"

    .line 168
    invoke-static {p0, p1, v4}, Lcom/youdao/sdk/app/JsonHelper;->parseValue(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/youdao/sdk/ydtranslate/Translate;->setPhonetic(Ljava/lang/String;)V

    const-string p1, "uk-phonetic"

    .line 170
    invoke-static {p0, p1, v4}, Lcom/youdao/sdk/app/JsonHelper;->parseValue(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/youdao/sdk/ydtranslate/Translate;->setUkPhonetic(Ljava/lang/String;)V

    const-string p1, "us-phonetic"

    .line 172
    invoke-static {p0, p1, v4}, Lcom/youdao/sdk/app/JsonHelper;->parseValue(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/youdao/sdk/ydtranslate/Translate;->setUsPhonetic(Ljava/lang/String;)V

    const-string p1, "us-speech"

    .line 174
    invoke-static {p0, p1, v4}, Lcom/youdao/sdk/app/JsonHelper;->parseValue(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/youdao/sdk/ydtranslate/Translate;->setUSSpeakUrl(Ljava/lang/String;)V

    const-string p1, "uk-speech"

    .line 176
    invoke-static {p0, p1, v4}, Lcom/youdao/sdk/app/JsonHelper;->parseValue(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/youdao/sdk/ydtranslate/Translate;->setUKSpeakUrl(Ljava/lang/String;)V

    const-string p1, "explains"

    .line 178
    invoke-static {p0, p1}, Lcom/youdao/sdk/app/JsonHelper;->parseList(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/youdao/sdk/ydtranslate/Translate;->setExplains(Ljava/util/List;)V

    .line 182
    :cond_5
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_7

    .line 184
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 185
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 187
    :goto_1
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v5, v0, :cond_6

    .line 188
    invoke-virtual {p0, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 189
    new-instance v1, Lcom/youdao/sdk/ydtranslate/WebExplain;

    invoke-direct {v1}, Lcom/youdao/sdk/ydtranslate/WebExplain;-><init>()V

    const-string v3, "key"

    .line 190
    invoke-static {v0, v3, v4}, Lcom/youdao/sdk/app/JsonHelper;->parseValue(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/youdao/sdk/ydtranslate/WebExplain;->setKey(Ljava/lang/String;)V

    const-string v3, "value"

    .line 192
    invoke-static {v0, v3}, Lcom/youdao/sdk/app/JsonHelper;->parseList(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/youdao/sdk/ydtranslate/WebExplain;->setMeans(Ljava/util/List;)V

    .line 194
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 196
    :cond_6
    invoke-virtual {v2, p1}, Lcom/youdao/sdk/ydtranslate/Translate;->setWebExplains(Ljava/util/List;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    const-string p1, "json parse error"

    .line 199
    invoke-static {p1, p0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_7
    :goto_2
    return-object v2
.end method

.method public static a(I)Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;
    .locals 1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    .line 217
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->HTTP_REQUEST_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_0
    const/16 v0, 0x64

    if-ne p0, v0, :cond_1

    .line 219
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INPUT_PARAM_ILLEGAL:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_1
    const/16 v0, 0x65

    if-ne p0, v0, :cond_2

    .line 221
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INPUT_PARAM_ILLEGAL_MUST:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_2
    const/16 v0, 0x66

    if-ne p0, v0, :cond_3

    .line 223
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INPUT_PARAM_ILLEGAL_NOT_SPPORT_LANG:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_3
    const/16 v0, 0x67

    if-ne p0, v0, :cond_4

    .line 225
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INPUT_PARAM_ILLEGAL_TEXT_TOO_LONG:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_4
    const/16 v0, 0x68

    if-ne p0, v0, :cond_5

    .line 227
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INPUT_PARAM_ILLEGAL_VER_NOT_SUPPORTED:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_5
    const/16 v0, 0x69

    if-ne p0, v0, :cond_6

    .line 229
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INPUT_PARAM_ILLEGAL_SIGN_NOT_SUPPORTED:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_6
    const/16 v0, 0x6a

    if-ne p0, v0, :cond_7

    .line 231
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INPUT_PARAM_ILLEGAL_RESPONSE:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_7
    const/16 v0, 0x6b

    if-ne p0, v0, :cond_8

    .line 233
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INPUT_PARAM_ILLEGAL_ENCRYPT:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_8
    const/16 v0, 0x6c

    if-ne p0, v0, :cond_9

    .line 235
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INPUT_PARAM_ILLEGAL_KEY_INVALID:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_9
    const/16 v0, 0x6d

    if-ne p0, v0, :cond_a

    .line 237
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INVALID_BATCH_LOG:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_a
    const/16 v0, 0x6e

    if-ne p0, v0, :cond_b

    .line 239
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INVALID_INSTANCE_KEY:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_b
    const/16 v0, 0x6f

    if-ne p0, v0, :cond_c

    .line 241
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INVALID_DEVELOPERID:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_c
    const/16 v0, 0x70

    if-ne p0, v0, :cond_d

    .line 243
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INVALID_PRODUCTID:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_d
    const/16 v0, 0x71

    if-ne p0, v0, :cond_e

    .line 245
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INVALID_TEXTS_INPUT:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_e
    const/16 v0, 0xc9

    if-ne p0, v0, :cond_f

    .line 247
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INPUT_DECRYPTION_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_f
    const/16 v0, 0xca

    if-ne p0, v0, :cond_10

    .line 249
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INPUT_DECRYPTION_ERROR_SIGN:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_10
    const/16 v0, 0xcb

    if-ne p0, v0, :cond_11

    .line 251
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INVALID_IP:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_11
    const/16 v0, 0x12d

    if-ne p0, v0, :cond_12

    .line 253
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->SERVER_LOOKUP_DICT_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_12
    const/16 v0, 0x12e

    if-ne p0, v0, :cond_13

    .line 255
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->SERVER_LOOKUP_MINORITY_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_13
    const/16 v0, 0x12f

    if-ne p0, v0, :cond_14

    .line 257
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->SERVER_LOOKUP_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_14
    const/16 v0, 0x191

    if-ne p0, v0, :cond_15

    .line 259
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->ACCOUNT_OVERDUE_BILL:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_15
    const/16 v0, 0x19b

    if-ne p0, v0, :cond_16

    .line 261
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->TRANS_MAX_QUERY_COUNT_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_16
    const/16 v0, 0x19c

    if-ne p0, v0, :cond_17

    .line 263
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->TRANS_MAX_QUERY_LENGTH_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_17
    const/16 v0, 0x7d3

    if-ne p0, v0, :cond_18

    .line 265
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->TRANS_LANGUAGE_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    :cond_18
    const/16 v0, 0x7d4

    if-ne p0, v0, :cond_19

    .line 267
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->TRANS_CHARACTER_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0

    .line 270
    :cond_19
    sget-object p0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->UN_SPECIFIC_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    return-object p0
.end method

.method public static a(Ljava/lang/String;Lcom/youdao/sdk/ydtranslate/TranslateListener;Lcom/youdao/sdk/ydtranslate/TranslateParameters;Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    .line 73
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 75
    invoke-virtual {p2, p3, p0}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->paramString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 77
    invoke-static {p3}, Lcom/youdao/sdk/app/EncryptHelper;->generateEncryptV1(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p3

    const/4 v1, 0x0

    .line 80
    aget-object v1, p3, v1

    const-string v2, "s"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    .line 81
    aget-object p3, p3, v1

    const-string v1, "et"

    invoke-interface {v0, v1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->isForeignVersion()Z

    move-result p3

    if-eqz p3, :cond_0

    const-string p3, "http://openapi-sg.youdao.com"

    goto :goto_0

    :cond_0
    const-string p3, "http://openapi.youdao.com"

    .line 84
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "/openapi?"

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 88
    new-instance v1, Lcom/youdao/sdk/ydonlinetranslate/other/h;

    invoke-direct {v1, p0, p1, p4}, Lcom/youdao/sdk/ydonlinetranslate/other/h;-><init>(Ljava/lang/String;Lcom/youdao/sdk/ydtranslate/TranslateListener;Ljava/lang/String;)V

    .line 116
    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTimeout()I

    move-result p0

    .line 88
    invoke-static {p3, v0, v1, p0}, Lcom/youdao/sdk/app/HttpHelper;->postRequest(Ljava/lang/String;Ljava/util/Map;Lcom/youdao/sdk/app/HttpHelper$HttpJsonListener;I)V

    return-void
.end method
