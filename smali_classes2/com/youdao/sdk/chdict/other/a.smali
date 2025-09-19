.class public Lcom/youdao/sdk/chdict/other/a;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method static a(Ljava/lang/String;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/youdao/sdk/chdict/ChDictTranslate;",
            ">;"
        }
    .end annotation

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 27
    :try_start_0
    invoke-static {p0}, Lcom/youdao/sdk/chdict/other/a;->b(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    .line 31
    :cond_0
    invoke-static {v1, p0}, Lcom/youdao/sdk/chdict/other/a;->a(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 33
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "look word json exception:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "ch-dict"

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-object v0
.end method

.method private static a(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/youdao/sdk/chdict/ChDictTranslate;",
            ">;"
        }
    .end annotation

    const-string v0, "word"

    .line 72
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :try_start_0
    const-string v2, "hh"

    const-string v3, ""

    .line 74
    invoke-static {p0, v2, v3}, Lcom/youdao/sdk/app/JsonHelper;->parseValue(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 75
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    .line 79
    :cond_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 81
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 83
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    const/4 v0, 0x0

    .line 85
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 86
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 87
    new-instance v3, Lcom/youdao/sdk/chdict/ChDictTranslate;

    invoke-direct {v3}, Lcom/youdao/sdk/chdict/ChDictTranslate;-><init>()V

    .line 88
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 89
    invoke-static {v2, p1, v3}, Lcom/youdao/sdk/chdict/other/a;->a(Lorg/json/JSONObject;Ljava/lang/String;Lcom/youdao/sdk/chdict/ChDictTranslate;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catch_0
    :cond_1
    return-object v1
.end method

.method private static a(Lorg/json/JSONObject;Ljava/lang/String;Lcom/youdao/sdk/chdict/ChDictTranslate;)V
    .locals 3

    const-string v0, "phone"

    const-string v1, ""

    .line 100
    invoke-static {p0, v0, v1}, Lcom/youdao/sdk/app/JsonHelper;->parseValue(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "key"

    .line 101
    invoke-static {p0, v1}, Lcom/youdao/sdk/app/JsonHelper;->parseJSONObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "l"

    .line 102
    invoke-static {v1, v2}, Lcom/youdao/sdk/app/JsonHelper;->parseJSONObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "i"

    .line 103
    invoke-static {v1, v2, p1}, Lcom/youdao/sdk/app/JsonHelper;->parseValue(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 104
    invoke-virtual {p2, v2}, Lcom/youdao/sdk/chdict/ChDictTranslate;->setErrorCode(I)V

    .line 105
    invoke-virtual {p2, v0}, Lcom/youdao/sdk/chdict/ChDictTranslate;->setPhone(Ljava/lang/String;)V

    .line 106
    invoke-virtual {p2, v1}, Lcom/youdao/sdk/chdict/ChDictTranslate;->setQuery(Ljava/lang/String;)V

    const-string v0, "trs"

    .line 107
    invoke-static {p0, v0}, Lcom/youdao/sdk/app/JsonHelper;->parseJSONObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 109
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 110
    invoke-virtual {p2, v0}, Lcom/youdao/sdk/chdict/ChDictTranslate;->setTranslations(Ljava/util/List;)V

    const-string p2, "tr"

    .line 111
    invoke-static {p0, p2}, Lcom/youdao/sdk/app/JsonHelper;->parseJSONArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 115
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-ge v2, p2, :cond_1

    .line 116
    new-instance p2, Lcom/youdao/sdk/chdict/ChdictMeans;

    invoke-direct {p2}, Lcom/youdao/sdk/chdict/ChdictMeans;-><init>()V

    .line 117
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 118
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 119
    invoke-static {v1, p1, p2}, Lcom/youdao/sdk/chdict/other/a;->a(Lorg/json/JSONObject;Ljava/lang/String;Lcom/youdao/sdk/chdict/ChdictMeans;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static a(Lorg/json/JSONObject;Ljava/lang/String;Lcom/youdao/sdk/chdict/ChdictMeans;)V
    .locals 9

    const-string p1, "l"

    .line 127
    invoke-static {p0, p1}, Lcom/youdao/sdk/app/JsonHelper;->parseJSONObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "i"

    const-string v2, ""

    .line 128
    invoke-static {v0, v1, v2}, Lcom/youdao/sdk/app/JsonHelper;->parseValue(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 129
    invoke-virtual {p2, v0}, Lcom/youdao/sdk/chdict/ChdictMeans;->setTranslate(Ljava/lang/String;)V

    const-string v0, "exam"

    .line 131
    invoke-static {p0, v0}, Lcom/youdao/sdk/app/JsonHelper;->parseJSONObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 134
    invoke-static {p0, v1}, Lcom/youdao/sdk/app/JsonHelper;->parseJSONArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_3

    .line 137
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 138
    invoke-virtual {p2, v0}, Lcom/youdao/sdk/chdict/ChdictMeans;->setExamLines(Ljava/util/List;)V

    const/4 p2, 0x0

    const/4 v2, 0x0

    .line 139
    :goto_1
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 140
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "n"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 141
    invoke-virtual {v3, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    const/4 v4, 0x0

    .line 142
    :goto_2
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_2

    .line 143
    new-instance v5, Lcom/youdao/sdk/chdict/ExamLine;

    invoke-direct {v5}, Lcom/youdao/sdk/chdict/ExamLine;-><init>()V

    .line 144
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 145
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1

    const-string v7, "#text"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 146
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    .line 147
    invoke-virtual {v5, v7}, Lcom/youdao/sdk/chdict/ExamLine;->setHighlight(Z)V

    .line 149
    :cond_1
    invoke-virtual {v5, v6}, Lcom/youdao/sdk/chdict/ExamLine;->setText(Ljava/lang/String;)V

    .line 150
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    return-void
.end method

.method private static b(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 9

    .line 39
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const/4 v1, 0x0

    .line 42
    :try_start_0
    invoke-static {}, Lcom/youdao/sdk/chdict/other/i;->values()[Lcom/youdao/sdk/chdict/other/i;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v6, v2, v4

    .line 43
    iget-boolean v7, v6, Lcom/youdao/sdk/chdict/other/i;->isAvailable:Z

    if-eqz v7, :cond_1

    .line 46
    invoke-static {}, Lcom/youdao/sdk/chdict/other/f;->a()Lcom/youdao/sdk/chdict/other/f;

    move-result-object v7

    iget-object v8, v6, Lcom/youdao/sdk/chdict/other/i;->db:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v7, v8, p0}, Lcom/youdao/sdk/chdict/other/f;->a(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    .line 47
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v8

    if-nez v8, :cond_0

    goto :goto_1

    .line 49
    :cond_0
    iget-object v8, v6, Lcom/youdao/sdk/chdict/other/i;->decrypteHandler:Lcom/youdao/sdk/chdict/other/i$a;

    .line 50
    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/youdao/sdk/chdict/other/h;

    invoke-virtual {v7}, Lcom/youdao/sdk/chdict/other/h;->getVal()Ljava/lang/String;

    move-result-object v7

    .line 49
    invoke-interface {v8, v7}, Lcom/youdao/sdk/chdict/other/i$a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 51
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 52
    invoke-virtual {v6}, Lcom/youdao/sdk/chdict/other/i;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 53
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v6, :cond_1

    const/4 v5, 0x1

    :cond_1
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    move v1, v5

    goto :goto_2

    :catch_0
    move-exception p0

    .line 60
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "searchOfflineDict Ex:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ch-dict"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    if-nez v1, :cond_3

    const/4 p0, 0x0

    return-object p0

    :cond_3
    return-object v0
.end method
