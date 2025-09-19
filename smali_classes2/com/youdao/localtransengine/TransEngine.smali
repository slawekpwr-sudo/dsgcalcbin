.class public Lcom/youdao/localtransengine/TransEngine;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static a:I

.field public static b:I

.field private static c:Ljava/util/regex/Pattern;

.field private static d:Ljava/lang/String;

.field private static e:Lcom/youdao/localtransengine/TransEngine;


# instance fields
.field private f:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "([\\u4e00-\\u9fa5]+)"

    .line 19
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/youdao/localtransengine/TransEngine;->c:Ljava/util/regex/Pattern;

    .line 21
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/Youdao/Translator/transdata/data/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/youdao/localtransengine/TransEngine;->d:Ljava/lang/String;

    const/4 v0, 0x0

    .line 23
    sput-object v0, Lcom/youdao/localtransengine/TransEngine;->e:Lcom/youdao/localtransengine/TransEngine;

    const/16 v0, 0x1388

    .line 25
    sput v0, Lcom/youdao/localtransengine/TransEngine;->a:I

    const/16 v0, 0xc8

    .line 26
    sput v0, Lcom/youdao/localtransengine/TransEngine;->b:I

    const-string v0, "localTransEngine"

    .line 36
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 39
    iput-boolean v0, p0, Lcom/youdao/localtransengine/TransEngine;->f:Z

    return-void
.end method

.method public static a()Lcom/youdao/localtransengine/TransEngine;
    .locals 1

    .line 29
    sget-object v0, Lcom/youdao/localtransengine/TransEngine;->e:Lcom/youdao/localtransengine/TransEngine;

    if-nez v0, :cond_0

    .line 30
    new-instance v0, Lcom/youdao/localtransengine/TransEngine;

    invoke-direct {v0}, Lcom/youdao/localtransengine/TransEngine;-><init>()V

    sput-object v0, Lcom/youdao/localtransengine/TransEngine;->e:Lcom/youdao/localtransengine/TransEngine;

    .line 32
    :cond_0
    sget-object v0, Lcom/youdao/localtransengine/TransEngine;->e:Lcom/youdao/localtransengine/TransEngine;

    return-object v0
.end method

.method public static a(Ljava/lang/String;)V
    .locals 0

    .line 42
    sput-object p0, Lcom/youdao/localtransengine/TransEngine;->d:Ljava/lang/String;

    return-void
.end method

.method public static c(Ljava/lang/String;)Z
    .locals 6

    .line 117
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    .line 120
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

    .line 125
    :cond_3
    div-int/lit8 v0, v0, 0x2

    if-le v3, v0, :cond_4

    const/4 v1, 0x1

    :cond_4
    return v1
.end method

.method public static d()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 99
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 100
    invoke-static {}, Lcom/youdao/localtransengine/TransEngine;->e()Ljava/io/File;

    move-result-object v1

    .line 101
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 105
    :cond_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/youdao/localtransengine/TransEngine;->d:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/e2c/e2c.ini"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 106
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "e2c"

    .line 107
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 109
    :cond_1
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/youdao/localtransengine/TransEngine;->d:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/c2e/c2e.ini"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 110
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "c2e"

    .line 111
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    return-object v0
.end method

.method public static d(Ljava/lang/String;)Z
    .locals 1

    .line 129
    sget-object v0, Lcom/youdao/localtransengine/TransEngine;->c:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    return p0
.end method

.method private native destroy()I
.end method

.method private static e()Ljava/io/File;
    .locals 2

    .line 94
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/youdao/localtransengine/TransEngine;->d:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private native init([B[BI)I
.end method

.method private native translatorPara([B[B)I
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Lcom/youdao/localtransengine/LanguageConvert;)Ljava/lang/String;
    .locals 5

    .line 133
    invoke-static {}, Lcom/youdao/sdk/app/Auth;->isOfflineAuth()Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    const-string p1, "This application may be not init or authorized,please use YouDaoApplication init"

    const-string p2, "ChDictor"

    .line 135
    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :cond_0
    const/4 p1, -0x1

    .line 140
    sget-object v1, Lcom/youdao/localtransengine/LanguageConvert;->AUTO:Lcom/youdao/localtransengine/LanguageConvert;

    const-string v2, "c2e"

    const-string v3, "e2c"

    if-ne p3, v1, :cond_2

    .line 141
    invoke-static {p2}, Lcom/youdao/localtransengine/TransEngine;->c(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 142
    invoke-static {}, Lcom/youdao/localtransengine/TransEngine;->a()Lcom/youdao/localtransengine/TransEngine;

    move-result-object p1

    invoke-virtual {p1, v3}, Lcom/youdao/localtransengine/TransEngine;->b(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    .line 143
    :cond_1
    invoke-static {p2}, Lcom/youdao/localtransengine/TransEngine;->d(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_4

    .line 144
    invoke-static {}, Lcom/youdao/localtransengine/TransEngine;->a()Lcom/youdao/localtransengine/TransEngine;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/youdao/localtransengine/TransEngine;->b(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    .line 146
    :cond_2
    sget-object v1, Lcom/youdao/localtransengine/LanguageConvert;->EN2CH:Lcom/youdao/localtransengine/LanguageConvert;

    if-ne p3, v1, :cond_3

    .line 147
    invoke-static {}, Lcom/youdao/localtransengine/TransEngine;->a()Lcom/youdao/localtransengine/TransEngine;

    move-result-object p1

    invoke-virtual {p1, v3}, Lcom/youdao/localtransengine/TransEngine;->b(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    .line 148
    :cond_3
    sget-object v1, Lcom/youdao/localtransengine/LanguageConvert;->CH2EN:Lcom/youdao/localtransengine/LanguageConvert;

    if-ne p3, v1, :cond_4

    .line 149
    invoke-static {}, Lcom/youdao/localtransengine/TransEngine;->a()Lcom/youdao/localtransengine/TransEngine;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/youdao/localtransengine/TransEngine;->b(Ljava/lang/String;)I

    move-result p1

    :cond_4
    :goto_0
    if-eqz p1, :cond_5

    return-object v0

    .line 156
    :cond_5
    sget p1, Lcom/youdao/localtransengine/TransEngine;->a:I

    new-array p1, p1, [B

    .line 158
    invoke-static {}, Lcom/youdao/localtransengine/TransEngine;->a()Lcom/youdao/localtransengine/TransEngine;

    move-result-object p3

    invoke-virtual {p2}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-direct {p3, v1, p1}, Lcom/youdao/localtransengine/TransEngine;->translatorPara([B[B)I

    move-result p3

    const/4 v1, 0x1

    const-string v2, "failed"

    const-string v3, "querysdk_translate"

    if-ge p3, v1, :cond_6

    .line 160
    invoke-static {v3, p2, v2, v0, v0}, Lcom/youdao/sdk/app/Stats;->doOtherStatistics(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)V

    return-object v0

    .line 163
    :cond_6
    new-instance v1, Ljava/lang/String;

    const/4 v4, 0x0

    invoke-direct {v1, p1, v4, p3}, Ljava/lang/String;-><init>([BII)V

    .line 164
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 165
    invoke-static {v3, p2, v2, v0, v0}, Lcom/youdao/sdk/app/Stats;->doOtherStatistics(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)V

    return-object v0

    :cond_7
    const-string p1, "successed"

    .line 168
    invoke-static {v3, p2, p1, v0, v0}, Lcom/youdao/sdk/app/Stats;->doOtherStatistics(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/youdao/sdk/app/Language;Lcom/youdao/sdk/app/Language;)V

    return-object v1
.end method

.method public b(Ljava/lang/String;)I
    .locals 6

    .line 59
    invoke-static {}, Lcom/youdao/localtransengine/TransEngine;->e()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 60
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    const/4 v1, -0x1

    .line 66
    :try_start_0
    invoke-static {}, Lcom/youdao/localtransengine/TransEngine;->d()Ljava/util/List;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v2, :cond_0

    return v1

    .line 74
    :cond_0
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 75
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_4

    .line 81
    invoke-static {}, Lcom/youdao/localtransengine/TransEngine;->a()Lcom/youdao/localtransengine/TransEngine;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    sget v3, Lcom/youdao/localtransengine/TransEngine;->a:I

    invoke-direct {v2, p1, v0, v3}, Lcom/youdao/localtransengine/TransEngine;->init([B[BI)I

    move-result p1

    if-nez p1, :cond_3

    .line 86
    iput-boolean v5, p0, Lcom/youdao/localtransengine/TransEngine;->f:Z

    return v4

    :cond_3
    return v1

    :cond_4
    return v5

    :catch_0
    return v1
.end method

.method public b()Z
    .locals 1

    .line 46
    iget-boolean v0, p0, Lcom/youdao/localtransengine/TransEngine;->f:Z

    return v0
.end method

.method public c()V
    .locals 1

    .line 50
    invoke-static {}, Lcom/youdao/localtransengine/TransEngine;->a()Lcom/youdao/localtransengine/TransEngine;

    move-result-object v0

    invoke-direct {v0}, Lcom/youdao/localtransengine/TransEngine;->destroy()I

    const/4 v0, 0x0

    .line 51
    iput-boolean v0, p0, Lcom/youdao/localtransengine/TransEngine;->f:Z

    return-void
.end method
