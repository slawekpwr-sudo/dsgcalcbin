.class public final Lorg/apache/tools/ant/filters/LineContainsRegExp;
.super Lorg/apache/tools/ant/filters/BaseParamFilterReader;
.source "LineContainsRegExp.java"

# interfaces
.implements Lorg/apache/tools/ant/filters/ChainableReader;


# static fields
.field private static final NEGATE_KEY:Ljava/lang/String; = "negate"

.field private static final REGEXP_KEY:Ljava/lang/String; = "regexp"


# instance fields
.field private line:Ljava/lang/String;

.field private negate:Z

.field private regexps:Ljava/util/Vector;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 73
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/BaseParamFilterReader;-><init>()V

    .line 56
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/filters/LineContainsRegExp;->regexps:Ljava/util/Vector;

    const/4 v0, 0x0

    .line 63
    iput-object v0, p0, Lorg/apache/tools/ant/filters/LineContainsRegExp;->line:Ljava/lang/String;

    const/4 v0, 0x0

    .line 65
    iput-boolean v0, p0, Lorg/apache/tools/ant/filters/LineContainsRegExp;->negate:Z

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 0

    .line 83
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/filters/BaseParamFilterReader;-><init>(Ljava/io/Reader;)V

    .line 56
    new-instance p1, Ljava/util/Vector;

    invoke-direct {p1}, Ljava/util/Vector;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/filters/LineContainsRegExp;->regexps:Ljava/util/Vector;

    const/4 p1, 0x0

    .line 63
    iput-object p1, p0, Lorg/apache/tools/ant/filters/LineContainsRegExp;->line:Ljava/lang/String;

    const/4 p1, 0x0

    .line 65
    iput-boolean p1, p0, Lorg/apache/tools/ant/filters/LineContainsRegExp;->negate:Z

    return-void
.end method

.method private getRegexps()Ljava/util/Vector;
    .locals 1

    .line 168
    iget-object v0, p0, Lorg/apache/tools/ant/filters/LineContainsRegExp;->regexps:Ljava/util/Vector;

    return-object v0
.end method

.method private initialize()V
    .locals 4

    .line 208
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/LineContainsRegExp;->getParameters()[Lorg/apache/tools/ant/types/Parameter;

    move-result-object v0

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    .line 210
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_2

    .line 211
    aget-object v2, v0, v1

    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Parameter;->getType()Ljava/lang/String;

    move-result-object v2

    const-string v3, "regexp"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 212
    aget-object v2, v0, v1

    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v2

    .line 213
    new-instance v3, Lorg/apache/tools/ant/types/RegularExpression;

    invoke-direct {v3}, Lorg/apache/tools/ant/types/RegularExpression;-><init>()V

    .line 214
    invoke-virtual {v3, v2}, Lorg/apache/tools/ant/types/RegularExpression;->setPattern(Ljava/lang/String;)V

    .line 215
    iget-object v2, p0, Lorg/apache/tools/ant/filters/LineContainsRegExp;->regexps:Ljava/util/Vector;

    invoke-virtual {v2, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_1

    .line 216
    :cond_0
    aget-object v2, v0, v1

    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Parameter;->getType()Ljava/lang/String;

    move-result-object v2

    const-string v3, "negate"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 217
    aget-object v2, v0, v1

    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/apache/tools/ant/Project;->toBoolean(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {p0, v2}, Lorg/apache/tools/ant/filters/LineContainsRegExp;->setNegate(Z)V

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private setRegexps(Ljava/util/Vector;)V
    .locals 0

    .line 154
    iput-object p1, p0, Lorg/apache/tools/ant/filters/LineContainsRegExp;->regexps:Ljava/util/Vector;

    return-void
.end method


# virtual methods
.method public addConfiguredRegexp(Lorg/apache/tools/ant/types/RegularExpression;)V
    .locals 1

    .line 141
    iget-object v0, p0, Lorg/apache/tools/ant/filters/LineContainsRegExp;->regexps:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public chain(Ljava/io/Reader;)Ljava/io/Reader;
    .locals 1

    .line 182
    new-instance v0, Lorg/apache/tools/ant/filters/LineContainsRegExp;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/filters/LineContainsRegExp;-><init>(Ljava/io/Reader;)V

    .line 183
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/LineContainsRegExp;->getRegexps()Ljava/util/Vector;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/filters/LineContainsRegExp;->setRegexps(Ljava/util/Vector;)V

    .line 184
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/LineContainsRegExp;->isNegated()Z

    move-result p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/LineContainsRegExp;->setNegate(Z)V

    return-object v0
.end method

.method public isNegated()Z
    .locals 1

    .line 201
    iget-boolean v0, p0, Lorg/apache/tools/ant/filters/LineContainsRegExp;->negate:Z

    return v0
.end method

.method public read()I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 98
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/LineContainsRegExp;->getInitialized()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 99
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/LineContainsRegExp;->initialize()V

    .line 100
    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/filters/LineContainsRegExp;->setInitialized(Z)V

    :cond_0
    const/4 v0, -0x1

    .line 105
    iget-object v2, p0, Lorg/apache/tools/ant/filters/LineContainsRegExp;->line:Ljava/lang/String;

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 106
    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 107
    iget-object v2, p0, Lorg/apache/tools/ant/filters/LineContainsRegExp;->line:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v2, v1, :cond_1

    const/4 v1, 0x0

    .line 108
    iput-object v1, p0, Lorg/apache/tools/ant/filters/LineContainsRegExp;->line:Ljava/lang/String;

    goto :goto_1

    .line 110
    :cond_1
    iget-object v2, p0, Lorg/apache/tools/ant/filters/LineContainsRegExp;->line:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/apache/tools/ant/filters/LineContainsRegExp;->line:Ljava/lang/String;

    goto :goto_1

    .line 113
    :cond_2
    iget-object v2, p0, Lorg/apache/tools/ant/filters/LineContainsRegExp;->regexps:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    .line 115
    :cond_3
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/LineContainsRegExp;->readLine()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lorg/apache/tools/ant/filters/LineContainsRegExp;->line:Ljava/lang/String;

    iget-object v4, p0, Lorg/apache/tools/ant/filters/LineContainsRegExp;->line:Ljava/lang/String;

    if-eqz v4, :cond_5

    const/4 v4, 0x1

    const/4 v5, 0x0

    :goto_0
    if-eqz v4, :cond_4

    if-ge v5, v2, :cond_4

    .line 118
    iget-object v4, p0, Lorg/apache/tools/ant/filters/LineContainsRegExp;->regexps:Ljava/util/Vector;

    invoke-virtual {v4, v5}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/apache/tools/ant/types/RegularExpression;

    .line 120
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/LineContainsRegExp;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v6

    invoke-virtual {v4, v6}, Lorg/apache/tools/ant/types/RegularExpression;->getRegexp(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/util/regexp/Regexp;

    move-result-object v4

    .line 121
    iget-object v6, p0, Lorg/apache/tools/ant/filters/LineContainsRegExp;->line:Ljava/lang/String;

    invoke-interface {v4, v6}, Lorg/apache/tools/ant/util/regexp/Regexp;->matches(Ljava/lang/String;)Z

    move-result v4

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 123
    :cond_4
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/LineContainsRegExp;->isNegated()Z

    move-result v5

    xor-int/2addr v4, v5

    if-eqz v4, :cond_3

    .line 127
    :cond_5
    iget-object v1, p0, Lorg/apache/tools/ant/filters/LineContainsRegExp;->line:Ljava/lang/String;

    if-eqz v1, :cond_6

    .line 128
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/LineContainsRegExp;->read()I

    move-result v0

    :cond_6
    :goto_1
    return v0
.end method

.method public setNegate(Z)V
    .locals 0

    .line 193
    iput-boolean p1, p0, Lorg/apache/tools/ant/filters/LineContainsRegExp;->negate:Z

    return-void
.end method
