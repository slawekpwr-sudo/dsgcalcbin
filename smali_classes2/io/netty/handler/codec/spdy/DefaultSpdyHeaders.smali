.class public Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;
.super Lio/netty/handler/codec/spdy/SpdyHeaders;
.source "DefaultSpdyHeaders.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;,
        Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderIterator;
    }
.end annotation


# static fields
.field private static final BUCKET_SIZE:I = 0x11


# instance fields
.field private final entries:[Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

.field private final head:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;


# direct methods
.method constructor <init>()V
    .locals 3

    .line 82
    invoke-direct {p0}, Lio/netty/handler/codec/spdy/SpdyHeaders;-><init>()V

    const/16 v0, 0x11

    new-array v0, v0, [Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    .line 79
    iput-object v0, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->entries:[Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    .line 80
    new-instance v0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    const/4 v1, 0x0

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1, v1}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->head:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    .line 83
    iget-object v0, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->head:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    iput-object v0, v0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->after:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    iput-object v0, v0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->before:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    return-void
.end method

.method static synthetic access$100(Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;)Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;
    .locals 0

    .line 28
    iget-object p0, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->head:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    return-object p0
.end method

.method private add0(IILjava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 100
    iget-object v0, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->entries:[Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    aget-object v1, v0, p2

    .line 102
    new-instance v2, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    invoke-direct {v2, p1, p3, p4}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    aput-object v2, v0, p2

    .line 103
    iput-object v1, v2, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->next:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    .line 106
    iget-object p1, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->head:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    invoke-virtual {v2, p1}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->addBefore(Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;)V

    return-void
.end method

.method private static eq(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 7

    .line 52
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 53
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    :cond_0
    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_0
    if-ltz v0, :cond_4

    .line 58
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    .line 59
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v3, v4, :cond_3

    const/16 v5, 0x5a

    const/16 v6, 0x41

    if-lt v3, v6, :cond_1

    if-gt v3, v5, :cond_1

    add-int/lit8 v3, v3, 0x20

    int-to-char v3, v3

    :cond_1
    if-lt v4, v6, :cond_2

    if-gt v4, v5, :cond_2

    add-int/lit8 v4, v4, 0x20

    int-to-char v4, v4

    :cond_2
    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_4
    return v1
.end method

.method private static hash(Ljava/lang/String;)I
    .locals 4

    .line 34
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_0
    if-ltz v0, :cond_1

    .line 35
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x41

    if-lt v2, v3, :cond_0

    const/16 v3, 0x5a

    if-gt v2, v3, :cond_0

    add-int/lit8 v2, v2, 0x20

    int-to-char v2, v2

    :cond_0
    mul-int/lit8 v1, v1, 0x1f

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    if-lez v1, :cond_2

    return v1

    :cond_2
    const/high16 p0, -0x80000000

    if-ne v1, p0, :cond_3

    const p0, 0x7fffffff

    return p0

    :cond_3
    neg-int p0, v1

    return p0
.end method

.method private static index(I)I
    .locals 0

    .line 76
    rem-int/lit8 p0, p0, 0x11

    return p0
.end method

.method private remove0(IILjava/lang/String;)V
    .locals 2

    .line 122
    iget-object v0, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->entries:[Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    aget-object v0, v0, p2

    if-nez v0, :cond_0

    return-void

    .line 128
    :cond_0
    :goto_0
    iget v1, v0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->hash:I

    if-ne v1, p1, :cond_2

    iget-object v1, v0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->key:Ljava/lang/String;

    invoke-static {p3, v1}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 129
    invoke-virtual {v0}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->remove()V

    .line 130
    iget-object v0, v0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->next:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    if-eqz v0, :cond_1

    .line 132
    iget-object v1, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->entries:[Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    aput-object v0, v1, p2

    goto :goto_0

    .line 135
    :cond_1
    iget-object p1, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->entries:[Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    const/4 p3, 0x0

    aput-object p3, p1, p2

    return-void

    .line 144
    :cond_2
    :goto_1
    iget-object p2, v0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->next:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    if-nez p2, :cond_3

    return-void

    .line 148
    :cond_3
    iget v1, p2, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->hash:I

    if-ne v1, p1, :cond_4

    iget-object v1, p2, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->key:Ljava/lang/String;

    invoke-static {p3, v1}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 149
    iget-object v1, p2, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->next:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    iput-object v1, v0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->next:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    .line 150
    invoke-virtual {p2}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->remove()V

    goto :goto_1

    :cond_4
    move-object v0, p2

    goto :goto_1
.end method

.method private static toString(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 299
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public add(Ljava/lang/String;Ljava/lang/Iterable;)Lio/netty/handler/codec/spdy/SpdyHeaders;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Iterable<",
            "*>;)",
            "Lio/netty/handler/codec/spdy/SpdyHeaders;"
        }
    .end annotation

    .line 279
    invoke-static {p1}, Lio/netty/handler/codec/spdy/SpdyCodecUtil;->validateHeaderValue(Ljava/lang/String;)V

    .line 280
    invoke-static {p1}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->hash(Ljava/lang/String;)I

    move-result v0

    .line 281
    invoke-static {v0}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->index(I)I

    move-result v1

    .line 282
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 283
    invoke-static {v2}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 284
    invoke-static {v2}, Lio/netty/handler/codec/spdy/SpdyCodecUtil;->validateHeaderValue(Ljava/lang/String;)V

    .line 285
    invoke-direct {p0, v0, v1, p1, v2}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->add0(IILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public add(Ljava/lang/String;Ljava/lang/Object;)Lio/netty/handler/codec/spdy/SpdyHeaders;
    .locals 2

    .line 88
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 89
    invoke-static {p1}, Lio/netty/handler/codec/spdy/SpdyCodecUtil;->validateHeaderName(Ljava/lang/String;)V

    .line 90
    invoke-static {p2}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 91
    invoke-static {p2}, Lio/netty/handler/codec/spdy/SpdyCodecUtil;->validateHeaderValue(Ljava/lang/String;)V

    .line 92
    invoke-static {p1}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->hash(Ljava/lang/String;)I

    move-result v0

    .line 93
    invoke-static {v0}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->index(I)I

    move-result v1

    .line 94
    invoke-direct {p0, v0, v1, p1, p2}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->add0(IILjava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public clear()Lio/netty/handler/codec/spdy/SpdyHeaders;
    .locals 3

    const/4 v0, 0x0

    .line 196
    :goto_0
    iget-object v1, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->entries:[Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    array-length v2, v1

    if-ge v0, v2, :cond_0

    const/4 v2, 0x0

    .line 197
    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 199
    :cond_0
    iget-object v0, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->head:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    iput-object v0, v0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->after:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    iput-object v0, v0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->before:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    return-object p0
.end method

.method public contains(Ljava/lang/String;)Z
    .locals 0

    .line 262
    invoke-virtual {p0, p1}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public entries()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 244
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 247
    iget-object v1, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->head:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    iget-object v1, v1, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->after:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    .line 248
    :goto_0
    iget-object v2, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->head:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    if-eq v1, v2, :cond_0

    .line 249
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 250
    iget-object v1, v1, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->after:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public get(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    if-eqz p1, :cond_2

    .line 209
    invoke-static {p1}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->hash(Ljava/lang/String;)I

    move-result v0

    .line 210
    invoke-static {v0}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->index(I)I

    move-result v1

    .line 211
    iget-object v2, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->entries:[Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    aget-object v1, v2, v1

    :goto_0
    if-eqz v1, :cond_1

    .line 213
    iget v2, v1, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->hash:I

    if-ne v2, v0, :cond_0

    iget-object v2, v1, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->key:Ljava/lang/String;

    invoke-static {p1, v2}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 214
    iget-object p1, v1, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->value:Ljava/lang/String;

    return-object p1

    .line 217
    :cond_0
    iget-object v1, v1, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->next:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1

    .line 206
    :cond_2
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "name"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getAll(Ljava/lang/String;)Ljava/util/List;
    .locals 4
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

    if-eqz p1, :cond_2

    .line 228
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    .line 230
    invoke-static {p1}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->hash(Ljava/lang/String;)I

    move-result v1

    .line 231
    invoke-static {v1}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->index(I)I

    move-result v2

    .line 232
    iget-object v3, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->entries:[Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    aget-object v2, v3, v2

    :goto_0
    if-eqz v2, :cond_1

    .line 234
    iget v3, v2, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->hash:I

    if-ne v3, v1, :cond_0

    iget-object v3, v2, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->key:Ljava/lang/String;

    invoke-static {p1, v3}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->eq(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 235
    iget-object v3, v2, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->value:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    .line 237
    :cond_0
    iget-object v2, v2, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->next:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    goto :goto_0

    :cond_1
    return-object v0

    .line 225
    :cond_2
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "name"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public isEmpty()Z
    .locals 2

    .line 292
    iget-object v0, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->head:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    iget-object v1, v0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->after:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 257
    new-instance v0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderIterator;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderIterator;-><init>(Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$1;)V

    return-object v0
.end method

.method public names()Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 267
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 269
    iget-object v1, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->head:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    iget-object v1, v1, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->after:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    .line 270
    :goto_0
    iget-object v2, p0, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->head:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    if-eq v1, v2, :cond_0

    .line 271
    iget-object v2, v1, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->key:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 272
    iget-object v1, v1, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;->after:Lio/netty/handler/codec/spdy/DefaultSpdyHeaders$HeaderEntry;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public remove(Ljava/lang/String;)Lio/netty/handler/codec/spdy/SpdyHeaders;
    .locals 2

    if-eqz p1, :cond_0

    .line 114
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 115
    invoke-static {p1}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->hash(Ljava/lang/String;)I

    move-result v0

    .line 116
    invoke-static {v0}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->index(I)I

    move-result v1

    .line 117
    invoke-direct {p0, v0, v1, p1}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->remove0(IILjava/lang/String;)V

    return-object p0

    .line 112
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "name"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public set(Ljava/lang/String;Ljava/lang/Iterable;)Lio/netty/handler/codec/spdy/SpdyHeaders;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Iterable<",
            "*>;)",
            "Lio/netty/handler/codec/spdy/SpdyHeaders;"
        }
    .end annotation

    if-eqz p2, :cond_2

    .line 176
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 177
    invoke-static {p1}, Lio/netty/handler/codec/spdy/SpdyCodecUtil;->validateHeaderName(Ljava/lang/String;)V

    .line 179
    invoke-static {p1}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->hash(Ljava/lang/String;)I

    move-result v0

    .line 180
    invoke-static {v0}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->index(I)I

    move-result v1

    .line 182
    invoke-direct {p0, v0, v1, p1}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->remove0(IILjava/lang/String;)V

    .line 183
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 187
    :cond_0
    invoke-static {v2}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 188
    invoke-static {v2}, Lio/netty/handler/codec/spdy/SpdyCodecUtil;->validateHeaderValue(Ljava/lang/String;)V

    .line 189
    invoke-direct {p0, v0, v1, p1, v2}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->add0(IILjava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    :goto_1
    return-object p0

    .line 173
    :cond_2
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "values"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public set(Ljava/lang/String;Ljava/lang/Object;)Lio/netty/handler/codec/spdy/SpdyHeaders;
    .locals 2

    .line 159
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 160
    invoke-static {p1}, Lio/netty/handler/codec/spdy/SpdyCodecUtil;->validateHeaderName(Ljava/lang/String;)V

    .line 161
    invoke-static {p2}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 162
    invoke-static {p2}, Lio/netty/handler/codec/spdy/SpdyCodecUtil;->validateHeaderValue(Ljava/lang/String;)V

    .line 163
    invoke-static {p1}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->hash(Ljava/lang/String;)I

    move-result v0

    .line 164
    invoke-static {v0}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->index(I)I

    move-result v1

    .line 165
    invoke-direct {p0, v0, v1, p1}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->remove0(IILjava/lang/String;)V

    .line 166
    invoke-direct {p0, v0, v1, p1, p2}, Lio/netty/handler/codec/spdy/DefaultSpdyHeaders;->add0(IILjava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method
