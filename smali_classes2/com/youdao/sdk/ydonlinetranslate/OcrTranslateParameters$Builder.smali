.class public final Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters$Builder;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private from:Lcom/youdao/sdk/app/LanguageOcrTranslate;

.field private source:Ljava/lang/String;

.field private timeout:I

.field private to:Lcom/youdao/sdk/app/LanguageOcrTranslate;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    sget-object v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;->AUTO:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    iput-object v0, p0, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters$Builder;->from:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    .line 44
    sget-object v0, Lcom/youdao/sdk/app/LanguageOcrTranslate;->CHINESE:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    iput-object v0, p0, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters$Builder;->to:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    const/16 v0, 0x2710

    .line 46
    iput v0, p0, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters$Builder;->timeout:I

    return-void
.end method

.method static synthetic access$000(Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters$Builder;)Ljava/lang/String;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters$Builder;->source:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters$Builder;)Lcom/youdao/sdk/app/LanguageOcrTranslate;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters$Builder;->from:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    return-object p0
.end method

.method static synthetic access$200(Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters$Builder;)Lcom/youdao/sdk/app/LanguageOcrTranslate;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters$Builder;->to:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    return-object p0
.end method

.method static synthetic access$300(Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters$Builder;)I
    .locals 0

    .line 39
    iget p0, p0, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters$Builder;->timeout:I

    return p0
.end method


# virtual methods
.method public final build()Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters;
    .locals 1

    .line 74
    new-instance v0, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters;

    invoke-direct {v0, p0}, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters;-><init>(Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters$Builder;)V

    return-object v0
.end method

.method public final from(Lcom/youdao/sdk/app/LanguageOcrTranslate;)Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters$Builder;
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters$Builder;->from:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    return-object p0
.end method

.method public final source(Ljava/lang/String;)Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters$Builder;
    .locals 0

    .line 54
    iput-object p1, p0, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters$Builder;->source:Ljava/lang/String;

    return-object p0
.end method

.method public final timeout(I)Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters$Builder;
    .locals 0

    .line 69
    iput p1, p0, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters$Builder;->timeout:I

    return-object p0
.end method

.method public final to(Lcom/youdao/sdk/app/LanguageOcrTranslate;)Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters$Builder;
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters$Builder;->to:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    return-object p0
.end method
