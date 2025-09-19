.class public Lcom/youdao/sdk/ydonlinetranslate/OCRTranslateResult;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private errorCode:I

.field private from:Ljava/lang/String;

.field private json:Ljava/lang/String;

.field private orientation:Ljava/lang/String;

.field private regions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/youdao/sdk/ydonlinetranslate/Region;",
            ">;"
        }
    .end annotation
.end field

.field private textAngle:I

.field private to:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/youdao/sdk/ydonlinetranslate/OCRTranslateResult;->regions:Ljava/util/List;

    .line 43
    iput-object p1, p0, Lcom/youdao/sdk/ydonlinetranslate/OCRTranslateResult;->json:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getErrorCode()I
    .locals 1

    .line 55
    iget v0, p0, Lcom/youdao/sdk/ydonlinetranslate/OCRTranslateResult;->errorCode:I

    return v0
.end method

.method public getFrom()Ljava/lang/String;
    .locals 1

    .line 18
    iget-object v0, p0, Lcom/youdao/sdk/ydonlinetranslate/OCRTranslateResult;->from:Ljava/lang/String;

    return-object v0
.end method

.method public getJson()Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/youdao/sdk/ydonlinetranslate/OCRTranslateResult;->json:Ljava/lang/String;

    return-object v0
.end method

.method public getOrientation()Ljava/lang/String;
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/youdao/sdk/ydonlinetranslate/OCRTranslateResult;->orientation:Ljava/lang/String;

    return-object v0
.end method

.method public getRegions()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/youdao/sdk/ydonlinetranslate/Region;",
            ">;"
        }
    .end annotation

    .line 83
    iget-object v0, p0, Lcom/youdao/sdk/ydonlinetranslate/OCRTranslateResult;->regions:Ljava/util/List;

    return-object v0
.end method

.method public getTextAngle()I
    .locals 1

    .line 67
    iget v0, p0, Lcom/youdao/sdk/ydonlinetranslate/OCRTranslateResult;->textAngle:I

    return v0
.end method

.method public getTo()Ljava/lang/String;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/youdao/sdk/ydonlinetranslate/OCRTranslateResult;->to:Ljava/lang/String;

    return-object v0
.end method

.method public setErrorCode(I)V
    .locals 0

    .line 59
    iput p1, p0, Lcom/youdao/sdk/ydonlinetranslate/OCRTranslateResult;->errorCode:I

    return-void
.end method

.method public setFrom(Ljava/lang/String;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/youdao/sdk/ydonlinetranslate/OCRTranslateResult;->from:Ljava/lang/String;

    return-void
.end method

.method public setJson(Ljava/lang/String;)V
    .locals 0

    .line 51
    iput-object p1, p0, Lcom/youdao/sdk/ydonlinetranslate/OCRTranslateResult;->json:Ljava/lang/String;

    return-void
.end method

.method public setOrientation(Ljava/lang/String;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lcom/youdao/sdk/ydonlinetranslate/OCRTranslateResult;->orientation:Ljava/lang/String;

    return-void
.end method

.method public setRegions(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/youdao/sdk/ydonlinetranslate/Region;",
            ">;)V"
        }
    .end annotation

    .line 87
    iput-object p1, p0, Lcom/youdao/sdk/ydonlinetranslate/OCRTranslateResult;->regions:Ljava/util/List;

    return-void
.end method

.method public setTextAngle(I)V
    .locals 0

    .line 71
    iput p1, p0, Lcom/youdao/sdk/ydonlinetranslate/OCRTranslateResult;->textAngle:I

    return-void
.end method

.method public setTo(Ljava/lang/String;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/youdao/sdk/ydonlinetranslate/OCRTranslateResult;->to:Ljava/lang/String;

    return-void
.end method

.method public success()Z
    .locals 1

    .line 63
    iget v0, p0, Lcom/youdao/sdk/ydonlinetranslate/OCRTranslateResult;->errorCode:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
