.class public Lorg/apache/tools/ant/util/DeweyDecimal;
.super Ljava/lang/Object;
.source "DeweyDecimal.java"


# instance fields
.field private components:[I


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NumberFormatException;
        }
    .end annotation

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    new-instance v0, Ljava/util/StringTokenizer;

    const/4 v1, 0x1

    const-string v2, "."

    invoke-direct {v0, p1, v2, v1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 55
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->countTokens()I

    move-result p1

    add-int/2addr p1, v1

    .line 57
    div-int/lit8 p1, p1, 0x2

    new-array p1, p1, [I

    iput-object p1, p0, Lorg/apache/tools/ant/util/DeweyDecimal;->components:[I

    const/4 p1, 0x0

    .line 59
    :goto_0
    iget-object v1, p0, Lorg/apache/tools/ant/util/DeweyDecimal;->components:[I

    array-length v1, v1

    if-ge p1, v1, :cond_3

    .line 60
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    .line 61
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 65
    iget-object v2, p0, Lorg/apache/tools/ant/util/DeweyDecimal;->components:[I

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    aput v1, v2, p1

    .line 68
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 69
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    .line 72
    invoke-virtual {v0}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 73
    :cond_0
    new-instance p1, Ljava/lang/NumberFormatException;

    const-string v0, "DeweyDecimal ended in a \'.\'"

    invoke-direct {p1, v0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 62
    :cond_2
    new-instance p1, Ljava/lang/NumberFormatException;

    const-string v0, "Empty component in string"

    invoke-direct {p1, v0}, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    return-void
.end method

.method public constructor <init>([I)V
    .locals 3

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    array-length v0, p1

    new-array v0, v0, [I

    iput-object v0, p0, Lorg/apache/tools/ant/util/DeweyDecimal;->components:[I

    .line 43
    iget-object v0, p0, Lorg/apache/tools/ant/util/DeweyDecimal;->components:[I

    array-length v1, p1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method


# virtual methods
.method public get(I)I
    .locals 1

    .line 95
    iget-object v0, p0, Lorg/apache/tools/ant/util/DeweyDecimal;->components:[I

    aget p1, v0, p1

    return p1
.end method

.method public getSize()I
    .locals 1

    .line 85
    iget-object v0, p0, Lorg/apache/tools/ant/util/DeweyDecimal;->components:[I

    array-length v0, v0

    return v0
.end method

.method public isEqual(Lorg/apache/tools/ant/util/DeweyDecimal;)Z
    .locals 6

    .line 106
    iget-object v0, p1, Lorg/apache/tools/ant/util/DeweyDecimal;->components:[I

    array-length v0, v0

    iget-object v1, p0, Lorg/apache/tools/ant/util/DeweyDecimal;->components:[I

    array-length v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    .line 109
    iget-object v3, p0, Lorg/apache/tools/ant/util/DeweyDecimal;->components:[I

    array-length v4, v3

    if-ge v2, v4, :cond_0

    aget v3, v3, v2

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    .line 110
    :goto_1
    iget-object v4, p1, Lorg/apache/tools/ant/util/DeweyDecimal;->components:[I

    array-length v5, v4

    if-ge v2, v5, :cond_1

    aget v4, v4, v2

    goto :goto_2

    :cond_1
    const/4 v4, 0x0

    :goto_2
    if-eq v4, v3, :cond_2

    return v1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, 0x1

    return p1
.end method

.method public isGreaterThan(Lorg/apache/tools/ant/util/DeweyDecimal;)Z
    .locals 6

    .line 150
    iget-object v0, p1, Lorg/apache/tools/ant/util/DeweyDecimal;->components:[I

    array-length v0, v0

    iget-object v1, p0, Lorg/apache/tools/ant/util/DeweyDecimal;->components:[I

    array-length v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_4

    .line 153
    iget-object v3, p0, Lorg/apache/tools/ant/util/DeweyDecimal;->components:[I

    array-length v4, v3

    if-ge v2, v4, :cond_0

    aget v3, v3, v2

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    .line 154
    :goto_1
    iget-object v4, p1, Lorg/apache/tools/ant/util/DeweyDecimal;->components:[I

    array-length v5, v4

    if-ge v2, v5, :cond_1

    aget v4, v4, v2

    goto :goto_2

    :cond_1
    const/4 v4, 0x0

    :goto_2
    if-le v4, v3, :cond_2

    return v1

    :cond_2
    if-ge v4, v3, :cond_3

    const/4 p1, 0x1

    return p1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return v1
.end method

.method public isGreaterThanOrEqual(Lorg/apache/tools/ant/util/DeweyDecimal;)Z
    .locals 7

    .line 175
    iget-object v0, p1, Lorg/apache/tools/ant/util/DeweyDecimal;->components:[I

    array-length v0, v0

    iget-object v1, p0, Lorg/apache/tools/ant/util/DeweyDecimal;->components:[I

    array-length v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x1

    if-ge v2, v0, :cond_4

    .line 178
    iget-object v4, p0, Lorg/apache/tools/ant/util/DeweyDecimal;->components:[I

    array-length v5, v4

    if-ge v2, v5, :cond_0

    aget v4, v4, v2

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    .line 179
    :goto_1
    iget-object v5, p1, Lorg/apache/tools/ant/util/DeweyDecimal;->components:[I

    array-length v6, v5

    if-ge v2, v6, :cond_1

    aget v5, v5, v2

    goto :goto_2

    :cond_1
    const/4 v5, 0x0

    :goto_2
    if-le v5, v4, :cond_2

    return v1

    :cond_2
    if-ge v5, v4, :cond_3

    return v3

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return v3
.end method

.method public isLessThan(Lorg/apache/tools/ant/util/DeweyDecimal;)Z
    .locals 0

    .line 128
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/util/DeweyDecimal;->isGreaterThanOrEqual(Lorg/apache/tools/ant/util/DeweyDecimal;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public isLessThanOrEqual(Lorg/apache/tools/ant/util/DeweyDecimal;)Z
    .locals 0

    .line 139
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/util/DeweyDecimal;->isGreaterThan(Lorg/apache/tools/ant/util/DeweyDecimal;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 198
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v1, 0x0

    .line 200
    :goto_0
    iget-object v2, p0, Lorg/apache/tools/ant/util/DeweyDecimal;->components:[I

    array-length v2, v2

    if-ge v1, v2, :cond_1

    if-eqz v1, :cond_0

    const/16 v2, 0x2e

    .line 202
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 204
    :cond_0
    iget-object v2, p0, Lorg/apache/tools/ant/util/DeweyDecimal;->components:[I

    aget v2, v2, v1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 207
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
