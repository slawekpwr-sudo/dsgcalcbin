.class public final Lorg/apache/tools/ant/filters/ExpandProperties;
.super Lorg/apache/tools/ant/filters/BaseFilterReader;
.source "ExpandProperties.java"

# interfaces
.implements Lorg/apache/tools/ant/filters/ChainableReader;


# instance fields
.field private queuedData:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Lorg/apache/tools/ant/filters/BaseFilterReader;-><init>()V

    const/4 v0, 0x0

    .line 38
    iput-object v0, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->queuedData:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .locals 0

    .line 56
    invoke-direct {p0, p1}, Lorg/apache/tools/ant/filters/BaseFilterReader;-><init>(Ljava/io/Reader;)V

    const/4 p1, 0x0

    .line 38
    iput-object p1, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->queuedData:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public chain(Ljava/io/Reader;)Ljava/io/Reader;
    .locals 1

    .line 109
    new-instance v0, Lorg/apache/tools/ant/filters/ExpandProperties;

    invoke-direct {v0, p1}, Lorg/apache/tools/ant/filters/ExpandProperties;-><init>(Ljava/io/Reader;)V

    .line 110
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/ExpandProperties;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/filters/ExpandProperties;->setProject(Lorg/apache/tools/ant/Project;)V

    return-object v0
.end method

.method public read()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->queuedData:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    .line 76
    iput-object v1, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->queuedData:Ljava/lang/String;

    .line 79
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->queuedData:Ljava/lang/String;

    if-eqz v0, :cond_1

    const/4 v2, 0x0

    .line 80
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 81
    iget-object v2, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->queuedData:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->queuedData:Ljava/lang/String;

    .line 82
    iget-object v2, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->queuedData:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_4

    .line 83
    iput-object v1, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->queuedData:Ljava/lang/String;

    goto :goto_1

    .line 86
    :cond_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/ExpandProperties;->readFully()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->queuedData:Ljava/lang/String;

    .line 87
    iget-object v0, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->queuedData:Ljava/lang/String;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 90
    :cond_2
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/ExpandProperties;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    .line 91
    iget-object v1, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->queuedData:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/Project;->replaceProperties(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/filters/ExpandProperties;->queuedData:Ljava/lang/String;

    .line 92
    invoke-virtual {p0}, Lorg/apache/tools/ant/filters/ExpandProperties;->read()I

    move-result v0

    return v0

    :cond_3
    :goto_0
    const/4 v0, -0x1

    :cond_4
    :goto_1
    return v0
.end method
