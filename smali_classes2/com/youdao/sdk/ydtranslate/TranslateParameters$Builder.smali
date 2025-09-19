.class public final Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/youdao/sdk/ydtranslate/TranslateParameters;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private from:Lcom/youdao/sdk/app/Language;

.field private sound:Ljava/lang/String;

.field private source:Ljava/lang/String;

.field private timeout:I

.field private to:Lcom/youdao/sdk/app/Language;

.field private useAutoConvertLine:Z

.field private useAutoConvertWord:Z

.field private voice:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 53
    iput-boolean v0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->useAutoConvertLine:Z

    .line 54
    iput-boolean v0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->useAutoConvertWord:Z

    .line 56
    sget-object v0, Lcom/youdao/sdk/common/Constants;->VOICE_GIRL_US:Ljava/lang/String;

    iput-object v0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->voice:Ljava/lang/String;

    .line 58
    sget-object v0, Lcom/youdao/sdk/common/Constants;->SOUND_OUTPUT_MP3:Ljava/lang/String;

    iput-object v0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->sound:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;)Ljava/lang/String;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->source:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;)Lcom/youdao/sdk/app/Language;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->from:Lcom/youdao/sdk/app/Language;

    return-object p0
.end method

.method static synthetic access$200(Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;)Lcom/youdao/sdk/app/Language;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->to:Lcom/youdao/sdk/app/Language;

    return-object p0
.end method

.method static synthetic access$300(Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;)I
    .locals 0

    .line 44
    iget p0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->timeout:I

    return p0
.end method

.method static synthetic access$400(Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;)Z
    .locals 0

    .line 44
    iget-boolean p0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->useAutoConvertLine:Z

    return p0
.end method

.method static synthetic access$500(Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;)Z
    .locals 0

    .line 44
    iget-boolean p0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->useAutoConvertWord:Z

    return p0
.end method

.method static synthetic access$600(Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;)Ljava/lang/String;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->sound:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$700(Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;)Ljava/lang/String;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->voice:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public final build()Lcom/youdao/sdk/ydtranslate/TranslateParameters;
    .locals 1

    .line 102
    new-instance v0, Lcom/youdao/sdk/ydtranslate/TranslateParameters;

    invoke-direct {v0, p0}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;-><init>(Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;)V

    return-object v0
.end method

.method public final from(Lcom/youdao/sdk/app/Language;)Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->from:Lcom/youdao/sdk/app/Language;

    return-object p0
.end method

.method public final sound(Ljava/lang/String;)Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->sound:Ljava/lang/String;

    return-object p0
.end method

.method public final source(Ljava/lang/String;)Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->source:Ljava/lang/String;

    return-object p0
.end method

.method public final timeout(I)Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;
    .locals 0

    .line 87
    iput p1, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->timeout:I

    return-object p0
.end method

.method public final to(Lcom/youdao/sdk/app/Language;)Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;
    .locals 0

    .line 82
    iput-object p1, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->to:Lcom/youdao/sdk/app/Language;

    return-object p0
.end method

.method public final useAutoConvertLine(Z)Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;
    .locals 0

    .line 92
    iput-boolean p1, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->useAutoConvertLine:Z

    return-object p0
.end method

.method public final useAutoConvertWord(Z)Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;
    .locals 0

    .line 97
    iput-boolean p1, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->useAutoConvertWord:Z

    return-object p0
.end method

.method public final voice(Ljava/lang/String;)Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->voice:Ljava/lang/String;

    return-object p0
.end method
