.class public Lcom/youdao/sdk/ydonlinetranslate/Translator;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field parameters:Lcom/youdao/sdk/ydtranslate/TranslateParameters;


# direct methods
.method private constructor <init>(Lcom/youdao/sdk/ydtranslate/TranslateParameters;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/youdao/sdk/ydonlinetranslate/Translator;->parameters:Lcom/youdao/sdk/ydtranslate/TranslateParameters;

    return-void
.end method

.method public static getInstance(Lcom/youdao/sdk/ydtranslate/TranslateParameters;)Lcom/youdao/sdk/ydonlinetranslate/Translator;
    .locals 1

    .line 39
    new-instance v0, Lcom/youdao/sdk/ydonlinetranslate/Translator;

    invoke-direct {v0, p0}, Lcom/youdao/sdk/ydonlinetranslate/Translator;-><init>(Lcom/youdao/sdk/ydtranslate/TranslateParameters;)V

    return-object v0
.end method


# virtual methods
.method public declared-synchronized lookup(Ljava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/ydtranslate/TranslateListener;)V
    .locals 4

    monitor-enter p0

    if-nez p3, :cond_0

    :try_start_0
    const-string p1, "translate result callback is null listener!"

    .line 52
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 53
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    goto :goto_2

    :cond_0
    if-nez p3, :cond_1

    :try_start_1
    const-string p1, "translate result callback is null listener!"

    .line 56
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    .line 57
    sget-object p1, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INPUT_PARAM_ILLEGAL:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {p3, p1, p2}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 58
    monitor-exit p0

    return-void

    .line 61
    :cond_1
    :try_start_2
    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_2

    const-string p1, "This application may be not init,please use YouDaoApplication init"

    .line 65
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    .line 66
    sget-object p1, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->TRANS_LANGUAGE_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    .line 67
    invoke-interface {p3, p1, p2}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 68
    monitor-exit p0

    return-void

    .line 71
    :cond_2
    :try_start_3
    iget-object v1, p0, Lcom/youdao/sdk/ydonlinetranslate/Translator;->parameters:Lcom/youdao/sdk/ydtranslate/TranslateParameters;

    invoke-virtual {v1}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v1

    .line 72
    iget-object v2, p0, Lcom/youdao/sdk/ydonlinetranslate/Translator;->parameters:Lcom/youdao/sdk/ydtranslate/TranslateParameters;

    invoke-virtual {v2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v2

    .line 76
    sget-object v3, Lcom/youdao/sdk/app/Language;->TraditionalChinese:Lcom/youdao/sdk/app/Language;

    if-ne v1, v3, :cond_3

    .line 77
    sget-object v1, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    .line 79
    :cond_3
    sget-object v3, Lcom/youdao/sdk/app/Language;->TraditionalChinese:Lcom/youdao/sdk/app/Language;

    if-ne v2, v3, :cond_4

    .line 80
    sget-object v2, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    .line 82
    :cond_4
    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->isForeignVersion()Z

    move-result v3

    if-eqz v3, :cond_5

    sget-object v3, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    goto :goto_0

    :cond_5
    sget-object v3, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    :goto_0
    if-eq v1, v3, :cond_7

    if-eq v2, v3, :cond_7

    .line 83
    sget-object v3, Lcom/youdao/sdk/app/Language;->AUTO:Lcom/youdao/sdk/app/Language;

    if-eq v1, v3, :cond_7

    sget-object v1, Lcom/youdao/sdk/app/Language;->AUTO:Lcom/youdao/sdk/app/Language;

    if-eq v2, v1, :cond_7

    .line 86
    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->isForeignVersion()Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "From Language or To Language must be at least one English"

    goto :goto_1

    :cond_6
    const-string p1, "From Language or To Language must be at least one Chinese"

    .line 87
    :goto_1
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    .line 88
    sget-object p1, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->TRANS_LANGUAGE_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    .line 89
    invoke-interface {p3, p1, p2}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 90
    monitor-exit p0

    return-void

    .line 92
    :cond_7
    :try_start_4
    iget-object v1, p0, Lcom/youdao/sdk/ydonlinetranslate/Translator;->parameters:Lcom/youdao/sdk/ydtranslate/TranslateParameters;

    invoke-static {p1, p3, v1, v0, p2}, Lcom/youdao/sdk/ydonlinetranslate/other/g;->a(Ljava/lang/String;Lcom/youdao/sdk/ydtranslate/TranslateListener;Lcom/youdao/sdk/ydtranslate/TranslateParameters;Landroid/content/Context;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 93
    monitor-exit p0

    return-void

    :goto_2
    monitor-exit p0

    throw p1
.end method
