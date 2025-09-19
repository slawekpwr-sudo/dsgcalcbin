.class public final Lorg/apache/tools/ant/types/selectors/SelectorUtils;
.super Ljava/lang/Object;
.source "SelectorUtils.java"


# static fields
.field private static final FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

.field private static instance:Lorg/apache/tools/ant/types/selectors/SelectorUtils;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 41
    new-instance v0, Lorg/apache/tools/ant/types/selectors/SelectorUtils;

    invoke-direct {v0}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;-><init>()V

    sput-object v0, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->instance:Lorg/apache/tools/ant/types/selectors/SelectorUtils;

    .line 42
    invoke-static {}, Lorg/apache/tools/ant/util/FileUtils;->getFileUtils()Lorg/apache/tools/ant/util/FileUtils;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lorg/apache/tools/ant/types/selectors/SelectorUtils;
    .locals 1

    .line 55
    sget-object v0, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->instance:Lorg/apache/tools/ant/types/selectors/SelectorUtils;

    return-object v0
.end method

.method public static hasWildcards(Ljava/lang/String;)Z
    .locals 2

    const/16 v0, 0x2a

    .line 666
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    const/16 v0, 0x3f

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-eq p0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static isOutOfDate(Ljava/io/File;Ljava/io/File;I)Z
    .locals 7

    .line 580
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 583
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    return v2

    .line 586
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    int-to-long v5, p2

    sub-long/2addr v3, v5

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide p0

    cmp-long p2, v3, p0

    if-lez p2, :cond_2

    return v2

    :cond_2
    return v1
.end method

.method public static isOutOfDate(Lorg/apache/tools/ant/types/Resource;Lorg/apache/tools/ant/types/Resource;I)Z
    .locals 2

    int-to-long v0, p2

    .line 608
    invoke-static {p0, p1, v0, v1}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->isOutOfDate(Lorg/apache/tools/ant/types/Resource;Lorg/apache/tools/ant/types/Resource;J)Z

    move-result p0

    return p0
.end method

.method public static isOutOfDate(Lorg/apache/tools/ant/types/Resource;Lorg/apache/tools/ant/types/Resource;J)Z
    .locals 6

    .line 627
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->getLastModified()J

    move-result-wide v0

    .line 631
    instance-of v2, p0, Lorg/apache/tools/ant/types/resources/FileResource;

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_0

    cmp-long p0, v0, v3

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/Resource;->isExists()Z

    .line 634
    :goto_0
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Resource;->getLastModified()J

    move-result-wide p0

    const/4 v2, 0x1

    cmp-long v5, p0, v3

    if-nez v5, :cond_1

    return v2

    :cond_1
    sub-long/2addr v0, p2

    cmp-long p2, v0, p0

    if-lez p2, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    return v2
.end method

.method public static match(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x1

    .line 309
    invoke-static {p0, p1, v0}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->match(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static match(Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 17

    .line 331
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    .line 332
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v1

    .line 334
    array-length v2, v0

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    .line 336
    array-length v4, v1

    sub-int/2addr v4, v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 340
    :goto_0
    array-length v7, v0

    const/16 v8, 0x2a

    if-ge v6, v7, :cond_1

    .line 341
    aget-char v7, v0, v6

    if-ne v7, v8, :cond_0

    const/4 v6, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    const/4 v6, 0x0

    :goto_1
    const/16 v7, 0x3f

    if-nez v6, :cond_6

    if-eq v2, v4, :cond_2

    return v5

    :cond_2
    const/4 v4, 0x0

    :goto_2
    if-gt v4, v2, :cond_5

    .line 353
    aget-char v6, v0, v4

    if-eq v6, v7, :cond_4

    if-eqz p2, :cond_3

    .line 355
    aget-char v8, v1, v4

    if-eq v6, v8, :cond_3

    return v5

    :cond_3
    if-nez p2, :cond_4

    .line 358
    invoke-static {v6}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v6

    aget-char v8, v1, v4

    invoke-static {v8}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v8

    if-eq v6, v8, :cond_4

    return v5

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_5
    return v3

    :cond_6
    if-nez v2, :cond_7

    return v3

    :cond_7
    const/4 v6, 0x0

    const/4 v9, 0x0

    .line 372
    :goto_3
    aget-char v10, v0, v6

    if-eq v10, v8, :cond_a

    if-gt v9, v4, :cond_a

    if-eq v10, v7, :cond_9

    if-eqz p2, :cond_8

    .line 374
    aget-char v11, v1, v9

    if-eq v10, v11, :cond_8

    return v5

    :cond_8
    if-nez p2, :cond_9

    .line 377
    invoke-static {v10}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v10

    aget-char v11, v1, v9

    invoke-static {v11}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v11

    if-eq v10, v11, :cond_9

    return v5

    :cond_9
    add-int/lit8 v6, v6, 0x1

    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    :cond_a
    if-le v9, v4, :cond_d

    :goto_4
    if-gt v6, v2, :cond_c

    .line 389
    aget-char v1, v0, v6

    if-eq v1, v8, :cond_b

    return v5

    :cond_b
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_c
    return v3

    .line 397
    :cond_d
    :goto_5
    aget-char v10, v0, v2

    if-eq v10, v8, :cond_10

    if-gt v9, v4, :cond_10

    if-eq v10, v7, :cond_f

    if-eqz p2, :cond_e

    .line 399
    aget-char v11, v1, v4

    if-eq v10, v11, :cond_e

    return v5

    :cond_e
    if-nez p2, :cond_f

    .line 402
    invoke-static {v10}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v10

    aget-char v11, v1, v4

    invoke-static {v11}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v11

    if-eq v10, v11, :cond_f

    return v5

    :cond_f
    add-int/lit8 v2, v2, -0x1

    add-int/lit8 v4, v4, -0x1

    goto :goto_5

    :cond_10
    if-le v9, v4, :cond_13

    :goto_6
    if-gt v6, v2, :cond_12

    .line 414
    aget-char v1, v0, v6

    if-eq v1, v8, :cond_11

    return v5

    :cond_11
    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    :cond_12
    return v3

    :cond_13
    :goto_7
    if-eq v6, v2, :cond_1c

    if-gt v9, v4, :cond_1c

    add-int/lit8 v10, v6, 0x1

    move v11, v10

    :goto_8
    const/4 v12, -0x1

    if-gt v11, v2, :cond_15

    .line 426
    aget-char v13, v0, v11

    if-ne v13, v8, :cond_14

    goto :goto_9

    :cond_14
    add-int/lit8 v11, v11, 0x1

    goto :goto_8

    :cond_15
    const/4 v11, -0x1

    :goto_9
    if-ne v11, v10, :cond_16

    move v6, v10

    goto :goto_7

    :cond_16
    sub-int v10, v11, v6

    sub-int/2addr v10, v3

    sub-int v13, v4, v9

    add-int/2addr v13, v3

    const/4 v14, 0x0

    :goto_a
    sub-int v15, v13, v10

    if-gt v14, v15, :cond_1a

    const/4 v15, 0x0

    :goto_b
    if-ge v15, v10, :cond_19

    add-int v16, v6, v15

    add-int/lit8 v16, v16, 0x1

    .line 444
    aget-char v3, v0, v16

    if-eq v3, v7, :cond_18

    if-eqz p2, :cond_17

    add-int v16, v9, v14

    add-int v16, v16, v15

    .line 446
    aget-char v7, v1, v16

    if-eq v3, v7, :cond_17

    goto :goto_c

    :cond_17
    if-nez p2, :cond_18

    .line 450
    invoke-static {v3}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v3

    add-int v7, v9, v14

    add-int/2addr v7, v15

    aget-char v7, v1, v7

    invoke-static {v7}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v7

    if-eq v3, v7, :cond_18

    :goto_c
    add-int/lit8 v14, v14, 0x1

    const/4 v3, 0x1

    const/16 v7, 0x3f

    goto :goto_a

    :cond_18
    add-int/lit8 v15, v15, 0x1

    const/4 v3, 0x1

    const/16 v7, 0x3f

    goto :goto_b

    :cond_19
    add-int v3, v9, v14

    goto :goto_d

    :cond_1a
    const/4 v3, -0x1

    :goto_d
    if-ne v3, v12, :cond_1b

    return v5

    :cond_1b
    add-int v9, v3, v10

    move v6, v11

    const/4 v3, 0x1

    const/16 v7, 0x3f

    goto :goto_7

    :cond_1c
    :goto_e
    if-gt v6, v2, :cond_1e

    .line 473
    aget-char v1, v0, v6

    if-eq v1, v8, :cond_1d

    return v5

    :cond_1d
    add-int/lit8 v6, v6, 0x1

    goto :goto_e

    :cond_1e
    const/4 v1, 0x1

    return v1
.end method

.method public static matchPath(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x1

    .line 156
    invoke-static {p0, p1, v0}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->matchPath(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static matchPath(Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 17

    move/from16 v0, p2

    .line 174
    invoke-static/range {p0 .. p0}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->tokenizePathAsArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 175
    invoke-static/range {p1 .. p1}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->tokenizePathAsArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    .line 178
    array-length v3, v1

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    .line 180
    array-length v5, v2

    sub-int/2addr v5, v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_0
    const-string v9, "**"

    if-gt v7, v3, :cond_2

    if-gt v8, v5, :cond_2

    .line 184
    aget-object v10, v1, v7

    .line 185
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_0

    goto :goto_1

    .line 188
    :cond_0
    aget-object v9, v2, v8

    invoke-static {v10, v9, v0}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->match(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-nez v9, :cond_1

    return v6

    :cond_1
    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-le v8, v5, :cond_5

    :goto_2
    if-gt v7, v3, :cond_4

    .line 199
    aget-object v0, v1, v7

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    return v6

    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_4
    return v4

    :cond_5
    if-le v7, v3, :cond_6

    return v6

    :cond_6
    :goto_3
    if-gt v7, v3, :cond_9

    if-gt v8, v5, :cond_9

    .line 217
    aget-object v10, v1, v3

    .line 218
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7

    goto :goto_4

    .line 221
    :cond_7
    aget-object v11, v2, v5

    invoke-static {v10, v11, v0}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->match(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v10

    if-nez v10, :cond_8

    return v6

    :cond_8
    add-int/lit8 v3, v3, -0x1

    add-int/lit8 v5, v5, -0x1

    goto :goto_3

    :cond_9
    :goto_4
    if-le v8, v5, :cond_c

    :goto_5
    if-gt v7, v3, :cond_b

    .line 232
    aget-object v0, v1, v7

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    return v6

    :cond_a
    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    :cond_b
    return v4

    :cond_c
    :goto_6
    if-eq v7, v3, :cond_14

    if-gt v8, v5, :cond_14

    add-int/lit8 v10, v7, 0x1

    move v11, v10

    :goto_7
    const/4 v12, -0x1

    if-gt v11, v3, :cond_e

    .line 244
    aget-object v13, v1, v11

    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_d

    goto :goto_8

    :cond_d
    add-int/lit8 v11, v11, 0x1

    goto :goto_7

    :cond_e
    const/4 v11, -0x1

    :goto_8
    if-ne v11, v10, :cond_f

    move v7, v10

    goto :goto_6

    :cond_f
    sub-int v10, v11, v7

    sub-int/2addr v10, v4

    sub-int v13, v5, v8

    add-int/2addr v13, v4

    const/4 v14, 0x0

    :goto_9
    sub-int v15, v13, v10

    if-gt v14, v15, :cond_12

    const/4 v15, 0x0

    :goto_a
    if-ge v15, v10, :cond_11

    add-int v16, v7, v15

    add-int/lit8 v16, v16, 0x1

    .line 262
    aget-object v4, v1, v16

    add-int v16, v8, v14

    add-int v16, v16, v15

    .line 263
    aget-object v6, v2, v16

    .line 264
    invoke-static {v4, v6, v0}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->match(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_10

    add-int/lit8 v14, v14, 0x1

    const/4 v4, 0x1

    const/4 v6, 0x0

    goto :goto_9

    :cond_10
    add-int/lit8 v15, v15, 0x1

    const/4 v4, 0x1

    const/4 v6, 0x0

    goto :goto_a

    :cond_11
    add-int v4, v8, v14

    goto :goto_b

    :cond_12
    const/4 v4, -0x1

    :goto_b
    if-ne v4, v12, :cond_13

    const/4 v6, 0x0

    return v6

    :cond_13
    const/4 v6, 0x0

    add-int v8, v4, v10

    move v7, v11

    const/4 v4, 0x1

    goto :goto_6

    :cond_14
    :goto_c
    if-gt v7, v3, :cond_16

    .line 284
    aget-object v0, v1, v7

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    return v6

    :cond_15
    add-int/lit8 v7, v7, 0x1

    goto :goto_c

    :cond_16
    const/4 v0, 0x1

    return v0
.end method

.method public static matchPatternStart(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x1

    .line 75
    invoke-static {p0, p1, v0}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->matchPatternStart(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static matchPatternStart(Ljava/lang/String;Ljava/lang/String;Z)Z
    .locals 8

    .line 102
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    .line 107
    :cond_0
    invoke-static {p0}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->tokenizePathAsArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 108
    invoke-static {p1}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->tokenizePathAsArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 111
    array-length v0, p0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .line 113
    array-length v3, p1

    sub-int/2addr v3, v1

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-gt v4, v0, :cond_3

    if-gt v5, v3, :cond_3

    .line 117
    aget-object v6, p0, v4

    const-string v7, "**"

    .line 118
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_1

    .line 121
    :cond_1
    aget-object v7, p1, v5

    invoke-static {v6, v7, p2}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->match(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_2

    return v2

    :cond_2
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    if-le v5, v3, :cond_4

    return v1

    :cond_4
    if-le v4, v0, :cond_5

    return v2

    :cond_5
    return v1
.end method

.method public static removeWhitespace(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 650
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    if-eqz p0, :cond_0

    .line 652
    new-instance v1, Ljava/util/StringTokenizer;

    invoke-direct {v1, p0}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;)V

    .line 653
    :goto_0
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 654
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 657
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static rtrimWildcardTokens(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 675
    invoke-static {p0}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->tokenizePathAsArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 676
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v1, 0x0

    .line 677
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_2

    .line 678
    aget-object v2, p0, v1

    invoke-static {v2}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->hasWildcards(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    if-lez v1, :cond_1

    .line 681
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->charAt(I)C

    move-result v2

    sget-char v3, Ljava/io/File;->separatorChar:C

    if-eq v2, v3, :cond_1

    .line 682
    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 684
    :cond_1
    aget-object v2, p0, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 686
    :cond_2
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static tokenizePath(Ljava/lang/String;)Ljava/util/Vector;
    .locals 1

    .line 489
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-static {p0, v0}, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->tokenizePath(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Vector;

    move-result-object p0

    return-object p0
.end method

.method public static tokenizePath(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Vector;
    .locals 2

    .line 502
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    .line 503
    invoke-static {p0}, Lorg/apache/tools/ant/util/FileUtils;->isAbsolutePath(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 504
    sget-object v1, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {v1, p0}, Lorg/apache/tools/ant/util/FileUtils;->dissect(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    .line 505
    aget-object v1, p0, v1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x1

    .line 506
    aget-object p0, p0, v1

    .line 508
    :cond_0
    new-instance v1, Ljava/util/StringTokenizer;

    invoke-direct {v1, p0, p1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 509
    :goto_0
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p0

    if-eqz p0, :cond_1

    .line 510
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private static tokenizePathAsArray(Ljava/lang/String;)[Ljava/lang/String;
    .locals 9

    .line 520
    invoke-static {p0}, Lorg/apache/tools/ant/util/FileUtils;->isAbsolutePath(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 521
    sget-object v0, Lorg/apache/tools/ant/types/selectors/SelectorUtils;->FILE_UTILS:Lorg/apache/tools/ant/util/FileUtils;

    invoke-virtual {v0, p0}, Lorg/apache/tools/ant/util/FileUtils;->dissect(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 522
    aget-object v0, p0, v1

    .line 523
    aget-object p0, p0, v2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 525
    :goto_0
    sget-char v3, Ljava/io/File;->separatorChar:C

    .line 527
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_1
    if-ge v5, v4, :cond_3

    .line 530
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v8

    if-ne v8, v3, :cond_2

    if-eq v5, v6, :cond_1

    add-int/lit8 v7, v7, 0x1

    :cond_1
    add-int/lit8 v6, v5, 0x1

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_3
    if-eq v4, v6, :cond_4

    add-int/lit8 v7, v7, 0x1

    :cond_4
    if-nez v0, :cond_5

    const/4 v5, 0x0

    goto :goto_2

    :cond_5
    const/4 v5, 0x1

    :goto_2
    add-int/2addr v7, v5

    .line 540
    new-array v5, v7, [Ljava/lang/String;

    if-eqz v0, :cond_6

    .line 543
    aput-object v0, v5, v1

    goto :goto_3

    :cond_6
    const/4 v2, 0x0

    :goto_3
    const/4 v0, 0x0

    :goto_4
    if-ge v1, v4, :cond_9

    .line 550
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v3, :cond_8

    if-eq v1, v0, :cond_7

    .line 552
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v6, v2, 0x1

    .line 553
    aput-object v0, v5, v2

    move v2, v6

    :cond_7
    add-int/lit8 v0, v1, 0x1

    :cond_8
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_9
    if-eq v4, v0, :cond_a

    .line 559
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 560
    aput-object p0, v5, v2

    :cond_a
    return-object v5
.end method
