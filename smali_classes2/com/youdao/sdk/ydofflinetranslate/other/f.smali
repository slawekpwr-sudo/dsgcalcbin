.class public Lcom/youdao/sdk/ydofflinetranslate/other/f;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static i:Ljava/lang/String;

.field private static s:Lcom/youdao/sdk/ydofflinetranslate/other/f;

.field private static volatile t:Z

.field private static u:Landroid/content/Context;


# instance fields
.field private final a:[Ljava/lang/String;

.field private b:Lcom/youdao/sdk/ydofflinetranslate/other/e;

.field private final c:I

.field private final d:I

.field private final e:I

.field private final f:I

.field private final g:I

.field private final h:I

.field private final j:[Ljava/lang/String;

.field private final k:[[Ljava/lang/String;

.field private l:[Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private m:[Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private n:[Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private o:[Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private p:[Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private q:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private r:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    .line 54
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/Youdao/localdict/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->i:Ljava/lang/String;

    const/4 v0, 0x0

    .line 83
    sput-boolean v0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->t:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 11

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    .line 34
    iput-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a:[Ljava/lang/String;

    .line 36
    new-instance v1, Lcom/youdao/sdk/ydofflinetranslate/other/e;

    invoke-direct {v1}, Lcom/youdao/sdk/ydofflinetranslate/other/e;-><init>()V

    iput-object v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->b:Lcom/youdao/sdk/ydofflinetranslate/other/e;

    .line 41
    iput v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->c:I

    const/4 v1, 0x1

    .line 43
    iput v1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->d:I

    const/4 v2, 0x2

    .line 45
    iput v2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->e:I

    const/4 v3, 0x3

    .line 47
    iput v3, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->f:I

    const/4 v4, 0x4

    .line 49
    iput v4, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->g:I

    const/4 v5, 0x5

    .line 51
    iput v5, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->h:I

    const-string v6, "NNS."

    const-string v7, "VBZ."

    const-string v8, "VBD."

    const-string v9, "VBN."

    const-string v10, "VBG."

    .line 56
    filled-new-array {v6, v7, v8, v9, v10}, [Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->j:[Ljava/lang/String;

    new-array v6, v5, [[Ljava/lang/String;

    const-string v7, "n."

    .line 60
    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v0

    const-string v0, "vbl."

    const-string v7, "vi."

    const-string v8, "vt."

    const-string v9, "v."

    filled-new-array {v9, v8, v7, v0}, [Ljava/lang/String;

    move-result-object v10

    aput-object v10, v6, v1

    filled-new-array {v9, v8, v7, v0}, [Ljava/lang/String;

    move-result-object v1

    aput-object v1, v6, v2

    filled-new-array {v9, v8, v7, v0}, [Ljava/lang/String;

    move-result-object v1

    aput-object v1, v6, v3

    filled-new-array {v9, v8, v7, v0}, [Ljava/lang/String;

    move-result-object v0

    aput-object v0, v6, v4

    iput-object v6, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->k:[[Ljava/lang/String;

    new-array v0, v5, [Ljava/util/HashSet;

    .line 67
    iput-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->l:[Ljava/util/Set;

    new-array v0, v5, [Ljava/util/HashMap;

    .line 69
    iput-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->m:[Ljava/util/Map;

    new-array v0, v5, [Ljava/util/HashMap;

    .line 71
    iput-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->n:[Ljava/util/Map;

    new-array v0, v5, [Ljava/util/HashMap;

    .line 73
    iput-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->o:[Ljava/util/Map;

    new-array v0, v5, [Ljava/util/HashMap;

    .line 75
    iput-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->p:[Ljava/util/Map;

    .line 77
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    .line 79
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->r:Ljava/util/List;

    return-void
.end method

.method public static a()Landroid/content/Context;
    .locals 1

    .line 92
    sget-object v0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->u:Landroid/content/Context;

    return-object v0
.end method

.method public static a(Ljava/lang/String;)V
    .locals 0

    .line 107
    sput-object p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->i:Ljava/lang/String;

    const/4 p0, 0x0

    .line 108
    sput-boolean p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->t:Z

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/util/List;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 293
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->l:[Ljava/util/Set;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 296
    :cond_0
    invoke-direct {p0, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->d(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 301
    :cond_1
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->o:[Ljava/util/Map;

    aget-object v0, v0, v1

    iget-object v2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->p:[Ljava/util/Map;

    aget-object v2, v2, v1

    invoke-direct {p0, v0, v2, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->b(Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 304
    invoke-direct {p0, p2, v0, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    :cond_2
    const-string v0, "ies"

    .line 306
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 307
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x3

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "y"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 308
    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->c(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 309
    invoke-direct {p0, v0, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 310
    invoke-direct {p0, p2, v0, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    :cond_3
    const-string v0, "ves"

    .line 313
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 315
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x3

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "f"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 316
    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->c(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 317
    invoke-direct {p0, v0, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 318
    invoke-direct {p0, p2, v0, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    .line 320
    :cond_4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "e"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 321
    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->c(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 322
    invoke-direct {p0, v0, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 323
    invoke-direct {p0, p2, v0, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    :cond_5
    const-string v0, "es"

    .line 327
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 328
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 329
    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->c(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 330
    invoke-direct {p0, v0, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 331
    invoke-direct {p0, p2, v0, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    :cond_6
    const-string v0, "s"

    .line 334
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 335
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 336
    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->c(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a([Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 337
    invoke-direct {p0, v0, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 338
    invoke-direct {p0, p2, v0, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    :cond_7
    return-void
.end method

.method private a(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/16 v0, 0x20

    .line 958
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, 0x0

    .line 959
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 962
    invoke-interface {p2, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 963
    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    goto :goto_0

    .line 965
    :cond_0
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    :goto_0
    add-int/lit8 v0, v0, 0x1

    .line 966
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 967
    :goto_1
    array-length v0, p1

    if-ge v1, v0, :cond_1

    .line 968
    aget-object v0, p1, v1

    invoke-interface {v3, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 969
    aget-object v0, p1, v1

    invoke-interface {p3, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 971
    :cond_1
    invoke-interface {p2, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private a(Ljava/util/List;Ljava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 220
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge p3, v0, :cond_1

    .line 221
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 223
    :cond_1
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private a(C)Z
    .locals 1

    const-string v0, "aeiou"

    .line 759
    invoke-virtual {v0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private a(I)Z
    .locals 1

    const/4 v0, 0x6

    if-lt p1, v0, :cond_0

    const/16 v0, 0xa

    if-le p1, v0, :cond_2

    :cond_0
    const/16 v0, 0x18

    if-lt p1, v0, :cond_1

    const/16 v0, 0x1d

    if-le p1, v0, :cond_2

    :cond_1
    const-string v0, "ptkfsbdgvzmnhrlwj"

    .line 872
    invoke-virtual {v0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_3

    :cond_2
    const/4 p1, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private a(Ljava/lang/String;I)Z
    .locals 5

    .line 742
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->b:Lcom/youdao/sdk/ydofflinetranslate/other/e;

    invoke-virtual {v0, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/e;->b(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 743
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_2

    const/4 v2, 0x0

    .line 744
    :goto_1
    iget-object v3, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->k:[[Ljava/lang/String;

    aget-object v4, v3, p2

    array-length v4, v4

    if-ge v2, v4, :cond_1

    .line 745
    aget-object v4, p1, v1

    aget-object v3, v3, p2

    aget-object v3, v3, v2

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 9

    .line 772
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    new-array v0, v0, [I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 775
    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_7

    .line 777
    invoke-virtual {p2, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x2c

    if-ne v4, v5, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const/16 v5, 0x26

    if-ne v4, v5, :cond_2

    add-int/lit8 v4, v2, 0x6

    .line 787
    invoke-virtual {p2, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 788
    iget-object v5, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    invoke-interface {v5, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    return v1

    .line 790
    :cond_1
    iget-object v5, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    move v8, v4

    move v4, v2

    move v2, v8

    :goto_1
    if-lez v3, :cond_6

    add-int/lit8 v5, v3, -0x1

    .line 800
    aget v6, v0, v5

    const/16 v7, 0xa

    if-ge v6, v7, :cond_3

    .line 801
    aget v6, v0, v5

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    goto :goto_2

    .line 803
    :cond_3
    aget v6, v0, v5

    int-to-char v6, v6

    invoke-static {v6}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v6

    :goto_2
    if-ge v2, v7, :cond_4

    .line 806
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_3

    .line 808
    :cond_4
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-char v6, v2

    invoke-static {v6}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 810
    :goto_3
    iget-object v7, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    invoke-interface {v7, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 811
    iget-object v2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v0, v5

    goto :goto_5

    .line 813
    :cond_5
    aput v2, v0, v3

    goto :goto_4

    .line 818
    :cond_6
    aput v2, v0, v3

    :goto_4
    add-int/lit8 v3, v3, 0x1

    :goto_5
    move v2, v4

    goto/16 :goto_0

    :cond_7
    const/16 p2, 0x27

    const/4 v2, 0x3

    const/4 v4, 0x1

    if-lt v3, v2, :cond_c

    add-int/lit8 v5, v3, -0x1

    .line 824
    aget v5, v0, v5

    invoke-direct {p0, v5}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(I)Z

    move-result v5

    if-eqz v5, :cond_c

    add-int/lit8 v5, v3, -0x2

    aget v5, v0, v5

    .line 825
    invoke-direct {p0, v5}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->b(I)Z

    move-result v5

    if-eqz v5, :cond_c

    add-int/lit8 v5, v3, -0x3

    aget v6, v0, v5

    .line 826
    invoke-direct {p0, v6}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(I)Z

    move-result v6

    if-eqz v6, :cond_c

    if-ne v3, v2, :cond_8

    return v4

    :cond_8
    add-int/lit8 v3, v3, -0x4

    .line 829
    aget p1, v0, v3

    if-ne p1, p2, :cond_9

    return v4

    :cond_9
    const/4 p1, 0x0

    :goto_6
    if-ge p1, v5, :cond_b

    .line 832
    aget p2, v0, p1

    invoke-direct {p0, p2}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->c(I)Z

    move-result p2

    if-eqz p2, :cond_a

    return v1

    :cond_a
    add-int/lit8 p1, p1, 0x1

    goto :goto_6

    :cond_b
    return v4

    :cond_c
    const/4 v5, 0x2

    if-lt v3, v5, :cond_10

    const-string v6, "r"

    .line 837
    invoke-virtual {p1, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_10

    add-int/lit8 p1, v3, -0x2

    aget p1, v0, p1

    .line 838
    invoke-direct {p0, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(I)Z

    move-result p1

    if-eqz p1, :cond_10

    add-int/lit8 p1, v3, -0x1

    .line 840
    aget v6, v0, p1

    const/16 v7, 0xb

    if-lt v6, v7, :cond_10

    aget p1, v0, p1

    const/16 v6, 0xf

    if-le p1, v6, :cond_d

    goto :goto_7

    :cond_d
    if-ne v3, v5, :cond_e

    return v4

    :cond_e
    add-int/lit8 p1, v3, -0x3

    .line 846
    aget v5, v0, p1

    if-ne v5, p2, :cond_f

    return v4

    :cond_f
    if-ne v3, v2, :cond_10

    .line 849
    aget p1, v0, p1

    invoke-direct {p0, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(I)Z

    move-result p1

    if-eqz p1, :cond_10

    return v4

    :cond_10
    :goto_7
    return v1
.end method

.method private a([Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 727
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    .line 728
    aget-object v2, p1, v1

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private a(Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)[Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")[",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 680
    invoke-interface {p1, p3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 681
    invoke-interface {p1, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 683
    :goto_0
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    if-ge v0, v1, :cond_3

    .line 684
    invoke-virtual {p3, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 685
    invoke-interface {p2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 687
    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/String;

    .line 688
    array-length v1, p2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    .line 689
    :goto_1
    array-length v3, v1

    if-ge v2, v3, :cond_1

    .line 690
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, p2, v2

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    return-object v1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method public static b()Ljava/lang/String;
    .locals 1

    .line 96
    sget-object v0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->i:Ljava/lang/String;

    return-object v0
.end method

.method private b(Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 712
    invoke-interface {p1, p3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 713
    invoke-interface {p1, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 715
    :goto_0
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    if-ge v0, v1, :cond_2

    .line 717
    invoke-virtual {p3, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 718
    invoke-interface {p2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 719
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method private b(Ljava/lang/String;Ljava/util/List;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 385
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->l:[Ljava/util/Set;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 390
    :cond_0
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->o:[Ljava/util/Map;

    aget-object v0, v0, v1

    iget-object v2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->p:[Ljava/util/Map;

    aget-object v2, v2, v1

    invoke-direct {p0, v0, v2, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->b(Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 393
    invoke-direct {p0, p2, v0, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    :cond_1
    const-string v0, "ies"

    .line 395
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 396
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x3

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "y"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 397
    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->e(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 398
    invoke-direct {p0, v0, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 399
    invoke-direct {p0, p2, v0, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    :cond_2
    const-string v0, "es"

    .line 402
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 403
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 404
    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->e(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 405
    invoke-direct {p0, v0, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 406
    invoke-direct {p0, p2, v0, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    :cond_3
    const-string v0, "s"

    .line 409
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 410
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 411
    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->e(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a([Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 412
    invoke-direct {p0, v0, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 413
    invoke-direct {p0, p2, v0, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    :cond_4
    return-void
.end method

.method private b(I)Z
    .locals 2

    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    const/4 v1, 0x4

    if-le p1, v1, :cond_3

    :cond_0
    const/16 v1, 0x10

    if-lt p1, v1, :cond_1

    const/16 v1, 0x17

    if-le p1, v1, :cond_3

    :cond_1
    const-string v1, "ieu"

    .line 885
    invoke-virtual {v1, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    const/4 v1, -0x1

    if-eq p1, v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :cond_3
    :goto_0
    return v0
.end method

.method public static declared-synchronized c()Lcom/youdao/sdk/ydofflinetranslate/other/f;
    .locals 2

    const-class v0, Lcom/youdao/sdk/ydofflinetranslate/other/f;

    monitor-enter v0

    .line 118
    :try_start_0
    sget-object v1, Lcom/youdao/sdk/ydofflinetranslate/other/f;->s:Lcom/youdao/sdk/ydofflinetranslate/other/f;

    if-nez v1, :cond_0

    .line 119
    new-instance v1, Lcom/youdao/sdk/ydofflinetranslate/other/f;

    invoke-direct {v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;-><init>()V

    sput-object v1, Lcom/youdao/sdk/ydofflinetranslate/other/f;->s:Lcom/youdao/sdk/ydofflinetranslate/other/f;

    .line 121
    :cond_0
    sget-boolean v1, Lcom/youdao/sdk/ydofflinetranslate/other/f;->t:Z

    if-nez v1, :cond_1

    .line 122
    sget-object v1, Lcom/youdao/sdk/ydofflinetranslate/other/f;->s:Lcom/youdao/sdk/ydofflinetranslate/other/f;

    invoke-direct {v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->e()V

    .line 124
    :cond_1
    sget-object v1, Lcom/youdao/sdk/ydofflinetranslate/other/f;->s:Lcom/youdao/sdk/ydofflinetranslate/other/f;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private c(Ljava/lang/String;Ljava/util/List;I)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 460
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->l:[Ljava/util/Set;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 465
    :cond_0
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->o:[Ljava/util/Map;

    aget-object v0, v0, v1

    iget-object v2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->p:[Ljava/util/Map;

    aget-object v2, v2, v1

    invoke-direct {p0, v0, v2, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->b(Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 468
    invoke-direct {p0, p2, v0, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    :cond_1
    const-string v0, "ied"

    .line 471
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 472
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x3

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "y"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 473
    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->f(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 474
    invoke-direct {p0, v0, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 475
    invoke-direct {p0, p2, v0, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    :cond_2
    const-string v0, "ed"

    .line 479
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 480
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->k(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 481
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x3

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 482
    invoke-direct {p0, v3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->f(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 483
    invoke-direct {p0, v3, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 484
    invoke-direct {p0, p2, v3, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    .line 489
    :cond_3
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 490
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 491
    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->f(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 492
    invoke-direct {p0, v0, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 493
    invoke-direct {p0, p2, v0, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    .line 495
    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 496
    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->f(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a([Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 497
    invoke-direct {p0, v0, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 498
    invoke-direct {p0, p2, v0, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    :cond_5
    return-void
.end method

.method private c(I)Z
    .locals 2

    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    const/4 v1, 0x4

    if-le p1, v1, :cond_3

    :cond_0
    const/16 v1, 0xb

    if-lt p1, v1, :cond_1

    const/16 v1, 0x17

    if-le p1, v1, :cond_3

    :cond_1
    const-string v1, "ieu"

    .line 898
    invoke-virtual {v1, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    const/4 v1, -0x1

    if-eq p1, v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :cond_3
    :goto_0
    return v0
.end method

.method private c(Ljava/lang/String;)[Ljava/lang/String;
    .locals 6

    .line 235
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->m:[Ljava/util/Map;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget-object v2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->n:[Ljava/util/Map;

    aget-object v2, v2, v1

    invoke-direct {p0, v0, v2, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 241
    :cond_0
    invoke-direct {p0, p1, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 242
    iget-object p1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a:[Ljava/lang/String;

    return-object p1

    :cond_1
    const-string v0, "f"

    .line 245
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v2, "ves"

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    const-string v0, "ff"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    new-array v0, v3, [Ljava/lang/String;

    .line 246
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v3

    invoke-virtual {p1, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    return-object v0

    :cond_2
    const-string v0, "fe"

    .line 249
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-array v0, v3, [Ljava/lang/String;

    .line 250
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v3

    invoke-virtual {p1, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    return-object v0

    .line 253
    :cond_3
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x2

    if-lt v0, v2, :cond_4

    const-string v0, "y"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 254
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(C)Z

    move-result v0

    if-nez v0, :cond_4

    new-array v0, v3, [Ljava/lang/String;

    .line 255
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v3

    invoke-virtual {p1, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "ies"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    return-object v0

    :cond_4
    const-string v0, "s"

    .line 258
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_6

    const-string v4, "x"

    invoke-virtual {p1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_6

    const-string v4, "sh"

    invoke-virtual {p1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_6

    const-string v4, "ch"

    .line 259
    invoke-virtual {p1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_6

    const-string v4, "z"

    invoke-virtual {p1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 260
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v4, v2, :cond_5

    const-string v4, "o"

    invoke-virtual {p1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 261
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v2

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-direct {p0, v2}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(C)Z

    move-result v2

    if-nez v2, :cond_5

    goto :goto_0

    :cond_5
    new-array v2, v3, [Ljava/lang/String;

    .line 265
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v1

    return-object v2

    :cond_6
    :goto_0
    new-array v0, v3, [Ljava/lang/String;

    .line 262
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "es"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    return-object v0
.end method

.method private d()V
    .locals 15

    const/4 v0, 0x5

    new-array v1, v0, [Ljava/util/HashMap;

    new-array v2, v0, [Ljava/util/HashMap;

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v0, :cond_0

    .line 985
    iget-object v5, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->l:[Ljava/util/Set;

    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    aput-object v6, v5, v4

    .line 986
    iget-object v5, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->m:[Ljava/util/Map;

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    aput-object v6, v5, v4

    .line 987
    iget-object v5, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->n:[Ljava/util/Map;

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    aput-object v6, v5, v4

    .line 988
    iget-object v5, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->o:[Ljava/util/Map;

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    aput-object v6, v5, v4

    .line 989
    iget-object v5, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->p:[Ljava/util/Map;

    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    aput-object v6, v5, v4

    .line 990
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    aput-object v5, v1, v4

    .line 991
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    aput-object v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 994
    :cond_0
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Lcom/youdao/sdk/ydofflinetranslate/other/f;->i:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "/IrregularWords"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    .line 996
    sget-object v5, Lcom/youdao/sdk/ydofflinetranslate/other/f;->u:Landroid/content/Context;

    if-eqz v5, :cond_1

    .line 997
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v7, Ljava/io/InputStreamReader;

    invoke-virtual {v5}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v9, Lcom/youdao/sdk/ydofflinetranslate/other/f;->i:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5

    invoke-direct {v7, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v4, v7}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    goto :goto_1

    .line 999
    :cond_1
    new-instance v5, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/InputStreamReader;

    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, v4}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-direct {v6, v7}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v5, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    move-object v4, v5

    .line 1005
    :cond_2
    :goto_1
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_6

    .line 1054
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    :goto_2
    if-ge v3, v0, :cond_5

    .line 1059
    aget-object v4, v1, v3

    invoke-interface {v4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 1060
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1061
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 1062
    iget-object v6, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->m:[Ljava/util/Map;

    aget-object v6, v6, v3

    aget-object v7, v1, v3

    .line 1063
    invoke-interface {v7, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Set;

    iget-object v8, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a:[Ljava/lang/String;

    invoke-interface {v7, v8}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v7

    .line 1062
    invoke-interface {v6, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 1065
    :cond_3
    aget-object v4, v2, v3

    invoke-interface {v4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .line 1066
    :goto_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 1067
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 1068
    iget-object v6, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->n:[Ljava/util/Map;

    aget-object v6, v6, v3

    aget-object v7, v2, v3

    .line 1070
    invoke-interface {v7, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Set;

    iget-object v8, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a:[Ljava/lang/String;

    invoke-interface {v7, v8}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v7

    .line 1068
    invoke-interface {v6, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_5
    return-void

    :cond_6
    const/16 v6, 0x20

    .line 1008
    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 1009
    invoke-virtual {v5, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    const-string v9, "SUF"

    .line 1013
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const/4 v10, 0x1

    if-eqz v9, :cond_7

    add-int/lit8 v7, v7, 0x1

    .line 1015
    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 1016
    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 1017
    invoke-virtual {v5, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x1

    goto :goto_5

    :cond_7
    const/4 v9, 0x0

    :goto_5
    const-string v11, "NON"

    .line 1019
    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8

    add-int/lit8 v7, v7, 0x1

    .line 1021
    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 1022
    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 1023
    invoke-virtual {v5, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    goto :goto_6

    :cond_8
    const/4 v10, 0x0

    :goto_6
    const/4 v6, 0x0

    .line 1027
    :goto_7
    iget-object v11, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->j:[Ljava/lang/String;

    array-length v12, v11

    const/4 v13, -0x1

    if-ge v6, v12, :cond_a

    .line 1028
    aget-object v11, v11, v6

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, "."

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_9

    goto :goto_8

    :cond_9
    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    :cond_a
    const/4 v6, -0x1

    :goto_8
    if-eq v6, v13, :cond_2

    if-eqz v10, :cond_b

    add-int/lit8 v7, v7, 0x1

    .line 1037
    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    const-string v7, " "

    invoke-virtual {v5, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x0

    .line 1038
    :goto_9
    array-length v8, v5

    if-ge v7, v8, :cond_2

    .line 1039
    iget-object v8, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->l:[Ljava/util/Set;

    aget-object v8, v8, v6

    aget-object v9, v5, v7

    invoke-interface {v8, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_9

    :cond_b
    if-nez v9, :cond_c

    add-int/lit8 v7, v7, 0x1

    .line 1043
    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    aget-object v7, v1, v6

    iget-object v8, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->o:[Ljava/util/Map;

    aget-object v6, v8, v6

    invoke-direct {p0, v5, v7, v6}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)V

    goto/16 :goto_1

    :cond_c
    add-int/lit8 v7, v7, 0x1

    .line 1046
    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    aget-object v7, v2, v6

    iget-object v8, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->p:[Ljava/util/Map;

    aget-object v6, v8, v6

    invoke-direct {p0, v5, v7, v6}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)V

    goto/16 :goto_1
.end method

.method private d(Ljava/lang/String;Ljava/util/List;I)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 547
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->l:[Ljava/util/Set;

    const/4 v1, 0x3

    aget-object v0, v0, v1

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 552
    :cond_0
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->o:[Ljava/util/Map;

    aget-object v0, v0, v1

    iget-object v2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->p:[Ljava/util/Map;

    aget-object v2, v2, v1

    invoke-direct {p0, v0, v2, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->b(Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 555
    invoke-direct {p0, p2, v0, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    :cond_1
    const-string v0, "ied"

    .line 558
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 559
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "y"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 560
    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->g(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 561
    invoke-direct {p0, v0, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 562
    invoke-direct {p0, p2, v0, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    :cond_2
    const-string v0, "ed"

    .line 566
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 567
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x2

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->k(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 568
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 569
    invoke-direct {p0, v3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->g(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 570
    invoke-direct {p0, v3, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 571
    invoke-direct {p0, p2, v3, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    .line 576
    :cond_3
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 577
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 578
    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->g(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 579
    invoke-direct {p0, v0, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 580
    invoke-direct {p0, p2, v0, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    .line 582
    :cond_4
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 583
    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->g(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a([Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 584
    invoke-direct {p0, v0, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 585
    invoke-direct {p0, p2, v0, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    :cond_5
    return-void
.end method

.method private d(Ljava/lang/String;)Z
    .locals 5

    .line 276
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gt v0, v2, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    .line 278
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_3

    .line 279
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x41

    if-lt v3, v4, :cond_1

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x5a

    if-le v3, v4, :cond_2

    .line 280
    :cond_1
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x2e

    if-eq v3, v4, :cond_2

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x2d

    if-eq v3, v4, :cond_2

    return v1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return v2
.end method

.method private e()V
    .locals 4

    .line 1084
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "&#593;"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1085
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "&#230;"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1086
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "&#596;"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1087
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "&#652;"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1088
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "&#601;"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1089
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/4 v2, 0x5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "&#603;"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1090
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/4 v2, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "&#643;"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1091
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/4 v2, 0x7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "&#240;"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1092
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/16 v2, 0x8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "&#658;"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1093
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/16 v2, 0x9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "&#952;"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1094
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/16 v2, 0xa

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "&#331;"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1096
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/16 v2, 0xb

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "0:"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1097
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/16 v2, 0xc

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "i:"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1098
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/16 v2, 0xd

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "2:"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1099
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/16 v2, 0xe

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "u:"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1100
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/16 v2, 0xf

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "4:"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1101
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/16 v2, 0x10

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "0i"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1102
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/16 v2, 0x11

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "ei"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1103
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/16 v2, 0x12

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "2i"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1104
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/16 v2, 0x13

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "i4"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1105
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/16 v2, 0x14

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "u4"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1106
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/16 v2, 0x15

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "4u"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1107
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/16 v2, 0x16

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "0u"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1108
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/16 v2, 0x17

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "54"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1109
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/16 v2, 0x18

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "tr"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1110
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/16 v2, 0x19

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "ts"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1111
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/16 v2, 0x1a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "t6"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1112
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/16 v2, 0x1b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "dr"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1113
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/16 v2, 0x1c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "dz"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1114
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->q:Ljava/util/Map;

    const/16 v2, 0x1d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "d8"

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1117
    :try_start_0
    invoke-direct {p0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->d()V

    .line 1118
    sput-boolean v1, Lcom/youdao/sdk/ydofflinetranslate/other/f;->t:Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1121
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private e(Ljava/lang/String;Ljava/util/List;I)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 633
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->l:[Ljava/util/Set;

    const/4 v1, 0x4

    aget-object v0, v0, v1

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 638
    :cond_0
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->o:[Ljava/util/Map;

    aget-object v0, v0, v1

    iget-object v2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->p:[Ljava/util/Map;

    aget-object v2, v2, v1

    invoke-direct {p0, v0, v2, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->b(Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 642
    invoke-direct {p0, p2, v0, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    :cond_1
    const-string v0, "ing"

    .line 645
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 646
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x3

    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->k(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 647
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 648
    invoke-direct {p0, v2}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->h(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 649
    invoke-direct {p0, v2, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 650
    invoke-direct {p0, p2, v2, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    .line 653
    :cond_2
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 654
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x3

    invoke-virtual {p1, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 655
    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->h(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 656
    invoke-direct {p0, v0, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 657
    invoke-direct {p0, p2, v0, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    .line 659
    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "e"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 660
    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->h(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a([Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 661
    invoke-direct {p0, v0, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 662
    invoke-direct {p0, p2, v0, p3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/List;Ljava/lang/String;I)V

    :cond_4
    return-void
.end method

.method private e(Ljava/lang/String;)[Ljava/lang/String;
    .locals 5

    .line 351
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->m:[Ljava/util/Map;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    iget-object v2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->n:[Ljava/util/Map;

    aget-object v2, v2, v1

    invoke-direct {p0, v0, v2, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 357
    :cond_0
    invoke-direct {p0, p1, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 358
    iget-object p1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a:[Ljava/lang/String;

    return-object p1

    .line 360
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-lt v0, v3, :cond_2

    const-string v0, "y"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 361
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v3

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(C)Z

    move-result v0

    if-nez v0, :cond_2

    new-array v0, v1, [Ljava/lang/String;

    .line 362
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v1

    invoke-virtual {p1, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "ies"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    return-object v0

    :cond_2
    const-string v0, "s"

    .line 365
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    const-string v4, "x"

    invoke-virtual {p1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    const-string v4, "sh"

    invoke-virtual {p1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    const-string v4, "ch"

    .line 366
    invoke-virtual {p1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    const-string v4, "z"

    invoke-virtual {p1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    .line 367
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v4, v3, :cond_3

    const-string v4, "o"

    invoke-virtual {p1, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 368
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v3

    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-direct {p0, v3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(C)Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_0

    :cond_3
    new-array v1, v1, [Ljava/lang/String;

    .line 372
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v2

    return-object v1

    :cond_4
    :goto_0
    new-array v0, v1, [Ljava/lang/String;

    .line 369
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "es"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    return-object v0
.end method

.method private f(Ljava/lang/String;)[Ljava/lang/String;
    .locals 6

    .line 426
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->m:[Ljava/util/Map;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    iget-object v2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->n:[Ljava/util/Map;

    aget-object v2, v2, v1

    invoke-direct {p0, v0, v2, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 432
    :cond_0
    invoke-direct {p0, p1, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 433
    iget-object p1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a:[Ljava/lang/String;

    return-object p1

    :cond_1
    const-string v0, "y"

    .line 435
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(C)Z

    move-result v0

    if-nez v0, :cond_2

    new-array v0, v3, [Ljava/lang/String;

    .line 436
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v3

    invoke-virtual {p1, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "ied"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    return-object v0

    .line 439
    :cond_2
    invoke-direct {p0, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->j(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "ed"

    if-eqz v0, :cond_3

    new-array v0, v3, [Ljava/lang/String;

    .line 440
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v3

    invoke-virtual {p1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    return-object v0

    :cond_3
    const-string v0, "e"

    .line 444
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    new-array v0, v3, [Ljava/lang/String;

    .line 445
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "d"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    return-object v0

    :cond_4
    new-array v0, v3, [Ljava/lang/String;

    .line 448
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    return-object v0
.end method

.method private g(Ljava/lang/String;)[Ljava/lang/String;
    .locals 6

    .line 512
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->m:[Ljava/util/Map;

    const/4 v1, 0x3

    aget-object v0, v0, v1

    iget-object v2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->n:[Ljava/util/Map;

    aget-object v2, v2, v1

    invoke-direct {p0, v0, v2, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 518
    :cond_0
    invoke-direct {p0, p1, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 519
    iget-object p1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a:[Ljava/lang/String;

    return-object p1

    :cond_1
    const-string v0, "y"

    .line 521
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(C)Z

    move-result v0

    if-nez v0, :cond_2

    new-array v0, v2, [Ljava/lang/String;

    .line 522
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v2

    invoke-virtual {p1, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "ied"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    return-object v0

    .line 525
    :cond_2
    invoke-direct {p0, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->j(Ljava/lang/String;)Z

    move-result v0

    const-string v3, "ed"

    if-eqz v0, :cond_3

    new-array v0, v2, [Ljava/lang/String;

    .line 526
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v2

    invoke-virtual {p1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    return-object v0

    :cond_3
    const-string v0, "e"

    .line 530
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    new-array v0, v2, [Ljava/lang/String;

    .line 531
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "d"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    return-object v0

    :cond_4
    new-array v0, v2, [Ljava/lang/String;

    .line 534
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    return-object v0
.end method

.method private h(Ljava/lang/String;)[Ljava/lang/String;
    .locals 6

    .line 599
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->m:[Ljava/util/Map;

    const/4 v1, 0x4

    aget-object v0, v0, v1

    iget-object v2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->n:[Ljava/util/Map;

    aget-object v2, v2, v1

    invoke-direct {p0, v0, v2, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 605
    :cond_0
    invoke-direct {p0, p1, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 606
    iget-object p1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a:[Ljava/lang/String;

    return-object p1

    .line 608
    :cond_1
    invoke-direct {p0, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->j(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "ing"

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    new-array v0, v3, [Ljava/lang/String;

    .line 609
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v3

    invoke-virtual {p1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    return-object v0

    .line 613
    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v4, 0x2

    if-lt v0, v4, :cond_4

    const-string v0, "e"

    .line 614
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 615
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v4

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(C)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 616
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v4

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v4, 0x75

    if-ne v0, v4, :cond_4

    :cond_3
    new-array v0, v3, [Ljava/lang/String;

    .line 617
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    sub-int/2addr v5, v3

    invoke-virtual {p1, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    return-object v0

    :cond_4
    new-array v0, v3, [Ljava/lang/String;

    .line 620
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v2

    return-object v0
.end method

.method private i(Ljava/lang/String;)Z
    .locals 4

    .line 910
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/f;->b:Lcom/youdao/sdk/ydofflinetranslate/other/e;

    invoke-virtual {v0, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/e;->a(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 911
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_1

    .line 912
    aget-object v3, v0, v2

    invoke-direct {p0, p1, v3}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private j(Ljava/lang/String;)Z
    .locals 3

    .line 925
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x3

    if-lt v0, v2, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(C)Z

    move-result v0

    if-nez v0, :cond_0

    .line 926
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(C)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 927
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-direct {p0, v0}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(C)Z

    move-result v0

    if-nez v0, :cond_0

    .line 928
    invoke-direct {p0, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->i(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private k(Ljava/lang/String;)Z
    .locals 4

    .line 940
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x4

    if-lt v0, v3, :cond_0

    .line 941
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 942
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x2

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v0, v3, :cond_0

    .line 943
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->j(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method


# virtual methods
.method public b(Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 170
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 171
    invoke-direct {p0, p1, v0, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->a(Ljava/lang/String;Ljava/util/List;I)V

    .line 172
    invoke-direct {p0, p1, v0, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->b(Ljava/lang/String;Ljava/util/List;I)V

    .line 173
    invoke-direct {p0, p1, v0, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->c(Ljava/lang/String;Ljava/util/List;I)V

    .line 174
    invoke-direct {p0, p1, v0, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->d(Ljava/lang/String;Ljava/util/List;I)V

    .line 175
    invoke-direct {p0, p1, v0, v1}, Lcom/youdao/sdk/ydofflinetranslate/other/f;->e(Ljava/lang/String;Ljava/util/List;I)V

    return-object v0
.end method
