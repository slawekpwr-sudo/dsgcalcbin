.class public Lorg/apache/tools/ant/taskdefs/condition/Xor;
.super Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;
.source "Xor.java"

# interfaces
.implements Lorg/apache/tools/ant/taskdefs/condition/Condition;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;-><init>()V

    return-void
.end method


# virtual methods
.method public eval()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 38
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/condition/Xor;->getConditions()Ljava/util/Enumeration;

    move-result-object v0

    const/4 v1, 0x0

    .line 41
    :goto_0
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 42
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/apache/tools/ant/taskdefs/condition/Condition;

    .line 44
    invoke-interface {v2}, Lorg/apache/tools/ant/taskdefs/condition/Condition;->eval()Z

    move-result v2

    xor-int/2addr v1, v2

    goto :goto_0

    :cond_0
    return v1
.end method
