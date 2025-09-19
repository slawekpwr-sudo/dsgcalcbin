.class public Lcom/youdao/sdk/ydofflinetranslate/other/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Z

.field final synthetic b:Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;

.field final synthetic c:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;


# direct methods
.method public constructor <init>(Lcom/youdao/sdk/ydtranslate/EnWordTranslator;ZLcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/h;->c:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    iput-boolean p2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/h;->a:Z

    iput-object p3, p0, Lcom/youdao/sdk/ydofflinetranslate/other/h;->b:Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 100
    iget-boolean v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/h;->a:Z

    const-string v1, "init success"

    const-string v2, ""

    const-string v3, "/"

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v0, :cond_5

    .line 101
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/h;->c:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    invoke-static {v0}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$000(Lcom/youdao/sdk/ydtranslate/EnWordTranslator;)Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    .line 102
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/h;->c:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$002(Lcom/youdao/sdk/ydtranslate/EnWordTranslator;Landroid/content/Context;)Landroid/content/Context;

    .line 105
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/h;->c:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    invoke-static {v0}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$000(Lcom/youdao/sdk/ydtranslate/EnWordTranslator;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    iget-object v6, p0, Lcom/youdao/sdk/ydofflinetranslate/other/h;->c:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    invoke-static {v6}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$100(Lcom/youdao/sdk/ydtranslate/EnWordTranslator;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 106
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const/4 v6, 0x0

    .line 107
    :goto_0
    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$200()[Ljava/lang/String;

    move-result-object v7

    array-length v7, v7

    if-ge v6, v7, :cond_3

    .line 109
    iget-object v7, p0, Lcom/youdao/sdk/ydofflinetranslate/other/h;->c:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    invoke-static {v7}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$100(Lcom/youdao/sdk/ydtranslate/EnWordTranslator;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_1

    .line 110
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, p0, Lcom/youdao/sdk/ydofflinetranslate/other/h;->c:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    invoke-static {v8}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$100(Lcom/youdao/sdk/ydtranslate/EnWordTranslator;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$200()[Ljava/lang/String;

    move-result-object v8

    aget-object v8, v8, v6

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    .line 112
    :cond_1
    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$200()[Ljava/lang/String;

    move-result-object v7

    aget-object v7, v7, v6

    .line 114
    :goto_1
    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$200()[Ljava/lang/String;

    move-result-object v8

    aget-object v8, v8, v6

    invoke-interface {v0, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 115
    new-instance v8, Lcom/youdao/sdk/ydofflinetranslate/other/c;

    iget-object v9, p0, Lcom/youdao/sdk/ydofflinetranslate/other/h;->c:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    invoke-static {v9}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$000(Lcom/youdao/sdk/ydtranslate/EnWordTranslator;)Landroid/content/Context;

    move-result-object v9

    iget-object v10, p0, Lcom/youdao/sdk/ydofflinetranslate/other/h;->c:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    invoke-static {v10}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$300(Lcom/youdao/sdk/ydtranslate/EnWordTranslator;)Z

    move-result v10

    invoke-direct {v8, v7, v2, v9, v10}, Lcom/youdao/sdk/ydofflinetranslate/other/c;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Z)V

    .line 116
    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$500()Ljava/util/Map;

    move-result-object v7

    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$400()[Ljava/lang/String;

    move-result-object v9

    aget-object v9, v9, v6

    invoke-interface {v7, v9, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$600()[Ljava/lang/String;

    move-result-object v8

    aget-object v8, v8, v6

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/youdao/sdk/common/YouDaoLog;->d(Ljava/lang/String;)V

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 120
    :cond_3
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/h;->c:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    invoke-static {v0}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$000(Lcom/youdao/sdk/ydtranslate/EnWordTranslator;)Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_4

    goto :goto_2

    :cond_4
    const/4 v4, 0x0

    :goto_2
    invoke-static {v4}, Lcom/youdao/sdk/ydtranslate/DictParser;->init(Z)Z

    .line 121
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/h;->b:Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;

    invoke-interface {v0}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;->success()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_5

    :catch_0
    move-exception v0

    const-string v1, "error occurred"

    .line 123
    invoke-static {v1, v0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 124
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/h;->b:Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;

    sget-object v1, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->UN_SPECIFIC_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {v0, v1}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;->fail(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;)V

    goto :goto_5

    :cond_5
    const/4 v0, 0x0

    .line 127
    :goto_3
    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$200()[Ljava/lang/String;

    move-result-object v6

    array-length v6, v6

    if-ge v0, v6, :cond_7

    .line 128
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/youdao/sdk/ydofflinetranslate/other/h;->c:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    invoke-static {v7}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$100(Lcom/youdao/sdk/ydtranslate/EnWordTranslator;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$200()[Ljava/lang/String;

    move-result-object v7

    aget-object v7, v7, v0

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 129
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 130
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_6

    .line 131
    new-instance v7, Lcom/youdao/sdk/ydofflinetranslate/other/c;

    invoke-direct {v7, v6, v2}, Lcom/youdao/sdk/ydofflinetranslate/other/c;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$500()Ljava/util/Map;

    move-result-object v6

    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$400()[Ljava/lang/String;

    move-result-object v8

    aget-object v8, v8, v0

    invoke-interface {v6, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$600()[Ljava/lang/String;

    move-result-object v7

    aget-object v7, v7, v0

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/youdao/sdk/common/YouDaoLog;->d(Ljava/lang/String;)V

    :cond_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 136
    :cond_7
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/h;->c:Lcom/youdao/sdk/ydtranslate/EnWordTranslator;

    invoke-static {v0}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->access$000(Lcom/youdao/sdk/ydtranslate/EnWordTranslator;)Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_8

    goto :goto_4

    :cond_8
    const/4 v4, 0x0

    :goto_4
    invoke-static {v4}, Lcom/youdao/sdk/ydtranslate/DictParser;->init(Z)Z

    .line 137
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/h;->b:Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;

    invoke-interface {v0}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;->success()V

    :goto_5
    return-void
.end method
