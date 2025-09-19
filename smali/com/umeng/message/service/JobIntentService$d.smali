.class final Lcom/umeng/message/service/JobIntentService$d;
.super Landroid/app/job/JobServiceEngine;
.source "JobIntentService.java"

# interfaces
.implements Lcom/umeng/message/service/JobIntentService$CompatJobEngine;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/message/service/JobIntentService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/message/service/JobIntentService$d$a;
    }
.end annotation


# instance fields
.field final a:Lcom/umeng/message/service/JobIntentService;

.field final b:Ljava/lang/Object;

.field c:Landroid/app/job/JobParameters;


# direct methods
.method constructor <init>(Lcom/umeng/message/service/JobIntentService;)V
    .locals 1

    .line 335
    invoke-direct {p0, p1}, Landroid/app/job/JobServiceEngine;-><init>(Landroid/app/Service;)V

    .line 331
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/umeng/message/service/JobIntentService$d;->b:Ljava/lang/Object;

    .line 336
    iput-object p1, p0, Lcom/umeng/message/service/JobIntentService$d;->a:Lcom/umeng/message/service/JobIntentService;

    return-void
.end method


# virtual methods
.method public compatGetBinder()Landroid/os/IBinder;
    .locals 1

    .line 340
    invoke-virtual {p0}, Lcom/umeng/message/service/JobIntentService$d;->getBinder()Landroid/os/IBinder;

    move-result-object v0

    return-object v0
.end method

.method public dequeueWork()Lcom/umeng/message/service/JobIntentService$GenericWorkItem;
    .locals 4

    const/4 v0, 0x0

    .line 360
    :try_start_0
    iget-object v1, p0, Lcom/umeng/message/service/JobIntentService$d;->b:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 361
    :try_start_1
    iget-object v2, p0, Lcom/umeng/message/service/JobIntentService$d;->c:Landroid/app/job/JobParameters;

    if-nez v2, :cond_0

    .line 362
    monitor-exit v1

    return-object v0

    .line 365
    :cond_0
    iget-object v2, p0, Lcom/umeng/message/service/JobIntentService$d;->c:Landroid/app/job/JobParameters;

    invoke-virtual {v2}, Landroid/app/job/JobParameters;->dequeueWork()Landroid/app/job/JobWorkItem;

    move-result-object v2

    .line 366
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_1

    .line 369
    :try_start_2
    invoke-virtual {v2}, Landroid/app/job/JobWorkItem;->getIntent()Landroid/content/Intent;

    move-result-object v1

    iget-object v3, p0, Lcom/umeng/message/service/JobIntentService$d;->a:Lcom/umeng/message/service/JobIntentService;

    invoke-virtual {v3}, Lcom/umeng/message/service/JobIntentService;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->setExtrasClassLoader(Ljava/lang/ClassLoader;)V

    .line 370
    new-instance v1, Lcom/umeng/message/service/JobIntentService$d$a;

    invoke-direct {v1, p0, v2}, Lcom/umeng/message/service/JobIntentService$d$a;-><init>(Lcom/umeng/message/service/JobIntentService$d;Landroid/app/job/JobWorkItem;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object v1

    :cond_1
    return-object v0

    :catchall_0
    move-exception v2

    .line 366
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    return-object v0
.end method

.method public onStartJob(Landroid/app/job/JobParameters;)Z
    .locals 1

    .line 344
    iput-object p1, p0, Lcom/umeng/message/service/JobIntentService$d;->c:Landroid/app/job/JobParameters;

    .line 345
    iget-object p1, p0, Lcom/umeng/message/service/JobIntentService$d;->a:Lcom/umeng/message/service/JobIntentService;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/umeng/message/service/JobIntentService;->a(Z)V

    const/4 p1, 0x1

    return p1
.end method

.method public onStopJob(Landroid/app/job/JobParameters;)Z
    .locals 2

    .line 350
    iget-object p1, p0, Lcom/umeng/message/service/JobIntentService$d;->a:Lcom/umeng/message/service/JobIntentService;

    invoke-virtual {p1}, Lcom/umeng/message/service/JobIntentService;->a()Z

    move-result p1

    .line 351
    iget-object v0, p0, Lcom/umeng/message/service/JobIntentService$d;->b:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 352
    :try_start_0
    iput-object v1, p0, Lcom/umeng/message/service/JobIntentService$d;->c:Landroid/app/job/JobParameters;

    .line 353
    monitor-exit v0

    return p1

    :catchall_0
    move-exception p1

    .line 354
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
