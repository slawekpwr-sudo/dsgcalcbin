.class public Lcom/youdao/sdk/app/LanguageUtils;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final langs:[Ljava/lang/String;

.field public static final langs_ocrTranslate:[Ljava/lang/String;

.field private static languageCodeMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/youdao/sdk/app/Language;",
            ">;"
        }
    .end annotation
.end field

.field private static languageNameMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/youdao/sdk/app/Language;",
            ">;"
        }
    .end annotation
.end field

.field private static languageNameMap_ocrTranslate:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/youdao/sdk/app/LanguageOcrTranslate;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 13

    const-string v0, "\u81ea\u52a8"

    const-string v1, "\u4e2d\u6587"

    const-string v2, "\u65e5\u6587"

    const-string v3, "\u82f1\u6587"

    const-string v4, "\u97e9\u6587"

    const-string v5, "\u6cd5\u6587"

    const-string v6, "\u4fc4\u6587"

    const-string v7, "\u897f\u73ed\u7259\u6587"

    const-string v8, "\u8461\u8404\u7259\u6587"

    const-string v9, "\u8d8a\u5357\u8bed"

    const-string v10, "\u7e41\u4f53\u4e2d\u6587"

    .line 16
    filled-new-array/range {v0 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/youdao/sdk/app/LanguageUtils;->langs:[Ljava/lang/String;

    .line 18
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap:Ljava/util/Map;

    .line 19
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageCodeMap:Ljava/util/Map;

    const-string v1, "\u81ea\u52a8"

    const-string v2, "\u4e2d\u6587"

    const-string v3, "\u82f1\u6587"

    const-string v4, "\u97e9\u6587"

    const-string v5, "\u6cd5\u6587"

    const-string v6, "\u8461\u8404\u7259\u6587"

    const-string v7, "\u4fc4\u6587"

    const-string v8, "\u65e5\u6587"

    const-string v9, "\u897f\u73ed\u7259\u6587"

    const-string v10, "\u7e41\u4f53\u4e2d\u6587"

    .line 21
    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/youdao/sdk/app/LanguageUtils;->langs_ocrTranslate:[Ljava/lang/String;

    .line 26
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap_ocrTranslate:Ljava/util/Map;

    .line 29
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/Language;->AUTO:Lcom/youdao/sdk/app/Language;

    const-string v2, "\u81ea\u52a8"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    const-string v3, "\u4e2d\u6587"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/Language;->JAPANESE:Lcom/youdao/sdk/app/Language;

    const-string v4, "\u65e5\u6587"

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    const-string v5, "\u82f1\u6587"

    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/Language;->KOREAN:Lcom/youdao/sdk/app/Language;

    const-string v6, "\u97e9\u6587"

    invoke-interface {v0, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/Language;->FRENCH:Lcom/youdao/sdk/app/Language;

    const-string v7, "\u6cd5\u6587"

    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/Language;->SPANISH:Lcom/youdao/sdk/app/Language;

    const-string v8, "\u897f\u73ed\u7259\u6587"

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/Language;->RUSSIAN:Lcom/youdao/sdk/app/Language;

    const-string v9, "\u4fc4\u6587"

    invoke-interface {v0, v9, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/Language;->PORTUGUESE:Lcom/youdao/sdk/app/Language;

    const-string v10, "\u8461\u8404\u7259\u6587"

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/Language;->Vietnamese:Lcom/youdao/sdk/app/Language;

    const-string v11, "\u8d8a\u5357\u8bed"

    invoke-interface {v0, v11, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/Language;->TraditionalChinese:Lcom/youdao/sdk/app/Language;

    const-string v11, "\u7e41\u4f53\u4e2d\u6587"

    invoke-interface {v0, v11, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageCodeMap:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/Language;->AUTO:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v1

    sget-object v12, Lcom/youdao/sdk/app/Language;->AUTO:Lcom/youdao/sdk/app/Language;

    invoke-interface {v0, v1, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageCodeMap:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v1

    sget-object v12, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-interface {v0, v1, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageCodeMap:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/Language;->JAPANESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v1

    sget-object v12, Lcom/youdao/sdk/app/Language;->JAPANESE:Lcom/youdao/sdk/app/Language;

    invoke-interface {v0, v1, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageCodeMap:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v1

    sget-object v12, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-interface {v0, v1, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageCodeMap:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/Language;->KOREAN:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v1

    sget-object v12, Lcom/youdao/sdk/app/Language;->KOREAN:Lcom/youdao/sdk/app/Language;

    invoke-interface {v0, v1, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageCodeMap:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/Language;->FRENCH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v1

    sget-object v12, Lcom/youdao/sdk/app/Language;->FRENCH:Lcom/youdao/sdk/app/Language;

    invoke-interface {v0, v1, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageCodeMap:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/Language;->SPANISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v1

    sget-object v12, Lcom/youdao/sdk/app/Language;->SPANISH:Lcom/youdao/sdk/app/Language;

    invoke-interface {v0, v1, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageCodeMap:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/Language;->RUSSIAN:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v1

    sget-object v12, Lcom/youdao/sdk/app/Language;->RUSSIAN:Lcom/youdao/sdk/app/Language;

    invoke-interface {v0, v1, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageCodeMap:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/Language;->PORTUGUESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v1

    sget-object v12, Lcom/youdao/sdk/app/Language;->PORTUGUESE:Lcom/youdao/sdk/app/Language;

    invoke-interface {v0, v1, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageCodeMap:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/Language;->Vietnamese:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v1

    sget-object v12, Lcom/youdao/sdk/app/Language;->Vietnamese:Lcom/youdao/sdk/app/Language;

    invoke-interface {v0, v1, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageCodeMap:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/Language;->TraditionalChinese:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v1

    sget-object v12, Lcom/youdao/sdk/app/Language;->TraditionalChinese:Lcom/youdao/sdk/app/Language;

    invoke-interface {v0, v1, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap_ocrTranslate:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/LanguageOcrTranslate;->AUTO:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap_ocrTranslate:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/LanguageOcrTranslate;->CHINESE:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap_ocrTranslate:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/LanguageOcrTranslate;->ENGLISH:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    invoke-interface {v0, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap_ocrTranslate:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/LanguageOcrTranslate;->KOREAN:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    invoke-interface {v0, v6, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap_ocrTranslate:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/LanguageOcrTranslate;->FRENCH:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    invoke-interface {v0, v7, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap_ocrTranslate:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/LanguageOcrTranslate;->PORTUGUESE:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    invoke-interface {v0, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap_ocrTranslate:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/LanguageOcrTranslate;->RUSSIAN:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    invoke-interface {v0, v9, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap_ocrTranslate:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/LanguageOcrTranslate;->JAPANESE:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    invoke-interface {v0, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap_ocrTranslate:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/LanguageOcrTranslate;->SPANISH:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    invoke-interface {v0, v8, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap_ocrTranslate:Ljava/util/Map;

    sget-object v1, Lcom/youdao/sdk/app/LanguageOcrTranslate;->TraditionalChinese:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    invoke-interface {v0, v11, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getLangByCode(Ljava/lang/String;)Lcom/youdao/sdk/app/Language;
    .locals 1

    .line 106
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageCodeMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/youdao/sdk/app/Language;

    return-object p0
.end method

.method public static getLangByName(Ljava/lang/String;)Lcom/youdao/sdk/app/Language;
    .locals 1

    .line 86
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/youdao/sdk/app/Language;

    return-object p0
.end method

.method public static getLangByName_OCRTranslate(Ljava/lang/String;)Lcom/youdao/sdk/app/LanguageOcrTranslate;
    .locals 1

    .line 96
    sget-object v0, Lcom/youdao/sdk/app/LanguageUtils;->languageNameMap_ocrTranslate:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/youdao/sdk/app/LanguageOcrTranslate;

    return-object p0
.end method
