.class public Lcom/youdao/dict/parser/YDLocalDictEntity;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/youdao/dict/parser/YDLocalDictEntity$a;
    }
.end annotation


# static fields
.field public static final PTYPE_TTS:Ljava/lang/String; = "0"

.field public static final PTYPE_UK:Ljava/lang/String; = "1"

.field public static final PTYPE_UK_US:Ljava/lang/String; = "3"

.field public static final PTYPE_UK_US_A:Ljava/lang/String; = "3A"

.field public static final PTYPE_UK_US_B:Ljava/lang/String; = "3B"

.field public static final PTYPE_US:Ljava/lang/String; = "2"

.field public static final PTYPE_US_A:Ljava/lang/String; = "2A"

.field public static final PTYPE_US_B:Ljava/lang/String; = "2B"

.field public static final WORD_FORM:[Ljava/lang/String;

.field static final beginReg:Ljava/lang/String; = "{\"tr\":[{\"l\":{\"i\":[\""

.field static final endReg:Ljava/lang/String; = "\"]}}]}"


# instance fields
.field public json:Lorg/json/JSONObject;

.field public phonetic:Ljava/lang/String;

.field public phoneticType:Ljava/lang/String;

.field public phoneticUK:Ljava/lang/String;

.field public phoneticUS:Ljava/lang/String;

.field public pronoucer:Ljava/lang/Boolean;

.field public studyType:I

.field public synonyms:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public translations:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public word:Ljava/lang/String;

.field public wordForms:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/youdao/dict/parser/YDLocalDictEntity$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const-string v0, "\u6bd4\u8f83\u7ea7"

    const-string v1, "\u540d\u8bcd"

    const-string v2, "\u7b2c\u4e09\u4eba\u79f0\u5355\u6570"

    const-string v3, "\u73b0\u5728\u5206\u8bcd"

    const-string v4, "\u590d\u6570"

    const-string v5, "\u8fc7\u53bb\u5f0f"

    const-string v6, "\u6700\u9ad8\u7ea7"

    const-string v7, "\u8fc7\u53bb\u5206\u8bcd"

    .line 41
    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/youdao/dict/parser/YDLocalDictEntity;->WORD_FORM:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 44
    iput-object v0, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->word:Ljava/lang/String;

    .line 45
    iput-object v0, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->phonetic:Ljava/lang/String;

    .line 46
    iput-object v0, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->phoneticUK:Ljava/lang/String;

    .line 47
    iput-object v0, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->phoneticUS:Ljava/lang/String;

    .line 48
    iput-object v0, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->phoneticType:Ljava/lang/String;

    const/4 v1, 0x1

    .line 49
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->pronoucer:Ljava/lang/Boolean;

    .line 50
    iput-object v0, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->json:Lorg/json/JSONObject;

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->translations:Ljava/util/ArrayList;

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->synonyms:Ljava/util/ArrayList;

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->wordForms:Ljava/util/ArrayList;

    return-void
.end method

.method public static getEmptyEntity(Ljava/lang/String;)Lcom/youdao/dict/parser/YDLocalDictEntity;
    .locals 1

    .line 65
    new-instance v0, Lcom/youdao/dict/parser/YDLocalDictEntity;

    invoke-direct {v0}, Lcom/youdao/dict/parser/YDLocalDictEntity;-><init>()V

    .line 66
    iput-object p0, v0, Lcom/youdao/dict/parser/YDLocalDictEntity;->word:Ljava/lang/String;

    return-object v0
.end method

.method private static getLinkedWord(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const/4 v1, 0x1

    aput-object p0, v0, v1

    const-string p0, "{\"@action\":\"link\",\"@href\":\"app:ds:%s\",\"#text\":\"%s\"}"

    .line 72
    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 76
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    .line 78
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    const-string p0, ""

    return-object p0
.end method

.method public static getTrans(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 164
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 166
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Lcom/youdao/dict/parser/YDLocalDictEntity;->getTransArray(Lorg/json/JSONObject;)Ljava/util/ArrayList;

    move-result-object p0

    .line 167
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 168
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 170
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 173
    :catch_0
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getTransArray(Lorg/json/JSONObject;)Ljava/util/ArrayList;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 178
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :try_start_0
    const-string v1, "word"

    .line 180
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 181
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_5

    .line 182
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "trs"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    const/4 v4, 0x0

    .line 183
    :goto_1
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_4

    .line 184
    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "tr"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    const/4 v6, 0x0

    .line 185
    :goto_2
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_3

    .line 186
    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "l"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "i"

    .line 187
    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 188
    new-instance v8, Ljava/lang/StringBuffer;

    invoke-direct {v8}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v9, 0x0

    .line 189
    :goto_3
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v9, v10, :cond_2

    .line 190
    invoke-virtual {v7, v9}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v10

    .line 191
    instance-of v11, v10, Ljava/lang/String;

    if-eqz v11, :cond_0

    move-object v11, v10

    check-cast v11, Ljava/lang/String;

    .line 192
    invoke-static {v11}, Lcom/youdao/sdk/ydofflinetranslate/other/d;->a(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_0

    .line 193
    check-cast v10, Ljava/lang/String;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_4

    .line 194
    :cond_0
    instance-of v11, v10, Lorg/json/JSONObject;

    if-eqz v11, :cond_1

    .line 195
    check-cast v10, Lorg/json/JSONObject;

    const-string v11, "#text"

    .line 196
    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_1
    :goto_4
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 199
    :cond_2
    invoke-virtual {v8}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    :cond_5
    return-object v0
.end method

.method public static getType(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    .line 57
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v0, 0x100

    if-ge p0, v0, :cond_0

    const-string p0, "ec"

    return-object p0

    :cond_0
    const-string p0, "ce"

    return-object p0
.end method

.method public static parseFromJSON(Ljava/lang/String;Ljava/lang/String;)Lcom/youdao/dict/parser/YDLocalDictEntity;
    .locals 6

    const-string v0, "word"

    .line 85
    new-instance v1, Lcom/youdao/dict/parser/YDLocalDictEntity;

    invoke-direct {v1}, Lcom/youdao/dict/parser/YDLocalDictEntity;-><init>()V

    .line 86
    iput-object p1, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->word:Ljava/lang/String;

    .line 88
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    const/4 p0, 0x0

    .line 92
    :try_start_1
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v2, p0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    const-string v0, "phone"

    .line 117
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->phonetic:Ljava/lang/String;

    const-string v0, "ukphone"

    .line 118
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->phoneticUK:Ljava/lang/String;

    const-string v0, "usphone"

    .line 119
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->phoneticUS:Ljava/lang/String;

    .line 120
    invoke-static {p1}, Lcom/youdao/dict/parser/YDLocalDictEntity;->getTransArray(Lorg/json/JSONObject;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->translations:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 123
    iput-object v0, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->phoneticType:Ljava/lang/String;

    const-string v0, "usspeech"

    .line 124
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "ukspeech"

    .line 125
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "speech"

    .line 126
    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 127
    invoke-static {v2}, Lcom/youdao/sdk/ydofflinetranslate/other/d;->a(Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    const-string v4, "&type=3"

    const-string v5, "&type=2"

    if-nez v3, :cond_3

    :try_start_3
    const-string v3, "&type=1"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 128
    invoke-static {v0}, Lcom/youdao/sdk/ydofflinetranslate/other/d;->a(Ljava/lang/CharSequence;)Z

    move-result p0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    const-string v2, "1"

    if-nez p0, :cond_2

    .line 130
    :try_start_4
    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "3A"

    .line 131
    iput-object p0, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->phoneticType:Ljava/lang/String;

    goto :goto_0

    .line 132
    :cond_0
    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "3B"

    .line 133
    iput-object p0, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->phoneticType:Ljava/lang/String;

    goto :goto_0

    .line 135
    :cond_1
    iput-object v2, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->phoneticType:Ljava/lang/String;

    goto :goto_0

    .line 138
    :cond_2
    iput-object v2, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->phoneticType:Ljava/lang/String;

    goto :goto_0

    .line 140
    :cond_3
    invoke-static {v0}, Lcom/youdao/sdk/ydofflinetranslate/other/d;->a(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    const-string v3, "0"

    if-nez v2, :cond_6

    .line 142
    :try_start_5
    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_4

    const-string p0, "2A"

    .line 143
    iput-object p0, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->phoneticType:Ljava/lang/String;

    goto :goto_0

    .line 144
    :cond_4
    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_5

    const-string p0, "2B"

    .line 145
    iput-object p0, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->phoneticType:Ljava/lang/String;

    goto :goto_0

    .line 147
    :cond_5
    iput-object v3, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->phoneticType:Ljava/lang/String;

    goto :goto_0

    .line 149
    :cond_6
    invoke-static {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/d;->a(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_7

    .line 151
    iput-object v3, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->phoneticType:Ljava/lang/String;

    .line 154
    :cond_7
    :goto_0
    iput-object p1, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->json:Lorg/json/JSONObject;

    return-object v1

    .line 94
    :catch_0
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "head"

    .line 95
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 96
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    :try_start_6
    const-string v3, "simple"

    .line 99
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v3, 0x0

    .line 100
    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_8

    .line 101
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :catch_1
    :try_start_7
    const-string v0, "sense"

    .line 104
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 105
    invoke-virtual {p1, p0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "phrList"

    .line 106
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 107
    invoke-virtual {p1, p0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p0

    const-string p1, "jmsy"

    .line 108
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 109
    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 111
    :cond_8
    iput-object v2, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->translations:Ljava/util/ArrayList;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2

    :catch_2
    return-object v1
.end method

.method private static parseSubTask(Lcom/youdao/dict/parser/YDLocalDictEntity;Ljava/lang/String;)V
    .locals 9

    .line 212
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/4 v2, 0x0

    const/16 v3, 0x5d

    if-ne v0, v3, :cond_0

    const/16 v0, 0x5b

    .line 213
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/lit8 v3, v0, 0x1

    .line 214
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v1

    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 215
    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 216
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 217
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->studyType:I

    :cond_0
    const-string v0, "\\$#@"

    .line 222
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 224
    array-length v3, p1

    if-le v3, v1, :cond_1

    .line 225
    aget-object v0, p1, v1

    .line 227
    :cond_1
    invoke-static {v0}, Lcom/youdao/sdk/ydofflinetranslate/other/d;->a(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v4, "\\\\n"

    if-nez v3, :cond_3

    .line 228
    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 229
    array-length v3, v0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_3

    aget-object v6, v0, v5

    const-string v7, ":"

    .line 230
    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 231
    array-length v7, v6

    const/4 v8, 0x2

    if-ne v7, v8, :cond_2

    .line 232
    new-instance v7, Lcom/youdao/dict/parser/YDLocalDictEntity$a;

    aget-object v8, v6, v2

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    aget-object v6, v6, v1

    invoke-direct {v7, v8, v6}, Lcom/youdao/dict/parser/YDLocalDictEntity$a;-><init>(ILjava/lang/String;)V

    .line 233
    iget-object v6, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->wordForms:Ljava/util/ArrayList;

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 237
    :cond_3
    array-length v0, p1

    if-lez v0, :cond_4

    .line 238
    aget-object p1, p1, v2

    invoke-virtual {p1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 239
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 240
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    array-length p1, p1

    invoke-interface {v2, v1, p1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 242
    iput-object v0, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->translations:Ljava/util/ArrayList;

    :cond_4
    return-void
.end method


# virtual methods
.method public getTranslations()Ljava/lang/String;
    .locals 4

    .line 247
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 248
    iget-object v1, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->translations:Ljava/util/ArrayList;

    if-eqz v1, :cond_2

    const/4 v1, 0x0

    .line 249
    :goto_0
    iget-object v2, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->translations:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 250
    iget-object v2, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->translations:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 251
    iget-object v3, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->translations:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ne v1, v3, :cond_0

    .line 252
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 254
    :cond_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 257
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2
    const-string v0, ""

    return-object v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 263
    iget-object v0, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->phonetic:Ljava/lang/String;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->translations:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->synonyms:Ljava/util/ArrayList;

    .line 264
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
