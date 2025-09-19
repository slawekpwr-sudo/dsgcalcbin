.class public Lcom/youdao/sdk/ydonlinetranslate/OcrTranslate;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field parameters:Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters;


# direct methods
.method private constructor <init>(Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslate;->parameters:Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters;

    return-void
.end method

.method public static getInstance(Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters;)Lcom/youdao/sdk/ydonlinetranslate/OcrTranslate;
    .locals 1

    .line 39
    new-instance v0, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslate;

    invoke-direct {v0, p0}, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslate;-><init>(Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters;)V

    return-object v0
.end method


# virtual methods
.method public lookup(Ljava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateListener;)V
    .locals 4

    if-nez p3, :cond_0

    const-string p1, "translate result callback is null listener!"

    .line 44
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    return-void

    .line 48
    :cond_0
    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    const-string p1, "This application may be not init,please use YouDaoApplication init"

    .line 52
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    .line 53
    sget-object p1, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->CONTEXT_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    .line 54
    invoke-interface {p3, p1, p2}, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateListener;->onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V

    return-void

    .line 57
    :cond_1
    iget-object v1, p0, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslate;->parameters:Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters;

    invoke-virtual {v1}, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters;->getTo()Lcom/youdao/sdk/app/LanguageOcrTranslate;

    move-result-object v1

    sget-object v2, Lcom/youdao/sdk/app/LanguageOcrTranslate;->AUTO:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    sget-object v2, Lcom/youdao/sdk/app/LanguageOcrTranslate;->AUTO:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    if-ne v1, v2, :cond_2

    .line 58
    sget-object p1, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->TRANS_LANGUAGE_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    .line 59
    invoke-interface {p3, p1, p2}, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateListener;->onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V

    return-void

    .line 63
    :cond_2
    iget-object v1, p0, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslate;->parameters:Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters;

    invoke-virtual {v1}, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters;->getFrom()Lcom/youdao/sdk/app/LanguageOcrTranslate;

    move-result-object v1

    .line 64
    iget-object v2, p0, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslate;->parameters:Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters;

    invoke-virtual {v2}, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters;->getTo()Lcom/youdao/sdk/app/LanguageOcrTranslate;

    move-result-object v2

    .line 66
    sget-object v3, Lcom/youdao/sdk/app/LanguageOcrTranslate;->TraditionalChinese:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    if-ne v1, v3, :cond_3

    .line 67
    sget-object v1, Lcom/youdao/sdk/app/LanguageOcrTranslate;->CHINESE:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    .line 69
    :cond_3
    sget-object v3, Lcom/youdao/sdk/app/LanguageOcrTranslate;->TraditionalChinese:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    if-ne v2, v3, :cond_4

    .line 70
    sget-object v2, Lcom/youdao/sdk/app/LanguageOcrTranslate;->CHINESE:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    .line 72
    :cond_4
    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->isForeignVersion()Z

    move-result v3

    if-eqz v3, :cond_5

    sget-object v3, Lcom/youdao/sdk/app/LanguageOcrTranslate;->ENGLISH:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    goto :goto_0

    :cond_5
    sget-object v3, Lcom/youdao/sdk/app/LanguageOcrTranslate;->CHINESE:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    :goto_0
    if-eq v1, v3, :cond_7

    if-eq v2, v3, :cond_7

    .line 73
    sget-object v2, Lcom/youdao/sdk/app/LanguageOcrTranslate;->AUTO:Lcom/youdao/sdk/app/LanguageOcrTranslate;

    if-eq v1, v2, :cond_7

    .line 76
    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->isForeignVersion()Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "From Language or To Language must be at least one English"

    goto :goto_1

    :cond_6
    const-string p1, "From Language or To Language must be at least one Chinese"

    .line 77
    :goto_1
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    .line 78
    sget-object p1, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->TRANS_LANGUAGE_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    .line 79
    invoke-interface {p3, p1, p2}, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateListener;->onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V

    return-void

    .line 83
    :cond_7
    iget-object v1, p0, Lcom/youdao/sdk/ydonlinetranslate/OcrTranslate;->parameters:Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters;

    invoke-static {p1, p3, v1, v0, p2}, Lcom/youdao/sdk/ydonlinetranslate/other/b;->a(Ljava/lang/String;Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateListener;Lcom/youdao/sdk/ydonlinetranslate/OcrTranslateParameters;Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
