.class public final Lorg/apache/tools/ant/types/AntFilterReader;
.super Lorg/apache/tools/ant/types/DataType;
.source "AntFilterReader.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field private className:Ljava/lang/String;

.field private classpath:Lorg/apache/tools/ant/types/Path;

.field private final parameters:Ljava/util/Vector;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Lorg/apache/tools/ant/types/DataType;-><init>()V

    .line 32
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/AntFilterReader;->parameters:Ljava/util/Vector;

    return-void
.end method


# virtual methods
.method public addParam(Lorg/apache/tools/ant/types/Parameter;)V
    .locals 1

    .line 60
    iget-object v0, p0, Lorg/apache/tools/ant/types/AntFilterReader;->parameters:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public createClasspath()Lorg/apache/tools/ant/types/Path;
    .locals 2

    .line 83
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/AntFilterReader;->isReference()Z

    move-result v0

    if-nez v0, :cond_1

    .line 86
    iget-object v0, p0, Lorg/apache/tools/ant/types/AntFilterReader;->classpath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_0

    .line 87
    new-instance v0, Lorg/apache/tools/ant/types/Path;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/AntFilterReader;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Path;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/types/AntFilterReader;->classpath:Lorg/apache/tools/ant/types/Path;

    .line 89
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/AntFilterReader;->classpath:Lorg/apache/tools/ant/types/Path;

    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Path;->createPath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    return-object v0

    .line 84
    :cond_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/AntFilterReader;->noChildrenAllowed()Lorg/apache/tools/ant/BuildException;

    move-result-object v0

    throw v0
.end method

.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Lorg/apache/tools/ant/types/AntFilterReader;->className:Ljava/lang/String;

    return-object v0
.end method

.method public getClasspath()Lorg/apache/tools/ant/types/Path;
    .locals 1

    .line 97
    iget-object v0, p0, Lorg/apache/tools/ant/types/AntFilterReader;->classpath:Lorg/apache/tools/ant/types/Path;

    return-object v0
.end method

.method public getParams()[Lorg/apache/tools/ant/types/Parameter;
    .locals 2

    .line 118
    iget-object v0, p0, Lorg/apache/tools/ant/types/AntFilterReader;->parameters:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    new-array v0, v0, [Lorg/apache/tools/ant/types/Parameter;

    .line 119
    iget-object v1, p0, Lorg/apache/tools/ant/types/AntFilterReader;->parameters:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->copyInto([Ljava/lang/Object;)V

    return-object v0
.end method

.method public setClassName(Ljava/lang/String;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lorg/apache/tools/ant/types/AntFilterReader;->className:Ljava/lang/String;

    return-void
.end method

.method public setClasspath(Lorg/apache/tools/ant/types/Path;)V
    .locals 1

    .line 68
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/AntFilterReader;->isReference()Z

    move-result v0

    if-nez v0, :cond_1

    .line 71
    iget-object v0, p0, Lorg/apache/tools/ant/types/AntFilterReader;->classpath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_0

    .line 72
    iput-object p1, p0, Lorg/apache/tools/ant/types/AntFilterReader;->classpath:Lorg/apache/tools/ant/types/Path;

    goto :goto_0

    .line 74
    :cond_0
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->append(Lorg/apache/tools/ant/types/Path;)V

    :goto_0
    return-void

    .line 69
    :cond_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/AntFilterReader;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public setClasspathRef(Lorg/apache/tools/ant/types/Reference;)V
    .locals 1

    .line 106
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/AntFilterReader;->isReference()Z

    move-result v0

    if-nez v0, :cond_0

    .line 109
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/AntFilterReader;->createClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/types/Path;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void

    .line 107
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/AntFilterReader;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method

.method public setRefid(Lorg/apache/tools/ant/types/Reference;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 134
    iget-object v0, p0, Lorg/apache/tools/ant/types/AntFilterReader;->parameters:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lorg/apache/tools/ant/types/AntFilterReader;->className:Ljava/lang/String;

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/apache/tools/ant/types/AntFilterReader;->classpath:Lorg/apache/tools/ant/types/Path;

    if-nez v0, :cond_2

    .line 139
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/AntFilterReader;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/types/Reference;->getReferencedObject(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;

    move-result-object v0

    .line 140
    instance-of v1, v0, Lorg/apache/tools/ant/types/AntFilterReader;

    if-eqz v1, :cond_1

    .line 141
    check-cast v0, Lorg/apache/tools/ant/types/AntFilterReader;

    .line 142
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/AntFilterReader;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/types/AntFilterReader;->setClassName(Ljava/lang/String;)V

    .line 143
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/AntFilterReader;->getClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v1

    invoke-virtual {p0, v1}, Lorg/apache/tools/ant/types/AntFilterReader;->setClasspath(Lorg/apache/tools/ant/types/Path;)V

    .line 144
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/AntFilterReader;->getParams()[Lorg/apache/tools/ant/types/Parameter;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 146
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 147
    aget-object v2, v0, v1

    invoke-virtual {p0, v2}, Lorg/apache/tools/ant/types/AntFilterReader;->addParam(Lorg/apache/tools/ant/types/Parameter;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 155
    :cond_0
    invoke-super {p0, p1}, Lorg/apache/tools/ant/types/DataType;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    return-void

    .line 151
    :cond_1
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lorg/apache/tools/ant/types/Reference;->getRefId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, " doesn\'t refer to a FilterReader"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    .line 152
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 136
    :cond_2
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/AntFilterReader;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1
.end method
