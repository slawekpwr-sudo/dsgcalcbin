.class public Lcom/yanhua/femv2/support/TranslateLanguage;
.super Ljava/lang/Object;
.source "TranslateLanguage.java"


# static fields
.field public static final DEF_FROM_LANG:Ljava/lang/String; = "\u81ea\u52a8"

.field private static final DEF_TIMEOUT:I = 0x1388

.field public static ErrorMsg:Ljava/lang/String; = ""

.field public static TransResult:Lcom/youdao/sdk/ydtranslate/Translate; = null

.field public static TransTimeout:I = 0x1388

.field private static isNotify:Z = false

.field public static languageList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final lockObject:[B


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    .line 20
    sput-object v0, Lcom/yanhua/femv2/support/TranslateLanguage;->lockObject:[B

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()[B
    .locals 1

    .line 19
    sget-object v0, Lcom/yanhua/femv2/support/TranslateLanguage;->lockObject:[B

    return-object v0
.end method

.method static synthetic access$102(Z)Z
    .locals 0

    .line 19
    sput-boolean p0, Lcom/yanhua/femv2/support/TranslateLanguage;->isNotify:Z

    return p0
.end method

.method private static getCurrentAppLang()Ljava/lang/String;
    .locals 2

    .line 144
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguageNO()I

    move-result v0

    const/4 v1, 0x1

    if-ne v1, v0, :cond_0

    const-string v0, "\u4e2d\u6587"

    goto :goto_0

    :cond_0
    const-string v0, "\u82f1\u6587"

    :goto_0
    return-object v0
.end method

.method public static getLangIndexFromLangName(Ljava/lang/String;)I
    .locals 3

    .line 64
    sget-object v0, Lcom/yanhua/femv2/support/TranslateLanguage;->languageList:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 66
    :goto_0
    sget-object v2, Lcom/yanhua/femv2/support/TranslateLanguage;->languageList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 67
    sget-object v2, Lcom/yanhua/femv2/support/TranslateLanguage;->languageList:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v1
.end method

.method public static getLanguageFromLangCode(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 55
    invoke-static {p0}, Lcom/youdao/sdk/app/Language;->getLanguage(Ljava/lang/String;)Lcom/youdao/sdk/app/Language;

    move-result-object p0

    invoke-virtual {p0}, Lcom/youdao/sdk/app/Language;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getLanguageList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 43
    sget-object v0, Lcom/yanhua/femv2/support/TranslateLanguage;->languageList:Ljava/util/List;

    return-object v0
.end method

.method public static getLanguageNameFromIndex(I)Ljava/lang/String;
    .locals 1

    .line 59
    sget-object v0, Lcom/yanhua/femv2/support/TranslateLanguage;->languageList:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/yanhua/femv2/support/TranslateLanguage;->languageList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-gt v0, p0, :cond_0

    goto :goto_0

    .line 61
    :cond_0
    sget-object v0, Lcom/yanhua/femv2/support/TranslateLanguage;->languageList:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getLocalLanguageFromLangName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 73
    sget-object v0, Lcom/yanhua/femv2/support/TranslateLanguage;->languageList:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 75
    :goto_0
    sget-object v2, Lcom/yanhua/femv2/support/TranslateLanguage;->languageList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 76
    sget-object v2, Lcom/yanhua/femv2/support/TranslateLanguage;->languageList:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 77
    sget-object p0, Lcom/yanhua/femv2/support/TranslateLanguage;->languageList:Ljava/util/List;

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-object v1
.end method

.method public static setLanguageList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 30
    sput-object p0, Lcom/yanhua/femv2/support/TranslateLanguage;->languageList:Ljava/util/List;

    return-void
.end method

.method public static setLanguageList([Ljava/lang/String;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    .line 35
    :cond_0
    sget-object v0, Lcom/yanhua/femv2/support/TranslateLanguage;->languageList:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 36
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 37
    :cond_1
    sget-object v0, Lcom/yanhua/femv2/support/TranslateLanguage;->languageList:Ljava/util/List;

    if-nez v0, :cond_2

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    sput-object v0, Lcom/yanhua/femv2/support/TranslateLanguage;->languageList:Ljava/util/List;

    :cond_2
    const/4 v0, 0x0

    .line 39
    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_3

    .line 40
    sget-object v1, Lcom/yanhua/femv2/support/TranslateLanguage;->languageList:Ljava/util/List;

    aget-object v2, p0, v0

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public static translate(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 46
    invoke-static {}, Lcom/yanhua/femv2/support/TranslateLanguage;->getCurrentAppLang()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/yanhua/femv2/support/TranslateLanguage;->translate(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static translate(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "\u81ea\u52a8"

    .line 49
    invoke-static {v0, p0, p1}, Lcom/yanhua/femv2/support/TranslateLanguage;->translate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static translate(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 52
    invoke-static {p0, p1, p2}, Lcom/yanhua/femv2/support/TranslateLanguage;->translate_p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static declared-synchronized translate_p(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-class v0, Lcom/yanhua/femv2/support/TranslateLanguage;

    monitor-enter v0

    .line 81
    :try_start_0
    invoke-static {p0}, Lcom/youdao/sdk/app/LanguageUtils;->getLangByName(Ljava/lang/String;)Lcom/youdao/sdk/app/Language;

    move-result-object p0

    .line 82
    invoke-static {p1}, Lcom/youdao/sdk/app/LanguageUtils;->getLangByName(Ljava/lang/String;)Lcom/youdao/sdk/app/Language;

    move-result-object p1

    .line 83
    new-instance v1, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;

    invoke-direct {v1}, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;-><init>()V

    .line 84
    invoke-virtual {v1, p0}, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->from(Lcom/youdao/sdk/app/Language;)Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->to(Lcom/youdao/sdk/app/Language;)Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/youdao/sdk/ydtranslate/TranslateParameters$Builder;->build()Lcom/youdao/sdk/ydtranslate/TranslateParameters;

    move-result-object p0

    .line 86
    invoke-static {p0}, Lcom/youdao/sdk/ydonlinetranslate/Translator;->getInstance(Lcom/youdao/sdk/ydtranslate/TranslateParameters;)Lcom/youdao/sdk/ydonlinetranslate/Translator;

    move-result-object p0

    const-string p1, "requestId"

    .line 87
    new-instance v1, Lcom/yanhua/femv2/support/TranslateLanguage$1;

    invoke-direct {v1}, Lcom/yanhua/femv2/support/TranslateLanguage$1;-><init>()V

    invoke-virtual {p0, p2, p1, v1}, Lcom/youdao/sdk/ydonlinetranslate/Translator;->lookup(Ljava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/ydtranslate/TranslateListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 p0, 0x0

    .line 125
    :try_start_1
    sput-boolean p0, Lcom/yanhua/femv2/support/TranslateLanguage;->isNotify:Z

    .line 126
    sget-object p1, Lcom/yanhua/femv2/support/TranslateLanguage;->lockObject:[B

    monitor-enter p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 127
    :try_start_2
    sget-object p2, Lcom/yanhua/femv2/support/TranslateLanguage;->lockObject:[B

    sget v1, Lcom/yanhua/femv2/support/TranslateLanguage;->TransTimeout:I

    int-to-long v1, v1

    invoke-virtual {p2, v1, v2}, Ljava/lang/Object;->wait(J)V

    .line 128
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 129
    :goto_0
    :try_start_3
    sget-boolean p1, Lcom/yanhua/femv2/support/TranslateLanguage;->isNotify:Z

    if-nez p1, :cond_0

    const-wide/16 p1, 0x64

    .line 130
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    .line 131
    :cond_0
    sget-object p1, Lcom/yanhua/femv2/support/TranslateLanguage;->TransResult:Lcom/youdao/sdk/ydtranslate/Translate;

    if-eqz p1, :cond_1

    .line 132
    sget-object p1, Lcom/yanhua/femv2/support/TranslateLanguage;->TransResult:Lcom/youdao/sdk/ydtranslate/Translate;

    invoke-virtual {p1}, Lcom/youdao/sdk/ydtranslate/Translate;->getTranslations()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    .line 128
    :try_start_4
    monitor-exit p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    throw p0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catch_0
    move-exception p0

    .line 134
    :try_start_6
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :cond_1
    const/4 p0, 0x0

    .line 136
    monitor-exit v0

    return-object p0

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method
