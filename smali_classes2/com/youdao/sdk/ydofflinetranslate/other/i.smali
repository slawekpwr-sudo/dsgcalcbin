.class public Lcom/youdao/sdk/ydofflinetranslate/other/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/youdao/sdk/ydtranslate/WordConvert;

.field final synthetic b:Z

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;

.field final synthetic e:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;


# direct methods
.method public constructor <init>(Lcom/youdao/sdk/ydtranslate/EnWordTranslator;Lcom/youdao/sdk/ydtranslate/WordConvert;ZLjava/lang/String;Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;)V
    .locals 0

    .line 152
    iput-object p1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/i;->e:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    iput-object p2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/i;->a:Lcom/youdao/sdk/ydtranslate/WordConvert;

    iput-boolean p3, p0, Lcom/youdao/sdk/ydofflinetranslate/other/i;->b:Z

    iput-object p4, p0, Lcom/youdao/sdk/ydofflinetranslate/other/i;->c:Ljava/lang/String;

    iput-object p5, p0, Lcom/youdao/sdk/ydofflinetranslate/other/i;->d:Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 155
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/i;->a:Lcom/youdao/sdk/ydtranslate/WordConvert;

    sget-object v1, Lcom/youdao/sdk/ydtranslate/WordConvert;->EN2CH:Lcom/youdao/sdk/ydtranslate/WordConvert;

    if-ne v0, v1, :cond_1

    .line 156
    iget-boolean v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/i;->b:Z

    if-eqz v0, :cond_0

    .line 157
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/i;->e:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$002(Lcom/youdao/sdk/ydtranslate/EnWordTranslator;Landroid/content/Context;)Landroid/content/Context;

    .line 159
    :cond_0
    iget-boolean v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/i;->b:Z

    invoke-static {v0}, Lcom/youdao/sdk/ydtranslate/DictParser;->init(Z)Z

    return-void

    .line 162
    :cond_1
    iget-boolean v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/i;->b:Z

    const-string v1, "init success"

    const-string v2, ""

    const-string v3, "/"

    const/4 v4, 0x0

    if-eqz v0, :cond_4

    .line 164
    :try_start_0
    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    iget-object v5, p0, Lcom/youdao/sdk/ydofflinetranslate/other/i;->c:Ljava/lang/String;

    invoke-virtual {v0, v5}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 165
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 166
    :goto_0
    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$200()[Ljava/lang/String;

    move-result-object v5

    array-length v5, v5

    if-ge v4, v5, :cond_6

    .line 168
    iget-object v5, p0, Lcom/youdao/sdk/ydofflinetranslate/other/i;->e:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    invoke-static {v5}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$100(Lcom/youdao/sdk/ydtranslate/EnWordTranslator;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 169
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/youdao/sdk/ydofflinetranslate/other/i;->c:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$200()[Ljava/lang/String;

    move-result-object v6

    aget-object v6, v6, v4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    .line 171
    :cond_2
    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$200()[Ljava/lang/String;

    move-result-object v5

    aget-object v5, v5, v4

    .line 173
    :goto_1
    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$200()[Ljava/lang/String;

    move-result-object v6

    aget-object v6, v6, v4

    invoke-interface {v0, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    iget-object v6, p0, Lcom/youdao/sdk/ydofflinetranslate/other/i;->a:Lcom/youdao/sdk/ydtranslate/WordConvert;

    invoke-virtual {v6}, Lcom/youdao/sdk/ydtranslate/WordConvert;->getCode()Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$200()[Ljava/lang/String;

    move-result-object v7

    aget-object v7, v7, v4

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 174
    new-instance v0, Lcom/youdao/sdk/ydofflinetranslate/other/c;

    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    iget-object v6, p0, Lcom/youdao/sdk/ydofflinetranslate/other/i;->e:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    invoke-static {v6}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$300(Lcom/youdao/sdk/ydtranslate/EnWordTranslator;)Z

    move-result v6

    invoke-direct {v0, v5, v2, v3, v6}, Lcom/youdao/sdk/ydofflinetranslate/other/c;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Z)V

    .line 175
    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$500()Ljava/util/Map;

    move-result-object v2

    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$400()[Ljava/lang/String;

    move-result-object v3

    aget-object v3, v3, v4

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 176
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$600()[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v4

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/youdao/sdk/common/YouDaoLog;->d(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_3

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :catch_0
    move-exception v0

    const-string v1, "error occurred"

    .line 181
    invoke-static {v1, v0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 182
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/i;->d:Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;

    sget-object v1, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->UN_SPECIFIC_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {v0, v1}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;->fail(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;)V

    goto :goto_3

    .line 185
    :cond_4
    :goto_2
    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$200()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    if-ge v4, v0, :cond_6

    .line 186
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/youdao/sdk/ydofflinetranslate/other/i;->c:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$200()[Ljava/lang/String;

    move-result-object v5

    aget-object v5, v5, v4

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 187
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 188
    iget-object v6, p0, Lcom/youdao/sdk/ydofflinetranslate/other/i;->a:Lcom/youdao/sdk/ydtranslate/WordConvert;

    invoke-virtual {v6}, Lcom/youdao/sdk/ydtranslate/WordConvert;->getCode()Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$200()[Ljava/lang/String;

    move-result-object v7

    aget-object v7, v7, v4

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    .line 189
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_5

    if-eqz v6, :cond_5

    .line 190
    new-instance v3, Lcom/youdao/sdk/ydofflinetranslate/other/c;

    invoke-direct {v3, v0, v2}, Lcom/youdao/sdk/ydofflinetranslate/other/c;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 191
    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$500()Ljava/util/Map;

    move-result-object v0

    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$400()[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v4

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 192
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$600()[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v4

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/youdao/sdk/common/YouDaoLog;->d(Ljava/lang/String;)V

    goto :goto_3

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 197
    :cond_6
    :goto_3
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/i;->d:Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;

    invoke-interface {v0}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;->success()V

    return-void
.end method
