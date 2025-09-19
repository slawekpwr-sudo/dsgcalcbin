.class final Lcom/umeng/message/service/JobIntentService$d$a;
.super Ljava/lang/Object;
.source "JobIntentService.java"

# interfaces
.implements Lcom/umeng/message/service/JobIntentService$GenericWorkItem;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/message/service/JobIntentService$d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "a"
.end annotation


# instance fields
.field final a:Landroid/app/job/JobWorkItem;

.field final synthetic b:Lcom/umeng/message/service/JobIntentService$d;


# direct methods
.method constructor <init>(Lcom/umeng/message/service/JobIntentService$d;Landroid/app/job/JobWorkItem;)V
    .locals 0

    .line 382
    iput-object p1, p0, Lcom/umeng/message/service/JobIntentService$d$a;->b:Lcom/umeng/message/service/JobIntentService$d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 383
    iput-object p2, p0, Lcom/umeng/message/service/JobIntentService$d$a;->a:Landroid/app/job/JobWorkItem;

    return-void
.end method


# virtual methods
.method public complete()V
    .locals 3

    .line 392
    :try_start_0
    iget-object v0, p0, Lcom/umeng/message/service/JobIntentService$d$a;->b:Lcom/umeng/message/service/JobIntentService$d;

    iget-object v0, v0, Lcom/umeng/message/service/JobIntentService$d;->b:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 393
    :try_start_1
    iget-object v1, p0, Lcom/umeng/message/service/JobIntentService$d$a;->b:Lcom/umeng/message/service/JobIntentService$d;

    iget-object v1, v1, Lcom/umeng/message/service/JobIntentService$d;->c:Landroid/app/job/JobParameters;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v1, :cond_0

    .line 395
    :try_start_2
    iget-object v1, p0, Lcom/umeng/message/service/JobIntentService$d$a;->b:Lcom/umeng/message/service/JobIntentService$d;

    iget-object v1, v1, Lcom/umeng/message/service/JobIntentService$d;->c:Landroid/app/job/JobParameters;

    iget-object v2, p0, Lcom/umeng/message/service/JobIntentService$d$a;->a:Landroid/app/job/JobWorkItem;

    invoke-virtual {v1, v2}, Landroid/app/job/JobParameters;->completeWork(Landroid/app/job/JobWorkItem;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 399
    :catchall_0
    :cond_0
    :try_start_3
    monitor-exit v0

    goto :goto_0

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    :goto_0
    return-void
.end method

.method public getIntent()Landroid/content/Intent;
    .locals 1

    .line 387
    iget-object v0, p0, Lcom/umeng/message/service/JobIntentService$d$a;->a:Landroid/app/job/JobWorkItem;

    invoke-virtual {v0}, Landroid/app/job/JobWorkItem;->getIntent()Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method
