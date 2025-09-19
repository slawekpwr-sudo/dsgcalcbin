.class public abstract Lio/rong/imlib/RongJobIntentService;
.super Landroid/app/Service;
.source "RongJobIntentService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imlib/RongJobIntentService$CommandProcessor;,
        Lio/rong/imlib/RongJobIntentService$CompatWorkItem;,
        Lio/rong/imlib/RongJobIntentService$GenericWorkItem;,
        Lio/rong/imlib/RongJobIntentService$JobWorkEnqueuer;,
        Lio/rong/imlib/RongJobIntentService$JobServiceEngineImpl;,
        Lio/rong/imlib/RongJobIntentService$CompatWorkEnqueuer;,
        Lio/rong/imlib/RongJobIntentService$CompatJobEngine;,
        Lio/rong/imlib/RongJobIntentService$WorkEnqueuer;
    }
.end annotation


# static fields
.field static final DEBUG:Z = false

.field static final TAG:Ljava/lang/String; = "RongJobIntentService"

.field static final sClassWorkEnqueuer:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/content/ComponentName;",
            "Lio/rong/imlib/RongJobIntentService$WorkEnqueuer;",
            ">;"
        }
    .end annotation
.end field

.field static final sLock:Ljava/lang/Object;


# instance fields
.field final mCompatQueue:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lio/rong/imlib/RongJobIntentService$CompatWorkItem;",
            ">;"
        }
    .end annotation
.end field

.field mCompatWorkEnqueuer:Lio/rong/imlib/RongJobIntentService$WorkEnqueuer;

.field mCurProcessor:Lio/rong/imlib/RongJobIntentService$CommandProcessor;

.field mInterruptIfStopped:Z

.field mJobImpl:Lio/rong/imlib/RongJobIntentService$CompatJobEngine;

.field mStopped:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 104
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lio/rong/imlib/RongJobIntentService;->sLock:Ljava/lang/Object;

    .line 105
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lio/rong/imlib/RongJobIntentService;->sClassWorkEnqueuer:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 420
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const/4 v0, 0x0

    .line 99
    iput-boolean v0, p0, Lio/rong/imlib/RongJobIntentService;->mInterruptIfStopped:Z

    .line 100
    iput-boolean v0, p0, Lio/rong/imlib/RongJobIntentService;->mStopped:Z

    .line 421
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    .line 422
    iput-object v0, p0, Lio/rong/imlib/RongJobIntentService;->mCompatQueue:Ljava/util/ArrayList;

    goto :goto_0

    .line 424
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/rong/imlib/RongJobIntentService;->mCompatQueue:Ljava/util/ArrayList;

    :goto_0
    return-void
.end method

.method public static enqueueWork(Landroid/content/Context;Landroid/content/ComponentName;ILandroid/content/Intent;)V
    .locals 2

    if-eqz p3, :cond_0

    .line 525
    sget-object v0, Lio/rong/imlib/RongJobIntentService;->sLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    .line 526
    :try_start_0
    invoke-static {p0, p1, v1, p2}, Lio/rong/imlib/RongJobIntentService;->getWorkEnqueuer(Landroid/content/Context;Landroid/content/ComponentName;ZI)Lio/rong/imlib/RongJobIntentService$WorkEnqueuer;

    move-result-object p0

    .line 527
    invoke-virtual {p0, p2}, Lio/rong/imlib/RongJobIntentService$WorkEnqueuer;->ensureJobId(I)V

    .line 528
    invoke-virtual {p0, p3}, Lio/rong/imlib/RongJobIntentService$WorkEnqueuer;->enqueueWork(Landroid/content/Intent;)V

    .line 529
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 523
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "work must not be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static enqueueWork(Landroid/content/Context;Ljava/lang/Class;ILandroid/content/Intent;)V
    .locals 1

    .line 506
    new-instance v0, Landroid/content/ComponentName;

    invoke-direct {v0, p0, p1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {p0, v0, p2, p3}, Lio/rong/imlib/RongJobIntentService;->enqueueWork(Landroid/content/Context;Landroid/content/ComponentName;ILandroid/content/Intent;)V

    return-void
.end method

.method static getWorkEnqueuer(Landroid/content/Context;Landroid/content/ComponentName;ZI)Lio/rong/imlib/RongJobIntentService$WorkEnqueuer;
    .locals 2

    .line 534
    sget-object v0, Lio/rong/imlib/RongJobIntentService;->sClassWorkEnqueuer:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/rong/imlib/RongJobIntentService$WorkEnqueuer;

    if-nez v0, :cond_2

    .line 536
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1

    if-eqz p2, :cond_0

    .line 540
    new-instance p2, Lio/rong/imlib/RongJobIntentService$JobWorkEnqueuer;

    invoke-direct {p2, p0, p1, p3}, Lio/rong/imlib/RongJobIntentService$JobWorkEnqueuer;-><init>(Landroid/content/Context;Landroid/content/ComponentName;I)V

    goto :goto_0

    .line 538
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Can\'t be here without a job id"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 542
    :cond_1
    new-instance p2, Lio/rong/imlib/RongJobIntentService$CompatWorkEnqueuer;

    invoke-direct {p2, p0, p1}, Lio/rong/imlib/RongJobIntentService$CompatWorkEnqueuer;-><init>(Landroid/content/Context;Landroid/content/ComponentName;)V

    :goto_0
    move-object v0, p2

    .line 544
    sget-object p0, Lio/rong/imlib/RongJobIntentService;->sClassWorkEnqueuer:Ljava/util/HashMap;

    invoke-virtual {p0, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-object v0
.end method


# virtual methods
.method dequeueWork()Lio/rong/imlib/RongJobIntentService$GenericWorkItem;
    .locals 3

    .line 639
    iget-object v0, p0, Lio/rong/imlib/RongJobIntentService;->mJobImpl:Lio/rong/imlib/RongJobIntentService$CompatJobEngine;

    if-eqz v0, :cond_0

    .line 640
    invoke-interface {v0}, Lio/rong/imlib/RongJobIntentService$CompatJobEngine;->dequeueWork()Lio/rong/imlib/RongJobIntentService$GenericWorkItem;

    move-result-object v0

    return-object v0

    .line 642
    :cond_0
    iget-object v0, p0, Lio/rong/imlib/RongJobIntentService;->mCompatQueue:Ljava/util/ArrayList;

    monitor-enter v0

    .line 643
    :try_start_0
    iget-object v1, p0, Lio/rong/imlib/RongJobIntentService;->mCompatQueue:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 644
    iget-object v1, p0, Lio/rong/imlib/RongJobIntentService;->mCompatQueue:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/rong/imlib/RongJobIntentService$GenericWorkItem;

    monitor-exit v0

    return-object v1

    :cond_1
    const/4 v1, 0x0

    .line 646
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 648
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method doStopCurrentWork()Z
    .locals 2

    .line 604
    iget-object v0, p0, Lio/rong/imlib/RongJobIntentService;->mCurProcessor:Lio/rong/imlib/RongJobIntentService$CommandProcessor;

    if-eqz v0, :cond_0

    .line 605
    iget-boolean v1, p0, Lio/rong/imlib/RongJobIntentService;->mInterruptIfStopped:Z

    invoke-virtual {v0, v1}, Lio/rong/imlib/RongJobIntentService$CommandProcessor;->cancel(Z)Z

    :cond_0
    const/4 v0, 0x1

    .line 607
    iput-boolean v0, p0, Lio/rong/imlib/RongJobIntentService;->mStopped:Z

    .line 608
    invoke-virtual {p0}, Lio/rong/imlib/RongJobIntentService;->onStopCurrentWork()Z

    move-result v0

    return v0
.end method

.method ensureProcessorRunningLocked()V
    .locals 3

    .line 612
    iget-object v0, p0, Lio/rong/imlib/RongJobIntentService;->mCurProcessor:Lio/rong/imlib/RongJobIntentService$CommandProcessor;

    if-nez v0, :cond_0

    .line 613
    new-instance v0, Lio/rong/imlib/RongJobIntentService$CommandProcessor;

    invoke-direct {v0, p0}, Lio/rong/imlib/RongJobIntentService$CommandProcessor;-><init>(Lio/rong/imlib/RongJobIntentService;)V

    iput-object v0, p0, Lio/rong/imlib/RongJobIntentService;->mCurProcessor:Lio/rong/imlib/RongJobIntentService$CommandProcessor;

    .line 615
    iget-object v0, p0, Lio/rong/imlib/RongJobIntentService;->mCurProcessor:Lio/rong/imlib/RongJobIntentService$CommandProcessor;

    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Void;

    invoke-virtual {v0, v1, v2}, Lio/rong/imlib/RongJobIntentService$CommandProcessor;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_0
    return-void
.end method

.method public isStopped()Z
    .locals 1

    .line 585
    iget-boolean v0, p0, Lio/rong/imlib/RongJobIntentService;->mStopped:Z

    return v0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 470
    iget-object p1, p0, Lio/rong/imlib/RongJobIntentService;->mJobImpl:Lio/rong/imlib/RongJobIntentService$CompatJobEngine;

    if-eqz p1, :cond_0

    .line 471
    invoke-interface {p1}, Lio/rong/imlib/RongJobIntentService$CompatJobEngine;->compatGetBinder()Landroid/os/IBinder;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 3

    .line 430
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 432
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0x1a

    if-lt v0, v2, :cond_0

    .line 433
    new-instance v0, Lio/rong/imlib/RongJobIntentService$JobServiceEngineImpl;

    invoke-direct {v0, p0}, Lio/rong/imlib/RongJobIntentService$JobServiceEngineImpl;-><init>(Lio/rong/imlib/RongJobIntentService;)V

    iput-object v0, p0, Lio/rong/imlib/RongJobIntentService;->mJobImpl:Lio/rong/imlib/RongJobIntentService$CompatJobEngine;

    .line 434
    iput-object v1, p0, Lio/rong/imlib/RongJobIntentService;->mCompatWorkEnqueuer:Lio/rong/imlib/RongJobIntentService$WorkEnqueuer;

    goto :goto_0

    .line 436
    :cond_0
    iput-object v1, p0, Lio/rong/imlib/RongJobIntentService;->mJobImpl:Lio/rong/imlib/RongJobIntentService$CompatJobEngine;

    .line 437
    new-instance v0, Landroid/content/ComponentName;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v1, 0x0

    .line 438
    invoke-static {p0, v0, v1, v1}, Lio/rong/imlib/RongJobIntentService;->getWorkEnqueuer(Landroid/content/Context;Landroid/content/ComponentName;ZI)Lio/rong/imlib/RongJobIntentService$WorkEnqueuer;

    move-result-object v0

    iput-object v0, p0, Lio/rong/imlib/RongJobIntentService;->mCompatWorkEnqueuer:Lio/rong/imlib/RongJobIntentService$WorkEnqueuer;

    .line 439
    iget-object v0, p0, Lio/rong/imlib/RongJobIntentService;->mCompatWorkEnqueuer:Lio/rong/imlib/RongJobIntentService$WorkEnqueuer;

    invoke-virtual {v0}, Lio/rong/imlib/RongJobIntentService$WorkEnqueuer;->serviceCreated()V

    :goto_0
    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 481
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 482
    iget-object v0, p0, Lio/rong/imlib/RongJobIntentService;->mCurProcessor:Lio/rong/imlib/RongJobIntentService$CommandProcessor;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 483
    invoke-virtual {v0, v1}, Lio/rong/imlib/RongJobIntentService$CommandProcessor;->cancel(Z)Z

    .line 485
    :cond_0
    iget-object v0, p0, Lio/rong/imlib/RongJobIntentService;->mCompatWorkEnqueuer:Lio/rong/imlib/RongJobIntentService$WorkEnqueuer;

    if-eqz v0, :cond_1

    .line 486
    invoke-virtual {v0}, Lio/rong/imlib/RongJobIntentService$WorkEnqueuer;->serviceDestroyed()V

    :cond_1
    return-void
.end method

.method protected abstract onHandleWork(Landroid/content/Intent;)V
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 2

    .line 449
    iget-object p2, p0, Lio/rong/imlib/RongJobIntentService;->mCompatQueue:Ljava/util/ArrayList;

    if-eqz p2, :cond_1

    .line 450
    iget-object p2, p0, Lio/rong/imlib/RongJobIntentService;->mCompatWorkEnqueuer:Lio/rong/imlib/RongJobIntentService$WorkEnqueuer;

    invoke-virtual {p2}, Lio/rong/imlib/RongJobIntentService$WorkEnqueuer;->serviceStartReceived()V

    .line 452
    iget-object p2, p0, Lio/rong/imlib/RongJobIntentService;->mCompatQueue:Ljava/util/ArrayList;

    monitor-enter p2

    .line 453
    :try_start_0
    iget-object v0, p0, Lio/rong/imlib/RongJobIntentService;->mCompatQueue:Ljava/util/ArrayList;

    new-instance v1, Lio/rong/imlib/RongJobIntentService$CompatWorkItem;

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    :goto_0
    invoke-direct {v1, p0, p1, p3}, Lio/rong/imlib/RongJobIntentService$CompatWorkItem;-><init>(Lio/rong/imlib/RongJobIntentService;Landroid/content/Intent;I)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 455
    invoke-virtual {p0}, Lio/rong/imlib/RongJobIntentService;->ensureProcessorRunningLocked()V

    .line 456
    monitor-exit p2

    const/4 p1, 0x3

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_1
    const/4 p1, 0x2

    return p1
.end method

.method public onStopCurrentWork()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method processorFinished()V
    .locals 2

    .line 620
    iget-object v0, p0, Lio/rong/imlib/RongJobIntentService;->mCompatQueue:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    .line 621
    monitor-enter v0

    const/4 v1, 0x0

    .line 622
    :try_start_0
    iput-object v1, p0, Lio/rong/imlib/RongJobIntentService;->mCurProcessor:Lio/rong/imlib/RongJobIntentService$CommandProcessor;

    .line 631
    iget-object v1, p0, Lio/rong/imlib/RongJobIntentService;->mCompatQueue:Ljava/util/ArrayList;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lio/rong/imlib/RongJobIntentService;->mCompatQueue:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_0

    .line 632
    invoke-virtual {p0}, Lio/rong/imlib/RongJobIntentService;->ensureProcessorRunningLocked()V

    .line 634
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    return-void
.end method

.method public setInterruptIfStopped(Z)V
    .locals 0

    .line 577
    iput-boolean p1, p0, Lio/rong/imlib/RongJobIntentService;->mInterruptIfStopped:Z

    return-void
.end method
