.class public Lcom/youdao/sdk/ydofflinetranslate/other/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static a:Lcom/youdao/sdk/ydofflinetranslate/other/b;


# instance fields
.field private b:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "[",
            "Lcom/youdao/sdk/ydofflinetranslate/other/a$c;",
            ">;"
        }
    .end annotation
.end field

.field private c:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/b;->b:Ljava/util/HashMap;

    .line 24
    iput-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/b;->c:Ljava/util/Queue;

    .line 27
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/b;->b:Ljava/util/HashMap;

    .line 28
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/b;->c:Ljava/util/Queue;

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)I
    .locals 4

    .line 122
    invoke-virtual {p0, p2}, Lcom/youdao/sdk/ydofflinetranslate/other/b;->b(Ljava/lang/String;)[Lcom/youdao/sdk/ydofflinetranslate/other/a$c;

    move-result-object v0

    .line 123
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 124
    invoke-direct {p0, v1, p2}, Lcom/youdao/sdk/ydofflinetranslate/other/b;->b(Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    const/4 v2, -0x1

    if-ltz p2, :cond_5

    .line 125
    array-length v3, v0

    if-lt p2, v3, :cond_0

    goto :goto_1

    .line 128
    :cond_0
    :goto_0
    array-length v3, v0

    if-ge p2, v3, :cond_2

    aget-object v3, v0, p2

    iget-object v3, v3, Lcom/youdao/sdk/ydofflinetranslate/other/a$c;->a:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 129
    aget-object v3, v0, p2

    iget-object v3, v3, Lcom/youdao/sdk/ydofflinetranslate/other/a$c;->a:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    return p2

    :cond_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 134
    :cond_2
    array-length p1, v0

    if-ge p2, p1, :cond_4

    add-int/lit8 p2, p2, -0x1

    .line 135
    aget-object p1, v0, p2

    iget-object p1, p1, Lcom/youdao/sdk/ydofflinetranslate/other/a$c;->a:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    return p2

    :cond_3
    return v2

    :cond_4
    add-int/lit8 p2, p2, -0x1

    .line 140
    array-length p1, v0

    if-ge p2, p1, :cond_5

    aget-object p1, v0, p2

    iget-object p1, p1, Lcom/youdao/sdk/ydofflinetranslate/other/a$c;->a:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    return p2

    :cond_5
    :goto_1
    return v2
.end method

.method public static a()Lcom/youdao/sdk/ydofflinetranslate/other/b;
    .locals 1

    .line 32
    sget-object v0, Lcom/youdao/sdk/ydofflinetranslate/other/b;->a:Lcom/youdao/sdk/ydofflinetranslate/other/b;

    if-nez v0, :cond_0

    .line 33
    new-instance v0, Lcom/youdao/sdk/ydofflinetranslate/other/b;

    invoke-direct {v0}, Lcom/youdao/sdk/ydofflinetranslate/other/b;-><init>()V

    sput-object v0, Lcom/youdao/sdk/ydofflinetranslate/other/b;->a:Lcom/youdao/sdk/ydofflinetranslate/other/b;

    .line 35
    :cond_0
    sget-object v0, Lcom/youdao/sdk/ydofflinetranslate/other/b;->a:Lcom/youdao/sdk/ydofflinetranslate/other/b;

    return-object v0
.end method

.method private b(Ljava/lang/String;Ljava/lang/String;)I
    .locals 4

    .line 161
    invoke-virtual {p0, p2}, Lcom/youdao/sdk/ydofflinetranslate/other/b;->b(Ljava/lang/String;)[Lcom/youdao/sdk/ydofflinetranslate/other/a$c;

    move-result-object p2

    .line 163
    array-length v0, p2

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    sub-int v2, v0, v1

    shr-int/lit8 v2, v2, 0x1

    add-int/2addr v2, v1

    .line 167
    aget-object v3, p2, v2

    iget-object v3, v3, Lcom/youdao/sdk/ydofflinetranslate/other/a$c;->a:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v3

    if-ltz v3, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    add-int/lit8 v1, v2, 0x1

    goto :goto_0

    .line 175
    :cond_1
    aget-object p2, p2, v1

    iget-object p2, p2, Lcom/youdao/sdk/ydofflinetranslate/other/a$c;->a:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    if-gez p1, :cond_2

    const/4 p1, -0x1

    return p1

    :cond_2
    return v1
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/String;Z)I
    .locals 1

    .line 64
    invoke-virtual {p0, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/b;->a(Ljava/lang/String;)Z

    move-result p3

    const/4 v0, -0x1

    if-nez p3, :cond_0

    return v0

    .line 73
    :cond_0
    invoke-direct {p0, p2, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/b;->a(Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    if-ne p2, v0, :cond_1

    return v0

    .line 78
    :cond_1
    invoke-virtual {p0, p1}, Lcom/youdao/sdk/ydofflinetranslate/other/b;->b(Ljava/lang/String;)[Lcom/youdao/sdk/ydofflinetranslate/other/a$c;

    move-result-object p1

    aget-object p1, p1, p2

    iget p1, p1, Lcom/youdao/sdk/ydofflinetranslate/other/a$c;->b:I

    return p1
.end method

.method public a(Ljava/lang/String;[Lcom/youdao/sdk/ydofflinetranslate/other/a$c;)V
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/b;->b:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    iget-object p2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/b;->c:Ljava/util/Queue;

    invoke-interface {p2, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 45
    iget-object p1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/b;->c:Ljava/util/Queue;

    invoke-interface {p1}, Ljava/util/Queue;->size()I

    move-result p1

    const/16 p2, 0x32

    if-le p1, p2, :cond_0

    .line 46
    iget-object p1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/b;->c:Ljava/util/Queue;

    invoke-interface {p1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 47
    invoke-static {p1}, Lcom/youdao/sdk/ydofflinetranslate/other/d;->a(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 48
    iget-object p1, p0, Lcom/youdao/sdk/ydofflinetranslate/other/b;->b:Ljava/util/HashMap;

    iget-object p2, p0, Lcom/youdao/sdk/ydofflinetranslate/other/b;->c:Ljava/util/Queue;

    invoke-interface {p2}, Ljava/util/Queue;->peek()Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public a(Ljava/lang/String;)Z
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/b;->b:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public b(Ljava/lang/String;)[Lcom/youdao/sdk/ydofflinetranslate/other/a$c;
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/youdao/sdk/ydofflinetranslate/other/b;->b:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/youdao/sdk/ydofflinetranslate/other/a$c;

    return-object p1
.end method
