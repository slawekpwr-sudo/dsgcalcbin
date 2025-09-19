.class public Lnet/sf/json/util/JSONTokener;
.super Ljava/lang/Object;
.source "JSONTokener.java"


# instance fields
.field private myIndex:I

.field private mySource:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 3

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 72
    iput v0, p0, Lnet/sf/json/util/JSONTokener;->myIndex:I

    if-eqz p1, :cond_0

    .line 74
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 78
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_4

    .line 79
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 80
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x5b

    if-ne v0, v2, :cond_2

    const/16 v2, 0x5d

    if-ne v1, v2, :cond_1

    goto :goto_1

    :cond_1
    const-string p1, "Found starting \'[\' but missing \']\' at the end."

    .line 82
    invoke-virtual {p0, p1}, Lnet/sf/json/util/JSONTokener;->syntaxError(Ljava/lang/String;)Lnet/sf/json/JSONException;

    move-result-object p1

    throw p1

    :cond_2
    :goto_1
    const/16 v2, 0x7b

    if-ne v0, v2, :cond_4

    const/16 v0, 0x7d

    if-ne v1, v0, :cond_3

    goto :goto_2

    :cond_3
    const-string p1, "Found starting \'{\' but missing \'}\' at the end."

    .line 85
    invoke-virtual {p0, p1}, Lnet/sf/json/util/JSONTokener;->syntaxError(Ljava/lang/String;)Lnet/sf/json/JSONException;

    move-result-object p1

    throw p1

    .line 88
    :cond_4
    :goto_2
    iput-object p1, p0, Lnet/sf/json/util/JSONTokener;->mySource:Ljava/lang/String;

    return-void
.end method

.method public static dehexchar(C)I
    .locals 2

    const/16 v0, 0x30

    if-lt p0, v0, :cond_0

    const/16 v1, 0x39

    if-gt p0, v1, :cond_0

    sub-int/2addr p0, v0

    return p0

    :cond_0
    const/16 v0, 0x41

    if-lt p0, v0, :cond_1

    const/16 v0, 0x46

    if-gt p0, v0, :cond_1

    add-int/lit8 p0, p0, -0x37

    return p0

    :cond_1
    const/16 v0, 0x61

    if-lt p0, v0, :cond_2

    const/16 v0, 0x66

    if-gt p0, v0, :cond_2

    add-int/lit8 p0, p0, -0x57

    return p0

    :cond_2
    const/4 p0, -0x1

    return p0
.end method


# virtual methods
.method public back()V
    .locals 1

    .line 97
    iget v0, p0, Lnet/sf/json/util/JSONTokener;->myIndex:I

    if-lez v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    .line 98
    iput v0, p0, Lnet/sf/json/util/JSONTokener;->myIndex:I

    :cond_0
    return-void
.end method

.method public length()I
    .locals 1

    .line 103
    iget-object v0, p0, Lnet/sf/json/util/JSONTokener;->mySource:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 106
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    return v0
.end method

.method public matches(Ljava/lang/String;)Z
    .locals 2

    .line 110
    iget-object v0, p0, Lnet/sf/json/util/JSONTokener;->mySource:Ljava/lang/String;

    iget v1, p0, Lnet/sf/json/util/JSONTokener;->myIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 111
    invoke-static {p1}, Lnet/sf/json/regexp/RegexpUtils;->getMatcher(Ljava/lang/String;)Lnet/sf/json/regexp/RegexpMatcher;

    move-result-object p1

    invoke-interface {p1, v0}, Lnet/sf/json/regexp/RegexpMatcher;->matches(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public more()Z
    .locals 2

    .line 122
    iget v0, p0, Lnet/sf/json/util/JSONTokener;->myIndex:I

    iget-object v1, p0, Lnet/sf/json/util/JSONTokener;->mySource:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public next()C
    .locals 2

    .line 131
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->more()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 132
    iget-object v0, p0, Lnet/sf/json/util/JSONTokener;->mySource:Ljava/lang/String;

    iget v1, p0, Lnet/sf/json/util/JSONTokener;->myIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 133
    iget v1, p0, Lnet/sf/json/util/JSONTokener;->myIndex:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lnet/sf/json/util/JSONTokener;->myIndex:I

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public next(C)C
    .locals 3

    .line 148
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->next()C

    move-result v0

    if-ne v0, p1, :cond_0

    return v0

    .line 150
    :cond_0
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Expected \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    const-string p1, "\' and instead saw \'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    const-string p1, "\'."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lnet/sf/json/util/JSONTokener;->syntaxError(Ljava/lang/String;)Lnet/sf/json/JSONException;

    move-result-object p1

    throw p1
.end method

.method public next(I)Ljava/lang/String;
    .locals 3

    .line 164
    iget v0, p0, Lnet/sf/json/util/JSONTokener;->myIndex:I

    add-int v1, v0, p1

    .line 166
    iget-object v2, p0, Lnet/sf/json/util/JSONTokener;->mySource:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 169
    iget v2, p0, Lnet/sf/json/util/JSONTokener;->myIndex:I

    add-int/2addr v2, p1

    iput v2, p0, Lnet/sf/json/util/JSONTokener;->myIndex:I

    .line 170
    iget-object p1, p0, Lnet/sf/json/util/JSONTokener;->mySource:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const-string p1, "Substring bounds error"

    .line 167
    invoke-virtual {p0, p1}, Lnet/sf/json/util/JSONTokener;->syntaxError(Ljava/lang/String;)Lnet/sf/json/JSONException;

    move-result-object p1

    throw p1
.end method

.method public nextClean()C
    .locals 5

    .line 182
    :cond_0
    :goto_0
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->next()C

    move-result v0

    const/16 v1, 0xd

    const/16 v2, 0xa

    const/16 v3, 0x2f

    if-ne v0, v3, :cond_5

    .line 184
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->next()C

    move-result v0

    const/16 v4, 0x2a

    if-eq v0, v4, :cond_2

    if-eq v0, v3, :cond_1

    .line 205
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->back()V

    return v3

    .line 187
    :cond_1
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->next()C

    move-result v0

    if-eq v0, v2, :cond_0

    if-eq v0, v1, :cond_0

    if-nez v0, :cond_1

    goto :goto_0

    .line 192
    :cond_2
    :goto_1
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->next()C

    move-result v0

    if-eqz v0, :cond_4

    if-ne v0, v4, :cond_2

    .line 197
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->next()C

    move-result v0

    if-ne v0, v3, :cond_3

    goto :goto_0

    .line 200
    :cond_3
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->back()V

    goto :goto_1

    :cond_4
    const-string v0, "Unclosed comment."

    .line 194
    invoke-virtual {p0, v0}, Lnet/sf/json/util/JSONTokener;->syntaxError(Ljava/lang/String;)Lnet/sf/json/JSONException;

    move-result-object v0

    throw v0

    :cond_5
    const/16 v3, 0x23

    if-ne v0, v3, :cond_7

    .line 210
    :cond_6
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->next()C

    move-result v0

    if-eq v0, v2, :cond_0

    if-eq v0, v1, :cond_0

    if-nez v0, :cond_6

    goto :goto_0

    :cond_7
    if-eqz v0, :cond_8

    const/16 v1, 0x20

    if-le v0, v1, :cond_0

    :cond_8
    return v0
.end method

.method public nextString(C)Ljava/lang/String;
    .locals 5

    .line 230
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 232
    :goto_0
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->next()C

    move-result v1

    if-eqz v1, :cond_9

    const/16 v2, 0xa

    if-eq v1, v2, :cond_9

    const/16 v3, 0xd

    if-eq v1, v3, :cond_9

    const/16 v4, 0x5c

    if-eq v1, v4, :cond_1

    if-ne v1, p1, :cond_0

    .line 268
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 270
    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 239
    :cond_1
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->next()C

    move-result v1

    const/16 v4, 0x62

    if-eq v1, v4, :cond_8

    const/16 v4, 0x66

    if-eq v1, v4, :cond_7

    const/16 v4, 0x6e

    if-eq v1, v4, :cond_6

    const/16 v2, 0x72

    if-eq v1, v2, :cond_5

    const/16 v2, 0x78

    const/16 v3, 0x10

    if-eq v1, v2, :cond_4

    const/16 v2, 0x74

    if-eq v1, v2, :cond_3

    const/16 v2, 0x75

    if-eq v1, v2, :cond_2

    .line 263
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_0

    :cond_2
    const/4 v1, 0x4

    .line 257
    invoke-virtual {p0, v1}, Lnet/sf/json/util/JSONTokener;->next(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    int-to-char v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_0

    :cond_3
    const/16 v1, 0x9

    .line 245
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_0

    :cond_4
    const/4 v1, 0x2

    .line 260
    invoke-virtual {p0, v1}, Lnet/sf/json/util/JSONTokener;->next(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    int-to-char v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 254
    :cond_5
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 248
    :cond_6
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_0

    :cond_7
    const/16 v1, 0xc

    .line 251
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_0

    :cond_8
    const/16 v1, 0x8

    .line 242
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_0

    :cond_9
    const-string p1, "Unterminated string"

    .line 237
    invoke-virtual {p0, p1}, Lnet/sf/json/util/JSONTokener;->syntaxError(Ljava/lang/String;)Lnet/sf/json/JSONException;

    move-result-object p1

    throw p1
.end method

.method public nextTo(C)Ljava/lang/String;
    .locals 3

    .line 283
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 285
    :goto_0
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->next()C

    move-result v1

    if-eq v1, p1, :cond_1

    if-eqz v1, :cond_1

    const/16 v2, 0xa

    if-eq v1, v2, :cond_1

    const/16 v2, 0xd

    if-ne v1, v2, :cond_0

    goto :goto_1

    .line 293
    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_0

    :cond_1
    :goto_1
    if-eqz v1, :cond_2

    .line 288
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->back()V

    .line 290
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public nextTo(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 306
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 308
    :goto_0
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->next()C

    move-result v1

    .line 309
    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_1

    if-eqz v1, :cond_1

    const/16 v2, 0xa

    if-eq v1, v2, :cond_1

    const/16 v2, 0xd

    if-ne v1, v2, :cond_0

    goto :goto_1

    .line 316
    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_0

    :cond_1
    :goto_1
    if-eqz v1, :cond_2

    .line 311
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->back()V

    .line 313
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public nextValue()Ljava/lang/Object;
    .locals 1

    .line 328
    new-instance v0, Lnet/sf/json/JsonConfig;

    invoke-direct {v0}, Lnet/sf/json/JsonConfig;-><init>()V

    invoke-virtual {p0, v0}, Lnet/sf/json/util/JSONTokener;->nextValue(Lnet/sf/json/JsonConfig;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public nextValue(Lnet/sf/json/JsonConfig;)Ljava/lang/Object;
    .locals 6

    .line 339
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->nextClean()C

    move-result v0

    const/16 v1, 0x22

    if-eq v0, v1, :cond_11

    const/16 v1, 0x27

    if-eq v0, v1, :cond_11

    const/16 v1, 0x5b

    if-eq v0, v1, :cond_10

    const/16 v2, 0x7b

    if-eq v0, v2, :cond_f

    .line 363
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    move v4, v0

    :goto_0
    const/16 v5, 0x20

    if-lt v4, v5, :cond_0

    const-string v5, ",:]}/\\\"[{;=#"

    .line 365
    invoke-virtual {v5, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-gez v5, :cond_0

    .line 366
    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 367
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->next()C

    move-result v4

    goto :goto_0

    .line 369
    :cond_0
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->back()V

    .line 375
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    const-string v4, ""

    .line 377
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_e

    const-string v4, "true"

    .line 380
    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 381
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :cond_1
    const-string v4, "false"

    .line 383
    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 384
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :cond_2
    const-string v4, "null"

    .line 386
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d

    invoke-virtual {p1}, Lnet/sf/json/JsonConfig;->isJavascriptCompliant()Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "undefined"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto/16 :goto_3

    :cond_3
    const/16 p1, 0x30

    if-lt v0, p1, :cond_4

    const/16 v4, 0x39

    if-le v0, v4, :cond_9

    :cond_4
    const/16 v4, 0x2e

    if-eq v0, v4, :cond_9

    const/16 v4, 0x2d

    if-eq v0, v4, :cond_9

    const/16 v4, 0x2b

    if-ne v0, v4, :cond_5

    goto :goto_2

    .line 423
    :cond_5
    invoke-static {v3}, Lnet/sf/json/util/JSONUtils;->isFunctionHeader(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    invoke-static {v3}, Lnet/sf/json/util/JSONUtils;->isFunction(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    goto :goto_1

    .line 426
    :cond_6
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->peek()C

    move-result p1

    const/16 v0, 0x2c

    if-eq p1, v0, :cond_7

    if-eq p1, v1, :cond_7

    const/16 v0, 0x5d

    if-eq p1, v0, :cond_7

    if-eq p1, v2, :cond_7

    const/16 v0, 0x7d

    if-eq p1, v0, :cond_7

    return-object v3

    .line 432
    :cond_7
    new-instance p1, Lnet/sf/json/JSONException;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Unquotted string \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_8
    :goto_1
    return-object v3

    :cond_9
    :goto_2
    if-ne v0, p1, :cond_c

    .line 401
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v0, 0x2

    if-le p1, v0, :cond_b

    const/4 p1, 0x1

    invoke-virtual {v3, p1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x78

    if-eq v1, v2, :cond_a

    invoke-virtual {v3, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v1, 0x58

    if-ne p1, v1, :cond_b

    .line 403
    :cond_a
    :try_start_0
    new-instance p1, Ljava/lang/Integer;

    invoke-virtual {v3, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x10

    invoke-static {v0, v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    invoke-direct {p1, v0}, Ljava/lang/Integer;-><init>(I)V

    return-object p1

    .line 409
    :cond_b
    new-instance p1, Ljava/lang/Integer;

    const/16 v0, 0x8

    invoke-static {v3, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    invoke-direct {p1, v0}, Ljava/lang/Integer;-><init>(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 417
    :catch_0
    :cond_c
    :try_start_1
    invoke-static {v3}, Lorg/apache/commons/lang/math/NumberUtils;->createNumber(Ljava/lang/String;)Ljava/lang/Number;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object p1

    :catch_1
    return-object v3

    .line 388
    :cond_d
    :goto_3
    invoke-static {}, Lnet/sf/json/JSONNull;->getInstance()Lnet/sf/json/JSONNull;

    move-result-object p1

    return-object p1

    :cond_e
    const-string p1, "Missing value."

    .line 378
    invoke-virtual {p0, p1}, Lnet/sf/json/util/JSONTokener;->syntaxError(Ljava/lang/String;)Lnet/sf/json/JSONException;

    move-result-object p1

    throw p1

    .line 347
    :cond_f
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->back()V

    .line 348
    invoke-static {p0, p1}, Lnet/sf/json/JSONObject;->fromObject(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONObject;

    move-result-object p1

    return-object p1

    .line 350
    :cond_10
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->back()V

    .line 351
    invoke-static {p0, p1}, Lnet/sf/json/JSONArray;->fromObject(Ljava/lang/Object;Lnet/sf/json/JsonConfig;)Lnet/sf/json/JSONArray;

    move-result-object p1

    return-object p1

    .line 345
    :cond_11
    invoke-virtual {p0, v0}, Lnet/sf/json/util/JSONTokener;->nextString(C)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public peek()C
    .locals 2

    .line 444
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->more()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 445
    iget-object v0, p0, Lnet/sf/json/util/JSONTokener;->mySource:Ljava/lang/String;

    iget v1, p0, Lnet/sf/json/util/JSONTokener;->myIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x0

    .line 452
    iput v0, p0, Lnet/sf/json/util/JSONTokener;->myIndex:I

    return-void
.end method

.method public skipPast(Ljava/lang/String;)V
    .locals 2

    .line 462
    iget-object v0, p0, Lnet/sf/json/util/JSONTokener;->mySource:Ljava/lang/String;

    iget v1, p0, Lnet/sf/json/util/JSONTokener;->myIndex:I

    invoke-virtual {v0, p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lnet/sf/json/util/JSONTokener;->myIndex:I

    .line 463
    iget v0, p0, Lnet/sf/json/util/JSONTokener;->myIndex:I

    if-gez v0, :cond_0

    .line 464
    iget-object p1, p0, Lnet/sf/json/util/JSONTokener;->mySource:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    iput p1, p0, Lnet/sf/json/util/JSONTokener;->myIndex:I

    goto :goto_0

    .line 466
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr v0, p1

    iput v0, p0, Lnet/sf/json/util/JSONTokener;->myIndex:I

    :goto_0
    return-void
.end method

.method public skipTo(C)C
    .locals 2

    .line 480
    iget v0, p0, Lnet/sf/json/util/JSONTokener;->myIndex:I

    .line 482
    :cond_0
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->next()C

    move-result v1

    if-nez v1, :cond_1

    .line 484
    iput v0, p0, Lnet/sf/json/util/JSONTokener;->myIndex:I

    return v1

    :cond_1
    if-ne v1, p1, :cond_0

    .line 488
    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->back()V

    return v1
.end method

.method public syntaxError(Ljava/lang/String;)Lnet/sf/json/JSONException;
    .locals 2

    .line 499
    new-instance v0, Lnet/sf/json/JSONException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lnet/sf/json/util/JSONTokener;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/sf/json/JSONException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 508
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, " at character "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget v1, p0, Lnet/sf/json/util/JSONTokener;->myIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v1, " of "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lnet/sf/json/util/JSONTokener;->mySource:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
