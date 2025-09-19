.class Lcom/youdao/sdk/ydtranslate/SYDDictResult;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private strInterp:Ljava/lang/String;

.field private strWord:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/youdao/sdk/ydtranslate/SYDDictResult;->strWord:Ljava/lang/String;

    .line 33
    iput-object p2, p0, Lcom/youdao/sdk/ydtranslate/SYDDictResult;->strInterp:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method getStrInterp()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/youdao/sdk/ydtranslate/SYDDictResult;->strInterp:Ljava/lang/String;

    return-object v0
.end method

.method getStrWord()Ljava/lang/String;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/youdao/sdk/ydtranslate/SYDDictResult;->strWord:Ljava/lang/String;

    return-object v0
.end method

.method public setStrInterp(Ljava/lang/String;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/youdao/sdk/ydtranslate/SYDDictResult;->strInterp:Ljava/lang/String;

    return-void
.end method

.method public setStrWord(Ljava/lang/String;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/youdao/sdk/ydtranslate/SYDDictResult;->strWord:Ljava/lang/String;

    return-void
.end method
