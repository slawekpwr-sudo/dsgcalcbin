.class public Lcom/mob/commons/cc/s;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;>;"
        }
    .end annotation
.end field


# instance fields
.field private final b:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "[[",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private final c:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Class<",
            "*>;",
            "Lcom/mob/commons/cc/r<",
            "*>;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 21
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/mob/commons/cc/s;->a:Ljava/util/HashMap;

    .line 22
    sget-object v0, Lcom/mob/commons/cc/s;->a:Ljava/util/HashMap;

    const-string v1, "003=di3ei"

    invoke-static {v1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    sget-object v0, Lcom/mob/commons/cc/s;->a:Ljava/util/HashMap;

    const-string v1, "006-dceddgfe7gf"

    invoke-static {v1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    sget-object v0, Lcom/mob/commons/cc/s;->a:Ljava/util/HashMap;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-string v2, "long"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    sget-object v0, Lcom/mob/commons/cc/s;->a:Ljava/util/HashMap;

    const-string v1, "005AefZgDedKdi"

    invoke-static {v1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    sget-object v0, Lcom/mob/commons/cc/s;->a:Ljava/util/HashMap;

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const-string v2, "boolean"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    sget-object v0, Lcom/mob/commons/cc/s;->a:Ljava/util/HashMap;

    sget-object v1, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    const-string v2, "short"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    sget-object v0, Lcom/mob/commons/cc/s;->a:Ljava/util/HashMap;

    sget-object v1, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    const-string v2, "byte"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    sget-object v0, Lcom/mob/commons/cc/s;->a:Ljava/util/HashMap;

    const-string v1, "004chd*dj"

    invoke-static {v1}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    sget-object v0, Lcom/mob/commons/cc/s;->a:Ljava/util/HashMap;

    sget-object v1, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    const-string/jumbo v2, "void"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mob/commons/cc/s;->b:Ljava/util/HashMap;

    .line 35
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mob/commons/cc/s;->c:Ljava/util/HashMap;

    .line 36
    const-class v0, Lcom/mob/commons/cc/x$a;

    const-class v1, Lcom/mob/commons/cc/x$a;

    invoke-virtual {p0, v0, v1}, Lcom/mob/commons/cc/s;->a(Ljava/lang/Class;Ljava/lang/Class;)V

    return-void
.end method

.method private a(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 242
    sget-object v0, Lcom/mob/commons/cc/s;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    if-nez v0, :cond_0

    .line 245
    :try_start_0
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    const/4 p1, 0x0

    return-object p1

    :cond_0
    return-object v0
.end method

.method private b(Ljava/lang/Class;Ljava/lang/Class;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    .line 150
    sget-object v0, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    if-ne p1, v0, :cond_0

    const-class v0, Ljava/lang/Byte;

    if-eq p2, v0, :cond_7

    :cond_0
    sget-object v0, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    if-ne p1, v0, :cond_1

    const-class v0, Ljava/lang/Short;

    if-eq p2, v0, :cond_7

    const-class v0, Ljava/lang/Byte;

    if-eq p2, v0, :cond_7

    const-class v0, Ljava/lang/Character;

    if-eq p2, v0, :cond_7

    :cond_1
    sget-object v0, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    if-ne p1, v0, :cond_2

    const-class v0, Ljava/lang/Character;

    if-eq p2, v0, :cond_7

    const-class v0, Ljava/lang/Short;

    if-eq p2, v0, :cond_7

    const-class v0, Ljava/lang/Byte;

    if-eq p2, v0, :cond_7

    :cond_2
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne p1, v0, :cond_3

    const-class v0, Ljava/lang/Integer;

    if-eq p2, v0, :cond_7

    const-class v0, Ljava/lang/Short;

    if-eq p2, v0, :cond_7

    const-class v0, Ljava/lang/Byte;

    if-eq p2, v0, :cond_7

    const-class v0, Ljava/lang/Character;

    if-eq p2, v0, :cond_7

    :cond_3
    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne p1, v0, :cond_4

    const-class v0, Ljava/lang/Long;

    if-eq p2, v0, :cond_7

    const-class v0, Ljava/lang/Integer;

    if-eq p2, v0, :cond_7

    const-class v0, Ljava/lang/Short;

    if-eq p2, v0, :cond_7

    const-class v0, Ljava/lang/Byte;

    if-eq p2, v0, :cond_7

    const-class v0, Ljava/lang/Character;

    if-eq p2, v0, :cond_7

    :cond_4
    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-ne p1, v0, :cond_5

    const-class v0, Ljava/lang/Float;

    if-eq p2, v0, :cond_7

    const-class v0, Ljava/lang/Long;

    if-eq p2, v0, :cond_7

    const-class v0, Ljava/lang/Integer;

    if-eq p2, v0, :cond_7

    const-class v0, Ljava/lang/Short;

    if-eq p2, v0, :cond_7

    const-class v0, Ljava/lang/Byte;

    if-eq p2, v0, :cond_7

    const-class v0, Ljava/lang/Character;

    if-eq p2, v0, :cond_7

    :cond_5
    sget-object v0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    if-ne p1, v0, :cond_6

    const-class v0, Ljava/lang/Double;

    if-eq p2, v0, :cond_7

    const-class v0, Ljava/lang/Float;

    if-eq p2, v0, :cond_7

    const-class v0, Ljava/lang/Long;

    if-eq p2, v0, :cond_7

    const-class v0, Ljava/lang/Integer;

    if-eq p2, v0, :cond_7

    const-class v0, Ljava/lang/Short;

    if-eq p2, v0, :cond_7

    const-class v0, Ljava/lang/Byte;

    if-eq p2, v0, :cond_7

    const-class v0, Ljava/lang/Character;

    if-eq p2, v0, :cond_7

    :cond_6
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne p1, v0, :cond_8

    const-class p1, Ljava/lang/Boolean;

    if-ne p2, p1, :cond_8

    :cond_7
    const/4 p1, 0x1

    goto :goto_0

    :cond_8
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method public a(Ljava/lang/Class;[Ljava/lang/Object;[[Z)Ljava/lang/reflect/Constructor;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            "[[Z)",
            "Ljava/lang/reflect/Constructor;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 175
    iget-object v0, p0, Lcom/mob/commons/cc/s;->b:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    if-eqz v0, :cond_3

    const-string v1, "<init>"

    .line 177
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Ljava/lang/String;

    if-eqz v0, :cond_3

    .line 179
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v4, v0, v3

    .line 180
    array-length v5, v4

    const/4 v6, 0x1

    sub-int/2addr v5, v6

    array-length v7, p2

    if-ne v5, v7, :cond_2

    .line 181
    array-length v5, p2

    new-array v5, v5, [Ljava/lang/Class;

    const/4 v7, 0x0

    .line 183
    :goto_1
    array-length v8, v5

    if-ge v7, v8, :cond_1

    add-int/lit8 v8, v7, 0x1

    .line 184
    aget-object v9, v4, v8

    invoke-direct {p0, v9}, Lcom/mob/commons/cc/s;->a(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    aput-object v9, v5, v7

    .line 185
    aget-object v7, v5, v7

    if-nez v7, :cond_0

    const/4 v4, 0x1

    goto :goto_2

    :cond_0
    move v7, v8

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_2
    if-nez v4, :cond_2

    new-array v4, v6, [Z

    .line 192
    invoke-virtual {p0, v5, p2, v4}, Lcom/mob/commons/cc/s;->a([Ljava/lang/Class;[Ljava/lang/Object;[Z)[Z

    move-result-object v7

    if-eqz v7, :cond_2

    .line 194
    aput-object v7, p3, v2

    .line 195
    aput-object v4, p3, v6

    .line 196
    invoke-virtual {p1, v5}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    return-object p1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method public a(Ljava/lang/Class;Ljava/lang/String;Z[Ljava/lang/Object;[[Z)Ljava/lang/reflect/Method;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "Z[",
            "Ljava/lang/Object;",
            "[[Z)",
            "Ljava/lang/reflect/Method;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 208
    iget-object v0, p0, Lcom/mob/commons/cc/s;->b:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    if-eqz v0, :cond_5

    .line 210
    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Ljava/lang/String;

    if-eqz v0, :cond_5

    .line 212
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_5

    aget-object v4, v0, v3

    .line 213
    aget-object v5, v4, v2

    const/4 v6, 0x1

    if-eqz v5, :cond_0

    const/4 v5, 0x1

    goto :goto_1

    :cond_0
    const/4 v5, 0x0

    :goto_1
    if-ne p3, v5, :cond_1

    const/4 v5, 0x1

    goto :goto_2

    :cond_1
    const/4 v5, 0x0

    :goto_2
    if-eqz v5, :cond_4

    .line 214
    array-length v5, v4

    sub-int/2addr v5, v6

    array-length v7, p4

    if-ne v5, v7, :cond_4

    .line 215
    array-length v5, p4

    new-array v5, v5, [Ljava/lang/Class;

    const/4 v7, 0x0

    .line 217
    :goto_3
    array-length v8, v5

    if-ge v7, v8, :cond_3

    add-int/lit8 v8, v7, 0x1

    .line 218
    aget-object v9, v4, v8

    invoke-direct {p0, v9}, Lcom/mob/commons/cc/s;->a(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v9

    aput-object v9, v5, v7

    .line 219
    aget-object v7, v5, v7

    if-nez v7, :cond_2

    const/4 v4, 0x1

    goto :goto_4

    :cond_2
    move v7, v8

    goto :goto_3

    :cond_3
    const/4 v4, 0x0

    :goto_4
    if-nez v4, :cond_4

    new-array v4, v6, [Z

    .line 226
    invoke-virtual {p0, v5, p4, v4}, Lcom/mob/commons/cc/s;->a([Ljava/lang/Class;[Ljava/lang/Object;[Z)[Z

    move-result-object v7

    if-eqz v7, :cond_4

    .line 228
    aput-object v7, p5, v2

    .line 229
    aput-object v4, p5, v6

    .line 230
    invoke-virtual {p1, p2, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    return-object p1

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_5
    const/4 p1, 0x0

    return-object p1
.end method

.method public a(Ljava/lang/Class;Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Class<",
            "+",
            "Lcom/mob/commons/cc/r<",
            "*>;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    new-array v1, v0, [Ljava/lang/Class;

    .line 90
    invoke-virtual {p2, v1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p2

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p2, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mob/commons/cc/r;

    .line 91
    iget-object v0, p0, Lcom/mob/commons/cc/s;->c:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    .line 92
    iget-object v0, p0, Lcom/mob/commons/cc/s;->c:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public a([B)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const-string v0, "+"

    .line 40
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 41
    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 42
    new-instance p1, Ljava/io/InputStreamReader;

    const-string/jumbo v3, "utf-8"

    invoke-direct {p1, v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 43
    new-instance v2, Ljava/io/BufferedReader;

    invoke-direct {v2, p1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 45
    :try_start_0
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    move-object v4, v3

    :goto_0
    if-eqz p1, :cond_7

    const/4 v5, 0x2

    const/4 v6, 0x0

    .line 48
    invoke-virtual {p1, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 49
    invoke-virtual {p1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const-string v8, ":P"

    .line 50
    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v9, "#"

    if-eqz v8, :cond_0

    .line 51
    :try_start_1
    invoke-virtual {p1, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_5

    :cond_0
    const-string v8, ":C"

    .line 52
    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 53
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 54
    iget-object v4, p0, Lcom/mob/commons/cc/s;->b:Ljava/util/HashMap;

    invoke-virtual {v4, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/HashMap;

    if-nez v4, :cond_6

    .line 56
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 57
    iget-object v5, p0, Lcom/mob/commons/cc/s;->b:Ljava/util/HashMap;

    invoke-virtual {v5, p1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    .line 60
    :cond_1
    invoke-virtual {p1, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 61
    aget-object v7, p1, v6

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    const/4 v8, 0x1

    .line 62
    aget-object v9, p1, v8

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    new-array v9, v9, [[Ljava/lang/String;

    .line 63
    :goto_1
    array-length v10, p1

    if-ge v5, v10, :cond_5

    .line 64
    aget-object v10, p1, v5

    invoke-virtual {v10, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_2

    move-object v10, v0

    goto :goto_2

    :cond_2
    move-object v10, v3

    .line 65
    :goto_2
    aget-object v11, p1, v5

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    if-le v11, v8, :cond_4

    .line 66
    aget-object v11, p1, v5

    invoke-virtual {v11, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    const-string v12, ","

    invoke-virtual {v11, v12}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    .line 67
    array-length v12, v11

    add-int/2addr v12, v8

    new-array v12, v12, [Ljava/lang/String;

    .line 68
    aput-object v10, v12, v6

    const/4 v10, 0x0

    .line 69
    :goto_3
    array-length v13, v11

    if-ge v10, v13, :cond_3

    add-int/lit8 v13, v10, 0x1

    .line 70
    aget-object v10, v11, v10

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    aput-object v10, v12, v13

    move v10, v13

    goto :goto_3

    :cond_3
    add-int/lit8 v10, v5, -0x2

    .line 72
    aput-object v12, v9, v10

    goto :goto_4

    :cond_4
    add-int/lit8 v11, v5, -0x2

    new-array v12, v8, [Ljava/lang/String;

    aput-object v10, v12, v6

    .line 74
    aput-object v12, v9, v11

    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 77
    :cond_5
    invoke-virtual {v4, v7, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    :cond_6
    :goto_5
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto/16 :goto_0

    .line 84
    :cond_7
    :goto_6
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    goto :goto_7

    .line 82
    :catchall_0
    :try_start_2
    iget-object p1, p0, Lcom/mob/commons/cc/s;->b:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_6

    :goto_7
    return-void

    :catchall_1
    move-exception p1

    .line 84
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 85
    throw p1
.end method

.method public a(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/commons/cc/q;)Z
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            "Lcom/mob/commons/cc/q;",
            ")Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x0

    move-object v1, v0

    move-object v0, p2

    :goto_0
    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 102
    const-class v2, Ljava/lang/Object;

    if-eq v0, v2, :cond_0

    move-object v9, p0

    .line 103
    iget-object v1, v9, Lcom/mob/commons/cc/s;->c:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mob/commons/cc/r;

    .line 104
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v9, p0

    const/4 v0, 0x0

    if-eqz v1, :cond_3

    const/4 v2, 0x1

    new-array v10, v2, [Z

    new-array v11, v2, [Ljava/lang/Object;

    new-array v12, v2, [Ljava/lang/Throwable;

    move-object v2, p1

    move-object v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object v6, v10

    move-object v7, v11

    move-object v8, v12

    .line 110
    invoke-interface/range {v1 .. v8}, Lcom/mob/commons/cc/r;->a(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;[Z[Ljava/lang/Object;[Ljava/lang/Throwable;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 112
    aget-object v2, v12, v0

    if-nez v2, :cond_1

    .line 114
    aget-boolean v2, v10, v0

    if-nez v2, :cond_2

    .line 115
    aget-object v0, v11, v0

    move-object/from16 v2, p5

    invoke-virtual {v2, v0}, Lcom/mob/commons/cc/q;->a(Ljava/lang/Object;)V

    goto :goto_1

    .line 113
    :cond_1
    aget-object v0, v12, v0

    throw v0

    :cond_2
    :goto_1
    move v0, v1

    :cond_3
    return v0
.end method

.method public a(Lcom/mob/commons/cc/q;[Ljava/lang/Class;[Ljava/lang/Object;[Z)[Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mob/commons/cc/q;",
            "[",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            "[Z)[",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 161
    array-length v0, p4

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 162
    :goto_0
    array-length v3, p4

    if-ge v2, v3, :cond_2

    .line 163
    aget-object v3, p3, v2

    if-eqz v3, :cond_1

    .line 164
    aget-boolean v3, p4, v2

    if-eqz v3, :cond_0

    .line 165
    aget-object v3, p3, v2

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    aget-object v6, p2, v2

    aput-object v6, v5, v1

    invoke-virtual {p1, v3, v4, v5}, Lcom/mob/commons/cc/q;->a(Ljava/lang/Object;Z[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v0, v2

    goto :goto_1

    .line 167
    :cond_0
    aget-object v3, p3, v2

    aput-object v3, v0, v2

    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public a([Ljava/lang/Class;[Ljava/lang/Object;[Z)[Z
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            "[Z)[Z"
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 124
    aput-boolean v0, p3, v1

    .line 125
    array-length v2, p1

    array-length v3, p2

    const/4 v4, 0x0

    if-ne v2, v3, :cond_4

    .line 126
    array-length v2, p1

    new-array v2, v2, [Z

    const/4 v3, 0x0

    .line 127
    :goto_0
    array-length v5, p2

    if-ge v3, v5, :cond_3

    .line 128
    aget-object v5, p2, v3

    if-eqz v5, :cond_2

    .line 130
    aget-object v6, p1, v3

    .line 131
    invoke-virtual {v6}, Ljava/lang/Class;->isInterface()Z

    move-result v7

    if-eqz v7, :cond_0

    instance-of v7, v5, Lcom/mob/commons/cc/x;

    if-eqz v7, :cond_0

    .line 132
    aput-boolean v0, v2, v3

    .line 133
    aput-boolean v1, p3, v1

    goto :goto_1

    .line 135
    :cond_0
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    .line 136
    invoke-direct {p0, v6, v5}, Lcom/mob/commons/cc/s;->b(Ljava/lang/Class;Ljava/lang/Class;)Z

    move-result v7

    if-nez v7, :cond_1

    invoke-virtual {v6, v5}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 137
    :cond_1
    aput-boolean v1, v2, v3

    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    move-object v4, v2

    :cond_4
    return-object v4
.end method
