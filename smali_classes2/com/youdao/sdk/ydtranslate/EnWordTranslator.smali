.class public Lcom/youdao/sdk/ydtranslate/EnWordTranslator;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;
    }
.end annotation


# static fields
.field private static dats:[Ljava/lang/String;

.field private static lanPaserMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/youdao/sdk/ydofflinetranslate/other/c;",
            ">;"
        }
    .end annotation
.end field

.field private static lans:[Ljava/lang/String;

.field private static tips:[Ljava/lang/String;


# instance fields
.field private context:Landroid/content/Context;

.field private dictFilePath:Ljava/lang/String;

.field private updateDict:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 31
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->lanPaserMap:Ljava/util/Map;

    const-string v0, "zhja.dat"

    const-string v1, "jazh.dat"

    const-string v2, "zhko.dat"

    const-string v3, "kozh.dat"

    .line 39
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->dats:[Ljava/lang/String;

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    .line 40
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    .line 41
    invoke-virtual {v2}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/youdao/sdk/app/Language;->JAPANESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v3}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    aput-object v1, v0, v3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/youdao/sdk/app/Language;->JAPANESE:Lcom/youdao/sdk/app/Language;

    .line 42
    invoke-virtual {v3}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v3}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    .line 43
    invoke-virtual {v3}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/youdao/sdk/app/Language;->KOREAN:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v3}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    aput-object v1, v0, v3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/youdao/sdk/app/Language;->KOREAN:Lcom/youdao/sdk/app/Language;

    .line 44
    invoke-virtual {v3}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v2}, Lcom/youdao/sdk/app/Language;->getCode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sput-object v0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->lans:[Ljava/lang/String;

    const-string v0, "jazh dict "

    const-string v1, "zhja dict "

    const-string v2, "zhko dict "

    const-string v3, "kozh dict "

    .line 47
    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->tips:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 50
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/Youdao/localdict/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->dictFilePath:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 50
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/Youdao/localdict/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->dictFilePath:Ljava/lang/String;

    .line 64
    iput-object p1, p0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->context:Landroid/content/Context;

    const/4 p1, 0x1

    .line 65
    invoke-static {p2, p1}, Lcom/youdao/sdk/ydtranslate/DictParser;->setDataFile(Ljava/lang/String;Z)V

    .line 66
    invoke-direct {p0, p2}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->initOfflineLib(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 50
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/Youdao/localdict/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->dictFilePath:Ljava/lang/String;

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 71
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 70
    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->initOfflineLib(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 72
    invoke-static {p1, v0}, Lcom/youdao/sdk/ydtranslate/DictParser;->setDataFile(Ljava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 1

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 50
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/Youdao/localdict/"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->dictFilePath:Ljava/lang/String;

    .line 76
    invoke-direct {p0, p1}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->initOfflineLib(Ljava/lang/String;)V

    .line 77
    invoke-static {p1}, Lcom/youdao/sdk/ydtranslate/DictParser;->setAbsoultDataFile(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic access$000(Lcom/youdao/sdk/ydtranslate/EnWordTranslator;)Landroid/content/Context;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static synthetic access$002(Lcom/youdao/sdk/ydtranslate/EnWordTranslator;Landroid/content/Context;)Landroid/content/Context;
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->context:Landroid/content/Context;

    return-object p1
.end method

.method public static synthetic access$100(Lcom/youdao/sdk/ydtranslate/EnWordTranslator;)Ljava/lang/String;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->dictFilePath:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic access$200()[Ljava/lang/String;
    .locals 1

    .line 30
    sget-object v0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->dats:[Ljava/lang/String;

    return-object v0
.end method

.method public static synthetic access$300(Lcom/youdao/sdk/ydtranslate/EnWordTranslator;)Z
    .locals 0

    .line 30
    iget-boolean p0, p0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->updateDict:Z

    return p0
.end method

.method public static synthetic access$400()[Ljava/lang/String;
    .locals 1

    .line 30
    sget-object v0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->lans:[Ljava/lang/String;

    return-object v0
.end method

.method public static synthetic access$500()Ljava/util/Map;
    .locals 1

    .line 30
    sget-object v0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->lanPaserMap:Ljava/util/Map;

    return-object v0
.end method

.method public static synthetic access$600()[Ljava/lang/String;
    .locals 1

    .line 30
    sget-object v0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->tips:[Ljava/lang/String;

    return-object v0
.end method

.method private initOfflineLib(Ljava/lang/String;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->dictFilePath:Ljava/lang/String;

    .line 90
    invoke-static {p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;)V

    return-void
.end method

.method public static isInited()Z
    .locals 1

    .line 85
    invoke-static {}, Lcom/youdao/sdk/ydtranslate/DictParser;->isInited()Z

    move-result v0

    return v0
.end method

.method private lookupSimple(Ljava/lang/String;Lcom/youdao/sdk/ydtranslate/TranslateParameters;)Lcom/youdao/sdk/ydtranslate/Translate;
    .locals 5

    .line 301
    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v0

    sget-object v1, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    const/4 v2, 0x0

    if-eq v0, v1, :cond_2

    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v0

    sget-object v1, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 311
    :cond_0
    sget-object v0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->lanPaserMap:Ljava/util/Map;

    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTranslateType()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/youdao/sdk/ydofflinetranslate/other/c;

    if-nez v0, :cond_1

    .line 313
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Please init "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " first"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    return-object v2

    .line 316
    :cond_1
    invoke-virtual {v0, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/c;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 317
    invoke-static {v0, p1}, Lcom/youdao/dict/parser/YDLocalDictEntity;->parseFromJSON(Ljava/lang/String;Ljava/lang/String;)Lcom/youdao/dict/parser/YDLocalDictEntity;

    move-result-object v0

    goto :goto_2

    .line 302
    :cond_2
    :goto_0
    invoke-static {}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->isInited()Z

    move-result v0

    if-nez v0, :cond_3

    const-string p1, "Please init English dict first"

    .line 303
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    return-object v2

    :cond_3
    const-string v0, "English dict is ready"

    .line 306
    invoke-static {v0}, Lcom/youdao/sdk/common/YouDaoLog;->d(Ljava/lang/String;)V

    const-string v0, "start lookup in English dict"

    .line 308
    invoke-static {v0}, Lcom/youdao/sdk/common/YouDaoLog;->d(Ljava/lang/String;)V

    .line 309
    iget-object v0, p0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->context:Landroid/content/Context;

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    :goto_1
    invoke-static {p1, v0}, Lcom/youdao/sdk/ydtranslate/DictParser;->lookUp(Ljava/lang/String;Z)Lcom/youdao/dict/parser/YDLocalDictEntity;

    move-result-object v0

    :goto_2
    const-string v1, "querysdk_lookup"

    if-eqz v0, :cond_6

    .line 319
    iget-object v3, v0, Lcom/youdao/dict/parser/YDLocalDictEntity;->translations:Ljava/util/ArrayList;

    if-eqz v3, :cond_6

    iget-object v3, v0, Lcom/youdao/dict/parser/YDLocalDictEntity;->translations:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-nez v3, :cond_5

    goto :goto_3

    .line 324
    :cond_5
    iget-object p1, v0, Lcom/youdao/dict/parser/YDLocalDictEntity;->word:Ljava/lang/String;

    .line 325
    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v2

    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v3

    const-string v4, "successed"

    .line 324
    invoke-static {v1, p1, v4, v2, v3}, Lcom/youdao/sdk/app/Stats;->doOtherStatistics(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)V

    .line 326
    invoke-static {v0, p2}, Lcom/youdao/sdk/ydofflinetranslate/other/j;->a(Lcom/youdao/dict/parser/YDLocalDictEntity;Lcom/youdao/sdk/ydtranslate/TranslateParameters;)Lcom/youdao/sdk/ydtranslate/Translate;

    move-result-object p1

    return-object p1

    .line 320
    :cond_6
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "the word "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " is not exist"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    .line 321
    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v0

    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object p2

    const-string v3, "failed"

    invoke-static {v1, p1, v3, v0, p2}, Lcom/youdao/sdk/app/Stats;->doOtherStatistics(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)V

    return-object v2
.end method


# virtual methods
.method public declared-synchronized init(Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;Ljava/lang/String;Lcom/youdao/sdk/ydtranslate/WordConvert;Z)V
    .locals 8

    monitor-enter p0

    .line 147
    :try_start_0
    iput-object p2, p0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->dictFilePath:Ljava/lang/String;

    .line 148
    sget-object v0, Lcom/youdao/sdk/ydtranslate/WordConvert;->EN2CH:Lcom/youdao/sdk/ydtranslate/WordConvert;

    if-ne p3, v0, :cond_0

    .line 149
    invoke-direct {p0, p2}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->initOfflineLib(Ljava/lang/String;)V

    .line 150
    invoke-static {p2}, Lcom/youdao/sdk/ydtranslate/DictParser;->setAbsoultDataFile(Ljava/lang/String;)V

    .line 152
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v7, Lcom/youdao/sdk/ydofflinetranslate/other/i;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p3

    move v4, p4

    move-object v5, p2

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/youdao/sdk/ydofflinetranslate/other/i;-><init>(Lcom/youdao/sdk/ydtranslate/EnWordTranslator;Lcom/youdao/sdk/ydtranslate/WordConvert;ZLjava/lang/String;Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;)V

    invoke-direct {v0, v7}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 199
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 200
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public init(Lcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;Z)V
    .locals 2

    .line 97
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/youdao/sdk/ydofflinetranslate/other/h;

    invoke-direct {v1, p0, p2, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/h;-><init>(Lcom/youdao/sdk/ydtranslate/EnWordTranslator;ZLcom/youdao/sdk/ydtranslate/EnWordTranslator$EnWordInitListener;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 140
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method lookupNative(Ljava/lang/String;Lcom/youdao/sdk/ydtranslate/TranslateParameters;)Lcom/youdao/sdk/ydtranslate/Translate;
    .locals 4

    .line 260
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string p1, "input is null"

    .line 261
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    return-object v1

    .line 264
    :cond_0
    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v0

    sget-object v2, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0, v2}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v0

    sget-object v2, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0, v2}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-object v1

    .line 267
    :cond_1
    invoke-static {}, Lcom/youdao/sdk/app/Auth;->isOfflineAuth()Z

    move-result v0

    if-nez v0, :cond_2

    return-object v1

    .line 273
    :cond_2
    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->lookupSimple(Ljava/lang/String;Lcom/youdao/sdk/ydtranslate/TranslateParameters;)Lcom/youdao/sdk/ydtranslate/Translate;

    move-result-object v1

    if-nez v1, :cond_4

    .line 275
    invoke-static {}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->c()Lcom/youdao/sdk/ydofflinetranslate/other/f;

    move-result-object v0

    .line 276
    invoke-virtual {v0, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->b(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 277
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_4

    .line 278
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 279
    invoke-direct {p0, v2, p2}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->lookupSimple(Ljava/lang/String;Lcom/youdao/sdk/ydtranslate/TranslateParameters;)Lcom/youdao/sdk/ydtranslate/Translate;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v2, :cond_3

    return-object v2

    :catch_0
    move-exception v0

    const-string v2, "word translate unspecified error occured"

    .line 287
    invoke-static {v2, v0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 288
    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v0

    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object p2

    const-string v2, "querysdk_lookup"

    const-string v3, "failed"

    invoke-static {v2, p1, v3, v0, p2}, Lcom/youdao/sdk/app/Stats;->doOtherStatistics(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)V

    :cond_4
    if-nez v1, :cond_5

    const-string p1, "find no word"

    .line 291
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->w(Ljava/lang/String;)V

    :cond_5
    return-object v1
.end method

.method public lookupNative(Ljava/lang/String;Lcom/youdao/sdk/ydtranslate/TranslateParameters;Ljava/lang/String;Lcom/youdao/sdk/ydtranslate/TranslateListener;)V
    .locals 3

    .line 208
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 209
    sget-object p1, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INPUT_PARAM_ILLEGAL:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {p4, p1, p3}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V

    const-string p1, "input is null"

    .line 210
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    return-void

    .line 213
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x1388

    if-le v0, v1, :cond_1

    const-string p1, "more than the maximum characters of queries."

    .line 214
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    .line 215
    sget-object p1, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->TRANS_MAX_QUERY_LENGTH_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {p4, p1, p3}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V

    return-void

    .line 219
    :cond_1
    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v0

    sget-object v1, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0, v1}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v0

    sget-object v1, Lcom/youdao/sdk/app/Language;->CHINESE:Lcom/youdao/sdk/app/Language;

    invoke-virtual {v0, v1}, Lcom/youdao/sdk/app/Language;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 220
    sget-object p1, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INPUT_PARAM_ILLEGAL_NOT_SPPORT_LANG:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {p4, p1, p3}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V

    const-string p1, "from or to must be one Chinese"

    .line 221
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    return-void

    .line 224
    :cond_2
    invoke-static {}, Lcom/youdao/sdk/app/Auth;->isOfflineAuth()Z

    move-result v0

    if-nez v0, :cond_3

    const-string p1, "This application may be not init or authorized,please use YouDaoApplication init"

    .line 227
    invoke-static {p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;)V

    .line 228
    sget-object p1, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->INPUT_PARAM_ILLEGAL_KEY_INVALID:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {p4, p1, p3}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V

    return-void

    .line 233
    :cond_3
    :try_start_0
    invoke-direct {p0, p1, p2}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->lookupSimple(Ljava/lang/String;Lcom/youdao/sdk/ydtranslate/TranslateParameters;)Lcom/youdao/sdk/ydtranslate/Translate;

    move-result-object v0

    if-nez v0, :cond_5

    .line 234
    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v1

    sget-object v2, Lcom/youdao/sdk/app/Language;->ENGLISH:Lcom/youdao/sdk/app/Language;

    if-ne v1, v2, :cond_5

    .line 235
    invoke-static {}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->c()Lcom/youdao/sdk/ydofflinetranslate/other/f;

    move-result-object v1

    .line 236
    invoke-virtual {v1, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->b(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 237
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_5

    .line 238
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 239
    invoke-direct {p0, v2, p2}, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->lookupSimple(Ljava/lang/String;Lcom/youdao/sdk/ydtranslate/TranslateParameters;)Lcom/youdao/sdk/ydtranslate/Translate;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 241
    invoke-interface {p4, v2, p1, p3}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onResult(Lcom/youdao/sdk/ydtranslate/Translate;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    if-nez v0, :cond_6

    const-string v0, "find no word"

    .line 247
    invoke-static {v0}, Lcom/youdao/sdk/common/YouDaoLog;->w(Ljava/lang/String;)V

    .line 248
    sget-object v0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->UN_SPECIFIC_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {p4, v0, p3}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V

    return-void

    .line 251
    :cond_6
    invoke-interface {p4, v0, p1, p3}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onResult(Lcom/youdao/sdk/ydtranslate/Translate;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    const-string v1, "word translate unspecified error occured"

    .line 253
    invoke-static {v1, v0}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 254
    sget-object v0, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->UN_SPECIFIC_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {p4, v0, p3}, Lcom/youdao/sdk/ydtranslate/TranslateListener;->onError(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;Ljava/lang/String;)V

    .line 255
    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object p3

    invoke-virtual {p2}, Lcom/youdao/sdk/ydtranslate/TranslateParameters;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object p2

    const-string p4, "querysdk_lookup"

    const-string v0, "failed"

    invoke-static {p4, p1, v0, p3, p2}, Lcom/youdao/sdk/app/Stats;->doOtherStatistics(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)V

    :goto_1
    return-void
.end method

.method public setUpdateDict(Z)V
    .locals 0

    .line 34
    iput-boolean p1, p0, Lcom/youdao/sdk/ydtranslate/EnWordTranslator;->updateDict:Z

    return-void
.end method
