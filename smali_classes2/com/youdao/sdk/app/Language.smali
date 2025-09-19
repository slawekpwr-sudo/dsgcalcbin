.class public final enum Lcom/youdao/sdk/app/Language;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/youdao/sdk/app/Language;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/youdao/sdk/app/Language;

.field public static final enum AUTO:Lcom/youdao/sdk/app/Language;

.field public static final enum CHINESE:Lcom/youdao/sdk/app/Language;

.field public static final enum ENGLISH:Lcom/youdao/sdk/app/Language;

.field public static final enum FRENCH:Lcom/youdao/sdk/app/Language;

.field public static final enum JAPANESE:Lcom/youdao/sdk/app/Language;

.field public static final enum KOREAN:Lcom/youdao/sdk/app/Language;

.field public static final enum PORTUGUESE:Lcom/youdao/sdk/app/Language;

.field public static final enum RUSSIAN:Lcom/youdao/sdk/app/Language;

.field public static final enum SPANISH:Lcom/youdao/sdk/app/Language;

.field public static final enum TraditionalChinese:Lcom/youdao/sdk/app/Language;

.field public static final enum Vietnamese:Lcom/youdao/sdk/app/Language;


# instance fields
.field private final code:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final voiceCode:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 4
    new-instance v6, Lcom/youdao/sdk/app/Language;

    const-string v1, "AUTO"

    const/4 v2, 0x0

    const-string v3, "\u81ea\u52a8"

    const-string v4, "auto"

    const-string v5, "auto"

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/youdao/sdk/app/Language;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v6, Lcom/youdao/sdk/app/Language;->AUTO:Lcom/youdao/sdk/app/Language;

    .line 5
    new-instance v0, Lcom/youdao/sdk/app/Language;

    const-string v8, "CHINESE"

    const/4 v9, 0x1

    const-string v10, "\u4e2d\u6587"

    const-string v11, "zh-CHS"

    const-string v12, "chn"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/youdao/sdk/app/Language;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    .line 6
    new-instance v0, Lcom/youdao/sdk/app/Language;

    const-string v2, "ENGLISH"

    const/4 v3, 0x2

    const-string v4, "\u82f1\u6587"

    const-string v5, "en"

    const-string v6, "eng"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/youdao/sdk/app/Language;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    .line 7
    new-instance v0, Lcom/youdao/sdk/app/Language;

    const-string v8, "KOREAN"

    const/4 v9, 0x3

    const-string v10, "\u97e9\u6587"

    const-string v11, "ko"

    const-string v12, "ko"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/youdao/sdk/app/Language;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/Language;->KOREAN:Lcom/youdao/sdk/app/Language;

    .line 8
    new-instance v0, Lcom/youdao/sdk/app/Language;

    const-string v2, "FRENCH"

    const/4 v3, 0x4

    const-string v4, "\u6cd5\u6587"

    const-string v5, "fr"

    const-string v6, "fr"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/youdao/sdk/app/Language;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/Language;->FRENCH:Lcom/youdao/sdk/app/Language;

    .line 9
    new-instance v0, Lcom/youdao/sdk/app/Language;

    const-string v8, "PORTUGUESE"

    const/4 v9, 0x5

    const-string v10, "\u8461\u8404\u7259\u6587"

    const-string v11, "pt"

    const-string v12, "pt"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/youdao/sdk/app/Language;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/Language;->PORTUGUESE:Lcom/youdao/sdk/app/Language;

    .line 10
    new-instance v0, Lcom/youdao/sdk/app/Language;

    const-string v2, "RUSSIAN"

    const/4 v3, 0x6

    const-string v4, "\u4fc4\u6587"

    const-string v5, "ru"

    const-string v6, "ru"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/youdao/sdk/app/Language;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/Language;->RUSSIAN:Lcom/youdao/sdk/app/Language;

    .line 11
    new-instance v0, Lcom/youdao/sdk/app/Language;

    const-string v8, "JAPANESE"

    const/4 v9, 0x7

    const-string v10, "\u65e5\u6587"

    const-string v11, "ja"

    const-string v12, "jap"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/youdao/sdk/app/Language;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/Language;->JAPANESE:Lcom/youdao/sdk/app/Language;

    .line 12
    new-instance v0, Lcom/youdao/sdk/app/Language;

    const-string v2, "SPANISH"

    const/16 v3, 0x8

    const-string v4, "\u897f\u73ed\u7259\u6587"

    const-string v5, "es"

    const-string v6, "es"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/youdao/sdk/app/Language;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/Language;->SPANISH:Lcom/youdao/sdk/app/Language;

    .line 13
    new-instance v0, Lcom/youdao/sdk/app/Language;

    const-string v8, "TraditionalChinese"

    const/16 v9, 0x9

    const-string v10, "\u7e41\u4f53\u4e2d\u6587"

    const-string v11, "zh-CHT"

    const-string v12, "zh-CHT"

    move-object v7, v0

    invoke-direct/range {v7 .. v12}, Lcom/youdao/sdk/app/Language;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/Language;->TraditionalChinese:Lcom/youdao/sdk/app/Language;

    .line 14
    new-instance v0, Lcom/youdao/sdk/app/Language;

    const-string v2, "Vietnamese"

    const/16 v3, 0xa

    const-string v4, "\u8d8a\u5357\u8bed"

    const-string v5, "vi"

    const-string v6, "vi"

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/youdao/sdk/app/Language;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/app/Language;->Vietnamese:Lcom/youdao/sdk/app/Language;

    const/16 v0, 0xb

    new-array v0, v0, [Lcom/youdao/sdk/app/Language;

    .line 3
    sget-object v1, Lcom/youdao/sdk/app/Language;->AUTO:Lcom/youdao/sdk/app/Language;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/Language;->KOREAN:Lcom/youdao/sdk/app/Language;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/Language;->FRENCH:Lcom/youdao/sdk/app/Language;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/Language;->PORTUGUESE:Lcom/youdao/sdk/app/Language;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/Language;->RUSSIAN:Lcom/youdao/sdk/app/Language;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/Language;->JAPANESE:Lcom/youdao/sdk/app/Language;

    const/4 v2, 0x7

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/Language;->SPANISH:Lcom/youdao/sdk/app/Language;

    const/16 v2, 0x8

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/Language;->TraditionalChinese:Lcom/youdao/sdk/app/Language;

    const/16 v2, 0x9

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/app/Language;->Vietnamese:Lcom/youdao/sdk/app/Language;

    const/16 v2, 0xa

    aput-object v1, v0, v2

    sput-object v0, Lcom/youdao/sdk/app/Language;->$VALUES:[Lcom/youdao/sdk/app/Language;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 41
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 42
    iput-object p3, p0, Lcom/youdao/sdk/app/Language;->name:Ljava/lang/String;

    .line 43
    iput-object p4, p0, Lcom/youdao/sdk/app/Language;->code:Ljava/lang/String;

    .line 44
    iput-object p5, p0, Lcom/youdao/sdk/app/Language;->voiceCode:Ljava/lang/String;

    return-void
.end method

.method public static getLanguage(Ljava/lang/String;)Lcom/youdao/sdk/app/Language;
    .locals 1

    .line 60
    sget-object v0, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 61
    sget-object p0, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    return-object p0

    .line 62
    :cond_0
    sget-object v0, Lcom/youdao/sdk/app/Language;->KOREAN:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 63
    sget-object p0, Lcom/youdao/sdk/app/Language;->KOREAN:Lcom/youdao/sdk/app/Language;

    return-object p0

    .line 64
    :cond_1
    sget-object v0, Lcom/youdao/sdk/app/Language;->FRENCH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 65
    sget-object p0, Lcom/youdao/sdk/app/Language;->FRENCH:Lcom/youdao/sdk/app/Language;

    return-object p0

    .line 66
    :cond_2
    sget-object v0, Lcom/youdao/sdk/app/Language;->PORTUGUESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 67
    sget-object p0, Lcom/youdao/sdk/app/Language;->PORTUGUESE:Lcom/youdao/sdk/app/Language;

    return-object p0

    .line 68
    :cond_3
    sget-object v0, Lcom/youdao/sdk/app/Language;->RUSSIAN:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 69
    sget-object p0, Lcom/youdao/sdk/app/Language;->RUSSIAN:Lcom/youdao/sdk/app/Language;

    return-object p0

    .line 70
    :cond_4
    sget-object v0, Lcom/youdao/sdk/app/Language;->JAPANESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 71
    sget-object p0, Lcom/youdao/sdk/app/Language;->JAPANESE:Lcom/youdao/sdk/app/Language;

    return-object p0

    .line 72
    :cond_5
    sget-object v0, Lcom/youdao/sdk/app/Language;->SPANISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 73
    sget-object p0, Lcom/youdao/sdk/app/Language;->SPANISH:Lcom/youdao/sdk/app/Language;

    return-object p0

    .line 74
    :cond_6
    sget-object v0, Lcom/youdao/sdk/app/Language;->Vietnamese:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 75
    sget-object p0, Lcom/youdao/sdk/app/Language;->Vietnamese:Lcom/youdao/sdk/app/Language;

    return-object p0

    .line 76
    :cond_7
    sget-object v0, Lcom/youdao/sdk/app/Language;->TraditionalChinese:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 77
    sget-object p0, Lcom/youdao/sdk/app/Language;->TraditionalChinese:Lcom/youdao/sdk/app/Language;

    return-object p0

    .line 82
    :cond_8
    sget-object p0, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/youdao/sdk/app/Language;
    .locals 1

    .line 3
    const-class v0, Lcom/youdao/sdk/app/Language;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/youdao/sdk/app/Language;

    return-object p0
.end method

.method public static values()[Lcom/youdao/sdk/app/Language;
    .locals 1

    .line 3
    sget-object v0, Lcom/youdao/sdk/app/Language;->$VALUES:[Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0}, [Lcom/youdao/sdk/app/Language;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/youdao/sdk/app/Language;

    return-object v0
.end method


# virtual methods
.method public getCode()Ljava/lang/String;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/youdao/sdk/app/Language;->code:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/youdao/sdk/app/Language;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getVoiceCode()Ljava/lang/String;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/youdao/sdk/app/Language;->voiceCode:Ljava/lang/String;

    return-object v0
.end method
