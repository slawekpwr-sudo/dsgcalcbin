.class public final enum Lcom/youdao/localtransengine/LanguageConvert;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/youdao/localtransengine/LanguageConvert;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/youdao/localtransengine/LanguageConvert;

.field public static final enum AUTO:Lcom/youdao/localtransengine/LanguageConvert;

.field public static final enum CH2EN:Lcom/youdao/localtransengine/LanguageConvert;

.field public static final enum CH2JA:Lcom/youdao/localtransengine/LanguageConvert;

.field public static final enum CH2KO:Lcom/youdao/localtransengine/LanguageConvert;

.field public static final enum EN2CH:Lcom/youdao/localtransengine/LanguageConvert;

.field public static final enum JA2CH:Lcom/youdao/localtransengine/LanguageConvert;

.field public static final enum KO2CH:Lcom/youdao/localtransengine/LanguageConvert;


# instance fields
.field private final code:Ljava/lang/String;

.field private final from:Lcom/youdao/sdk/app/Language;

.field private final name:Ljava/lang/String;

.field private final to:Lcom/youdao/sdk/app/Language;


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 6
    new-instance v7, Lcom/youdao/localtransengine/LanguageConvert;

    sget-object v5, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    sget-object v6, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    const-string v1, "AUTO"

    const/4 v2, 0x0

    const-string v3, "\u81ea\u52a8"

    const-string v4, "auto"

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/youdao/localtransengine/LanguageConvert;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)V

    sput-object v7, Lcom/youdao/localtransengine/LanguageConvert;->AUTO:Lcom/youdao/localtransengine/LanguageConvert;

    .line 7
    new-instance v0, Lcom/youdao/localtransengine/LanguageConvert;

    sget-object v13, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    sget-object v14, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    const-string v9, "EN2CH"

    const/4 v10, 0x1

    const-string v11, "\u82f1\u6587\u8f6c\u4e2d\u6587"

    const-string v12, "e2c"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/youdao/localtransengine/LanguageConvert;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)V

    sput-object v0, Lcom/youdao/localtransengine/LanguageConvert;->EN2CH:Lcom/youdao/localtransengine/LanguageConvert;

    new-instance v0, Lcom/youdao/localtransengine/LanguageConvert;

    sget-object v6, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    sget-object v7, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    const-string v2, "CH2EN"

    const/4 v3, 0x2

    const-string v4, "\u4e2d\u6587\u8f6c\u82f1\u6587"

    const-string v5, "c2e"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/youdao/localtransengine/LanguageConvert;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)V

    sput-object v0, Lcom/youdao/localtransengine/LanguageConvert;->CH2EN:Lcom/youdao/localtransengine/LanguageConvert;

    .line 8
    new-instance v0, Lcom/youdao/localtransengine/LanguageConvert;

    sget-object v13, Lcom/youdao/sdk/app/Language;->JAPANESE:Lcom/youdao/sdk/app/Language;

    sget-object v14, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    const-string v9, "JA2CH"

    const/4 v10, 0x3

    const-string v11, "\u65e5\u6587\u8f6c\u4e2d\u6587"

    const-string v12, "j2c"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/youdao/localtransengine/LanguageConvert;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)V

    sput-object v0, Lcom/youdao/localtransengine/LanguageConvert;->JA2CH:Lcom/youdao/localtransengine/LanguageConvert;

    new-instance v0, Lcom/youdao/localtransengine/LanguageConvert;

    sget-object v6, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    sget-object v7, Lcom/youdao/sdk/app/Language;->JAPANESE:Lcom/youdao/sdk/app/Language;

    const-string v2, "CH2JA"

    const/4 v3, 0x4

    const-string v4, "\u4e2d\u6587\u8f6c\u65e5\u6587"

    const-string v5, "c2j"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/youdao/localtransengine/LanguageConvert;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)V

    sput-object v0, Lcom/youdao/localtransengine/LanguageConvert;->CH2JA:Lcom/youdao/localtransengine/LanguageConvert;

    .line 9
    new-instance v0, Lcom/youdao/localtransengine/LanguageConvert;

    sget-object v13, Lcom/youdao/sdk/app/Language;->KOREAN:Lcom/youdao/sdk/app/Language;

    sget-object v14, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    const-string v9, "KO2CH"

    const/4 v10, 0x5

    const-string v11, "\u97e9\u6587\u8f6c\u4e2d\u6587"

    const-string v12, "k2c"

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/youdao/localtransengine/LanguageConvert;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)V

    sput-object v0, Lcom/youdao/localtransengine/LanguageConvert;->KO2CH:Lcom/youdao/localtransengine/LanguageConvert;

    new-instance v0, Lcom/youdao/localtransengine/LanguageConvert;

    sget-object v6, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    sget-object v7, Lcom/youdao/sdk/app/Language;->KOREAN:Lcom/youdao/sdk/app/Language;

    const-string v2, "CH2KO"

    const/4 v3, 0x6

    const-string v4, "\u4e2d\u6587\u8f6c\u97e9\u6587"

    const-string v5, "c2k"

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/youdao/localtransengine/LanguageConvert;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)V

    sput-object v0, Lcom/youdao/localtransengine/LanguageConvert;->CH2KO:Lcom/youdao/localtransengine/LanguageConvert;

    const/4 v0, 0x7

    new-array v0, v0, [Lcom/youdao/localtransengine/LanguageConvert;

    .line 5
    sget-object v1, Lcom/youdao/localtransengine/LanguageConvert;->AUTO:Lcom/youdao/localtransengine/LanguageConvert;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/localtransengine/LanguageConvert;->EN2CH:Lcom/youdao/localtransengine/LanguageConvert;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/localtransengine/LanguageConvert;->CH2EN:Lcom/youdao/localtransengine/LanguageConvert;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/localtransengine/LanguageConvert;->JA2CH:Lcom/youdao/localtransengine/LanguageConvert;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/localtransengine/LanguageConvert;->CH2JA:Lcom/youdao/localtransengine/LanguageConvert;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/localtransengine/LanguageConvert;->KO2CH:Lcom/youdao/localtransengine/LanguageConvert;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/localtransengine/LanguageConvert;->CH2KO:Lcom/youdao/localtransengine/LanguageConvert;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    sput-object v0, Lcom/youdao/localtransengine/LanguageConvert;->$VALUES:[Lcom/youdao/localtransengine/LanguageConvert;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/youdao/sdk/app/Language;",
            "Lcom/youdao/sdk/app/Language;",
            ")V"
        }
    .end annotation

    .line 19
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 20
    iput-object p3, p0, Lcom/youdao/localtransengine/LanguageConvert;->name:Ljava/lang/String;

    .line 21
    iput-object p4, p0, Lcom/youdao/localtransengine/LanguageConvert;->code:Ljava/lang/String;

    .line 22
    iput-object p5, p0, Lcom/youdao/localtransengine/LanguageConvert;->from:Lcom/youdao/sdk/app/Language;

    .line 23
    iput-object p6, p0, Lcom/youdao/localtransengine/LanguageConvert;->to:Lcom/youdao/sdk/app/Language;

    return-void
.end method

.method public static getLanguageConvert(Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)Lcom/youdao/localtransengine/LanguageConvert;
    .locals 1

    .line 44
    sget-object v0, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    if-ne p0, v0, :cond_2

    .line 45
    sget-object p0, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    if-ne p1, p0, :cond_0

    .line 46
    sget-object p0, Lcom/youdao/localtransengine/LanguageConvert;->CH2EN:Lcom/youdao/localtransengine/LanguageConvert;

    goto :goto_0

    .line 47
    :cond_0
    sget-object p0, Lcom/youdao/sdk/app/Language;->JAPANESE:Lcom/youdao/sdk/app/Language;

    if-ne p1, p0, :cond_1

    .line 48
    sget-object p0, Lcom/youdao/localtransengine/LanguageConvert;->CH2JA:Lcom/youdao/localtransengine/LanguageConvert;

    goto :goto_0

    .line 49
    :cond_1
    sget-object p0, Lcom/youdao/sdk/app/Language;->KOREAN:Lcom/youdao/sdk/app/Language;

    if-ne p1, p0, :cond_5

    .line 50
    sget-object p0, Lcom/youdao/localtransengine/LanguageConvert;->CH2KO:Lcom/youdao/localtransengine/LanguageConvert;

    goto :goto_0

    .line 52
    :cond_2
    sget-object v0, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    if-ne p1, v0, :cond_5

    .line 53
    sget-object p1, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    if-ne p0, p1, :cond_3

    .line 54
    sget-object p0, Lcom/youdao/localtransengine/LanguageConvert;->EN2CH:Lcom/youdao/localtransengine/LanguageConvert;

    goto :goto_0

    .line 55
    :cond_3
    sget-object p1, Lcom/youdao/sdk/app/Language;->JAPANESE:Lcom/youdao/sdk/app/Language;

    if-ne p0, p1, :cond_4

    .line 56
    sget-object p0, Lcom/youdao/localtransengine/LanguageConvert;->JA2CH:Lcom/youdao/localtransengine/LanguageConvert;

    goto :goto_0

    .line 57
    :cond_4
    sget-object p1, Lcom/youdao/sdk/app/Language;->KOREAN:Lcom/youdao/sdk/app/Language;

    if-ne p0, p1, :cond_5

    .line 58
    sget-object p0, Lcom/youdao/localtransengine/LanguageConvert;->KO2CH:Lcom/youdao/localtransengine/LanguageConvert;

    goto :goto_0

    :cond_5
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/youdao/localtransengine/LanguageConvert;
    .locals 1

    .line 5
    const-class v0, Lcom/youdao/localtransengine/LanguageConvert;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/youdao/localtransengine/LanguageConvert;

    return-object p0
.end method

.method public static values()[Lcom/youdao/localtransengine/LanguageConvert;
    .locals 1

    .line 5
    sget-object v0, Lcom/youdao/localtransengine/LanguageConvert;->$VALUES:[Lcom/youdao/localtransengine/LanguageConvert;

    invoke-virtual {v0}, [Lcom/youdao/localtransengine/LanguageConvert;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/youdao/localtransengine/LanguageConvert;

    return-object v0
.end method


# virtual methods
.method public getCode()Ljava/lang/String;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/youdao/localtransengine/LanguageConvert;->code:Ljava/lang/String;

    return-object v0
.end method

.method public getFrom()Lcom/youdao/sdk/app/Language;
    .locals 1

    .line 35
    iget-object v0, p0, Lcom/youdao/localtransengine/LanguageConvert;->from:Lcom/youdao/sdk/app/Language;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/youdao/localtransengine/LanguageConvert;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getTo()Lcom/youdao/sdk/app/Language;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/youdao/localtransengine/LanguageConvert;->to:Lcom/youdao/sdk/app/Language;

    return-object v0
.end method
