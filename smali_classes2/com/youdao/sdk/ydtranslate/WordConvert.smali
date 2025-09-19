.class public final enum Lcom/youdao/sdk/ydtranslate/WordConvert;
.super Ljava/lang/Enum;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/youdao/sdk/ydtranslate/WordConvert;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/youdao/sdk/ydtranslate/WordConvert;

.field public static final enum CH2JA:Lcom/youdao/sdk/ydtranslate/WordConvert;

.field public static final enum CH2KO:Lcom/youdao/sdk/ydtranslate/WordConvert;

.field public static final enum EN2CH:Lcom/youdao/sdk/ydtranslate/WordConvert;

.field public static final enum JA2CH:Lcom/youdao/sdk/ydtranslate/WordConvert;

.field public static final enum KO2CH:Lcom/youdao/sdk/ydtranslate/WordConvert;


# instance fields
.field private final code:Ljava/lang/String;

.field private final name:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 4
    new-instance v0, Lcom/youdao/sdk/ydtranslate/WordConvert;

    const/4 v1, 0x0

    const-string v2, "EN2CH"

    const-string v3, "\u82f1\u6587\u4e2d\u6587\u4e92\u8f6c"

    const-string v4, "localdict.datx"

    invoke-direct {v0, v2, v1, v3, v4}, Lcom/youdao/sdk/ydtranslate/WordConvert;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/ydtranslate/WordConvert;->EN2CH:Lcom/youdao/sdk/ydtranslate/WordConvert;

    .line 5
    new-instance v0, Lcom/youdao/sdk/ydtranslate/WordConvert;

    const/4 v2, 0x1

    const-string v3, "KO2CH"

    const-string v4, "\u97e9\u6587\u8f6c\u4e2d\u6587"

    const-string v5, "kozh.dat"

    invoke-direct {v0, v3, v2, v4, v5}, Lcom/youdao/sdk/ydtranslate/WordConvert;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/ydtranslate/WordConvert;->KO2CH:Lcom/youdao/sdk/ydtranslate/WordConvert;

    .line 6
    new-instance v0, Lcom/youdao/sdk/ydtranslate/WordConvert;

    const/4 v3, 0x2

    const-string v4, "CH2KO"

    const-string v5, "\u4e2d\u6587\u8f6c\u97e9\u6587"

    const-string v6, "zhko.dat"

    invoke-direct {v0, v4, v3, v5, v6}, Lcom/youdao/sdk/ydtranslate/WordConvert;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/ydtranslate/WordConvert;->CH2KO:Lcom/youdao/sdk/ydtranslate/WordConvert;

    .line 7
    new-instance v0, Lcom/youdao/sdk/ydtranslate/WordConvert;

    const/4 v4, 0x3

    const-string v5, "JA2CH"

    const-string v6, "\u65e5\u6587\u8f6c\u4e2d\u6587"

    const-string v7, "jazh.dat"

    invoke-direct {v0, v5, v4, v6, v7}, Lcom/youdao/sdk/ydtranslate/WordConvert;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/ydtranslate/WordConvert;->JA2CH:Lcom/youdao/sdk/ydtranslate/WordConvert;

    .line 8
    new-instance v0, Lcom/youdao/sdk/ydtranslate/WordConvert;

    const/4 v5, 0x4

    const-string v6, "CH2JA"

    const-string v7, "\u4e2d\u6587\u8f6c\u65e5\u6587"

    const-string v8, "zhja.dat"

    invoke-direct {v0, v6, v5, v7, v8}, Lcom/youdao/sdk/ydtranslate/WordConvert;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/youdao/sdk/ydtranslate/WordConvert;->CH2JA:Lcom/youdao/sdk/ydtranslate/WordConvert;

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/youdao/sdk/ydtranslate/WordConvert;

    .line 3
    sget-object v6, Lcom/youdao/sdk/ydtranslate/WordConvert;->EN2CH:Lcom/youdao/sdk/ydtranslate/WordConvert;

    aput-object v6, v0, v1

    sget-object v1, Lcom/youdao/sdk/ydtranslate/WordConvert;->KO2CH:Lcom/youdao/sdk/ydtranslate/WordConvert;

    aput-object v1, v0, v2

    sget-object v1, Lcom/youdao/sdk/ydtranslate/WordConvert;->CH2KO:Lcom/youdao/sdk/ydtranslate/WordConvert;

    aput-object v1, v0, v3

    sget-object v1, Lcom/youdao/sdk/ydtranslate/WordConvert;->JA2CH:Lcom/youdao/sdk/ydtranslate/WordConvert;

    aput-object v1, v0, v4

    sget-object v1, Lcom/youdao/sdk/ydtranslate/WordConvert;->CH2JA:Lcom/youdao/sdk/ydtranslate/WordConvert;

    aput-object v1, v0, v5

    sput-object v0, Lcom/youdao/sdk/ydtranslate/WordConvert;->$VALUES:[Lcom/youdao/sdk/ydtranslate/WordConvert;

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

    .line 14
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 15
    iput-object p3, p0, Lcom/youdao/sdk/ydtranslate/WordConvert;->name:Ljava/lang/String;

    .line 16
    iput-object p4, p0, Lcom/youdao/sdk/ydtranslate/WordConvert;->code:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/youdao/sdk/ydtranslate/WordConvert;
    .locals 1

    .line 3
    const-class v0, Lcom/youdao/sdk/ydtranslate/WordConvert;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/youdao/sdk/ydtranslate/WordConvert;

    return-object p0
.end method

.method public static values()[Lcom/youdao/sdk/ydtranslate/WordConvert;
    .locals 1

    .line 3
    sget-object v0, Lcom/youdao/sdk/ydtranslate/WordConvert;->$VALUES:[Lcom/youdao/sdk/ydtranslate/WordConvert;

    invoke-virtual {v0}, [Lcom/youdao/sdk/ydtranslate/WordConvert;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/youdao/sdk/ydtranslate/WordConvert;

    return-object v0
.end method


# virtual methods
.method public getCode()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/youdao/sdk/ydtranslate/WordConvert;->code:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/youdao/sdk/ydtranslate/WordConvert;->name:Ljava/lang/String;

    return-object v0
.end method
