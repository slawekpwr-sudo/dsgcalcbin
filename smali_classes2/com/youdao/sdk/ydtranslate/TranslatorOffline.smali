.class public Lcom/youdao/sdk/ydtranslate/TranslatorOffline;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private enWordTranslator:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

.field private isLineOfflineInit:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isWordInited()Z
    .locals 1

    .line 106
    invoke-static {}, Lcom/youdao/sdk/ydtranslate/DictParser;->isInited()Z

    move-result v0

    return v0
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 421
    invoke-virtual {p0}, Lcom/youdao/sdk/ydtranslate/TranslatorOffline;->getUseN()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 422
    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnLineNMTTranslator;->close()V

    goto :goto_0

    .line 424
    :cond_0
    invoke-static {}, Lcom/youdao/sdk/ydofflinetranslate/other/g;->b()V

    :goto_0
    return-void
.end method

.method public getUseN()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public declared-synchronized initLineDict(Ljava/lang/String;)V
    .locals 2

    monitor-enter p0

    .line 86
    :try_start_0
    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-static {v0, v1}, Lcom/youdao/sdk/common/AndroidUtils;->isPermissionGranted(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "Init failed, storage permission request."

    .line 87
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 88
    monitor-exit p0

    return-void

    .line 90
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Lcom/youdao/sdk/ydtranslate/TranslatorOffline;->getUseN()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 91
    invoke-static {p1}, Lcom/youdao/sdk/ydtranslate/EnLineNMTTranslator;->initAbsoultDictPath(Ljava/lang/String;)V

    goto :goto_0

    .line 93
    :cond_1
    invoke-static {p1}, Lcom/youdao/sdk/ydofflinetranslate/other/g;->a(Ljava/lang/String;)V

    .line 95
    :goto_0
    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-static {p1, v0}, Lcom/youdao/sdk/common/AndroidUtils;->isPermissionGranted(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "Init failed, storage permission request."

    .line 96
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 97
    monitor-exit p0

    return-void

    :cond_2
    const/4 p1, 0x1

    .line 99
    :try_start_2
    iput-boolean p1, p0, Lcom/youdao/sdk/ydtranslate/TranslatorOffline;->isLineOfflineInit:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 100
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized initLineLanguage(Lcom/youdao/localtransengine/LanguageConvert;Lcom/youdao/sdk/ydtranslate/EnLineNMTTranslator$EnLineInitListener;)V
    .locals 0

    monitor-enter p0

    .line 429
    :try_start_0
    invoke-static {p1, p2}, Lcom/youdao/sdk/ydtranslate/EnLineNMTTranslator;->init(Lcom/youdao/localtransengine/LanguageConvert;Lcom/youdao/sdk/ydtranslate/EnLineNMTTranslator$EnLineInitListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 430
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public initWordDict(Ljava/lang/String;ZLcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;)V
    .locals 2

    .line 47
    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-static {v0, v1}, Lcom/youdao/sdk/common/AndroidUtils;->isPermissionGranted(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 48
    sget-object p1, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->STORAGE_PERMISSION_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {p3, p1}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;->fail(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;)V

    const-string p1, "Init failed, storage permission request."

    .line 49
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    return-void

    :cond_0
    if-eqz p2, :cond_1

    .line 53
    new-instance v0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/youdao/sdk/ydtranslate/TranslatorOffline;->enWordTranslator:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    goto :goto_0

    .line 55
    :cond_1
    new-instance v0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    const/4 v1, 0x1

    invoke-direct {v0, p1, v1}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;-><init>(Ljava/lang/String;Z)V

    iput-object v0, p0, Lcom/youdao/sdk/ydtranslate/TranslatorOffline;->enWordTranslator:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    .line 57
    :goto_0
    iget-object p1, p0, Lcom/youdao/sdk/ydtranslate/TranslatorOffline;->enWordTranslator:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    invoke-virtual {p1, p3, p2}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->init(Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;Z)V

    return-void
.end method

.method public declared-synchronized initWordDictWithWordConvert(Ljava/lang/String;ZLcom/youdao/sdk/ydtranslate/WordConvert;Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;)V
    .locals 2

    monitor-enter p0

    .line 70
    :try_start_0
    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-static {v0, v1}, Lcom/youdao/sdk/common/AndroidUtils;->isPermissionGranted(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 71
    sget-object p1, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->STORAGE_PERMISSION_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {p4, p1}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;->fail(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;)V

    const-string p1, "Init failed, storage permission request."

    .line 72
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 73
    monitor-exit p0

    return-void

    .line 75
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/youdao/sdk/ydtranslate/TranslatorOffline;->enWordTranslator:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    if-nez v0, :cond_1

    .line 76
    new-instance v0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    invoke-direct {v0}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;-><init>()V

    iput-object v0, p0, Lcom/youdao/sdk/ydtranslate/TranslatorOffline;->enWordTranslator:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    .line 78
    :cond_1
    iget-object v0, p0, Lcom/youdao/sdk/ydtranslate/TranslatorOffline;->enWordTranslator:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    invoke-virtual {v0, p4, p1, p3, p2}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->init(Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;Ljava/lang/String;Lcom/youdao/sdk/ydtranslate/WordConvert;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 79
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public isLineInited()Z
    .locals 1

    .line 113
    invoke-virtual {p0}, Lcom/youdao/sdk/ydtranslate/TranslatorOffline;->getUseN()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 114
    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnLineNMTTranslator;->isLineInited()Z

    move-result v0

    return v0

    .line 116
    :cond_0
    invoke-static {}, Lcom/youdao/sdk/ydofflinetranslate/other/g;->a()Z

    move-result v0

    return v0
.end method

.method public declared-synchronized lookupNative(Ljava/lang/String;Lcom/youdao/sdk/ydtranslate/TranslateParameters;Ljava/lang/String;Lcom/youdao/sdk/ydtranslate/TranslateListener;)V
    .locals 6

    monitor-enter p0

    if-nez p4, :cond_0

    :try_start_0
    const-string p1, "translate result callback is null listener!"

    .line 126
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 127
    monitor-exit p0

    return-void

    .line 129
    :cond_0
    :try_start_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 130
    sget-object p1, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INPUT_PARAM_ILLEGAL:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {p4, p1, p3}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V

    const-string p1, "input is null"

    .line 131
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 132
    monitor-exit p0

    return-void

    .line 135
    :cond_1
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    .line 136
    sget v1, Lcom/youdao/localtransengine/TransEngine;->a:I

    if-le v0, v1, :cond_2

    const-string p1, "more than the maximum characters of queries."

    .line 137
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    .line 138
    sget-object p1, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->TRANS_MAX_QUERY_LENGTH_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {p4, p1, p3}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 139
    monitor-exit p0

    return-void

    .line 141
    :cond_2
    :try_start_3
    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v0

    sget-object v1, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0, v1}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v0

    sget-object v1, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0, v1}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 142
    sget-object p1, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INPUT_PARAM_ILLEGAL_NOT_SPPORT_LANG:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {p4, p1, p3}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V

    const-string p1, "from or to must be one Chinese"

    .line 143
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 144
    monitor-exit p0

    return-void

    .line 146
    :cond_3
    :try_start_4
    invoke-static {}, Lcom/youdao/sdk/app/Auth;->isOfflineAuth()Z

    move-result v0

    if-nez v0, :cond_4

    const-string p1, "This application may be not init or authorized,please use YouDaoApplication init"

    .line 149
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    .line 150
    sget-object p1, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INPUT_PARAM_ILLEGAL_KEY_INVALID:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {p4, p1, p3}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 151
    monitor-exit p0

    return-void

    .line 153
    :cond_4
    :try_start_5
    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-static {v0, v1}, Lcom/youdao/sdk/common/AndroidUtils;->isPermissionGranted(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 154
    sget-object p1, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->STORAGE_PERMISSION_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {p4, p1, p3}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V

    const-string p1, "lookup failed, storage permission request."

    .line 155
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 156
    monitor-exit p0

    return-void

    :cond_5
    const/4 v0, 0x0

    .line 159
    :try_start_6
    iget-object v1, p0, Lcom/youdao/sdk/ydtranslate/TranslatorOffline;->enWordTranslator:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    if-eqz v1, :cond_6

    .line 160
    iget-object v0, p0, Lcom/youdao/sdk/ydtranslate/TranslatorOffline;->enWordTranslator:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    invoke-virtual {v0, p1, p2}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->lookupNative(Ljava/lang/String;Lcom/youdao/sdk/ydtranslate/TranslateParameters;)Lcom/youdao/sdk/ydtranslate/Translate;

    move-result-object v0

    .line 163
    :cond_6
    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->isUseAutoConvertWord()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_a

    .line 164
    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v1

    sget-object v4, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1, v4}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-static {p1}, Lcom/youdao/localtransengine/TransEngine;->c(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    const/4 v1, 0x1

    goto :goto_0

    :cond_7
    const/4 v1, 0x0

    .line 165
    :goto_0
    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v4

    sget-object v5, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v4, v5}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-static {p1}, Lcom/youdao/localtransengine/TransEngine;->d(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v4

    sget-object v5, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v4, v5}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    const/4 v4, 0x1

    goto :goto_1

    :cond_8
    const/4 v4, 0x0

    :goto_1
    if-eqz v1, :cond_9

    .line 167
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 168
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v0, :cond_d

    .line 170
    invoke-virtual {v0, v1}, Lcom/youdao/sdk/ydtranslate/Translate;->setExplains(Ljava/util/List;)V

    .line 171
    sget-object v1, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/youdao/sdk/ydtranslate/Translate;->setFrom(Ljava/lang/String;)V

    .line 172
    sget-object v1, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/youdao/sdk/ydtranslate/Translate;->setTo(Ljava/lang/String;)V

    .line 173
    sget-object v1, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getVoiceCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/youdao/sdk/ydtranslate/Translate;->setLe(Ljava/lang/String;)V

    goto/16 :goto_2

    :cond_9
    if-eqz v4, :cond_d

    .line 176
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 177
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v0, :cond_d

    .line 179
    invoke-virtual {v0, v1}, Lcom/youdao/sdk/ydtranslate/Translate;->setExplains(Ljava/util/List;)V

    .line 180
    sget-object v1, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/youdao/sdk/ydtranslate/Translate;->setFrom(Ljava/lang/String;)V

    .line 181
    sget-object v1, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/youdao/sdk/ydtranslate/Translate;->setTo(Ljava/lang/String;)V

    .line 182
    sget-object v1, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getVoiceCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/youdao/sdk/ydtranslate/Translate;->setLe(Ljava/lang/String;)V

    goto :goto_2

    .line 187
    :cond_a
    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v1

    sget-object v4, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1, v4}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v1

    sget-object v4, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1, v4}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 188
    :cond_b
    invoke-static {p1}, Lcom/youdao/localtransengine/TransEngine;->c(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    if-eqz v0, :cond_d

    .line 190
    sget-object v1, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/youdao/sdk/ydtranslate/Translate;->setFrom(Ljava/lang/String;)V

    .line 191
    sget-object v1, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/youdao/sdk/ydtranslate/Translate;->setTo(Ljava/lang/String;)V

    .line 192
    sget-object v1, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getVoiceCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/youdao/sdk/ydtranslate/Translate;->setLe(Ljava/lang/String;)V

    goto :goto_2

    :cond_c
    if-eqz v0, :cond_d

    .line 195
    sget-object v1, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/youdao/sdk/ydtranslate/Translate;->setTo(Ljava/lang/String;)V

    .line 196
    sget-object v1, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/youdao/sdk/ydtranslate/Translate;->setFrom(Ljava/lang/String;)V

    .line 197
    sget-object v1, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getVoiceCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/youdao/sdk/ydtranslate/Translate;->setLe(Ljava/lang/String;)V

    .line 201
    :cond_d
    :goto_2
    iget-boolean v1, p0, Lcom/youdao/sdk/ydtranslate/TranslatorOffline;->isLineOfflineInit:Z

    if-eqz v1, :cond_15

    .line 202
    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v1

    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/youdao/localtransengine/LanguageConvert;->getLanguageConvert(Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)Lcom/youdao/localtransengine/LanguageConvert;

    move-result-object v1

    .line 203
    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->isUseAutoConvertLine()Z

    move-result v4

    if-eqz v4, :cond_f

    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v4

    sget-object v5, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v4, v5}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_e

    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v4

    sget-object v5, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v4, v5}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f

    .line 204
    :cond_e
    sget-object v1, Lcom/youdao/localtransengine/LanguageConvert;->AUTO:Lcom/youdao/localtransengine/LanguageConvert;

    .line 207
    :cond_f
    sget-object v4, Lcom/youdao/localtransengine/LanguageConvert;->AUTO:Lcom/youdao/localtransengine/LanguageConvert;

    if-ne v1, v4, :cond_11

    .line 208
    invoke-static {p1}, Lcom/youdao/localtransengine/TransEngine;->c(Ljava/lang/String;)Z

    move-result v4

    .line 209
    invoke-static {p1}, Lcom/youdao/localtransengine/TransEngine;->d(Ljava/lang/String;)Z

    move-result v5

    if-eqz v4, :cond_10

    .line 211
    sget-object v1, Lcom/youdao/localtransengine/LanguageConvert;->EN2CH:Lcom/youdao/localtransengine/LanguageConvert;

    goto :goto_3

    :cond_10
    if-eqz v5, :cond_11

    .line 213
    sget-object v1, Lcom/youdao/localtransengine/LanguageConvert;->CH2EN:Lcom/youdao/localtransengine/LanguageConvert;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :cond_11
    :goto_3
    if-eqz v1, :cond_15

    .line 219
    :try_start_7
    invoke-virtual {p0}, Lcom/youdao/sdk/ydtranslate/TranslatorOffline;->getUseN()Z

    move-result v4

    if-eqz v4, :cond_12

    .line 220
    invoke-static {p1, v1}, Lcom/youdao/sdk/ydtranslate/EnLineNMTTranslator;->lookup(Ljava/lang/String;Lcom/youdao/localtransengine/LanguageConvert;)Lcom/youdao/sdk/ydtranslate/Translate;

    move-result-object v4

    goto :goto_4

    .line 222
    :cond_12
    invoke-static {p1, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/g;->a(Ljava/lang/String;Lcom/youdao/localtransengine/LanguageConvert;)Lcom/youdao/sdk/ydtranslate/Translate;

    move-result-object v4

    :goto_4
    if-nez v0, :cond_14

    if-eqz v4, :cond_13

    .line 226
    invoke-virtual {v1}, Lcom/youdao/localtransengine/LanguageConvert;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v5

    invoke-virtual {v5}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/youdao/sdk/ydtranslate/Translate;->setFrom(Ljava/lang/String;)V

    .line 227
    invoke-virtual {v1}, Lcom/youdao/localtransengine/LanguageConvert;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v5

    invoke-virtual {v5}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/youdao/sdk/ydtranslate/Translate;->setTo(Ljava/lang/String;)V

    .line 228
    invoke-virtual {v1}, Lcom/youdao/localtransengine/LanguageConvert;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v1

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getVoiceCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Lcom/youdao/sdk/ydtranslate/Translate;->setLe(Ljava/lang/String;)V

    :cond_13
    move-object v0, v4

    goto :goto_5

    :cond_14
    if-eqz v4, :cond_15

    .line 232
    invoke-virtual {v4}, Lcom/youdao/sdk/ydtranslate/Translate;->getTranslations()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/youdao/sdk/ydtranslate/Translate;->setTranslations(Ljava/util/List;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    goto :goto_5

    :catch_0
    move-exception v1

    :try_start_8
    const-string v4, "line translate unspecified error occured"

    .line 236
    invoke-static {v4, v1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 240
    :cond_15
    :goto_5
    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->isUseAutoConvertLine()Z

    move-result v1

    if-nez v1, :cond_1a

    .line 241
    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v1

    sget-object v4, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v1, v4}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-static {p1}, Lcom/youdao/localtransengine/TransEngine;->c(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_16

    const/4 v1, 0x1

    goto :goto_6

    :cond_16
    const/4 v1, 0x0

    .line 242
    :goto_6
    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v4

    sget-object v5, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v4, v5}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17

    invoke-static {p1}, Lcom/youdao/localtransengine/TransEngine;->d(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_17

    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v4

    sget-object v5, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v4, v5}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_17

    goto :goto_7

    :cond_17
    const/4 v2, 0x0

    :goto_7
    if-nez v0, :cond_18

    .line 244
    new-instance v0, Lcom/youdao/sdk/ydtranslate/Translate;

    invoke-direct {v0}, Lcom/youdao/sdk/ydtranslate/Translate;-><init>()V

    .line 245
    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v3

    invoke-virtual {v3}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/youdao/sdk/ydtranslate/Translate;->setFrom(Ljava/lang/String;)V

    .line 246
    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v3

    invoke-virtual {v3}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/youdao/sdk/ydtranslate/Translate;->setTo(Ljava/lang/String;)V

    .line 247
    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object p2

    invoke-virtual {p2}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/youdao/sdk/ydtranslate/Translate;->setLe(Ljava/lang/String;)V

    .line 248
    invoke-virtual {v0, p1}, Lcom/youdao/sdk/ydtranslate/Translate;->setQuery(Ljava/lang/String;)V

    :cond_18
    if-nez v1, :cond_19

    if-eqz v2, :cond_1a

    .line 251
    :cond_19
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 252
    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 253
    invoke-virtual {v0, p2}, Lcom/youdao/sdk/ydtranslate/Translate;->setTranslations(Ljava/util/List;)V

    :cond_1a
    if-eqz v0, :cond_1c

    .line 256
    invoke-virtual {v0}, Lcom/youdao/sdk/ydtranslate/Translate;->getTranslations()Ljava/util/List;

    move-result-object p2

    if-nez p2, :cond_1b

    invoke-virtual {v0}, Lcom/youdao/sdk/ydtranslate/Translate;->getExplains()Ljava/util/List;

    move-result-object p2

    if-eqz p2, :cond_1c

    .line 257
    :cond_1b
    invoke-interface {p4, v0, p1, p3}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onResult(Lcom/youdao/sdk/ydtranslate/Translate;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8

    .line 259
    :cond_1c
    sget-object p1, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->UN_SPECIFIC_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {p4, p1, p3}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 261
    :goto_8
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized lookupNativeWithList(Ljava/util/List;Ljava/util/List;Ljava/lang/String;Lcom/youdao/sdk/ydtranslate/TranslateListener;)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lcom/youdao/sdk/ydtranslate/TranslateParameters;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/youdao/sdk/ydtranslate/TranslateListener;",
            ")V"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    monitor-enter p0

    if-nez v5, :cond_0

    :try_start_0
    const-string v0, "translate result callback is null listener!"

    .line 269
    invoke-static {v0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 270
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    goto/16 :goto_d

    :cond_0
    if-eqz v2, :cond_1f

    .line 272
    :try_start_1
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_c

    .line 277
    :cond_1
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v6

    .line 278
    sget v0, Lcom/youdao/localtransengine/TransEngine;->b:I

    if-le v6, v0, :cond_2

    const-string v0, "more than the maximum characters of queries."

    .line 279
    invoke-static {v0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    .line 280
    sget-object v0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->TRANS_MAX_QUERY_LENGTH_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {v5, v0, v4}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 281
    monitor-exit p0

    return-void

    :cond_2
    if-eqz v3, :cond_1e

    .line 283
    :try_start_2
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->size()I

    move-result v0

    if-eq v6, v0, :cond_3

    goto/16 :goto_b

    .line 289
    :cond_3
    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v7, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-static {v0, v7}, Lcom/youdao/sdk/common/AndroidUtils;->isPermissionGranted(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 290
    sget-object v0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->STORAGE_PERMISSION_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {v5, v0, v4}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V

    const-string v0, "lookup failed, storage permission request."

    .line 291
    invoke-static {v0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 292
    monitor-exit p0

    return-void

    .line 295
    :cond_4
    :try_start_3
    invoke-static {}, Lcom/youdao/sdk/app/Auth;->isOfflineAuth()Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "This application may be not init or authorized,please use YouDaoApplication init"

    .line 298
    invoke-static {v0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    .line 299
    sget-object v0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INPUT_PARAM_ILLEGAL_KEY_INVALID:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {v5, v0, v4}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 300
    monitor-exit p0

    return-void

    .line 302
    :cond_5
    :try_start_4
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 303
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    const/4 v10, 0x0

    :goto_0
    if-ge v10, v6, :cond_1d

    .line 305
    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Ljava/lang/String;

    .line 306
    invoke-interface {v3, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lcom/youdao/sdk/ydtranslate/TranslateParameters;

    .line 307
    invoke-virtual {v12}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v0

    sget-object v13, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0, v13}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v13, 0x0

    if-nez v0, :cond_6

    invoke-virtual {v12}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v0

    sget-object v14, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0, v14}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 308
    sget-object v0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INPUT_PARAM_ILLEGAL_NOT_SPPORT_LANG:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {v8, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 309
    invoke-interface {v7, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v0, "from or to must be one Chinese"

    .line 310
    invoke-static {v0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    goto/16 :goto_a

    .line 315
    :cond_6
    iget-object v0, v1, Lcom/youdao/sdk/ydtranslate/TranslatorOffline;->enWordTranslator:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    if-eqz v0, :cond_7

    .line 316
    iget-object v0, v1, Lcom/youdao/sdk/ydtranslate/TranslatorOffline;->enWordTranslator:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    invoke-virtual {v0, v11, v12}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->lookupNative(Ljava/lang/String;Lcom/youdao/sdk/ydtranslate/TranslateParameters;)Lcom/youdao/sdk/ydtranslate/Translate;

    move-result-object v0

    move-object v14, v0

    goto :goto_1

    :cond_7
    move-object v14, v13

    .line 319
    :goto_1
    invoke-virtual {v12}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->isUseAutoConvertWord()Z

    move-result v0

    if-nez v0, :cond_b

    .line 320
    invoke-virtual {v12}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v0

    sget-object v9, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0, v9}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-static {v11}, Lcom/youdao/localtransengine/TransEngine;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_2

    :cond_8
    const/4 v0, 0x0

    .line 321
    :goto_2
    invoke-virtual {v12}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v9

    sget-object v15, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v9, v15}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-static {v11}, Lcom/youdao/localtransengine/TransEngine;->d(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-virtual {v12}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v9

    sget-object v15, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v9, v15}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9

    const/4 v9, 0x1

    goto :goto_3

    :cond_9
    const/4 v9, 0x0

    :goto_3
    if-eqz v0, :cond_a

    .line 323
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 324
    invoke-interface {v0, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v14, :cond_e

    .line 326
    invoke-virtual {v14, v0}, Lcom/youdao/sdk/ydtranslate/Translate;->setExplains(Ljava/util/List;)V

    .line 327
    sget-object v0, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Lcom/youdao/sdk/ydtranslate/Translate;->setFrom(Ljava/lang/String;)V

    .line 328
    sget-object v0, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Lcom/youdao/sdk/ydtranslate/Translate;->setTo(Ljava/lang/String;)V

    .line 329
    sget-object v0, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/Language;->getVoiceCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Lcom/youdao/sdk/ydtranslate/Translate;->setLe(Ljava/lang/String;)V

    goto/16 :goto_4

    :cond_a
    if-eqz v9, :cond_e

    .line 332
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 333
    invoke-interface {v0, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v14, :cond_e

    .line 335
    invoke-virtual {v14, v0}, Lcom/youdao/sdk/ydtranslate/Translate;->setExplains(Ljava/util/List;)V

    .line 336
    sget-object v0, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Lcom/youdao/sdk/ydtranslate/Translate;->setFrom(Ljava/lang/String;)V

    .line 337
    sget-object v0, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Lcom/youdao/sdk/ydtranslate/Translate;->setTo(Ljava/lang/String;)V

    .line 338
    sget-object v0, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/Language;->getVoiceCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Lcom/youdao/sdk/ydtranslate/Translate;->setLe(Ljava/lang/String;)V

    goto :goto_4

    .line 343
    :cond_b
    invoke-virtual {v12}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v0

    sget-object v9, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0, v9}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    invoke-virtual {v12}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v0

    sget-object v9, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0, v9}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 344
    :cond_c
    invoke-static {v11}, Lcom/youdao/localtransengine/TransEngine;->d(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    if-eqz v14, :cond_e

    .line 346
    sget-object v0, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Lcom/youdao/sdk/ydtranslate/Translate;->setFrom(Ljava/lang/String;)V

    .line 347
    sget-object v0, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Lcom/youdao/sdk/ydtranslate/Translate;->setTo(Ljava/lang/String;)V

    .line 348
    sget-object v0, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/Language;->getVoiceCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Lcom/youdao/sdk/ydtranslate/Translate;->setLe(Ljava/lang/String;)V

    goto :goto_4

    :cond_d
    if-eqz v14, :cond_e

    .line 352
    sget-object v0, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Lcom/youdao/sdk/ydtranslate/Translate;->setFrom(Ljava/lang/String;)V

    .line 353
    sget-object v0, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Lcom/youdao/sdk/ydtranslate/Translate;->setTo(Ljava/lang/String;)V

    .line 354
    sget-object v0, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0}, Lcom/youdao/sdk/app/Language;->getVoiceCode()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v14, v0}, Lcom/youdao/sdk/ydtranslate/Translate;->setLe(Ljava/lang/String;)V

    .line 359
    :cond_e
    :goto_4
    iget-boolean v0, v1, Lcom/youdao/sdk/ydtranslate/TranslatorOffline;->isLineOfflineInit:Z

    if-eqz v0, :cond_15

    .line 360
    invoke-virtual {v12}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v0

    invoke-virtual {v12}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v9

    invoke-static {v0, v9}, Lcom/youdao/localtransengine/LanguageConvert;->getLanguageConvert(Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)Lcom/youdao/localtransengine/LanguageConvert;

    move-result-object v0

    .line 361
    invoke-virtual {v12}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->isUseAutoConvertLine()Z

    move-result v9

    if-eqz v9, :cond_10

    invoke-virtual {v12}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v9

    sget-object v15, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v9, v15}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_f

    invoke-virtual {v12}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v9

    sget-object v15, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v9, v15}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_10

    .line 362
    :cond_f
    sget-object v0, Lcom/youdao/localtransengine/LanguageConvert;->AUTO:Lcom/youdao/localtransengine/LanguageConvert;

    .line 365
    :cond_10
    sget-object v9, Lcom/youdao/localtransengine/LanguageConvert;->AUTO:Lcom/youdao/localtransengine/LanguageConvert;

    if-ne v0, v9, :cond_12

    .line 366
    invoke-static {v11}, Lcom/youdao/localtransengine/TransEngine;->c(Ljava/lang/String;)Z

    move-result v9

    .line 367
    invoke-static {v11}, Lcom/youdao/localtransengine/TransEngine;->d(Ljava/lang/String;)Z

    move-result v15

    if-eqz v9, :cond_11

    .line 369
    sget-object v0, Lcom/youdao/localtransengine/LanguageConvert;->EN2CH:Lcom/youdao/localtransengine/LanguageConvert;

    goto :goto_5

    :cond_11
    if-eqz v15, :cond_12

    .line 371
    sget-object v0, Lcom/youdao/localtransengine/LanguageConvert;->CH2EN:Lcom/youdao/localtransengine/LanguageConvert;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :cond_12
    :goto_5
    if-eqz v0, :cond_15

    .line 377
    :try_start_5
    invoke-virtual/range {p0 .. p0}, Lcom/youdao/sdk/ydtranslate/TranslatorOffline;->getUseN()Z

    move-result v9

    if-eqz v9, :cond_13

    .line 378
    invoke-static {v11, v0}, Lcom/youdao/sdk/ydtranslate/EnLineNMTTranslator;->lookup(Ljava/lang/String;Lcom/youdao/localtransengine/LanguageConvert;)Lcom/youdao/sdk/ydtranslate/Translate;

    move-result-object v0

    goto :goto_6

    .line 380
    :cond_13
    invoke-static {v11, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/g;->a(Ljava/lang/String;Lcom/youdao/localtransengine/LanguageConvert;)Lcom/youdao/sdk/ydtranslate/Translate;

    move-result-object v0

    :goto_6
    if-nez v14, :cond_14

    move-object v14, v0

    goto :goto_7

    :cond_14
    if-eqz v0, :cond_15

    .line 385
    invoke-virtual {v0}, Lcom/youdao/sdk/ydtranslate/Translate;->getTranslations()Ljava/util/List;

    move-result-object v0

    invoke-virtual {v14, v0}, Lcom/youdao/sdk/ydtranslate/Translate;->setTranslations(Ljava/util/List;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_7

    :catch_0
    move-exception v0

    :try_start_6
    const-string v9, "line translate unspecified error occured"

    .line 389
    invoke-static {v9, v0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 393
    :cond_15
    :goto_7
    invoke-virtual {v12}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->isUseAutoConvertLine()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 394
    invoke-virtual {v12}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v0

    sget-object v9, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0, v9}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-static {v11}, Lcom/youdao/localtransengine/TransEngine;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    goto :goto_8

    :cond_16
    const/4 v0, 0x0

    .line 395
    :goto_8
    invoke-virtual {v12}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v9

    sget-object v15, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v9, v15}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_17

    invoke-static {v11}, Lcom/youdao/localtransengine/TransEngine;->d(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_17

    invoke-virtual {v12}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v9

    sget-object v15, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v9, v15}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_17

    const/16 v16, 0x1

    goto :goto_9

    :cond_17
    const/16 v16, 0x0

    :goto_9
    if-nez v14, :cond_18

    .line 397
    new-instance v9, Lcom/youdao/sdk/ydtranslate/Translate;

    invoke-direct {v9}, Lcom/youdao/sdk/ydtranslate/Translate;-><init>()V

    .line 398
    invoke-virtual {v12}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v14

    invoke-virtual {v14}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v14}, Lcom/youdao/sdk/ydtranslate/Translate;->setFrom(Ljava/lang/String;)V

    .line 399
    invoke-virtual {v12}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v14

    invoke-virtual {v14}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v14}, Lcom/youdao/sdk/ydtranslate/Translate;->setTo(Ljava/lang/String;)V

    .line 400
    invoke-virtual {v12}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v12

    invoke-virtual {v12}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v12}, Lcom/youdao/sdk/ydtranslate/Translate;->setLe(Ljava/lang/String;)V

    .line 401
    invoke-virtual {v9, v11}, Lcom/youdao/sdk/ydtranslate/Translate;->setQuery(Ljava/lang/String;)V

    move-object v14, v9

    :cond_18
    if-nez v0, :cond_19

    if-eqz v16, :cond_1a

    .line 404
    :cond_19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 405
    invoke-interface {v0, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 406
    invoke-virtual {v14, v0}, Lcom/youdao/sdk/ydtranslate/Translate;->setTranslations(Ljava/util/List;)V

    :cond_1a
    if-eqz v14, :cond_1c

    .line 409
    invoke-virtual {v14}, Lcom/youdao/sdk/ydtranslate/Translate;->getTranslations()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_1b

    invoke-virtual {v14}, Lcom/youdao/sdk/ydtranslate/Translate;->getExplains()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1c

    .line 410
    :cond_1b
    invoke-interface {v7, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 411
    invoke-interface {v8, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a

    .line 413
    :cond_1c
    sget-object v0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->UN_SPECIFIC_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {v8, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 414
    invoke-interface {v7, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_a
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_0

    .line 417
    :cond_1d
    invoke-interface {v5, v7, v2, v8, v4}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onResult(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 418
    monitor-exit p0

    return-void

    :cond_1e
    :goto_b
    :try_start_7
    const-string v0, "words size is not equal parameter size."

    .line 284
    invoke-static {v0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    .line 285
    sget-object v0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->JSON_PARSE_PARAMETER_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {v5, v0, v4}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 286
    monitor-exit p0

    return-void

    .line 273
    :cond_1f
    :goto_c
    :try_start_8
    sget-object v0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INPUT_PARAM_ILLEGAL:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {v5, v0, v4}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V

    const-string v0, "input is null"

    .line 274
    invoke-static {v0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 275
    monitor-exit p0

    return-void

    :goto_d
    monitor-exit p0

    throw v0
.end method
