.class public Lorg/apache/tools/ant/types/selectors/PresentSelector;
.super Lorg/apache/tools/ant/types/selectors/BaseSelector;
.source "PresentSelector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/types/selectors/PresentSelector$FilePresence;
    }
.end annotation


# instance fields
.field private destmustexist:Z

.field private map:Lorg/apache/tools/ant/util/FileNameMapper;

.field private mapperElement:Lorg/apache/tools/ant/types/Mapper;

.field private targetdir:Ljava/io/File;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 48
    invoke-direct {p0}, Lorg/apache/tools/ant/types/selectors/BaseSelector;-><init>()V

    const/4 v0, 0x0

    .line 39
    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/PresentSelector;->targetdir:Ljava/io/File;

    .line 40
    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/PresentSelector;->mapperElement:Lorg/apache/tools/ant/types/Mapper;

    .line 41
    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/PresentSelector;->map:Lorg/apache/tools/ant/util/FileNameMapper;

    const/4 v0, 0x1

    .line 42
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/selectors/PresentSelector;->destmustexist:Z

    return-void
.end method


# virtual methods
.method public createMapper()Lorg/apache/tools/ant/types/Mapper;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 92
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/PresentSelector;->mapperElement:Lorg/apache/tools/ant/types/Mapper;

    if-nez v0, :cond_0

    .line 95
    new-instance v0, Lorg/apache/tools/ant/types/Mapper;

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/PresentSelector;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/types/Mapper;-><init>(Lorg/apache/tools/ant/Project;)V

    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/PresentSelector;->mapperElement:Lorg/apache/tools/ant/types/Mapper;

    .line 96
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/PresentSelector;->mapperElement:Lorg/apache/tools/ant/types/Mapper;

    return-object v0

    .line 93
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Cannot define more than one mapper"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public isSelected(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)Z
    .locals 2

    .line 148
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/selectors/PresentSelector;->validate()V

    .line 151
    iget-object p1, p0, Lorg/apache/tools/ant/types/selectors/PresentSelector;->map:Lorg/apache/tools/ant/util/FileNameMapper;

    invoke-interface {p1, p2}, Lorg/apache/tools/ant/util/FileNameMapper;->mapFileName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x0

    if-nez p1, :cond_0

    return p3

    .line 158
    :cond_0
    array-length v0, p1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    aget-object v0, p1, p3

    if-eqz v0, :cond_2

    .line 162
    aget-object p1, p1, p3

    .line 163
    new-instance p2, Ljava/io/File;

    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/PresentSelector;->targetdir:Ljava/io/File;

    invoke-direct {p2, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 164
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p1

    iget-boolean p2, p0, Lorg/apache/tools/ant/types/selectors/PresentSelector;->destmustexist:Z

    if-ne p1, p2, :cond_1

    const/4 p3, 0x1

    :cond_1
    return p3

    .line 159
    :cond_2
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance p3, Ljava/lang/StringBuffer;

    invoke-direct {p3}, Ljava/lang/StringBuffer;-><init>()V

    const-string v0, "Invalid destination file results for "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/PresentSelector;->targetdir:Ljava/io/File;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string v0, " with filename "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setPresent(Lorg/apache/tools/ant/types/selectors/PresentSelector$FilePresence;)V
    .locals 0

    .line 113
    invoke-virtual {p1}, Lorg/apache/tools/ant/types/selectors/PresentSelector$FilePresence;->getIndex()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 114
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/selectors/PresentSelector;->destmustexist:Z

    :cond_0
    return-void
.end method

.method public setTargetdir(Ljava/io/File;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lorg/apache/tools/ant/types/selectors/PresentSelector;->targetdir:Ljava/io/File;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 55
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "{presentselector targetdir: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 56
    iget-object v1, p0, Lorg/apache/tools/ant/types/selectors/PresentSelector;->targetdir:Ljava/io/File;

    if-nez v1, :cond_0

    const-string v1, "NOT YET SET"

    .line 57
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 59
    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_0
    const-string v1, " present: "

    .line 61
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 62
    iget-boolean v1, p0, Lorg/apache/tools/ant/types/selectors/PresentSelector;->destmustexist:Z

    if-eqz v1, :cond_1

    const-string v1, "both"

    .line 63
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    :cond_1
    const-string v1, "srconly"

    .line 65
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 67
    :goto_1
    iget-object v1, p0, Lorg/apache/tools/ant/types/selectors/PresentSelector;->map:Lorg/apache/tools/ant/util/FileNameMapper;

    if-eqz v1, :cond_2

    .line 68
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_2

    .line 69
    :cond_2
    iget-object v1, p0, Lorg/apache/tools/ant/types/selectors/PresentSelector;->mapperElement:Lorg/apache/tools/ant/types/Mapper;

    if-eqz v1, :cond_3

    .line 70
    invoke-virtual {v1}, Lorg/apache/tools/ant/types/Mapper;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_3
    :goto_2
    const-string v1, "}"

    .line 72
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 73
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public verifySettings()V
    .locals 1

    .line 123
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/PresentSelector;->targetdir:Ljava/io/File;

    if-nez v0, :cond_0

    const-string v0, "The targetdir attribute is required."

    .line 124
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/selectors/PresentSelector;->setError(Ljava/lang/String;)V

    .line 126
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/PresentSelector;->mapperElement:Lorg/apache/tools/ant/types/Mapper;

    if-nez v0, :cond_1

    .line 127
    new-instance v0, Lorg/apache/tools/ant/util/IdentityMapper;

    invoke-direct {v0}, Lorg/apache/tools/ant/util/IdentityMapper;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/PresentSelector;->map:Lorg/apache/tools/ant/util/FileNameMapper;

    goto :goto_0

    .line 129
    :cond_1
    invoke-virtual {v0}, Lorg/apache/tools/ant/types/Mapper;->getImplementation()Lorg/apache/tools/ant/util/FileNameMapper;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/types/selectors/PresentSelector;->map:Lorg/apache/tools/ant/util/FileNameMapper;

    .line 131
    :goto_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/selectors/PresentSelector;->map:Lorg/apache/tools/ant/util/FileNameMapper;

    if-nez v0, :cond_2

    const-string v0, "Could not set <mapper> element."

    .line 132
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/selectors/PresentSelector;->setError(Ljava/lang/String;)V

    :cond_2
    return-void
.end method
