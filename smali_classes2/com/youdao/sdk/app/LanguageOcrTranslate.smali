.class public final enum Lcom/youdao/sdk/app/LanguageOcrTranslate;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/youdao/sdk/app/LanguageOcrTranslate;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/youdao/sdk/app/LanguageOcrTranslate;

.field public static final enum AUTO:Lcom/youdao/sdk/app/LanguageOcrTranslate;

.field public static final enum CHINESE:Lcom/youdao/sdk/app/LanguageOcrTranslate;

.field public static final enum ENGLISH:Lcom/youdao/sdk/app/LanguageOcrTranslate;

.field public static final enum FRENCH:Lcom/youdao/sdk/app/LanguageOcrTranslate;

.field public static final enum JAPANESE:Lcom/youdao/sdk/app/LanguageOcrTranslate;

.field public static final enum KOREAN:Lcom/youdao/sdk/app/LanguageOcrTranslate;

.field public static final enum PORTUGUESE:Lcom/youdao/sdk/app/LanguageOcrTranslate;

.field public static final enum RUSSIAN:Lcom/youdao/sdk/app/LanguageOcrTranslate;

.field public static final enum SPANISH:Lcom/youdao/sdk/app/LanguageOcrTranslate;

.field public static final enum TraditionalChinese:Lcom/youdao/sdk/app/LanguageOcrTranslate;


# instance fields
.field private final code:Ljava/lang/String;

.field private final name:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 14

    .line 5
    new-instance v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;

    const/4 v1, 0x0

    const-string v2, "AUTO"

    const-string v3, "\u81ea\u52a8"

    const-string v4, "auto"

    invoke-direct {v0, v2, v1, v3, v4}, Lcom/youdao/sdk/app/LanguageOcrTranslate;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;->AUTO:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    .line 6
    new-instance v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;

    const/4 v2, 0x1

    const-string v3, "CHINESE"

    const-string v4, "\u4e2d\u6587"

    const-string v5, "zh-CHS"

    invoke-direct {v0, v3, v2, v4, v5}, Lcom/youdao/sdk/app/LanguageOcrTranslate;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;->CHINESE:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    .line 7
    new-instance v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;

    const/4 v3, 0x2

    const-string v4, "ENGLISH"

    const-string v5, "\u82f1\u6587"

    const-string v6, "en"

    invoke-direct {v0, v4, v3, v5, v6}, Lcom/youdao/sdk/app/LanguageOcrTranslate;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;->ENGLISH:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    .line 8
    new-instance v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;

    const/4 v4, 0x3

    const-string v5, "KOREAN"

    const-string v6, "\u97e9\u6587"

    const-string v7, "ko"

    invoke-direct {v0, v5, v4, v6, v7}, Lcom/youdao/sdk/app/LanguageOcrTranslate;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;->KOREAN:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    .line 9
    new-instance v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;

    const/4 v5, 0x4

    const-string v6, "FRENCH"

    const-string v7, "\u6cd5\u6587"

    const-string v8, "fr"

    invoke-direct {v0, v6, v5, v7, v8}, Lcom/youdao/sdk/app/LanguageOcrTranslate;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;->FRENCH:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    .line 10
    new-instance v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;

    const/4 v6, 0x5

    const-string v7, "PORTUGUESE"

    const-string v8, "\u8461\u8404\u7259\u6587"

    const-string v9, "pt"

    invoke-direct {v0, v7, v6, v8, v9}, Lcom/youdao/sdk/app/LanguageOcrTranslate;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;->PORTUGUESE:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    .line 11
    new-instance v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;

    const/4 v7, 0x6

    const-string v8, "RUSSIAN"

    const-string v9, "\u4fc4\u6587"

    const-string v10, "ru"

    invoke-direct {v0, v8, v7, v9, v10}, Lcom/youdao/sdk/app/LanguageOcrTranslate;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;->RUSSIAN:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    .line 12
    new-instance v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;

    const/4 v8, 0x7

    const-string v9, "JAPANESE"

    const-string v10, "\u65e5\u6587"

    const-string v11, "ja"

    invoke-direct {v0, v9, v8, v10, v11}, Lcom/youdao/sdk/app/LanguageOcrTranslate;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;->JAPANESE:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    .line 13
    new-instance v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;

    const/16 v9, 0x8

    const-string v10, "SPANISH"

    const-string v11, "\u897f\u73ed\u7259\u6587"

    const-string v12, "es"

    invoke-direct {v0, v10, v9, v11, v12}, Lcom/youdao/sdk/app/LanguageOcrTranslate;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;->SPANISH:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    .line 14
    new-instance v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;

    const/16 v10, 0x9

    const-string v11, "TraditionalChinese"

    const-string v12, "\u7e41\u4f53\u4e2d\u6587"

    const-string v13, "zh-CHT"

    invoke-direct {v0, v11, v10, v12, v13}, Lcom/youdao/sdk/app/LanguageOcrTranslate;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;->TraditionalChinese:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    const/16 v0, 0xa

    new-array v0, v0, [Lcom/youdao/sdk/app/LanguageOcrTranslate;

    .line 3
    sget-object v11, Lcom/youdao/sdk/app/LanguageOcrTranslate;->AUTO:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    aput-object v11, v0, v1

    sget-object v1, Lcom/youdao/sdk/app/LanguageOcrTranslate;->CHINESE:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/LanguageOcrTranslate;->ENGLISH:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    aput-object v1, v0, v3

    sget-object v1, Lcom/youdao/sdk/app/LanguageOcrTranslate;->KOREAN:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    aput-object v1, v0, v4

    sget-object v1, Lcom/youdao/sdk/app/LanguageOcrTranslate;->FRENCH:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    aput-object v1, v0, v5

    sget-object v1, Lcom/youdao/sdk/app/LanguageOcrTranslate;->PORTUGUESE:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    aput-object v1, v0, v6

    sget-object v1, Lcom/youdao/sdk/app/LanguageOcrTranslate;->RUSSIAN:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    aput-object v1, v0, v7

    sget-object v1, Lcom/youdao/sdk/app/LanguageOcrTranslate;->JAPANESE:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    aput-object v1, v0, v8

    sget-object v1, Lcom/youdao/sdk/app/LanguageOcrTranslate;->SPANISH:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    aput-object v1, v0, v9

    sget-object v1, Lcom/youdao/sdk/app/LanguageOcrTranslate;->TraditionalChinese:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    aput-object v1, v0, v10

    sput-object v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;->$VALUES:[Lcom/youdao/sdk/app/LanguageOcrTranslate;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 32
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 33
    iput-object p3, p0, Lcom/youdao/sdk/app/LanguageOcrTranslate;->name:Ljava/lang/String;

    .line 34
    iput-object p4, p0, Lcom/youdao/sdk/app/LanguageOcrTranslate;->code:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/youdao/sdk/app/LanguageOcrTranslate;
    .locals 1

    .line 3
    const-class v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/youdao/sdk/app/LanguageOcrTranslate;

    return-object p0
.end method

.method public static values()[Lcom/youdao/sdk/app/LanguageOcrTranslate;
    .locals 1

    .line 3
    sget-object v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;->$VALUES:[Lcom/youdao/sdk/app/LanguageOcrTranslate;

    invoke-virtual {v0}, [Lcom/youdao/sdk/app/LanguageOcrTranslate;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/youdao/sdk/app/LanguageOcrTranslate;

    return-object v0
.end method


# virtual methods
.method public getCode()Ljava/lang/String;
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/youdao/sdk/app/LanguageOcrTranslate;->code:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/youdao/sdk/app/LanguageOcrTranslate;->name:Ljava/lang/String;

    return-object v0
.end method
