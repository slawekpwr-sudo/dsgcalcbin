.class public Lorg/apache/tools/ant/taskdefs/condition/And;
.super Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;
.source "And.java"

# interfaces
.implements Lorg/apache/tools/ant/taskdefs/condition/Condition;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;-><init>()V

    return-void
.end method


# virtual methods
.method public eval()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 39
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/condition/And;->getConditions()Ljava/util/Enumeration;

    move-result-object v0

    .line 40
    :cond_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 41
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/apache/tools/ant/taskdefs/condition/Condition;

    .line 42
    invoke-interface {v1}, Lorg/apache/tools/ant/taskdefs/condition/Condition;->eval()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_1
    const/4 v0, 0x1

    return v0
.end method
