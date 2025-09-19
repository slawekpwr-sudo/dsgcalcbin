.class final Lio/rong/imlib/RongJobIntentService$JobServiceEngineImpl;
.super Landroid/app/job/JobServiceEngine;
.source "RongJobIntentService.java"

# interfaces
.implements Lio/rong/imlib/RongJobIntentService$CompatJobEngine;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imlib/RongJobIntentService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "JobServiceEngineImpl"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/imlib/RongJobIntentService$JobServiceEngineImpl$WrapperWorkItem;
    }
.end annotation


# static fields
.field static final DEBUG:Z = false

.field static final TAG:Ljava/lang/String; = "JobServiceEngineImpl"


# instance fields
.field final mLock:Ljava/lang/Object;

.field mParams:Landroid/app/job/JobParameters;

.field final mService:Lio/rong/imlib/RongJobIntentService;


# direct methods
.method constructor <init>(Lio/rong/imlib/RongJobIntentService;)V
    .locals 1

    .line 272
    invoke-direct {p0, p1}, Landroid/app/job/JobServiceEngine;-><init>(Landroid/app/Service;)V

    .line 246
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lio/rong/imlib/RongJobIntentService$JobServiceEngineImpl;->mLock:Ljava/lang/Object;

    .line 273
    iput-object p1, p0, Lio/rong/imlib/RongJobIntentService$JobServiceEngineImpl;->mService:Lio/rong/imlib/RongJobIntentService;

    return-void
.end method


# virtual methods
.method public compatGetBinder()Landroid/os/IBinder;
    .locals 1

    .line 278
    invoke-virtual {p0}, Lio/rong/imlib/RongJobIntentService$JobServiceEngineImpl;->getBinder()Landroid/os/IBinder;

    move-result-object v0

    return-object v0
.end method

.method public dequeueWork()Lio/rong/imlib/RongJobIntentService$GenericWorkItem;
    .locals 3

    .line 308
    iget-object v0, p0, Lio/rong/imlib/RongJobIntentService$JobServiceEngineImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 309
    :try_start_0
    iget-object v1, p0, Lio/rong/imlib/RongJobIntentService$JobServiceEngineImpl;->mParams:Landroid/app/job/JobParameters;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 310
    monitor-exit v0

    return-object v2

    .line 312
    :cond_0
    iget-object v1, p0, Lio/rong/imlib/RongJobIntentService$JobServiceEngineImpl;->mParams:Landroid/app/job/JobParameters;

    invoke-virtual {v1}, Landroid/app/job/JobParameters;->dequeueWork()Landroid/app/job/JobWorkItem;

    move-result-object v1

    .line 313
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    .line 315
    invoke-virtual {v1}, Landroid/app/job/JobWorkItem;->getIntent()Landroid/content/Intent;

    move-result-object v0

    iget-object v2, p0, Lio/rong/imlib/RongJobIntentService$JobServiceEngineImpl;->mService:Lio/rong/imlib/RongJobIntentService;

    invoke-virtual {v2}, Lio/rong/imlib/RongJobIntentService;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setExtrasClassLoader(Ljava/lang/ClassLoader;)V

    .line 316
    new-instance v0, Lio/rong/imlib/RongJobIntentService$JobServiceEngineImpl$WrapperWorkItem;

    invoke-direct {v0, p0, v1}, Lio/rong/imlib/RongJobIntentService$JobServiceEngineImpl$WrapperWorkItem;-><init>(Lio/rong/imlib/RongJobIntentService$JobServiceEngineImpl;Landroid/app/job/JobWorkItem;)V

    return-object v0

    :cond_1
    return-object v2

    :catchall_0
    move-exception v1

    .line 313
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public onStartJob(Landroid/app/job/JobParameters;)Z
    .locals 0

    .line 284
    iput-object p1, p0, Lio/rong/imlib/RongJobIntentService$JobServiceEngineImpl;->mParams:Landroid/app/job/JobParameters;

    .line 286
    iget-object p1, p0, Lio/rong/imlib/RongJobIntentService$JobServiceEngineImpl;->mService:Lio/rong/imlib/RongJobIntentService;

    invoke-virtual {p1}, Lio/rong/imlib/RongJobIntentService;->ensureProcessorRunningLocked()V

    const/4 p1, 0x1

    return p1
.end method

.method public onStopJob(Landroid/app/job/JobParameters;)Z
    .locals 2

    .line 293
    iget-object p1, p0, Lio/rong/imlib/RongJobIntentService$JobServiceEngineImpl;->mService:Lio/rong/imlib/RongJobIntentService;

    invoke-virtual {p1}, Lio/rong/imlib/RongJobIntentService;->doStopCurrentWork()Z

    move-result p1

    .line 294
    iget-object v0, p0, Lio/rong/imlib/RongJobIntentService$JobServiceEngineImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 297
    :try_start_0
    iput-object v1, p0, Lio/rong/imlib/RongJobIntentService$JobServiceEngineImpl;->mParams:Landroid/app/job/JobParameters;

    .line 298
    monitor-exit v0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
