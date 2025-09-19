.class public Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;
.super Lorg/apache/tools/ant/AntTypeDefinition;
.source "PreSetDef.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/PreSetDef;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PreSetDefinition"
.end annotation


# instance fields
.field private element:Lorg/apache/tools/ant/UnknownElement;

.field private parent:Lorg/apache/tools/ant/AntTypeDefinition;


# direct methods
.method public constructor <init>(Lorg/apache/tools/ant/AntTypeDefinition;Lorg/apache/tools/ant/UnknownElement;)V
    .locals 1

    .line 117
    invoke-direct {p0}, Lorg/apache/tools/ant/AntTypeDefinition;-><init>()V

    .line 118
    instance-of v0, p1, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;

    if-eqz v0, :cond_0

    .line 119
    check-cast p1, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;

    .line 120
    iget-object v0, p1, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->element:Lorg/apache/tools/ant/UnknownElement;

    invoke-virtual {p2, v0}, Lorg/apache/tools/ant/UnknownElement;->applyPreSet(Lorg/apache/tools/ant/UnknownElement;)V

    .line 121
    iget-object p1, p1, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    .line 123
    :cond_0
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    .line 124
    iput-object p2, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->element:Lorg/apache/tools/ant/UnknownElement;

    return-void
.end method


# virtual methods
.method public checkClass(Lorg/apache/tools/ant/Project;)V
    .locals 1

    .line 213
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/AntTypeDefinition;->checkClass(Lorg/apache/tools/ant/Project;)V

    return-void
.end method

.method public create(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;
    .locals 0

    return-object p0
.end method

.method public createObject(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;
    .locals 1

    .line 224
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/AntTypeDefinition;->create(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getClassLoader()Ljava/lang/ClassLoader;
    .locals 1

    .line 186
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    invoke-virtual {v0}, Lorg/apache/tools/ant/AntTypeDefinition;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    return-object v0
.end method

.method public getClassName()Ljava/lang/String;
    .locals 1

    .line 150
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    invoke-virtual {v0}, Lorg/apache/tools/ant/AntTypeDefinition;->getClassName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getExposedClass(Lorg/apache/tools/ant/Project;)Ljava/lang/Class;
    .locals 1

    .line 195
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/AntTypeDefinition;->getExposedClass(Lorg/apache/tools/ant/Project;)Ljava/lang/Class;

    move-result-object p1

    return-object p1
.end method

.method public getPreSets()Lorg/apache/tools/ant/UnknownElement;
    .locals 1

    .line 233
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->element:Lorg/apache/tools/ant/UnknownElement;

    return-object v0
.end method

.method public getTypeClass(Lorg/apache/tools/ant/Project;)Ljava/lang/Class;
    .locals 1

    .line 204
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    invoke-virtual {v0, p1}, Lorg/apache/tools/ant/AntTypeDefinition;->getTypeClass(Lorg/apache/tools/ant/Project;)Ljava/lang/Class;

    move-result-object p1

    return-object p1
.end method

.method public sameDefinition(Lorg/apache/tools/ant/AntTypeDefinition;Lorg/apache/tools/ant/Project;)Z
    .locals 2

    if-eqz p1, :cond_0

    .line 255
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    if-eqz v0, :cond_0

    check-cast p1, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;

    iget-object v1, p1, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    invoke-virtual {v0, v1, p2}, Lorg/apache/tools/ant/AntTypeDefinition;->sameDefinition(Lorg/apache/tools/ant/AntTypeDefinition;Lorg/apache/tools/ant/Project;)Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->element:Lorg/apache/tools/ant/UnknownElement;

    iget-object p1, p1, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->element:Lorg/apache/tools/ant/UnknownElement;

    invoke-virtual {p2, p1}, Lorg/apache/tools/ant/UnknownElement;->similar(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public setAdaptToClass(Ljava/lang/Class;)V
    .locals 1

    .line 168
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Not supported"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setAdapterClass(Ljava/lang/Class;)V
    .locals 1

    .line 159
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Not supported"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setClass(Ljava/lang/Class;)V
    .locals 1

    .line 133
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Not supported"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setClassLoader(Ljava/lang/ClassLoader;)V
    .locals 1

    .line 178
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Not supported"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setClassName(Ljava/lang/String;)V
    .locals 1

    .line 142
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Not supported"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public similarDefinition(Lorg/apache/tools/ant/AntTypeDefinition;Lorg/apache/tools/ant/Project;)Z
    .locals 2

    if-eqz p1, :cond_0

    .line 269
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    if-eqz v0, :cond_0

    check-cast p1, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;

    iget-object v1, p1, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->parent:Lorg/apache/tools/ant/AntTypeDefinition;

    invoke-virtual {v0, v1, p2}, Lorg/apache/tools/ant/AntTypeDefinition;->similarDefinition(Lorg/apache/tools/ant/AntTypeDefinition;Lorg/apache/tools/ant/Project;)Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->element:Lorg/apache/tools/ant/UnknownElement;

    iget-object p1, p1, Lorg/apache/tools/ant/taskdefs/PreSetDef$PreSetDefinition;->element:Lorg/apache/tools/ant/UnknownElement;

    invoke-virtual {p2, p1}, Lorg/apache/tools/ant/UnknownElement;->similar(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
