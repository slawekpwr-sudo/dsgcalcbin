.class public Lorg/apache/tools/ant/taskdefs/WaitFor;
.super Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;
.source "WaitFor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/WaitFor$Unit;
    }
.end annotation


# static fields
.field private static final DEFAULT_CHECK_MILLIS:J = 0x1f4L

.field private static final DEFAULT_MAX_WAIT_MILLIS:J = 0x2bf20L

.field private static final ONE_DAY:J = 0x5265c00L

.field private static final ONE_HOUR:J = 0x36ee80L

.field private static final ONE_MINUTE:J = 0xea60L

.field private static final ONE_SECOND:J = 0x3e8L

.field private static final ONE_WEEK:J = 0x240c8400L


# instance fields
.field private checkEveryMillis:J

.field private checkEveryMultiplier:J

.field private maxWaitMillis:J

.field private maxWaitMultiplier:J

.field private timeoutProperty:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 4

    const-string v0, "waitfor"

    .line 75
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/condition/ConditionBase;-><init>(Ljava/lang/String;)V

    const-wide/32 v0, 0x2bf20

    .line 65
    iput-wide v0, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->maxWaitMillis:J

    const-wide/16 v0, 0x1

    .line 66
    iput-wide v0, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->maxWaitMultiplier:J

    const-wide/16 v2, 0x1f4

    .line 67
    iput-wide v2, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->checkEveryMillis:J

    .line 68
    iput-wide v0, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->checkEveryMultiplier:J

    return-void
.end method


# virtual methods
.method public execute()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 124
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/WaitFor;->countConditions()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_3

    .line 129
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/WaitFor;->countConditions()I

    move-result v0

    if-lt v0, v1, :cond_2

    .line 133
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/WaitFor;->getConditions()Ljava/util/Enumeration;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/apache/tools/ant/taskdefs/condition/Condition;

    .line 135
    iget-wide v1, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->maxWaitMillis:J

    .line 136
    iget-wide v3, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->checkEveryMillis:J

    .line 138
    :try_start_0
    iget-wide v5, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->maxWaitMultiplier:J

    mul-long v5, v5, v1

    iput-wide v5, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->maxWaitMillis:J

    .line 139
    iget-wide v5, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->checkEveryMultiplier:J

    mul-long v5, v5, v3

    iput-wide v5, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->checkEveryMillis:J

    .line 140
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 141
    iget-wide v7, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->maxWaitMillis:J

    add-long/2addr v5, v7

    .line 143
    :catch_0
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    cmp-long v9, v7, v5

    if-gez v9, :cond_1

    .line 144
    invoke-interface {v0}, Lorg/apache/tools/ant/taskdefs/condition/Condition;->eval()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 145
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/WaitFor;->processSuccess()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 156
    iput-wide v1, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->maxWaitMillis:J

    .line 157
    iput-wide v3, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->checkEveryMillis:J

    return-void

    .line 149
    :cond_0
    :try_start_1
    iget-wide v7, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->checkEveryMillis:J

    invoke-static {v7, v8}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 154
    :cond_1
    :try_start_2
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/WaitFor;->processTimeout()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 156
    iput-wide v1, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->maxWaitMillis:J

    .line 157
    iput-wide v3, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->checkEveryMillis:J

    return-void

    :catchall_0
    move-exception v0

    .line 156
    iput-wide v1, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->maxWaitMillis:J

    .line 157
    iput-wide v3, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->checkEveryMillis:J

    throw v0

    .line 130
    :cond_2
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "You must nest a condition into "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/WaitFor;->getTaskName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 125
    :cond_3
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "You must not nest more than one condition into "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/WaitFor;->getTaskName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected processSuccess()V
    .locals 2

    .line 167
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/WaitFor;->getTaskName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, ": condition was met"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/WaitFor;->log(Ljava/lang/String;I)V

    return-void
.end method

.method protected processTimeout()V
    .locals 3

    .line 178
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/WaitFor;->getTaskName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, ": timeout"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lorg/apache/tools/ant/taskdefs/WaitFor;->log(Ljava/lang/String;I)V

    .line 179
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->timeoutProperty:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 180
    invoke-virtual {p0}, Lorg/apache/tools/ant/taskdefs/WaitFor;->getProject()Lorg/apache/tools/ant/Project;

    move-result-object v0

    iget-object v1, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->timeoutProperty:Ljava/lang/String;

    const-string v2, "true"

    invoke-virtual {v0, v1, v2}, Lorg/apache/tools/ant/Project;->setNewProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setCheckEvery(J)V
    .locals 0

    .line 99
    iput-wide p1, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->checkEveryMillis:J

    return-void
.end method

.method public setCheckEveryUnit(Lorg/apache/tools/ant/taskdefs/WaitFor$Unit;)V
    .locals 2

    .line 107
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/WaitFor$Unit;->getMultiplier()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->checkEveryMultiplier:J

    return-void
.end method

.method public setMaxWait(J)V
    .locals 0

    .line 83
    iput-wide p1, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->maxWaitMillis:J

    return-void
.end method

.method public setMaxWaitUnit(Lorg/apache/tools/ant/taskdefs/WaitFor$Unit;)V
    .locals 2

    .line 91
    invoke-virtual {p1}, Lorg/apache/tools/ant/taskdefs/WaitFor$Unit;->getMultiplier()J

    move-result-wide v0

    iput-wide v0, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->maxWaitMultiplier:J

    return-void
.end method

.method public setTimeoutProperty(Ljava/lang/String;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/WaitFor;->timeoutProperty:Ljava/lang/String;

    return-void
.end method
