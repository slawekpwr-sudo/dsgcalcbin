.class public Lorg/apache/tools/ant/taskdefs/Parallel;
.super Lorg/apache/tools/ant/Task;
.source "Parallel.java"

# interfaces
.implements Lorg/apache/tools/ant/TaskContainer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/apache/tools/ant/taskdefs/Parallel$TaskRunnable;,
        Lorg/apache/tools/ant/taskdefs/Parallel$TaskList;
    }
.end annotation


# static fields
.field static synthetic class$java$lang$Runtime:Ljava/lang/Class;


# instance fields
.field private daemonTasks:Lorg/apache/tools/ant/taskdefs/Parallel$TaskList;

.field private exceptionMessage:Ljava/lang/StringBuffer;

.field private failOnAny:Z

.field private firstException:Ljava/lang/Throwable;

.field private firstLocation:Lorg/apache/tools/ant/Location;

.field private nestedTasks:Ljava/util/Vector;

.field private numExceptions:I

.field private numThreads:I

.field private numThreadsPerProcessor:I

.field private final semaphore:Ljava/lang/Object;

.field private volatile stillRunning:Z

.field private timedOut:Z

.field private timeout:J


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 49
    invoke-direct {p0}, Lorg/apache/tools/ant/Task;-><init>()V

    .line 69
    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->nestedTasks:Ljava/util/Vector;

    .line 72
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->semaphore:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 75
    iput v0, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->numThreads:I

    .line 78
    iput v0, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->numThreadsPerProcessor:I

    .line 102
    iput v0, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->numExceptions:I

    return-void
.end method

.method static synthetic access$100(Lorg/apache/tools/ant/taskdefs/Parallel;)J
    .locals 2

    .line 49
    iget-wide v0, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->timeout:J

    return-wide v0
.end method

.method static synthetic access$200(Lorg/apache/tools/ant/taskdefs/Parallel;)Ljava/lang/Object;
    .locals 0

    .line 49
    iget-object p0, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->semaphore:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$302(Lorg/apache/tools/ant/taskdefs/Parallel;Z)Z
    .locals 0

    .line 49
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->stillRunning:Z

    return p1
.end method

.method static synthetic access$402(Lorg/apache/tools/ant/taskdefs/Parallel;Z)Z
    .locals 0

    .line 49
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->timedOut:Z

    return p1
.end method

.method static synthetic access$500(Lorg/apache/tools/ant/taskdefs/Parallel;)Z
    .locals 0

    .line 49
    iget-boolean p0, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->failOnAny:Z

    return p0
.end method

.method static synthetic class$(Ljava/lang/String;)Ljava/lang/Class;
    .locals 1

    .line 394
    :try_start_0
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/NoClassDefFoundError;

    invoke-virtual {p0}, Ljava/lang/ClassNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/NoClassDefFoundError;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private getNumProcessors()I
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    new-array v1, v0, [Ljava/lang/Class;

    .line 393
    sget-object v2, Lorg/apache/tools/ant/taskdefs/Parallel;->class$java$lang$Runtime:Ljava/lang/Class;

    if-nez v2, :cond_0

    const-string v2, "java.lang.Runtime"

    invoke-static {v2}, Lorg/apache/tools/ant/taskdefs/Parallel;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Lorg/apache/tools/ant/taskdefs/Parallel;->class$java$lang$Runtime:Ljava/lang/Class;

    goto :goto_0

    :cond_0
    sget-object v2, Lorg/apache/tools/ant/taskdefs/Parallel;->class$java$lang$Runtime:Ljava/lang/Class;

    :goto_0
    const-string v3, "availableProcessors"

    invoke-virtual {v2, v3, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    .line 397
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 398
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v0
.end method

.method private processExceptions([Lorg/apache/tools/ant/taskdefs/Parallel$TaskRunnable;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 224
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_4

    .line 225
    aget-object v1, p1, v0

    invoke-virtual {v1}, Lorg/apache/tools/ant/taskdefs/Parallel$TaskRunnable;->getException()Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 227
    iget v2, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->numExceptions:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->numExceptions:I

    .line 228
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->firstException:Ljava/lang/Throwable;

    if-nez v2, :cond_1

    .line 229
    iput-object v1, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->firstException:Ljava/lang/Throwable;

    .line 231
    :cond_1
    instance-of v2, v1, Lorg/apache/tools/ant/BuildException;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->firstLocation:Lorg/apache/tools/ant/Location;

    sget-object v3, Lorg/apache/tools/ant/Location;->UNKNOWN_LOCATION:Lorg/apache/tools/ant/Location;

    if-ne v2, v3, :cond_2

    .line 233
    move-object v2, v1

    check-cast v2, Lorg/apache/tools/ant/BuildException;

    invoke-virtual {v2}, Lorg/apache/tools/ant/BuildException;->getLocation()Lorg/apache/tools/ant/Location;

    move-result-object v2

    iput-object v2, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->firstLocation:Lorg/apache/tools/ant/Location;

    .line 235
    :cond_2
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->exceptionMessage:Ljava/lang/StringBuffer;

    sget-object v3, Lorg/apache/tools/ant/util/StringUtils;->LINE_SEP:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 236
    iget-object v2, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->exceptionMessage:Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method private spinThreads()V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 247
    iget-object v0, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->nestedTasks:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    .line 248
    new-array v2, v0, [Lorg/apache/tools/ant/taskdefs/Parallel$TaskRunnable;

    const/4 v3, 0x1

    .line 249
    iput-boolean v3, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->stillRunning:Z

    const/4 v4, 0x0

    .line 250
    iput-boolean v4, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->timedOut:Z

    .line 253
    iget-object v5, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->nestedTasks:Ljava/util/Vector;

    invoke-virtual {v5}, Ljava/util/Vector;->elements()Ljava/util/Enumeration;

    move-result-object v5

    const/4 v6, 0x0

    :goto_0
    invoke-interface {v5}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v7

    if-eqz v7, :cond_0

    .line 255
    invoke-interface {v5}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/apache/tools/ant/Task;

    .line 256
    new-instance v8, Lorg/apache/tools/ant/taskdefs/Parallel$TaskRunnable;

    invoke-direct {v8, v1, v7}, Lorg/apache/tools/ant/taskdefs/Parallel$TaskRunnable;-><init>(Lorg/apache/tools/ant/taskdefs/Parallel;Lorg/apache/tools/ant/Task;)V

    aput-object v8, v2, v6

    add-int/2addr v6, v3

    goto :goto_0

    .line 260
    :cond_0
    iget v5, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->numThreads:I

    if-ge v0, v5, :cond_1

    move v5, v0

    .line 261
    :cond_1
    new-array v6, v5, [Lorg/apache/tools/ant/taskdefs/Parallel$TaskRunnable;

    .line 264
    new-instance v7, Ljava/lang/ThreadGroup;

    const-string v8, "parallel"

    invoke-direct {v7, v8}, Ljava/lang/ThreadGroup;-><init>(Ljava/lang/String;)V

    .line 267
    iget-object v8, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->daemonTasks:Lorg/apache/tools/ant/taskdefs/Parallel$TaskList;

    const/4 v9, 0x0

    if-eqz v8, :cond_2

    invoke-static {v8}, Lorg/apache/tools/ant/taskdefs/Parallel$TaskList;->access$000(Lorg/apache/tools/ant/taskdefs/Parallel$TaskList;)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-eqz v8, :cond_2

    .line 268
    iget-object v8, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->daemonTasks:Lorg/apache/tools/ant/taskdefs/Parallel$TaskList;

    invoke-static {v8}, Lorg/apache/tools/ant/taskdefs/Parallel$TaskList;->access$000(Lorg/apache/tools/ant/taskdefs/Parallel$TaskList;)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    new-array v8, v8, [Lorg/apache/tools/ant/taskdefs/Parallel$TaskRunnable;

    goto :goto_1

    :cond_2
    move-object v8, v9

    .line 271
    :goto_1
    iget-object v10, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->semaphore:Ljava/lang/Object;

    monitor-enter v10

    .line 277
    :try_start_0
    monitor-exit v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 279
    iget-object v11, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->semaphore:Ljava/lang/Object;

    monitor-enter v11

    if-eqz v8, :cond_3

    const/4 v10, 0x0

    .line 282
    :goto_2
    :try_start_1
    array-length v12, v8

    if-ge v10, v12, :cond_3

    .line 283
    new-instance v12, Lorg/apache/tools/ant/taskdefs/Parallel$TaskRunnable;

    iget-object v13, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->daemonTasks:Lorg/apache/tools/ant/taskdefs/Parallel$TaskList;

    invoke-static {v13}, Lorg/apache/tools/ant/taskdefs/Parallel$TaskList;->access$000(Lorg/apache/tools/ant/taskdefs/Parallel$TaskList;)Ljava/util/List;

    move-result-object v13

    invoke-interface {v13, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lorg/apache/tools/ant/Task;

    invoke-direct {v12, v1, v13}, Lorg/apache/tools/ant/taskdefs/Parallel$TaskRunnable;-><init>(Lorg/apache/tools/ant/taskdefs/Parallel;Lorg/apache/tools/ant/Task;)V

    aput-object v12, v8, v10

    .line 284
    new-instance v12, Ljava/lang/Thread;

    aget-object v13, v8, v10

    invoke-direct {v12, v7, v13}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;)V

    .line 285
    invoke-virtual {v12, v3}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 286
    invoke-virtual {v12}, Ljava/lang/Thread;->start()V

    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    :catchall_0
    move-exception v0

    goto/16 :goto_9

    :cond_3
    const/4 v10, 0x0

    const/4 v12, 0x0

    :goto_3
    if-ge v10, v5, :cond_4

    add-int/lit8 v13, v12, 0x1

    .line 293
    aget-object v12, v2, v12

    aput-object v12, v6, v10

    .line 294
    new-instance v12, Ljava/lang/Thread;

    aget-object v14, v6, v10

    invoke-direct {v12, v7, v14}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;)V

    .line 295
    invoke-virtual {v12}, Ljava/lang/Thread;->start()V

    add-int/lit8 v10, v10, 0x1

    move v12, v13

    goto :goto_3

    .line 298
    :cond_4
    iget-wide v13, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->timeout:J

    const-wide/16 v15, 0x0

    cmp-long v10, v13, v15

    if-eqz v10, :cond_5

    .line 300
    new-instance v10, Lorg/apache/tools/ant/taskdefs/Parallel$1;

    invoke-direct {v10, v1}, Lorg/apache/tools/ant/taskdefs/Parallel$1;-><init>(Lorg/apache/tools/ant/taskdefs/Parallel;)V

    .line 314
    invoke-virtual {v10}, Ljava/lang/Thread;->start()V

    :cond_5
    :goto_4
    if-ge v12, v0, :cond_9

    .line 319
    iget-boolean v10, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->stillRunning:Z

    if-eqz v10, :cond_9

    const/4 v10, 0x0

    :goto_5
    if-ge v10, v5, :cond_8

    .line 321
    aget-object v13, v6, v10

    if-eqz v13, :cond_7

    aget-object v13, v6, v10

    invoke-virtual {v13}, Lorg/apache/tools/ant/taskdefs/Parallel$TaskRunnable;->isFinished()Z

    move-result v13

    if-eqz v13, :cond_6

    goto :goto_6

    :cond_6
    add-int/lit8 v10, v10, 0x1

    goto :goto_5

    :cond_7
    :goto_6
    add-int/lit8 v13, v12, 0x1

    .line 322
    aget-object v12, v2, v12

    aput-object v12, v6, v10

    .line 323
    new-instance v12, Ljava/lang/Thread;

    aget-object v10, v6, v10

    invoke-direct {v12, v7, v10}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;)V

    .line 324
    invoke-virtual {v12}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move v12, v13

    goto :goto_4

    .line 334
    :cond_8
    :try_start_2
    iget-object v10, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->semaphore:Ljava/lang/Object;

    invoke-virtual {v10}, Ljava/lang/Object;->wait()V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_4

    :catch_0
    nop

    goto :goto_4

    .line 344
    :catch_1
    :cond_9
    :goto_7
    :try_start_3
    iget-boolean v0, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->stillRunning:Z

    if-eqz v0, :cond_c

    const/4 v0, 0x0

    :goto_8
    if-ge v0, v5, :cond_b

    .line 346
    aget-object v7, v6, v0

    if-eqz v7, :cond_a

    aget-object v7, v6, v0

    invoke-virtual {v7}, Lorg/apache/tools/ant/taskdefs/Parallel$TaskRunnable;->isFinished()Z

    move-result v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez v7, :cond_a

    .line 350
    :try_start_4
    iget-object v0, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->semaphore:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_7

    :cond_a
    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    .line 357
    :cond_b
    :try_start_5
    iput-boolean v4, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->stillRunning:Z

    goto :goto_7

    .line 359
    :cond_c
    monitor-exit v11
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 361
    iget-boolean v0, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->timedOut:Z

    if-nez v0, :cond_10

    .line 366
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    iput-object v0, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->exceptionMessage:Ljava/lang/StringBuffer;

    .line 367
    iput v4, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->numExceptions:I

    .line 368
    iput-object v9, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->firstException:Ljava/lang/Throwable;

    .line 369
    sget-object v0, Lorg/apache/tools/ant/Location;->UNKNOWN_LOCATION:Lorg/apache/tools/ant/Location;

    iput-object v0, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->firstLocation:Lorg/apache/tools/ant/Location;

    .line 370
    invoke-direct {v1, v8}, Lorg/apache/tools/ant/taskdefs/Parallel;->processExceptions([Lorg/apache/tools/ant/taskdefs/Parallel$TaskRunnable;)V

    .line 371
    invoke-direct {v1, v2}, Lorg/apache/tools/ant/taskdefs/Parallel;->processExceptions([Lorg/apache/tools/ant/taskdefs/Parallel$TaskRunnable;)V

    .line 373
    iget v0, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->numExceptions:I

    if-ne v0, v3, :cond_e

    .line 374
    iget-object v0, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->firstException:Ljava/lang/Throwable;

    instance-of v2, v0, Lorg/apache/tools/ant/BuildException;

    if-eqz v2, :cond_d

    .line 375
    check-cast v0, Lorg/apache/tools/ant/BuildException;

    throw v0

    .line 377
    :cond_d
    new-instance v2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {v2, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    :cond_e
    if-gt v0, v3, :cond_f

    return-void

    .line 380
    :cond_f
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    iget-object v2, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->exceptionMessage:Ljava/lang/StringBuffer;

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v1, Lorg/apache/tools/ant/taskdefs/Parallel;->firstLocation:Lorg/apache/tools/ant/Location;

    invoke-direct {v0, v2, v3}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Lorg/apache/tools/ant/Location;)V

    throw v0

    .line 362
    :cond_10
    new-instance v0, Lorg/apache/tools/ant/BuildException;

    const-string v2, "Parallel execution timed out"

    invoke-direct {v0, v2}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 359
    :goto_9
    :try_start_6
    monitor-exit v11
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw v0

    :catchall_1
    move-exception v0

    .line 277
    :try_start_7
    monitor-exit v10
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    throw v0
.end method

.method private updateThreadCounts()V
    .locals 2

    .line 212
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->numThreadsPerProcessor:I

    if-eqz v0, :cond_0

    .line 213
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Parallel;->getNumProcessors()I

    move-result v0

    if-eqz v0, :cond_0

    .line 215
    iget v1, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->numThreadsPerProcessor:I

    mul-int v0, v0, v1

    iput v0, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->numThreads:I

    :cond_0
    return-void
.end method


# virtual methods
.method public addDaemons(Lorg/apache/tools/ant/taskdefs/Parallel$TaskList;)V
    .locals 1

    .line 115
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->daemonTasks:Lorg/apache/tools/ant/taskdefs/Parallel$TaskList;

    if-nez v0, :cond_0

    .line 118
    iput-object p1, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->daemonTasks:Lorg/apache/tools/ant/taskdefs/Parallel$TaskList;

    return-void

    .line 116
    :cond_0
    new-instance p1, Lorg/apache/tools/ant/BuildException;

    const-string v0, "Only one daemon group is supported"

    invoke-direct {p1, v0}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addTask(Lorg/apache/tools/ant/Task;)V
    .locals 1

    .line 147
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->nestedTasks:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public execute()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/apache/tools/ant/BuildException;
        }
    .end annotation

    .line 201
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Parallel;->updateThreadCounts()V

    .line 202
    iget v0, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->numThreads:I

    if-nez v0, :cond_0

    .line 203
    iget-object v0, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->nestedTasks:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    iput v0, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->numThreads:I

    .line 205
    :cond_0
    invoke-direct {p0}, Lorg/apache/tools/ant/taskdefs/Parallel;->spinThreads()V

    return-void
.end method

.method public setFailOnAny(Z)V
    .locals 0

    .line 139
    iput-boolean p1, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->failOnAny:Z

    return-void
.end method

.method public setPollInterval(I)V
    .locals 0

    return-void
.end method

.method public setThreadCount(I)V
    .locals 0

    .line 177
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->numThreads:I

    return-void
.end method

.method public setThreadsPerProcessor(I)V
    .locals 0

    .line 162
    iput p1, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->numThreadsPerProcessor:I

    return-void
.end method

.method public setTimeout(J)V
    .locals 0

    .line 190
    iput-wide p1, p0, Lorg/apache/tools/ant/taskdefs/Parallel;->timeout:J

    return-void
.end method
