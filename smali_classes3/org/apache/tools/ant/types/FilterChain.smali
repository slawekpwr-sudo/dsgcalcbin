.class public Lorg/apache/tools/ant/types/FilterChain;
.super Lorg/apache/tools/ant/types/DataType;
.source "FilterChain.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field private filterReaders:Ljava/util/Vector;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Lorg/apache/tools/ant/types/DataType;-><init>()V

    .line 47
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    return-void
.end method


# virtual methods
.method public add(Lorg/apache/tools/ant/filters/ChainableReader;)V
    .locals 1

    .line 296
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addClassConstants(Lorg/apache/tools/ant/filters/ClassConstants;)V
    .locals 1

    .line 73
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addContainsRegex(Lorg/apache/tools/ant/filters/TokenFilter$ContainsRegex;)V
    .locals 1

    .line 216
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addDeleteCharacters(Lorg/apache/tools/ant/filters/TokenFilter$DeleteCharacters;)V
    .locals 1

    .line 206
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addEscapeUnicode(Lorg/apache/tools/ant/filters/EscapeUnicode;)V
    .locals 1

    .line 186
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addExpandProperties(Lorg/apache/tools/ant/filters/ExpandProperties;)V
    .locals 1

    .line 82
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addFilterReader(Lorg/apache/tools/ant/types/AntFilterReader;)V
    .locals 1

    .line 55
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addHeadFilter(Lorg/apache/tools/ant/filters/HeadFilter;)V
    .locals 1

    .line 91
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addIgnoreBlank(Lorg/apache/tools/ant/filters/TokenFilter$IgnoreBlank;)V
    .locals 1

    .line 257
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addLineContains(Lorg/apache/tools/ant/filters/LineContains;)V
    .locals 1

    .line 100
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addLineContainsRegExp(Lorg/apache/tools/ant/filters/LineContainsRegExp;)V
    .locals 1

    .line 110
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addPrefixLines(Lorg/apache/tools/ant/filters/PrefixLines;)V
    .locals 1

    .line 119
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addReplaceRegex(Lorg/apache/tools/ant/filters/TokenFilter$ReplaceRegex;)V
    .locals 1

    .line 225
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addReplaceString(Lorg/apache/tools/ant/filters/TokenFilter$ReplaceString;)V
    .locals 1

    .line 246
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addReplaceTokens(Lorg/apache/tools/ant/filters/ReplaceTokens;)V
    .locals 1

    .line 128
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addStripJavaComments(Lorg/apache/tools/ant/filters/StripJavaComments;)V
    .locals 1

    .line 138
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addStripLineBreaks(Lorg/apache/tools/ant/filters/StripLineBreaks;)V
    .locals 1

    .line 148
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addStripLineComments(Lorg/apache/tools/ant/filters/StripLineComments;)V
    .locals 1

    .line 158
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addTabsToSpaces(Lorg/apache/tools/ant/filters/TabsToSpaces;)V
    .locals 1

    .line 167
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addTailFilter(Lorg/apache/tools/ant/filters/TailFilter;)V
    .locals 1

    .line 176
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addTokenFilter(Lorg/apache/tools/ant/filters/TokenFilter;)V
    .locals 1

    .line 196
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addTrim(Lorg/apache/tools/ant/filters/TokenFilter$Trim;)V
    .locals 1

    .line 235
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public getFilterReaders()Ljava/util/Vector;
    .locals 1

    .line 64
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    return-object v0
.end method

.method public setRefid(Lorg/apache/tools/ant/types/Reference;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 272
    iget-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 276
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/FilterChain;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/types/Reference;->getReferencedObject(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;

    move-result-object v0

    .line 277
    instance-of v1, v0, Lorg/apache/tools/ant/types/FilterChain;

    if-eqz v1, :cond_0

    .line 278
    check-cast v0, Lorg/apache/tools/ant/types/FilterChain;

    .line 279
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/FilterChain;->getFilterReaders()Ljava/util/Vector;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/types/FilterChain;->filterReaders:Ljava/util/Vector;

    .line 285
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/DataType;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void

    .line 281
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Reference;->getRefId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, " doesn\'t refer to a FilterChain"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    .line 282
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 273
    :cond_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/FilterChain;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method
