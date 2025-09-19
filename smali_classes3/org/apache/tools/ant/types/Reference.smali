.class public Lorg/apache/tools/ant/types/Reference;
.super Ljava/lang/Object;
.source "Reference.java"


# instance fields
.field private project:Lorg/apache/tools/ant/Project;

.field private refid:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/Reference;->setRefId(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lorg/apache/tools/ant/Project;Ljava/lang/String;)V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    invoke-virtual {p0, p2}, Lorg/apache/tools/ant/types/Reference;->setRefId(Ljava/lang/String;)V

    .line 61
    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/types/Reference;->setProject(Lorg/apache/tools/ant/Project;)V

    return-void
.end method


# virtual methods
.method public getProject()Lorg/apache/tools/ant/Project;
    .locals 1

    .line 97
    iget-object v0, p0, Lorg/apache/tools/ant/types/Reference;->project:Lorg/apache/tools/ant/Project;

    return-object v0
.end method

.method public getRefId()Ljava/lang/String;
    .locals 1

    .line 78
    iget-object v0, p0, Lorg/apache/tools/ant/types/Reference;->refid:Ljava/lang/String;

    return-object v0
.end method

.method public getReferencedObject()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 128
    iget-object v0, p0, Lorg/apache/tools/ant/types/Reference;->project:Lorg/apache/tools/ant/Project;

    if-eqz v0, :cond_0

    .line 131
    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/Reference;->getReferencedObject(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 129
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "No project set on reference to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v2, p0, Lorg/apache/tools/ant/types/Reference;->refid:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getReferencedObject(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 109
    iget-object v0, p0, Lorg/apache/tools/ant/types/Reference;->refid:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 113
    iget-object v1, p0, Lorg/apache/tools/ant/types/Reference;->project:Lorg/apache/tools/ant/Project;

    if-nez v1, :cond_0

    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/Project;->getReference(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-virtual {v1, v0}, Lorg/apache/tools/ant/Project;->getReference(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_1

    return-object p1

    .line 115
    :cond_1
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Reference "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/types/Reference;->refid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, " not found."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 110
    :cond_2
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "No reference specified"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setProject(Lorg/apache/tools/ant/Project;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lorg/apache/tools/ant/types/Reference;->project:Lorg/apache/tools/ant/Project;

    return-void
.end method

.method public setRefId(Ljava/lang/String;)V
    .locals 0

    .line 70
    iput-object p1, p0, Lorg/apache/tools/ant/types/Reference;->refid:Ljava/lang/String;

    return-void
.end method
