.class public Lcom/youdao/sdk/ydtranslate/EnLineNMTTranslator;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/youdao/sdk/ydtranslate/EnLineNMTTranslator$EnLineInitListener;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static close()V
    .locals 1

    .line 60
    invoke-static {}, Lcom/youdao/nmt/YoudaoNMT;->instance()Lcom/youdao/nmt/YoudaoNMT;

    move-result-object v0

    invoke-virtual {v0}, Lcom/youdao/nmt/YoudaoNMT;->close()V

    return-void
.end method

.method public static init(Lcom/youdao/localtransengine/LanguageConvert;Lcom/youdao/sdk/ydtranslate/EnLineNMTTranslator$EnLineInitListener;)V
    .locals 1

    .line 64
    invoke-static {}, Lcom/youdao/nmt/YoudaoNMT;->instance()Lcom/youdao/nmt/YoudaoNMT;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/youdao/nmt/YoudaoNMT;->initLang(Lcom/youdao/localtransengine/LanguageConvert;Lcom/youdao/sdk/ydtranslate/EnLineNMTTranslator$EnLineInitListener;)V

    return-void
.end method

.method public static initAbsoultDictPath(Ljava/lang/String;)V
    .locals 0

    .line 26
    invoke-static {p0}, Lcom/youdao/nmt/YoudaoNMT;->setOffLineDataFile(Ljava/lang/String;)V

    .line 27
    invoke-static {}, Lcom/youdao/nmt/YoudaoNMT;->instance()Lcom/youdao/nmt/YoudaoNMT;

    return-void
.end method

.method public static isLineInited()Z
    .locals 1

    .line 30
    invoke-static {}, Lcom/youdao/nmt/YoudaoNMT;->instance()Lcom/youdao/nmt/YoudaoNMT;

    move-result-object v0

    invoke-virtual {v0}, Lcom/youdao/nmt/YoudaoNMT;->opened()Z

    move-result v0

    return v0
.end method

.method public static lookup(Ljava/lang/String;Lcom/youdao/localtransengine/LanguageConvert;)Lcom/youdao/sdk/ydtranslate/Translate;
    .locals 4

    .line 36
    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string p0, "context is null,please check youdao application init"

    .line 38
    invoke-static {p0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    return-object v1

    .line 42
    :cond_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string p0, "input is null"

    .line 43
    invoke-static {p0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    return-object v1

    .line 47
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x1388

    if-le v2, v3, :cond_2

    const-string p0, "more than the maximum characters of queries."

    .line 48
    invoke-static {p0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    return-object v1

    .line 52
    :cond_2
    invoke-static {}, Lcom/youdao/nmt/YoudaoNMT;->instance()Lcom/youdao/nmt/YoudaoNMT;

    move-result-object v2

    invoke-virtual {v2, v0, p0, p1}, Lcom/youdao/nmt/YoudaoNMT;->trans(Landroid/content/Context;Ljava/lang/String;Lcom/youdao/localtransengine/LanguageConvert;)Ljava/lang/String;

    move-result-object v0

    .line 53
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    return-object v1

    .line 56
    :cond_3
    invoke-static {p0, v0, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/j;->a(Ljava/lang/String;Ljava/lang/String;Lcom/youdao/localtransengine/LanguageConvert;)Lcom/youdao/sdk/ydtranslate/Translate;

    move-result-object p0

    return-object p0
.end method
