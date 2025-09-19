.class public Lcom/youdao/sdk/ydofflinetranslate/other/g;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(Ljava/lang/String;Lcom/youdao/localtransengine/LanguageConvert;)Lcom/youdao/sdk/ydtranslate/Translate;
    .locals 4

    .line 33
    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string p0, "context is null,please check youdao application init"

    .line 35
    invoke-static {p0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    return-object v1

    .line 39
    :cond_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string p0, "input is null"

    .line 40
    invoke-static {p0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    return-object v1

    .line 44
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    sget v3, Lcom/youdao/localtransengine/TransEngine;->a:I

    if-le v2, v3, :cond_2

    const-string p0, "more than the maximum characters of queries."

    .line 45
    invoke-static {p0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    return-object v1

    .line 49
    :cond_2
    invoke-static {}, Lcom/youdao/localtransengine/TransEngine;->a()Lcom/youdao/localtransengine/TransEngine;

    move-result-object v2

    invoke-virtual {v2, v0, p0, p1}, Lcom/youdao/localtransengine/TransEngine;->a(Landroid/content/Context;Ljava/lang/String;Lcom/youdao/localtransengine/LanguageConvert;)Ljava/lang/String;

    move-result-object v0

    .line 50
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    return-object v1

    .line 53
    :cond_3
    invoke-static {}, Lcom/youdao/sdk/ydofflinetranslate/other/g;->b()V

    .line 54
    invoke-static {p0, v0, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/j;->a(Ljava/lang/String;Ljava/lang/String;Lcom/youdao/localtransengine/LanguageConvert;)Lcom/youdao/sdk/ydtranslate/Translate;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ljava/lang/String;)V
    .locals 0

    .line 24
    invoke-static {p0}, Lcom/youdao/localtransengine/TransEngine;->a(Ljava/lang/String;)V

    return-void
.end method

.method public static a()Z
    .locals 1

    .line 27
    invoke-static {}, Lcom/youdao/localtransengine/TransEngine;->a()Lcom/youdao/localtransengine/TransEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/youdao/localtransengine/TransEngine;->b()Z

    move-result v0

    return v0
.end method

.method public static b()V
    .locals 1

    .line 58
    invoke-static {}, Lcom/youdao/localtransengine/TransEngine;->a()Lcom/youdao/localtransengine/TransEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/youdao/localtransengine/TransEngine;->c()V

    return-void
.end method
