.class public Lcom/youdao/nmt/YoudaoNMT;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final NMT_CE_BASE:Ljava/lang/String;

.field public static final NMT_MODEL_PATH:Ljava/lang/String;

.field private static PATTERN_CN:Ljava/util/regex/Pattern; = null

.field public static final TAG:Ljava/lang/String; = "YoudaoNMT"

.field private static instance:Lcom/youdao/nmt/YoudaoNMT;

.field public static length:I

.field private static mOffLineDataFile:Ljava/lang/String;


# instance fields
.field private isInit:Z

.field mConvert:Lcom/youdao/localtransengine/LanguageConvert;

.field private mEngineOpened:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 29
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/ynmt/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/youdao/nmt/YoudaoNMT;->NMT_MODEL_PATH:Ljava/lang/String;

    .line 30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/youdao/nmt/YoudaoNMT;->NMT_MODEL_PATH:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "ce/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/youdao/nmt/YoudaoNMT;->NMT_CE_BASE:Ljava/lang/String;

    const-string v0, "([\\u4e00-\\u9fa5]+)"

    .line 31
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/youdao/nmt/YoudaoNMT;->PATTERN_CN:Ljava/util/regex/Pattern;

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/Youdao/Translator/transdata/data/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/youdao/nmt/YoudaoNMT;->mOffLineDataFile:Ljava/lang/String;

    const/4 v0, 0x0

    .line 96
    sput-object v0, Lcom/youdao/nmt/YoudaoNMT;->instance:Lcom/youdao/nmt/YoudaoNMT;

    const/16 v0, 0x1388

    .line 98
    sput v0, Lcom/youdao/nmt/YoudaoNMT;->length:I

    return-void
.end method

.method constructor <init>()V
    .locals 1

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 43
    iput-object v0, p0, Lcom/youdao/nmt/YoudaoNMT;->mConvert:Lcom/youdao/localtransengine/LanguageConvert;

    const/4 v0, 0x0

    .line 44
    iput-boolean v0, p0, Lcom/youdao/nmt/YoudaoNMT;->isInit:Z

    .line 114
    iput-boolean v0, p0, Lcom/youdao/nmt/YoudaoNMT;->mEngineOpened:Z

    return-void
.end method

.method public static CopyAssets(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    const-string v0, "/"

    .line 71
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 72
    array-length v2, v1

    const/4 v3, 0x0

    if-lez v2, :cond_0

    .line 73
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 74
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 75
    array-length v2, v1

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 76
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v5, v4}, Lcom/youdao/nmt/YoudaoNMT;->CopyAssets(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 79
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 80
    new-instance p1, Ljava/io/FileOutputStream;

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 p2, 0x400

    new-array p2, p2, [B

    .line 83
    :goto_1
    invoke-virtual {p0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 85
    invoke-virtual {p1, p2, v3, v0}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_1

    .line 87
    :cond_1
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V

    .line 88
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 89
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    .line 92
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    :goto_2
    return-void
.end method

.method public static breakSentence(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 49
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 50
    invoke-static {}, Ljava/text/BreakIterator;->getSentenceInstance()Ljava/text/BreakIterator;

    move-result-object v1

    .line 51
    invoke-virtual {v1, p0}, Ljava/text/BreakIterator;->setText(Ljava/lang/String;)V

    .line 52
    invoke-virtual {v1}, Ljava/text/BreakIterator;->first()I

    move-result v2

    .line 53
    :goto_0
    invoke-virtual {v1}, Ljava/text/BreakIterator;->next()I

    move-result v3

    move v6, v3

    move v3, v2

    move v2, v6

    const/4 v4, -0x1

    if-eq v2, v4, :cond_0

    .line 54
    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 55
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "YoudaoNMT"

    invoke-static {v5, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public static getInstalledOfflinePackages()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 201
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 202
    invoke-static {}, Lcom/youdao/nmt/YoudaoNMT;->getTranslateFile()Ljava/io/File;

    move-result-object v1

    .line 203
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 207
    :cond_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/youdao/nmt/YoudaoNMT;->mOffLineDataFile:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/nmt_e2c/model.npz"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 208
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 209
    sget-object v1, Lcom/youdao/localtransengine/LanguageConvert;->EN2CH:Lcom/youdao/localtransengine/LanguageConvert;

    invoke-virtual {v1}, Lcom/youdao/localtransengine/LanguageConvert;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 211
    :cond_1
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/youdao/nmt/YoudaoNMT;->mOffLineDataFile:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/nmt_c2e/model.npz"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 212
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 213
    sget-object v1, Lcom/youdao/localtransengine/LanguageConvert;->CH2EN:Lcom/youdao/localtransengine/LanguageConvert;

    invoke-virtual {v1}, Lcom/youdao/localtransengine/LanguageConvert;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 216
    :cond_2
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/youdao/nmt/YoudaoNMT;->mOffLineDataFile:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/nmt_c2j/model.npz"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 217
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 218
    sget-object v1, Lcom/youdao/localtransengine/LanguageConvert;->CH2JA:Lcom/youdao/localtransengine/LanguageConvert;

    invoke-virtual {v1}, Lcom/youdao/localtransengine/LanguageConvert;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 220
    :cond_3
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/youdao/nmt/YoudaoNMT;->mOffLineDataFile:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/nmt_j2c/model.npz"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 221
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 222
    sget-object v1, Lcom/youdao/localtransengine/LanguageConvert;->JA2CH:Lcom/youdao/localtransengine/LanguageConvert;

    invoke-virtual {v1}, Lcom/youdao/localtransengine/LanguageConvert;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 225
    :cond_4
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/youdao/nmt/YoudaoNMT;->mOffLineDataFile:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/nmt_c2k/model.npz"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 226
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 227
    sget-object v1, Lcom/youdao/localtransengine/LanguageConvert;->CH2KO:Lcom/youdao/localtransengine/LanguageConvert;

    invoke-virtual {v1}, Lcom/youdao/localtransengine/LanguageConvert;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 229
    :cond_5
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/youdao/nmt/YoudaoNMT;->mOffLineDataFile:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/nmt_k2c/model.npz"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 230
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 231
    sget-object v1, Lcom/youdao/localtransengine/LanguageConvert;->KO2CH:Lcom/youdao/localtransengine/LanguageConvert;

    invoke-virtual {v1}, Lcom/youdao/localtransengine/LanguageConvert;->getCode()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    return-object v0
.end method

.method private static getTranslateFile()Ljava/io/File;
    .locals 2

    .line 196
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/youdao/nmt/YoudaoNMT;->mOffLineDataFile:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static instance()Lcom/youdao/nmt/YoudaoNMT;
    .locals 1

    .line 101
    sget-object v0, Lcom/youdao/nmt/YoudaoNMT;->instance:Lcom/youdao/nmt/YoudaoNMT;

    if-nez v0, :cond_0

    .line 102
    new-instance v0, Lcom/youdao/nmt/YoudaoNMT;

    invoke-direct {v0}, Lcom/youdao/nmt/YoudaoNMT;-><init>()V

    sput-object v0, Lcom/youdao/nmt/YoudaoNMT;->instance:Lcom/youdao/nmt/YoudaoNMT;

    .line 104
    :cond_0
    sget-object v0, Lcom/youdao/nmt/YoudaoNMT;->instance:Lcom/youdao/nmt/YoudaoNMT;

    return-object v0
.end method

.method public static isCnSent(Ljava/lang/String;)Z
    .locals 1

    .line 250
    sget-object v0, Lcom/youdao/nmt/YoudaoNMT;->PATTERN_CN:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    return p0
.end method

.method public static isEnSent(Ljava/lang/String;)Z
    .locals 6

    .line 238
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    .line 241
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x61

    if-lt v4, v5, :cond_0

    const/16 v5, 0x7a

    if-le v4, v5, :cond_1

    :cond_0
    const/16 v5, 0x41

    if-lt v4, v5, :cond_2

    const/16 v5, 0x5a

    if-gt v4, v5, :cond_2

    :cond_1
    add-int/lit8 v3, v3, 0x1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 246
    :cond_3
    div-int/lit8 v0, v0, 0x2

    if-le v3, v0, :cond_4

    const/4 v1, 0x1

    :cond_4
    return v1
.end method

.method public static native nativeInit(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Z
.end method

.method public static native nativeRelease()V
.end method

.method public static native nativeTranslate(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static native nativeTranslateSentences(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public static setOffLineDataFile(Ljava/lang/String;)V
    .locals 0

    .line 117
    sput-object p0, Lcom/youdao/nmt/YoudaoNMT;->mOffLineDataFile:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 125
    invoke-static {}, Lcom/youdao/nmt/YoudaoNMT;->nativeRelease()V

    const/4 v0, 0x0

    .line 126
    iput-boolean v0, p0, Lcom/youdao/nmt/YoudaoNMT;->mEngineOpened:Z

    const/4 v0, 0x0

    .line 127
    sput-object v0, Lcom/youdao/nmt/YoudaoNMT;->instance:Lcom/youdao/nmt/YoudaoNMT;

    return-void
.end method

.method public init(Lcom/youdao/localtransengine/LanguageConvert;)Lcom/youdao/localtransengine/LanguageConvert;
    .locals 7

    const/4 v0, 0x0

    if-eqz p1, :cond_5

    .line 154
    sget-object v1, Lcom/youdao/localtransengine/LanguageConvert;->AUTO:Lcom/youdao/localtransengine/LanguageConvert;

    if-ne p1, v1, :cond_0

    goto :goto_2

    .line 157
    :cond_0
    invoke-static {}, Lcom/youdao/nmt/YoudaoNMT;->getTranslateFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    .line 163
    :try_start_0
    invoke-static {}, Lcom/youdao/nmt/YoudaoNMT;->getInstalledOfflinePackages()Ljava/util/List;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-nez v2, :cond_1

    return-object v0

    .line 172
    :cond_1
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 173
    invoke-virtual {p1}, Lcom/youdao/localtransengine/LanguageConvert;->getCode()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v2, 0x1

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_4

    .line 180
    :try_start_1
    invoke-static {}, Lcom/youdao/sdk/app/YouDaoApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p1}, Lcom/youdao/localtransengine/LanguageConvert;->getCode()Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x4

    invoke-static {v2, v3, v1, v6}, Lcom/youdao/nmt/YoudaoNMT;->nativeInit(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v5
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    const-string v2, "unspecified error occured in so"

    .line 182
    invoke-static {v2, v1}, Lcom/youdao/sdk/common/YouDaoLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_1
    if-eqz v5, :cond_4

    .line 188
    iput-boolean v4, p0, Lcom/youdao/nmt/YoudaoNMT;->mEngineOpened:Z

    return-object p1

    :cond_4
    return-object v0

    :catch_1
    move-exception p1

    const-string v1, "error occured"

    .line 165
    invoke-static {v1, p1}, Lcom/youdao/sdk/common/YouDaoLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_5
    :goto_2
    return-object v0
.end method

.method public declared-synchronized initLang(Lcom/youdao/localtransengine/LanguageConvert;Lcom/youdao/sdk/ydtranslate/EnLineNMTTranslator$EnLineInitListener;)V
    .locals 2

    monitor-enter p0

    .line 131
    :try_start_0
    iget-object v0, p0, Lcom/youdao/nmt/YoudaoNMT;->mConvert:Lcom/youdao/localtransengine/LanguageConvert;

    if-ne v0, p1, :cond_0

    .line 132
    invoke-interface {p2}, Lcom/youdao/sdk/ydtranslate/EnLineNMTTranslator$EnLineInitListener;->success()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 133
    monitor-exit p0

    return-void

    .line 135
    :cond_0
    :try_start_1
    iget-boolean v0, p0, Lcom/youdao/nmt/YoudaoNMT;->isInit:Z

    if-eqz v0, :cond_1

    .line 136
    sget-object p1, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->UN_SPECIFIC_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {p2, p1}, Lcom/youdao/sdk/ydtranslate/EnLineNMTTranslator$EnLineInitListener;->fail(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 137
    monitor-exit p0

    return-void

    :cond_1
    const/4 v0, 0x1

    .line 139
    :try_start_2
    iput-boolean v0, p0, Lcom/youdao/nmt/YoudaoNMT;->isInit:Z

    .line 140
    invoke-virtual {p0, p1}, Lcom/youdao/nmt/YoudaoNMT;->init(Lcom/youdao/localtransengine/LanguageConvert;)Lcom/youdao/localtransengine/LanguageConvert;

    move-result-object v0

    iput-object v0, p0, Lcom/youdao/nmt/YoudaoNMT;->mConvert:Lcom/youdao/localtransengine/LanguageConvert;

    .line 141
    iget-object v0, p0, Lcom/youdao/nmt/YoudaoNMT;->mConvert:Lcom/youdao/localtransengine/LanguageConvert;

    const/4 v1, 0x0

    if-ne v0, p1, :cond_2

    .line 142
    invoke-interface {p2}, Lcom/youdao/sdk/ydtranslate/EnLineNMTTranslator$EnLineInitListener;->success()V

    .line 143
    iput-boolean v1, p0, Lcom/youdao/nmt/YoudaoNMT;->isInit:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 144
    monitor-exit p0

    return-void

    .line 146
    :cond_2
    :try_start_3
    sget-object p1, Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;->UN_SPECIFIC_ERROR:Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;

    invoke-interface {p2, p1}, Lcom/youdao/sdk/ydtranslate/EnLineNMTTranslator$EnLineInitListener;->fail(Lcom/youdao/sdk/ydtranslate/TranslateErrorCode;)V

    .line 147
    iput-boolean v1, p0, Lcom/youdao/nmt/YoudaoNMT;->isInit:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 148
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public opened()Z
    .locals 1

    .line 121
    iget-boolean v0, p0, Lcom/youdao/nmt/YoudaoNMT;->mEngineOpened:Z

    return v0
.end method

.method public trans(Landroid/content/Context;Ljava/lang/String;Lcom/youdao/localtransengine/LanguageConvert;)Ljava/lang/String;
    .locals 3

    .line 254
    invoke-static {}, Lcom/youdao/sdk/app/Auth;->isOfflineAuth()Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const-string p1, "This application may be not init or authorized,please use YouDaoApplication init"

    const-string p2, "ChDictor"

    .line 256
    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 260
    :cond_0
    sget-object p1, Lcom/youdao/localtransengine/LanguageConvert;->AUTO:Lcom/youdao/localtransengine/LanguageConvert;

    if-ne p3, p1, :cond_2

    .line 261
    invoke-static {p2}, Lcom/youdao/nmt/YoudaoNMT;->isEnSent(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 262
    sget-object p3, Lcom/youdao/localtransengine/LanguageConvert;->EN2CH:Lcom/youdao/localtransengine/LanguageConvert;

    goto :goto_0

    .line 263
    :cond_1
    invoke-static {p2}, Lcom/youdao/nmt/YoudaoNMT;->isCnSent(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 264
    sget-object p3, Lcom/youdao/localtransengine/LanguageConvert;->CH2EN:Lcom/youdao/localtransengine/LanguageConvert;

    .line 267
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/youdao/nmt/YoudaoNMT;->mConvert:Lcom/youdao/localtransengine/LanguageConvert;

    if-eq p1, p3, :cond_3

    .line 268
    invoke-virtual {p0, p3}, Lcom/youdao/nmt/YoudaoNMT;->init(Lcom/youdao/localtransengine/LanguageConvert;)Lcom/youdao/localtransengine/LanguageConvert;

    move-result-object p1

    iput-object p1, p0, Lcom/youdao/nmt/YoudaoNMT;->mConvert:Lcom/youdao/localtransengine/LanguageConvert;

    .line 270
    :cond_3
    iget-object p1, p0, Lcom/youdao/nmt/YoudaoNMT;->mConvert:Lcom/youdao/localtransengine/LanguageConvert;

    if-eq p1, p3, :cond_4

    return-object v0

    .line 273
    :cond_4
    sget p1, Lcom/youdao/nmt/YoudaoNMT;->length:I

    new-array p1, p1, [B

    .line 274
    invoke-static {p2}, Lcom/youdao/nmt/YoudaoNMT;->breakSentence(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    .line 275
    invoke-static {p1}, Lcom/youdao/nmt/YoudaoNMT;->nativeTranslateSentences(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object p1

    const-string p3, "querysdk_translate"

    if-eqz p1, :cond_7

    .line 276
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_5

    goto :goto_2

    .line 280
    :cond_5
    iget-object v0, p0, Lcom/youdao/nmt/YoudaoNMT;->mConvert:Lcom/youdao/localtransengine/LanguageConvert;

    invoke-virtual {v0}, Lcom/youdao/localtransengine/LanguageConvert;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object v0

    iget-object v1, p0, Lcom/youdao/nmt/YoudaoNMT;->mConvert:Lcom/youdao/localtransengine/LanguageConvert;

    invoke-virtual {v1}, Lcom/youdao/localtransengine/LanguageConvert;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v1

    const-string v2, "successed"

    invoke-static {p3, p2, v2, v0, v1}, Lcom/youdao/sdk/app/Stats;->doOtherStatistics(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)V

    .line 281
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 p3, 0x0

    .line 282
    :goto_1
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p3, v0, :cond_6

    .line 283
    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    .line 285
    :cond_6
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 277
    :cond_7
    :goto_2
    iget-object p1, p0, Lcom/youdao/nmt/YoudaoNMT;->mConvert:Lcom/youdao/localtransengine/LanguageConvert;

    invoke-virtual {p1}, Lcom/youdao/localtransengine/LanguageConvert;->getFrom()Lcom/youdao/sdk/app/Language;

    move-result-object p1

    iget-object v1, p0, Lcom/youdao/nmt/YoudaoNMT;->mConvert:Lcom/youdao/localtransengine/LanguageConvert;

    invoke-virtual {v1}, Lcom/youdao/localtransengine/LanguageConvert;->getTo()Lcom/youdao/sdk/app/Language;

    move-result-object v1

    const-string v2, "failed"

    invoke-static {p3, p2, v2, p1, v1}, Lcom/youdao/sdk/app/Stats;->doOtherStatistics(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)V

    return-object v0
.end method
