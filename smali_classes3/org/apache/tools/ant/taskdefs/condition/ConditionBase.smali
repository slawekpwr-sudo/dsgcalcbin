.class public abstract Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;
.super Lorg/apache/tools/ant/ProjectComponent;
.source "ConditionBase.java"

# interfaces
.implements Lorg/apache/tools/ant/DynamicElement;


# static fields
.field private static final CONDITION_ANTLIB:Ljava/lang/String; = "antlib:org.apache.tools.ant.types.conditions:"


# instance fields
.field private conditions:Ljava/util/Vector;

.field private taskName:Ljava/lang/String;


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 57
    invoke-direct {p0}, Lorg/apache/tools/ant/ProjectComponent;-><init>()V

    const-string v0, "condition"

    .line 47
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->taskName:Ljava/lang/String;

    .line 52
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->conditions:Ljava/util/Vector;

    const-string v0, "component"

    .line 58
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->taskName:Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 66
    invoke-direct {p0}, Lorg/apache/tools/ant/ProjectComponent;-><init>()V

    const-string v0, "condition"

    .line 47
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->taskName:Ljava/lang/String;

    .line 52
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->conditions:Ljava/util/Vector;

    .line 67
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->taskName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public add(Lorg/apache/tools/ant/taskdefs/condition/Condition;)V
    .locals 1

    .line 284
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->conditions:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addAnd(Lorg/apache/tools/ant/taskdefs/condition/And;)V
    .locals 1

    .line 157
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->conditions:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addAvailable(Lorg/apache/tools/ant/taskdefs/Available;)V
    .locals 1

    .line 117
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->conditions:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addChecksum(Lorg/apache/tools/ant/taskdefs/Checksum;)V
    .locals 1

    .line 127
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->conditions:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addContains(Lorg/apache/tools/ant/taskdefs/condition/Contains;)V
    .locals 1

    .line 237
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->conditions:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addEquals(Lorg/apache/tools/ant/taskdefs/condition/Equals;)V
    .locals 1

    .line 177
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->conditions:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addFilesMatch(Lorg/apache/tools/ant/taskdefs/condition/FilesMatch;)V
    .locals 1

    .line 227
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->conditions:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addHttp(Lorg/apache/tools/ant/taskdefs/condition/Http;)V
    .locals 1

    .line 207
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->conditions:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addIsFalse(Lorg/apache/tools/ant/taskdefs/condition/IsFalse;)V
    .locals 1

    .line 257
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->conditions:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addIsFileSelected(Lorg/apache/tools/ant/taskdefs/condition/IsFileSelected;)V
    .locals 1

    .line 275
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->conditions:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addIsReference(Lorg/apache/tools/ant/taskdefs/condition/IsReference;)V
    .locals 1

    .line 267
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->conditions:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addIsSet(Lorg/apache/tools/ant/taskdefs/condition/IsSet;)V
    .locals 1

    .line 197
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->conditions:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addIsTrue(Lorg/apache/tools/ant/taskdefs/condition/IsTrue;)V
    .locals 1

    .line 247
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->conditions:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addNot(Lorg/apache/tools/ant/taskdefs/condition/Not;)V
    .locals 1

    .line 147
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->conditions:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addOr(Lorg/apache/tools/ant/taskdefs/condition/Or;)V
    .locals 1

    .line 167
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->conditions:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addOs(Lorg/apache/tools/ant/taskdefs/condition/Os;)V
    .locals 1

    .line 187
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->conditions:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addSocket(Lorg/apache/tools/ant/taskdefs/condition/Socket;)V
    .locals 1

    .line 217
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->conditions:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public addUptodate(Lorg/apache/tools/ant/taskdefs/UpToDate;)V
    .locals 1

    .line 137
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->conditions:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method protected countConditions()I
    .locals 1

    .line 77
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->conditions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    return v0
.end method

.method public createDynamicElement(Ljava/lang/String;)Ljava/lang/Object;
    .locals 3

    .line 305
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    invoke-static {v0}, Lorg/apache/tools/ant/ComponentHelper;->getComponentHelper(Lorg/apache/tools/ant/Project;)Lorg/apache/tools/ant/ComponentHelper;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "antlib:org.apache.tools.ant.types.conditions:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/apache/tools/ant/ComponentHelper;->createComponent(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 307
    instance-of v1, v0, Lorg/apache/tools/ant/taskdefs/condition/Condition;

    if-nez v1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 310
    :cond_0
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Dynamically discovered \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, "\' "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x4

    invoke-virtual {p0, p1, v1}, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->log(Ljava/lang/String;I)V

    .line 312
    move-object p1, v0

    check-cast p1, Lorg/apache/tools/ant/taskdefs/condition/Condition;

    invoke-virtual {p0, p1}, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->add(Lorg/apache/tools/ant/taskdefs/condition/Condition;)V

    return-object v0
.end method

.method protected final getConditions()Ljava/util/Enumeration;
    .locals 1

    .line 87
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->conditions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v0

    return-object v0
.end method

.method public getTaskName()Ljava/lang/String;
    .locals 1

    .line 108
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->taskName:Ljava/lang/String;

    return-object v0
.end method

.method public setTaskName(Ljava/lang/String;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;->taskName:Ljava/lang/String;

    return-void
.end method
