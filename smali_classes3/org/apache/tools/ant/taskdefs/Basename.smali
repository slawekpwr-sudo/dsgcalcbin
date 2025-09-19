.class public Lorg/apache/tools/ant/taskdefs/Basename;
.super Lorg/apache/tools/ant/Task;
.source "Basename.java"


# instance fields
.field private file:Ljava/io/File;

.field private property:Ljava/lang/String;

.field private suffix:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 53
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    return-void
.end method


# virtual methods
.method public execute()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 88
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Basename;->property:Ljava/lang/String;

    if-eqz v0, :cond_3

    .line 91
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Basename;->file:Ljava/io/File;

    if-eqz v0, :cond_2

    .line 94
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 95
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Basename;->suffix:Ljava/lang/String;

    if-eqz v1, :cond_1

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 99
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Basename;->suffix:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v1, v2

    const/4 v2, 0x0

    if-lez v1, :cond_0

    .line 100
    iget-object v3, p0, Lorg/apache/tools/ant/taskdefs/Basename;->suffix:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x2e

    if-eq v3, v4, :cond_0

    add-int/lit8 v3, v1, -0x1

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v3, v4, :cond_0

    add-int/lit8 v1, v1, -0x1

    .line 104
    :cond_0
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 106
    :cond_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Basename;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Basename;->property:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lorg/apache/tools/ant/Project;->setNewProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 92
    :cond_2
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Basename;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    const-string v2, "file attribute required"

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 89
    :cond_3
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Basename;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v1

    const-string v2, "property attribute required"

    invoke-direct {v0, v2, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0
.end method

.method public setFile(Ljava/io/File;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Basename;->file:Ljava/io/File;

    return-void
.end method

.method public setProperty(Ljava/lang/String;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Basename;->property:Ljava/lang/String;

    return-void
.end method

.method public setSuffix(Ljava/lang/String;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Basename;->suffix:Ljava/lang/String;

    return-void
.end method
