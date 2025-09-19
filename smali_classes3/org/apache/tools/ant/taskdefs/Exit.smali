.class public Lorg/apache/tools/ant/taskdefs/Exit;
.super Lorg/apache/tools/ant/Task;
.source "Exit.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Exit$NestedCondition;
    }
.end annotation


# instance fields
.field private ifCondition:Ljava/lang/String;

.field private message:Ljava/lang/String;

.field private nestedCondition:Lorg/apache/tools/ant/taskdefs/Exit$NestedCondition;

.field private status:Ljava/lang/Integer;

.field private unlessCondition:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 49
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    return-void
.end method

.method private nestedConditionPresent()Z
    .locals 1

    .line 214
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Exit;->nestedCondition:Lorg/apache/tools/ant/taskdefs/Exit$NestedCondition;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private testIfCondition()Z
    .locals 3

    .line 176
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Exit;->ifCondition:Ljava/lang/String;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    const-string v2, ""

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 179
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Exit;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Exit;->ifCondition:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :cond_2
    :goto_0
    return v1
.end method

.method private testNestedCondition()Z
    .locals 2

    .line 199
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Exit;->nestedConditionPresent()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 201
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->ifCondition:Ljava/lang/String;

    if-nez v1, :cond_2

    :cond_0
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->unlessCondition:Ljava/lang/String;

    if-nez v1, :cond_2

    if-eqz v0, :cond_1

    .line 206
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Exit;->nestedCondition:Lorg/apache/tools/ant/taskdefs/Exit$NestedCondition;

    invoke-virtual {v0}, Lorg/apache/tools/ant/taskdefs/Exit$NestedCondition;->eval()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0

    .line 202
    :cond_2
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Nested conditions not permitted in conjunction with if/unless attributes"

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private testUnlessCondition()Z
    .locals 3

    .line 188
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Exit;->unlessCondition:Ljava/lang/String;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    const-string v2, ""

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 191
    :cond_0
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Exit;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Exit;->unlessCondition:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :cond_2
    :goto_0
    return v1
.end method


# virtual methods
.method public addText(Ljava/lang/String;)V
    .locals 2

    .line 152
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Exit;->message:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    .line 153
    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Exit;->message:Ljava/lang/String;

    .line 155
    :cond_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Exit;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/apache/tools/ant/Project;->replaceProperties(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->message:Ljava/lang/String;

    return-void
.end method

.method public createCondition()Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;
    .locals 2

    .line 164
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Exit;->nestedCondition:Lorg/apache/tools/ant/taskdefs/Exit$NestedCondition;

    if-nez v0, :cond_0

    .line 167
    new-instance v0, Lorg/apache/tools/ant/taskdefs/Exit$NestedCondition;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/taskdefs/Exit$NestedCondition;-><init>(Lorg/apache/tools/ant/taskdefs/Exit$1;)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Exit;->nestedCondition:Lorg/apache/tools/ant/taskdefs/Exit$NestedCondition;

    .line 168
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Exit;->nestedCondition:Lorg/apache/tools/ant/taskdefs/Exit$NestedCondition;

    return-object v0

    .line 165
    :cond_0
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v1, "Only one nested condition is allowed."

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public execute()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 113
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Exit;->nestedConditionPresent()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Exit;->testNestedCondition()Z

    move-result v0

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Exit;->testIfCondition()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Exit;->testUnlessCondition()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_9

    const/4 v0, 0x0

    .line 117
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->message:Ljava/lang/String;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    .line 118
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Exit;->message:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_2

    .line 120
    :cond_2
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->ifCondition:Ljava/lang/String;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_3

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Exit;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Exit;->ifCondition:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 122
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "if="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->ifCondition:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 124
    :cond_3
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->unlessCondition:Ljava/lang/String;

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_5

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/Exit;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v1

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Exit;->unlessCondition:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lorg/apache/tools/ant/Project;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_5

    if-nez v0, :cond_4

    const-string v0, ""

    goto :goto_1

    .line 129
    :cond_4
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v0, " and "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 131
    :goto_1
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v0, "unless="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Exit;->unlessCondition:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    .line 133
    :cond_5
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Exit;->nestedConditionPresent()Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v0, "condition satisfied"

    goto :goto_2

    :cond_6
    if-nez v0, :cond_7

    const-string v0, "No message"

    .line 141
    :cond_7
    :goto_2
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "failing due to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {p0, v1, v2}, Lorg/apache/tools/ant/taskdefs/Exit;->log(Ljava/lang/String;I)V

    .line 142
    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->status:Ljava/lang/Integer;

    if-nez v1, :cond_8

    new-instance v1, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    goto :goto_3

    :cond_8
    new-instance v2, Lorg/apache/tools/ant/ExitStatusException;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {v2, v0, v1}, Lorg/apache/tools/ant/ExitStatusException;-><init>(Ljava/lang/String;I)V

    move-object v1, v2

    :goto_3
    throw v1

    :cond_9
    return-void
.end method

.method public setIf(Ljava/lang/String;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->ifCondition:Ljava/lang/String;

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->message:Ljava/lang/String;

    return-void
.end method

.method public setStatus(I)V
    .locals 1

    .line 97
    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Exit;->status:Ljava/lang/Integer;

    return-void
.end method

.method public setUnless(Ljava/lang/String;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Exit;->unlessCondition:Ljava/lang/String;

    return-void
.end method
