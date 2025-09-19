.class public final Lorg/apache/tools/ant/filters/LineContains;
.super Lorg/apache/tools/ant/filters/BaseParamFilterReader;
.source "LineContains.java"

# interfaces
.implements Lorg/apache/tools/ant/filters/ChainableReader;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/filters/LineContains$Contains;
    }
.end annotation


# static fields
.field private static final CONTAINS_KEY:Ljava/lang/String; = "contains"

.field private static final NEGATE_KEY:Ljava/lang/String; = "negate"


# instance fields
.field private contains:Ljava/util/Vector;

.field private line:Ljava/lang/String;

.field private negate:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 75
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/BaseParamFilterReader;-><init>()V

    .line 58
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/filters/LineContains;->contains:Ljava/util/Vector;

    const/4 v0, 0x0

    .line 65
    iput-object v0, p0, Lorg/apache/tools/ant/filters/LineContains;->line:Ljava/lang/String;

    const/4 v0, 0x0

    .line 67
    iput-boolean v0, p0, Lorg/apache/tools/ant/filters/LineContains;->negate:Z

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 0

    .line 85
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/filters/BaseParamFilterReader;-><init>(Ljava/io/Reader;)V

    .line 58
    new-instance p1, Ljava/util/Vector;

    invoke-direct {p1}, Ljava/util/Vector;-><init>()V

    iput-object p1, p0, Lorg/apache/tools/ant/filters/LineContains;->contains:Ljava/util/Vector;

    const/4 p1, 0x0

    .line 65
    iput-object p1, p0, Lorg/apache/tools/ant/filters/LineContains;->line:Ljava/lang/String;

    const/4 p1, 0x0

    .line 67
    iput-boolean p1, p0, Lorg/apache/tools/ant/filters/LineContains;->negate:Z

    return-void
.end method

.method private getContains()Ljava/util/Vector;
    .locals 1

    .line 180
    iget-object v0, p0, Lorg/apache/tools/ant/filters/LineContains;->contains:Ljava/util/Vector;

    return-object v0
.end method

.method private initialize()V
    .locals 4

    .line 204
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/LineContains;->getParameters()[Lorg/apache/tools/ant/types/Parameter;

    move-result-object v0

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    .line 206
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_2

    .line 207
    aget-object v2, v0, v1

    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Parameter;->getType()Ljava/lang/String;

    move-result-object v2

    const-string v3, "contains"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 208
    iget-object v2, p0, Lorg/apache/tools/ant/filters/LineContains;->contains:Ljava/util/Vector;

    aget-object v3, v0, v1

    invoke-virtual {v3}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_1

    .line 209
    :cond_0
    aget-object v2, v0, v1

    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Parameter;->getType()Ljava/lang/String;

    move-result-object v2

    const-string v3, "negate"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 210
    aget-object v2, v0, v1

    invoke-virtual {v2}, Lorg/apache/tools/ant/types/Parameter;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/apache/tools/ant/Project;->toBoolean(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {p0, v2}, Lorg/apache/tools/ant/filters/LineContains;->setNegate(Z)V

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private setContains(Ljava/util/Vector;)V
    .locals 0

    .line 167
    iput-object p1, p0, Lorg/apache/tools/ant/filters/LineContains;->contains:Ljava/util/Vector;

    return-void
.end method


# virtual methods
.method public addConfiguredContains(Lorg/apache/tools/ant/filters/LineContains$Contains;)V
    .locals 1

    .line 140
    iget-object v0, p0, Lorg/apache/tools/ant/filters/LineContains;->contains:Ljava/util/Vector;

    invoke-virtual {p1}, Lorg/apache/tools/ant/filters/LineContains$Contains;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public chain(Ljava/io/Reader;)Ljava/io/Reader;
    .locals 1

    .line 194
    new-instance v0, Lorg/apache/tools/ant/filters/LineContains;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/filters/LineContains;-><init>(Ljava/io/Reader;)V

    .line 195
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/LineContains;->getContains()Ljava/util/Vector;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/filters/LineContains;->setContains(Ljava/util/Vector;)V

    .line 196
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/LineContains;->isNegated()Z

    move-result p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/LineContains;->setNegate(Z)V

    return-object v0
.end method

.method public isNegated()Z
    .locals 1

    .line 156
    iget-boolean v0, p0, Lorg/apache/tools/ant/filters/LineContains;->negate:Z

    return v0
.end method

.method public read()I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 99
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/LineContains;->getInitialized()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 100
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/LineContains;->initialize()V

    .line 101
    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/filters/LineContains;->setInitialized(Z)V

    :cond_0
    const/4 v0, -0x1

    .line 106
    iget-object v2, p0, Lorg/apache/tools/ant/filters/LineContains;->line:Ljava/lang/String;

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 107
    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 108
    iget-object v2, p0, Lorg/apache/tools/ant/filters/LineContains;->line:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ne v2, v1, :cond_1

    const/4 v1, 0x0

    .line 109
    iput-object v1, p0, Lorg/apache/tools/ant/filters/LineContains;->line:Ljava/lang/String;

    goto :goto_2

    .line 111
    :cond_1
    iget-object v2, p0, Lorg/apache/tools/ant/filters/LineContains;->line:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/apache/tools/ant/filters/LineContains;->line:Ljava/lang/String;

    goto :goto_2

    .line 114
    :cond_2
    iget-object v2, p0, Lorg/apache/tools/ant/filters/LineContains;->contains:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    .line 116
    :cond_3
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/LineContains;->readLine()Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lorg/apache/tools/ant/filters/LineContains;->line:Ljava/lang/String;

    iget-object v4, p0, Lorg/apache/tools/ant/filters/LineContains;->line:Ljava/lang/String;

    if-eqz v4, :cond_6

    const/4 v4, 0x1

    const/4 v5, 0x0

    :goto_0
    if-eqz v4, :cond_5

    if-ge v5, v2, :cond_5

    .line 119
    iget-object v4, p0, Lorg/apache/tools/ant/filters/LineContains;->contains:Ljava/util/Vector;

    invoke-virtual {v4, v5}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 120
    iget-object v6, p0, Lorg/apache/tools/ant/filters/LineContains;->line:Ljava/lang/String;

    invoke-virtual {v6, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    if-ltz v4, :cond_4

    const/4 v4, 0x1

    goto :goto_1

    :cond_4
    const/4 v4, 0x0

    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 122
    :cond_5
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/LineContains;->isNegated()Z

    move-result v5

    xor-int/2addr v4, v5

    if-eqz v4, :cond_3

    .line 126
    :cond_6
    iget-object v1, p0, Lorg/apache/tools/ant/filters/LineContains;->line:Ljava/lang/String;

    if-eqz v1, :cond_7

    .line 127
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/LineContains;->read()I

    move-result v0

    :cond_7
    :goto_2
    return v0
.end method

.method public setNegate(Z)V
    .locals 0

    .line 148
    iput-boolean p1, p0, Lorg/apache/tools/ant/filters/LineContains;->negate:Z

    return-void
.end method
