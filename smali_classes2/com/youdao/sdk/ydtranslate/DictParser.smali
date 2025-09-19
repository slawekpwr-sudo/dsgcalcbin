.class public Lcom/youdao/sdk/ydtranslate/DictParser;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final FILE_CORRUPTED:I = -0x2

.field private static final OPEN_FAILED:I = -0x1

.field private static final OPEN_SUCCEEDED:I = 0x0

.field private static mDictFileOpenStatus:I = -0x1

.field private static offLineDataFilePath:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 58
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/Youdao/localdict/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/youdao/sdk/ydtranslate/DictParser;->offLineDataFilePath:Ljava/lang/String;

    const-string v0, "dict-parser"

    .line 62
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native check(Landroid/content/Context;)Z
.end method

.method public static init(Z)Z
    .locals 3

    .line 97
    sget v0, Lcom/youdao/sdk/ydtranslate/DictParser;->mDictFileOpenStatus:I

    if-eqz v0, :cond_1

    .line 98
    const-class v0, Lcom/youdao/sdk/ydtranslate/DictParser;

    monitor-enter v0

    .line 99
    :try_start_0
    sget v1, Lcom/youdao/sdk/ydtranslate/DictParser;->mDictFileOpenStatus:I

    if-eqz v1, :cond_0

    .line 100
    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Lcom/youdao/sdk/ydtranslate/DictParser;->offLineDataFilePath:Ljava/lang/String;

    invoke-static {v1, v2, p0}, Lcom/youdao/sdk/ydtranslate/DictParser;->open(Landroid/content/Context;Ljava/lang/String;Z)I

    move-result p0

    sput p0, Lcom/youdao/sdk/ydtranslate/DictParser;->mDictFileOpenStatus:I

    .line 101
    sget p0, Lcom/youdao/sdk/ydtranslate/DictParser;->mDictFileOpenStatus:I

    if-eqz p0, :cond_0

    const-string p0, "English dict init fail, dict files not exist"

    .line 102
    invoke-static {p0}, Lcom/youdao/sdk/common/YouDaoLog;->d(Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 103
    monitor-exit v0

    return p0

    .line 106
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    const-string p0, "English dict init success"

    .line 108
    invoke-static {p0}, Lcom/youdao/sdk/common/YouDaoLog;->d(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method static isInited()Z
    .locals 4

    .line 85
    sget v0, Lcom/youdao/sdk/ydtranslate/DictParser;->mDictFileOpenStatus:I

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 89
    :cond_0
    new-instance v0, Ljava/io/File;

    sget-object v2, Lcom/youdao/sdk/ydtranslate/DictParser;->offLineDataFilePath:Ljava/lang/String;

    const-string v3, "yddict.idx"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public static lookUp(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Lcom/youdao/dict/parser/YDLocalDictEntity;
    .locals 2

    const-string p1, "EngWordTranslator"

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    if-nez p2, :cond_0

    goto :goto_0

    .line 215
    :cond_0
    invoke-static {}, Lcom/youdao/sdk/app/Auth;->isOfflineAuth()Z

    move-result v1

    if-nez v1, :cond_1

    const-string p0, "This app is not authorized"

    .line 216
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 220
    :cond_1
    sget p1, Lcom/youdao/sdk/ydtranslate/DictParser;->mDictFileOpenStatus:I

    if-eqz p1, :cond_2

    return-object v0

    :cond_2
    const/4 p1, 0x2

    .line 230
    invoke-static {p0, p2, p1, p3}, Lcom/youdao/sdk/ydtranslate/DictParser;->lookUp(Landroid/content/Context;Ljava/lang/String;IZ)Ljava/util/ArrayList;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 231
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_4

    .line 232
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/youdao/sdk/ydtranslate/SYDDictResult;

    .line 233
    invoke-virtual {p1}, Lcom/youdao/sdk/ydtranslate/SYDDictResult;->getStrWord()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 234
    invoke-static {p1}, Lcom/youdao/sdk/ydtranslate/DictParser;->parseFromRaw(Lcom/youdao/sdk/ydtranslate/SYDDictResult;)Lcom/youdao/dict/parser/YDLocalDictEntity;

    move-result-object p0

    return-object p0

    :cond_4
    return-object v0

    :cond_5
    :goto_0
    const-string p0, "This application may be not init or word null,please use YouDaoApplication init"

    .line 210
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method public static lookUp(Ljava/lang/String;Z)Lcom/youdao/dict/parser/YDLocalDictEntity;
    .locals 2

    .line 191
    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/youdao/sdk/ydtranslate/DictParser;->offLineDataFilePath:Ljava/lang/String;

    invoke-static {v0, v1, p0, p1}, Lcom/youdao/sdk/ydtranslate/DictParser;->lookUp(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Lcom/youdao/dict/parser/YDLocalDictEntity;

    move-result-object p0

    return-object p0
.end method

.method private static native lookUp(Landroid/content/Context;Ljava/lang/String;IZ)Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "IZ)",
            "Ljava/util/ArrayList<",
            "Lcom/youdao/sdk/ydtranslate/SYDDictResult;",
            ">;"
        }
    .end annotation
.end method

.method private static open(Landroid/content/Context;Ljava/lang/String;Z)I
    .locals 3

    .line 120
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    if-nez p2, :cond_0

    .line 121
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/Youdao/localdict/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_0
    const-string v0, "yddict.idx"

    if-nez p2, :cond_2

    .line 127
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/localdict.datx"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 128
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    .line 131
    :try_start_0
    invoke-static {v1, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/k;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "unzip fialed"

    .line 133
    invoke-static {v1, v0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 136
    :cond_1
    :goto_0
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 138
    :cond_2
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 139
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/yddict.idx"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_3
    :goto_1
    const/4 v1, 0x0

    if-eqz p2, :cond_4

    .line 146
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    .line 148
    :cond_4
    invoke-static {v1, v0, p1, p2}, Lcom/youdao/sdk/ydtranslate/DictParser;->open(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;Z)I

    move-result p0

    return p0
.end method

.method private static native open(Landroid/content/res/AssetManager;Ljava/lang/String;Ljava/lang/String;Z)I
.end method

.method private static parseFromRaw(Lcom/youdao/sdk/ydtranslate/SYDDictResult;)Lcom/youdao/dict/parser/YDLocalDictEntity;
    .locals 10

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 258
    :cond_0
    new-instance v1, Lcom/youdao/dict/parser/YDLocalDictEntity;

    invoke-direct {v1}, Lcom/youdao/dict/parser/YDLocalDictEntity;-><init>()V

    .line 259
    invoke-virtual {p0}, Lcom/youdao/sdk/ydtranslate/SYDDictResult;->getStrWord()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->word:Ljava/lang/String;

    .line 260
    invoke-virtual {p0}, Lcom/youdao/sdk/ydtranslate/SYDDictResult;->getStrInterp()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    :cond_1
    const-string v2, "/"

    .line 264
    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 265
    iget-object v3, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->word:Ljava/lang/String;

    invoke-static {v3}, Lcom/youdao/sdk/ydofflinetranslate/other/k;->a(Ljava/lang/String;)Z

    move-result v3

    const-string v4, ""

    const/4 v5, 0x2

    const/4 v6, 0x3

    const/4 v7, 0x1

    if-eqz v3, :cond_6

    .line 266
    array-length v3, p0

    if-ge v3, v6, :cond_2

    return-object v0

    .line 269
    :cond_2
    aget-object v3, p0, v7

    .line 271
    :goto_0
    array-length v6, p0

    if-ge v5, v6, :cond_4

    .line 272
    array-length v6, p0

    sub-int/2addr v6, v7

    if-ne v5, v6, :cond_3

    .line 273
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, p0, v5

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    .line 275
    :cond_3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, p0, v5

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 278
    :cond_4
    invoke-static {v1, v4}, Lcom/youdao/sdk/ydtranslate/DictParser;->parseSubTask(Lcom/youdao/dict/parser/YDLocalDictEntity;Ljava/lang/String;)V

    .line 279
    iget-object p0, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->translations:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-nez p0, :cond_5

    return-object v0

    .line 282
    :cond_5
    iput-object v3, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->phonetic:Ljava/lang/String;

    goto :goto_4

    .line 284
    :cond_6
    array-length v3, p0

    const/4 v8, 0x4

    if-lt v3, v8, :cond_b

    const/4 v3, 0x0

    aget-object v8, p0, v3

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_b

    aget-object v8, p0, v3

    .line 285
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-eq v8, v6, :cond_7

    goto :goto_5

    .line 288
    :cond_7
    aget-object v3, p0, v3

    invoke-virtual {v3, v7, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 289
    aget-object v8, p0, v7

    .line 290
    aget-object v5, p0, v5

    .line 292
    :goto_2
    array-length v9, p0

    if-ge v6, v9, :cond_9

    .line 293
    array-length v9, p0

    sub-int/2addr v9, v7

    if-ne v6, v9, :cond_8

    .line 294
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, p0, v6

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_3

    .line 296
    :cond_8
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, p0, v6

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 299
    :cond_9
    invoke-static {v1, v4}, Lcom/youdao/sdk/ydtranslate/DictParser;->parseSubTask(Lcom/youdao/dict/parser/YDLocalDictEntity;Ljava/lang/String;)V

    .line 300
    iget-object p0, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->translations:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-nez p0, :cond_a

    return-object v0

    .line 303
    :cond_a
    iput-object v3, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->phoneticType:Ljava/lang/String;

    .line 304
    iput-object v5, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->phonetic:Ljava/lang/String;

    .line 305
    iput-object v8, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->phoneticUK:Ljava/lang/String;

    .line 306
    iput-object v5, v1, Lcom/youdao/dict/parser/YDLocalDictEntity;->phoneticUS:Ljava/lang/String;

    :goto_4
    return-object v1

    :cond_b
    :goto_5
    return-object v0
.end method

.method private static parseSubTask(Lcom/youdao/dict/parser/YDLocalDictEntity;Ljava/lang/String;)V
    .locals 9

    .line 314
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/4 v2, 0x0

    const/16 v3, 0x5d

    if-ne v0, v3, :cond_0

    const/16 v0, 0x5b

    .line 315
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/lit8 v3, v0, 0x1

    .line 316
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v1

    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 317
    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 318
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 319
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->studyType:I

    :cond_0
    const-string v0, "\\$#@"

    .line 324
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 326
    array-length v3, p1

    if-le v3, v1, :cond_1

    .line 327
    aget-object v0, p1, v1

    .line 329
    :cond_1
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v4, "\\\\n"

    if-nez v3, :cond_3

    .line 330
    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 331
    array-length v3, v0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v3, :cond_3

    aget-object v6, v0, v5

    const-string v7, ":"

    .line 332
    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 333
    array-length v7, v6

    const/4 v8, 0x2

    if-ne v7, v8, :cond_2

    .line 335
    :try_start_0
    new-instance v7, Lcom/youdao/dict/parser/YDLocalDictEntity$a;

    aget-object v8, v6, v2

    .line 336
    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    aget-object v6, v6, v1

    invoke-direct {v7, v8, v6}, Lcom/youdao/dict/parser/YDLocalDictEntity$a;-><init>(ILjava/lang/String;)V

    .line 338
    iget-object v6, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->wordForms:Ljava/util/ArrayList;

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 343
    :cond_3
    array-length v0, p1

    if-lez v0, :cond_4

    .line 344
    aget-object p1, p1, v2

    invoke-virtual {p1, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 345
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 346
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    array-length p1, p1

    .line 347
    invoke-interface {v2, v1, p1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p1

    .line 346
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 349
    iput-object v0, p0, Lcom/youdao/dict/parser/YDLocalDictEntity;->translations:Ljava/util/ArrayList;

    :cond_4
    return-void
.end method

.method static setAbsoultDataFile(Ljava/lang/String;)V
    .locals 1

    .line 78
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 81
    :cond_0
    sput-object p0, Lcom/youdao/sdk/ydtranslate/DictParser;->offLineDataFilePath:Ljava/lang/String;

    return-void
.end method

.method static setDataFile(Ljava/lang/String;Z)V
    .locals 1

    .line 66
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    .line 70
    new-instance p1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    .line 71
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/youdao/sdk/ydtranslate/DictParser;->offLineDataFilePath:Ljava/lang/String;

    goto :goto_0

    .line 74
    :cond_1
    sput-object p0, Lcom/youdao/sdk/ydtranslate/DictParser;->offLineDataFilePath:Ljava/lang/String;

    :goto_0
    return-void
.end method
