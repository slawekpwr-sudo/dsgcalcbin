.class public final Lorg/apache/tools/ant/filters/util/ChainReaderHelper;
.super Ljava/lang/Object;
.source "ChainReaderHelper.java"


# static fields
.field private static final DEFAULT_BUFFER_SIZE:I = 0x2000

.field static synthetic class$java$io$FilterReader:Ljava/lang/Class;

.field static synthetic class$java$io$Reader:Ljava/lang/Class;

.field static synthetic class$org$apache$tools$ant$types$Parameterizable:Ljava/lang/Class;


# instance fields
.field public bufferSize:I

.field public filterChains:Ljava/util/Vector;

.field public primaryReader:Ljava/io/Reader;

.field private project:Lorg/apache/tools/ant/Project;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x2000

    .line 55
    iput v0, p0, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->bufferSize:I

    .line 60
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->filterChains:Ljava/util/Vector;

    const/4 v0, 0x0

    .line 63
    iput-object v0, p0, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->project:Lorg/apache/tools/ant/Project;

    return-void
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 157
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/NoClassDefFoundError;

    invoke-virtual {p0}, Ljava/lang/ClassNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NoClassDefFoundError;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private setProjectOnObject(Ljava/lang/Object;)V
    .locals 2

    .line 216
    iget-object v0, p0, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->project:Lorg/apache/tools/ant/Project;

    if-nez v0, :cond_0

    return-void

    .line 219
    :cond_0
    instance-of v1, p1, Lorg/apache/tools/ant/filters/BaseFilterReader;

    if-eqz v1, :cond_1

    .line 220
    check-cast p1, Lorg/apache/tools/ant/filters/BaseFilterReader;

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/filters/BaseFilterReader;->setProject(Lorg/apache/tools/ant/Project;)V

    return-void

    .line 223
    :cond_1
    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/Project;->setProjectReference(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public getAssembledReader()Ljava/io/Reader;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 116
    iget-object v0, p0, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->primaryReader:Ljava/io/Reader;

    if-eqz v0, :cond_e

    .line 121
    iget-object v1, p0, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->filterChains:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    .line 122
    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2}, Ljava/util/Vector;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_1

    .line 125
    iget-object v5, p0, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->filterChains:Ljava/util/Vector;

    invoke-virtual {v5, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/apache/tools/ant/types/FilterChain;

    .line 127
    invoke-virtual {v5}, Lorg/apache/tools/ant/types/FilterChain;->getFilterReaders()Ljava/util/Vector;

    move-result-object v5

    .line 128
    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v6

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v6, :cond_0

    .line 130
    invoke-virtual {v5, v7}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 134
    :cond_1
    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v1

    if-lez v1, :cond_d

    move-object v4, v0

    const/4 v0, 0x0

    :goto_2
    if-ge v0, v1, :cond_c

    .line 138
    invoke-virtual {v2, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v5

    .line 140
    instance-of v6, v5, Lorg/apache/tools/ant/types/AntFilterReader;

    if-eqz v6, :cond_a

    .line 141
    invoke-virtual {v2, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/apache/tools/ant/types/AntFilterReader;

    .line 143
    invoke-virtual {v5}, Lorg/apache/tools/ant/types/AntFilterReader;->getClassName()Ljava/lang/String;

    move-result-object v6

    .line 144
    invoke-virtual {v5}, Lorg/apache/tools/ant/types/AntFilterReader;->getClasspath()Lorg/apache/tools/ant/types/Path;

    move-result-object v7

    .line 145
    invoke-virtual {v5}, Lorg/apache/tools/ant/types/AntFilterReader;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v8

    if-eqz v6, :cond_b

    const/4 v9, 0x1

    if-nez v7, :cond_2

    .line 150
    :try_start_0
    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    goto :goto_3

    .line 152
    :cond_2
    invoke-virtual {v8, v7}, Lorg/apache/tools/ant/Project;->createClassLoader(Lorg/apache/tools/ant/types/Path;)Lorg/apache/tools/ant/AntClassLoader;

    move-result-object v7

    .line 154
    invoke-static {v6, v9, v7}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v7

    :goto_3
    if-eqz v7, :cond_b

    .line 157
    sget-object v8, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->class$java$io$FilterReader:Ljava/lang/Class;

    if-nez v8, :cond_3

    const-string v8, "java.io.FilterReader"

    invoke-static {v8}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v8

    sput-object v8, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->class$java$io$FilterReader:Ljava/lang/Class;

    goto :goto_4

    :cond_3
    sget-object v8, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->class$java$io$FilterReader:Ljava/lang/Class;

    :goto_4
    invoke-virtual {v8, v7}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v8

    if-eqz v8, :cond_9

    .line 161
    invoke-virtual {v7}, Ljava/lang/Class;->getConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v8

    const/4 v10, 0x0

    .line 165
    :goto_5
    array-length v11, v8

    if-ge v10, v11, :cond_6

    .line 166
    aget-object v11, v8, v10

    invoke-virtual {v11}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v11

    .line 168
    array-length v12, v11

    if-ne v12, v9, :cond_5

    aget-object v11, v11, v3

    sget-object v12, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->class$java$io$Reader:Ljava/lang/Class;

    if-nez v12, :cond_4

    const-string v12, "java.io.Reader"

    invoke-static {v12}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v12

    sput-object v12, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->class$java$io$Reader:Ljava/lang/Class;

    goto :goto_6

    :cond_4
    sget-object v12, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->class$java$io$Reader:Ljava/lang/Class;

    :goto_6
    invoke-virtual {v11, v12}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v11

    if-eqz v11, :cond_5

    const/4 v11, 0x1

    goto :goto_7

    :cond_5
    add-int/lit8 v10, v10, 0x1

    goto :goto_5

    :cond_6
    const/4 v11, 0x0

    :goto_7
    if-eqz v11, :cond_8

    new-array v6, v9, [Ljava/io/Reader;

    aput-object v4, v6, v3

    .line 181
    aget-object v4, v8, v10

    check-cast v6, [Ljava/lang/Object;

    invoke-virtual {v4, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/Reader;

    .line 183
    invoke-direct {p0, v4}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->setProjectOnObject(Ljava/lang/Object;)V

    .line 184
    sget-object v6, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->class$org$apache$tools$ant$types$Parameterizable:Ljava/lang/Class;

    if-nez v6, :cond_7

    const-string v6, "org.apache.tools.ant.types.Parameterizable"

    invoke-static {v6}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    sput-object v6, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->class$org$apache$tools$ant$types$Parameterizable:Ljava/lang/Class;

    goto :goto_8

    :cond_7
    sget-object v6, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->class$org$apache$tools$ant$types$Parameterizable:Ljava/lang/Class;

    :goto_8
    invoke-virtual {v6, v7}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v6

    if-eqz v6, :cond_b

    .line 185
    invoke-virtual {v5}, Lorg/apache/tools/ant/types/AntFilterReader;->getParams()[Lorg/apache/tools/ant/types/Parameter;

    move-result-object v5

    .line 186
    move-object v6, v4

    check-cast v6, Lorg/apache/tools/ant/types/Parameterizable;

    invoke-interface {v6, v5}, Lorg/apache/tools/ant/types/Parameterizable;->setParameters([Lorg/apache/tools/ant/types/Parameter;)V

    goto :goto_9

    .line 175
    :cond_8
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, " does not define a public constructor"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, " that takes in a Reader as its "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "single argument."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 158
    :cond_9
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, " does not extend java.io.FilterReader"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    .line 197
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catch_1
    move-exception v0

    .line 195
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catch_2
    move-exception v0

    .line 193
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catch_3
    move-exception v0

    .line 191
    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 200
    :cond_a
    instance-of v6, v5, Lorg/apache/tools/ant/filters/ChainableReader;

    if-eqz v6, :cond_b

    .line 201
    invoke-direct {p0, v5}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->setProjectOnObject(Ljava/lang/Object;)V

    .line 202
    check-cast v5, Lorg/apache/tools/ant/filters/ChainableReader;

    invoke-interface {v5, v4}, Lorg/apache/tools/ant/filters/ChainableReader;->chain(Ljava/io/Reader;)Ljava/io/Reader;

    move-result-object v4

    .line 203
    invoke-direct {p0, v4}, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->setProjectOnObject(Ljava/lang/Object;)V

    :cond_b
    :goto_9
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_2

    :cond_c
    move-object v0, v4

    :cond_d
    return-object v0

    .line 117
    :cond_e
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "primaryReader must not be null."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getProject()Lorg/apache/tools/ant/Project;
    .locals 1

    .line 89
    iget-object v0, p0, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->project:Lorg/apache/tools/ant/Project;

    return-object v0
.end method

.method public readFully(Ljava/io/Reader;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 235
    iget v0, p0, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->bufferSize:I

    invoke-static {p1, v0}, Lorg/apache/tools/ant/util/FileUtils;->readFully(Ljava/io/Reader;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setBufferSize(I)V
    .locals 0

    .line 98
    iput p1, p0, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->bufferSize:I

    return-void
.end method

.method public setFilterChains(Ljava/util/Vector;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->filterChains:Ljava/util/Vector;

    return-void
.end method

.method public setPrimaryReader(Ljava/io/Reader;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->primaryReader:Ljava/io/Reader;

    return-void
.end method

.method public setProject(Lorg/apache/tools/ant/Project;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lorg/apache/tools/ant/filters/util/ChainReaderHelper;->project:Lorg/apache/tools/ant/Project;

    return-void
.end method
