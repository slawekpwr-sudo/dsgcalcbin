.class public final Lorg/apache/tools/ant/filters/ReplaceTokens;
.super Lorg/apache/tools/ant/filters/BaseParamFilterReader;
.source "ReplaceTokens.java"

# interfaces
.implements Lorg/apache/tools/ant/filters/ChainableReader;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/filters/ReplaceTokens$Token;
    }
.end annotation


# static fields
.field private static final DEFAULT_BEGIN_TOKEN:C = '@'

.field private static final DEFAULT_END_TOKEN:C = '@'


# instance fields
.field private beginToken:C

.field private endToken:C

.field private hash:Ljava/util/Hashtable;

.field private queueIndex:I

.field private queuedData:Ljava/lang/String;

.field private replaceData:Ljava/lang/String;

.field private replaceIndex:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 84
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/BaseParamFilterReader;-><init>()V

    const/4 v0, 0x0

    .line 58
    iput-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queuedData:Ljava/lang/String;

    .line 61
    iput-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceData:Ljava/lang/String;

    const/4 v0, -0x1

    .line 64
    iput v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceIndex:I

    .line 67
    iput v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queueIndex:I

    .line 70
    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->hash:Ljava/util/Hashtable;

    const/16 v0, 0x40

    .line 73
    iput-char v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->beginToken:C

    .line 76
    iput-char v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->endToken:C

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 0

    .line 94
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/filters/BaseParamFilterReader;-><init>(Ljava/io/Reader;)V

    const/4 p1, 0x0

    .line 58
    iput-object p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queuedData:Ljava/lang/String;

    .line 61
    iput-object p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceData:Ljava/lang/String;

    const/4 p1, -0x1

    .line 64
    iput p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceIndex:I

    .line 67
    iput p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queueIndex:I

    .line 70
    new-instance p1, Ljava/util/Hashtable;

    invoke-direct {p1}, Ljava/util/Hashtable;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->hash:Ljava/util/Hashtable;

    const/16 p1, 0x40

    .line 73
    iput-char p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->beginToken:C

    .line 76
    iput-char p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->endToken:C

    return-void
.end method

.method private getBeginToken()C
    .locals 1

    .line 195
    iget-char v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->beginToken:C

    return v0
.end method

.method private getEndToken()C
    .locals 1

    .line 213
    iget-char v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->endToken:C

    return v0
.end method

.method private getNextChar()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 98
    iget v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queueIndex:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 99
    iget-object v2, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queuedData:Ljava/lang/String;

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queueIndex:I

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 100
    iget v2, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queueIndex:I

    iget-object v3, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queuedData:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lt v2, v3, :cond_0

    .line 101
    iput v1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queueIndex:I

    :cond_0
    return v0

    .line 106
    :cond_1
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->read()I

    move-result v0

    return v0
.end method

.method private getPropertiesFromFile(Ljava/lang/String;)Ljava/util/Properties;
    .locals 3

    .line 233
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    const/4 v1, 0x0

    .line 235
    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 236
    :try_start_1
    invoke-virtual {v0, v2}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 240
    invoke-static {v2}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    goto :goto_1

    :catchall_0
    move-exception p1

    move-object v1, v2

    goto :goto_2

    :catch_0
    move-exception p1

    move-object v1, v2

    goto :goto_0

    :catchall_1
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 238
    :goto_0
    :try_start_2
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 240
    invoke-static {v1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    :goto_1
    return-object v0

    :goto_2
    invoke-static {v1}, Lorg/apache/tools/ant/util/FileUtils;->close(Ljava/io/InputStream;)V

    throw p1
.end method

.method private getTokens()Ljava/util/Hashtable;
    .locals 1

    .line 263
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->hash:Ljava/util/Hashtable;

    return-object v0
.end method

.method private initialize()V
    .locals 8

    .line 289
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/ReplaceTokens;->getParameters()[Lorg/apache/tools/ant/types/Parameter;

    move-result-object v0

    if-eqz v0, :cond_6

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 291
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_6

    .line 292
    aget-object v3, v0, v2

    if-eqz v3, :cond_5

    .line 293
    aget-object v3, v0, v2

    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Parameter;->getType()Ljava/lang/String;

    move-result-object v3

    const-string v4, "tokenchar"

    .line 294
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 295
    aget-object v3, v0, v2

    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Parameter;->getName()Ljava/lang/String;

    move-result-object v3

    .line 296
    aget-object v4, v0, v2

    invoke-virtual {v4}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v4

    const-string v5, "begintoken"

    .line 297
    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 298
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_0

    .line 302
    aget-object v3, v0, v2

    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    iput-char v3, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->beginToken:C

    goto :goto_2

    .line 299
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Begin token cannot be empty"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    const-string v5, "endtoken"

    .line 303
    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 304
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_2

    .line 308
    aget-object v3, v0, v2

    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    iput-char v3, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->endToken:C

    goto :goto_2

    .line 305
    :cond_2
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "End token cannot be empty"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    const-string v4, "token"

    .line 310
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 311
    aget-object v3, v0, v2

    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Parameter;->getName()Ljava/lang/String;

    move-result-object v3

    .line 312
    aget-object v4, v0, v2

    invoke-virtual {v4}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v4

    .line 313
    iget-object v5, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->hash:Ljava/util/Hashtable;

    invoke-virtual {v5, v3, v4}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_4
    const-string v4, "propertiesfile"

    .line 314
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 315
    aget-object v3, v0, v2

    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lorg/apache/tools/ant/filters/ReplaceTokens;->getPropertiesFromFile(Ljava/lang/String;)Ljava/util/Properties;

    move-result-object v3

    .line 316
    invoke-virtual {v3}, Ljava/util/Properties;->keys()Ljava/util/Enumeration;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v5

    if-eqz v5, :cond_5

    .line 317
    invoke-interface {v4}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 318
    invoke-virtual {v3, v5}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 319
    iget-object v7, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->hash:Ljava/util/Hashtable;

    invoke-virtual {v7, v5, v6}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_5
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_6
    return-void
.end method

.method private setTokens(Ljava/util/Hashtable;)V
    .locals 0

    .line 253
    iput-object p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->hash:Ljava/util/Hashtable;

    return-void
.end method


# virtual methods
.method public addConfiguredToken(Lorg/apache/tools/ant/filters/ReplaceTokens$Token;)V
    .locals 2

    .line 223
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->hash:Ljava/util/Hashtable;

    invoke-virtual {p1}, Lorg/apache/tools/ant/filters/ReplaceTokens$Token;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lorg/apache/tools/ant/filters/ReplaceTokens$Token;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public chain(Ljava/io/Reader;)Ljava/io/Reader;
    .locals 1

    .line 277
    new-instance v0, Lorg/apache/tools/ant/filters/ReplaceTokens;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/filters/ReplaceTokens;-><init>(Ljava/io/Reader;)V

    .line 278
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/ReplaceTokens;->getBeginToken()C

    move-result p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/ReplaceTokens;->setBeginToken(C)V

    .line 279
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/ReplaceTokens;->getEndToken()C

    move-result p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/ReplaceTokens;->setEndToken(C)V

    .line 280
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/ReplaceTokens;->getTokens()Ljava/util/Hashtable;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/filters/ReplaceTokens;->setTokens(Ljava/util/Hashtable;)V

    const/4 p1, 0x1

    .line 281
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/ReplaceTokens;->setInitialized(Z)V

    return-object v0
.end method

.method public read()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 120
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/ReplaceTokens;->getInitialized()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 121
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/ReplaceTokens;->initialize()V

    .line 122
    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/filters/ReplaceTokens;->setInitialized(Z)V

    .line 125
    :cond_0
    iget v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceIndex:I

    const/4 v2, -0x1

    if-eq v0, v2, :cond_2

    .line 126
    iget-object v1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceData:Ljava/lang/String;

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceIndex:I

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 127
    iget v1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceIndex:I

    iget-object v3, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceData:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lt v1, v3, :cond_1

    .line 128
    iput v2, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceIndex:I

    :cond_1
    return v0

    .line 133
    :cond_2
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/ReplaceTokens;->getNextChar()I

    move-result v0

    .line 135
    iget-char v3, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->beginToken:C

    if-ne v0, v3, :cond_c

    .line 136
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v3, ""

    invoke-direct {v0, v3}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 138
    :cond_3
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/ReplaceTokens;->getNextChar()I

    move-result v3

    if-eq v3, v2, :cond_4

    int-to-char v4, v3

    .line 140
    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 144
    iget-char v4, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->endToken:C

    if-ne v3, v4, :cond_3

    :cond_4
    const/4 v4, 0x0

    if-ne v3, v2, :cond_7

    .line 147
    iget-object v1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queuedData:Ljava/lang/String;

    if-eqz v1, :cond_6

    iget v1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queueIndex:I

    if-ne v1, v2, :cond_5

    goto :goto_0

    .line 150
    :cond_5
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queuedData:Ljava/lang/String;

    iget v2, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queueIndex:I

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queuedData:Ljava/lang/String;

    goto :goto_1

    .line 148
    :cond_6
    :goto_0
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queuedData:Ljava/lang/String;

    .line 153
    :goto_1
    iput v4, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queueIndex:I

    .line 154
    iget-char v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->beginToken:C

    return v0

    .line 156
    :cond_7
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->length()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->setLength(I)V

    .line 158
    iget-object v1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->hash:Ljava/util/Hashtable;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_9

    .line 160
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_8

    .line 161
    iput-object v1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceData:Ljava/lang/String;

    .line 162
    iput v4, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->replaceIndex:I

    .line 164
    :cond_8
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/ReplaceTokens;->read()I

    move-result v0

    return v0

    .line 166
    :cond_9
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-char v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->endToken:C

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 167
    iget-object v1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queuedData:Ljava/lang/String;

    if-eqz v1, :cond_b

    iget v1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queueIndex:I

    if-ne v1, v2, :cond_a

    goto :goto_2

    .line 170
    :cond_a
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queuedData:Ljava/lang/String;

    iget v2, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queueIndex:I

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queuedData:Ljava/lang/String;

    goto :goto_3

    .line 168
    :cond_b
    :goto_2
    iput-object v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queuedData:Ljava/lang/String;

    .line 172
    :goto_3
    iput v4, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->queueIndex:I

    .line 173
    iget-char v0, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->beginToken:C

    :cond_c
    return v0
.end method

.method public setBeginToken(C)V
    .locals 0

    .line 186
    iput-char p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->beginToken:C

    return-void
.end method

.method public setEndToken(C)V
    .locals 0

    .line 204
    iput-char p1, p0, Lorg/apache/tools/ant/filters/ReplaceTokens;->endToken:C

    return-void
.end method
