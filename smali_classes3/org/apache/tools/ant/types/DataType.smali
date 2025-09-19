.class public abstract Lorg/apache/tools/ant/types/DataType;
.super Lorg/apache/tools/ant/ProjectComponent;
.source "DataType.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field protected checked:Z

.field protected ref:Lorg/apache/tools/ant/types/Reference;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Lorg/apache/tools/ant/ProjectComponent;-><init>()V

    const/4 v0, 0x1

    .line 65
    iput-boolean v0, p0, Lorg/apache/tools/ant/types/DataType;->checked:Z

    return-void
.end method

.method public static invokeCircularReferenceCheck(Lorg/apache/tools/ant/types/DataType;Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V
    .locals 0

    .line 171
    invoke-virtual {p0, p1, p2}, Lorg/apache/tools/ant/types/DataType;->dieOnCircularReference(Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V

    return-void
.end method


# virtual methods
.method protected checkAttributesAllowed()V
    .locals 1

    .line 299
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/DataType;->isReference()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 300
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/DataType;->tooManyAttributes()Lorg/apache/tools/ant/BuildException;

    move-result-object v0

    throw v0
.end method

.method protected checkChildrenAllowed()V
    .locals 1

    .line 310
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/DataType;->isReference()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 311
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/DataType;->noChildrenAllowed()Lorg/apache/tools/ant/BuildException;

    move-result-object v0

    throw v0
.end method

.method protected circularReference()Lorg/apache/tools/ant/BuildException;
    .locals 2

    .line 265
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "This data type contains a circular reference."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public clone()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 330
    invoke-super {p0}, Lorg/apache/tools/ant/ProjectComponent;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/types/DataType;

    .line 331
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/DataType;->getDescription()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/DataType;->setDescription(Ljava/lang/String;)V

    .line 332
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/DataType;->getRefid()Lorg/apache/tools/ant/types/Reference;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 333
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/DataType;->getRefid()Lorg/apache/tools/ant/types/Reference;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/DataType;->setRefid(Lorg/apache/tools/ant/types/Reference;)V

    .line 335
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/DataType;->isChecked()Z

    move-result v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/types/DataType;->setChecked(Z)V

    return-object v0
.end method

.method protected dieOnCircularReference()V
    .locals 1

    .line 103
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/DataType;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/DataType;->dieOnCircularReference(Lorg/apache/tools/ant/Project;)V

    return-void
.end method

.method protected dieOnCircularReference(Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 141
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/DataType;->checked:Z

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/DataType;->isReference()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 144
    :cond_0
    iget-object v0, p0, Lorg/apache/tools/ant/types/DataType;->ref:Lorg/apache/tools/ant/types/Reference;

    invoke-virtual {v0, p2}, Lorg/apache/tools/ant/types/Reference;->getReferencedObject(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;

    move-result-object v0

    .line 146
    instance-of v1, v0, Lorg/apache/tools/ant/types/DataType;

    if-eqz v1, :cond_2

    .line 147
    invoke-static {p1}, Lorg/apache/tools/ant/util/IdentityStack;->getInstance(Ljava/util/Stack;)Lorg/apache/tools/ant/util/IdentityStack;

    move-result-object p1

    .line 149
    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/util/IdentityStack;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 152
    invoke-virtual {p1, v0}, Lorg/apache/tools/ant/util/IdentityStack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    check-cast v0, Lorg/apache/tools/ant/types/DataType;

    invoke-virtual {v0, p1, p2}, Lorg/apache/tools/ant/types/DataType;->dieOnCircularReference(Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V

    .line 154
    invoke-virtual {p1}, Lorg/apache/tools/ant/util/IdentityStack;->pop()Ljava/lang/Object;

    goto :goto_0

    .line 150
    :cond_1
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/DataType;->circularReference()Lorg/apache/tools/ant/BuildException;

    move-result-object p1

    throw p1

    :cond_2
    :goto_0
    const/4 p1, 0x1

    .line 157
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/DataType;->checked:Z

    :cond_3
    :goto_1
    return-void
.end method

.method protected dieOnCircularReference(Lorg/apache/tools/ant/Project;)V
    .locals 1

    .line 112
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/DataType;->checked:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/DataType;->isReference()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 115
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/util/IdentityStack;

    invoke-direct {v0, p0}, Lorg/apache/tools/ant/util/IdentityStack;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p0, v0, p1}, Lorg/apache/tools/ant/types/DataType;->dieOnCircularReference(Ljava/util/Stack;Lorg/apache/tools/ant/Project;)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected getCheckedRef()Ljava/lang/Object;
    .locals 1

    .line 182
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/DataType;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/apache/tools/ant/types/DataType;->getCheckedRef(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method protected getCheckedRef(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 208
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/DataType;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Lorg/apache/tools/ant/types/DataType;->getCheckedRef(Ljava/lang/Class;Ljava/lang/String;Lorg/apache/tools/ant/Project;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method protected getCheckedRef(Ljava/lang/Class;Ljava/lang/String;Lorg/apache/tools/ant/Project;)Ljava/lang/Object;
    .locals 2

    if-eqz p3, :cond_1

    .line 228
    invoke-virtual {p0, p3}, Lorg/apache/tools/ant/types/DataType;->dieOnCircularReference(Lorg/apache/tools/ant/Project;)V

    .line 229
    iget-object v0, p0, Lorg/apache/tools/ant/types/DataType;->ref:Lorg/apache/tools/ant/types/Reference;

    invoke-virtual {v0, p3}, Lorg/apache/tools/ant/types/Reference;->getReferencedObject(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;

    move-result-object p3

    .line 230
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p3

    .line 231
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "Class "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    const-string p3, " is not a subclass of "

    invoke-virtual {v0, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x3

    invoke-virtual {p0, p1, p3}, Lorg/apache/tools/ant/types/DataType;->log(Ljava/lang/String;I)V

    .line 233
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    iget-object p3, p0, Lorg/apache/tools/ant/types/DataType;->ref:Lorg/apache/tools/ant/types/Reference;

    invoke-virtual {p3}, Lorg/apache/tools/ant/types/Reference;->getRefId()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p3, " doesn\'t denote a "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    .line 234
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p2, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 226
    :cond_1
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string p2, "No Project specified"

    invoke-direct {p1, p2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected getCheckedRef(Lorg/apache/tools/ant/Project;)Ljava/lang/Object;
    .locals 2

    .line 194
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/DataType;->getDataTypeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1, p1}, Lorg/apache/tools/ant/types/DataType;->getCheckedRef(Ljava/lang/Class;Ljava/lang/String;Lorg/apache/tools/ant/Project;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method protected getDataTypeName()Ljava/lang/String;
    .locals 2

    .line 95
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/DataType;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, p0, v1}, Lorg/apache/tools/ant/ComponentHelper;->getElementName(Lorg/apache/tools/ant/Project;Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRefid()Lorg/apache/tools/ant/types/Reference;
    .locals 1

    .line 290
    iget-object v0, p0, Lorg/apache/tools/ant/types/DataType;->ref:Lorg/apache/tools/ant/types/Reference;

    return-object v0
.end method

.method protected isChecked()Z
    .locals 1

    .line 274
    iget-boolean v0, p0, Lorg/apache/tools/ant/types/DataType;->checked:Z

    return v0
.end method

.method public isReference()Z
    .locals 1

    .line 73
    iget-object v0, p0, Lorg/apache/tools/ant/types/DataType;->ref:Lorg/apache/tools/ant/types/Reference;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected noChildrenAllowed()Lorg/apache/tools/ant/BuildException;
    .locals 2

    .line 255
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "You must not specify nested elements when using refid"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method protected setChecked(Z)V
    .locals 0

    .line 282
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/DataType;->checked:Z

    return-void
.end method

.method public setRefid(Lorg/apache/tools/ant/types/Reference;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lorg/apache/tools/ant/types/DataType;->ref:Lorg/apache/tools/ant/types/Reference;

    const/4 p1, 0x0

    .line 87
    iput-boolean p1, p0, Lorg/apache/tools/ant/types/DataType;->checked:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 320
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/DataType;->getDescription()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 321
    invoke-virtual {p0}, Lorg/apache/tools/ant/types/DataType;->getDataTypeName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0}, Lorg/apache/tools/ant/types/DataType;->getDataTypeName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method protected tooManyAttributes()Lorg/apache/tools/ant/BuildException;
    .locals 2

    .line 245
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "You must not specify more than one attribute when using refid"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method
