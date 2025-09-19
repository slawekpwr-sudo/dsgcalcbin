.class public abstract Lcom/umeng/message/service/JobIntentService;
.super Landroid/app/Service;
.source "JobIntentService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/message/service/JobIntentService$f;,
        Lcom/umeng/message/service/JobIntentService$CompatJobEngine;,
        Lcom/umeng/message/service/JobIntentService$b;,
        Lcom/umeng/message/service/JobIntentService$d;,
        Lcom/umeng/message/service/JobIntentService$e;,
        Lcom/umeng/message/service/JobIntentService$GenericWorkItem;,
        Lcom/umeng/message/service/JobIntentService$c;,
        Lcom/umeng/message/service/JobIntentService$a;
    }
.end annotation


# static fields
.field static final h:Ljava/lang/Object;

.field static final i:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/content/ComponentName;",
            "Lcom/umeng/message/service/JobIntentService$f;",
            ">;"
        }
    .end annotation
.end field

.field private static final j:Ljava/lang/String; = "JobIntentService"


# instance fields
.field a:Lcom/umeng/message/service/JobIntentService$CompatJobEngine;

.field b:Lcom/umeng/message/service/JobIntentService$f;

.field c:Lcom/umeng/message/service/JobIntentService$a;

.field d:Z

.field e:Z

.field f:Z

.field final g:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/umeng/message/service/JobIntentService$c;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 36
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/umeng/message/service/JobIntentService;->h:Ljava/lang/Object;

    .line 37
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/umeng/message/service/JobIntentService;->i:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 39
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const/4 v0, 0x0

    .line 32
    iput-boolean v0, p0, Lcom/umeng/message/service/JobIntentService;->d:Z

    .line 33
    iput-boolean v0, p0, Lcom/umeng/message/service/JobIntentService;->e:Z

    .line 34
    iput-boolean v0, p0, Lcom/umeng/message/service/JobIntentService;->f:Z

    .line 40
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    .line 41
    iput-object v0, p0, Lcom/umeng/message/service/JobIntentService;->g:Ljava/util/ArrayList;

    goto :goto_0

    .line 43
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/umeng/message/service/JobIntentService;->g:Ljava/util/ArrayList;

    :goto_0
    return-void
.end method

.method static a(Landroid/content/Context;Landroid/content/ComponentName;ZI)Lcom/umeng/message/service/JobIntentService$f;
    .locals 2

    .line 144
    sget-object v0, Lcom/umeng/message/service/JobIntentService;->i:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/umeng/message/service/JobIntentService$f;

    if-nez v0, :cond_2

    .line 146
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1

    if-eqz p2, :cond_0

    .line 150
    new-instance p2, Lcom/umeng/message/service/JobIntentService$e;

    invoke-direct {p2, p0, p1, p3}, Lcom/umeng/message/service/JobIntentService$e;-><init>(Landroid/content/Context;Landroid/content/ComponentName;I)V

    goto :goto_0

    .line 148
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Can\'t be here without a job id"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 152
    :cond_1
    new-instance p2, Lcom/umeng/message/service/JobIntentService$b;

    invoke-direct {p2, p0, p1}, Lcom/umeng/message/service/JobIntentService$b;-><init>(Landroid/content/Context;Landroid/content/ComponentName;)V

    :goto_0
    move-object v0, p2

    .line 155
    sget-object p0, Lcom/umeng/message/service/JobIntentService;->i:Ljava/util/HashMap;

    invoke-virtual {p0, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-object v0
.end method

.method private d()V
    .locals 3

    .line 55
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    .line 56
    new-instance v0, Lcom/umeng/message/service/JobIntentService$d;

    invoke-direct {v0, p0}, Lcom/umeng/message/service/JobIntentService$d;-><init>(Lcom/umeng/message/service/JobIntentService;)V

    iput-object v0, p0, Lcom/umeng/message/service/JobIntentService;->a:Lcom/umeng/message/service/JobIntentService$CompatJobEngine;

    .line 57
    iput-object v2, p0, Lcom/umeng/message/service/JobIntentService;->b:Lcom/umeng/message/service/JobIntentService$f;

    goto :goto_0

    .line 59
    :cond_0
    iput-object v2, p0, Lcom/umeng/message/service/JobIntentService;->a:Lcom/umeng/message/service/JobIntentService$CompatJobEngine;

    .line 60
    new-instance v0, Landroid/content/ComponentName;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v1, 0x0

    .line 61
    invoke-static {p0, v0, v1, v1}, Lcom/umeng/message/service/JobIntentService;->a(Landroid/content/Context;Landroid/content/ComponentName;ZI)Lcom/umeng/message/service/JobIntentService$f;

    move-result-object v0

    iput-object v0, p0, Lcom/umeng/message/service/JobIntentService;->b:Lcom/umeng/message/service/JobIntentService$f;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method public static enqueueWork(Landroid/content/Context;Landroid/content/ComponentName;ILandroid/content/Intent;)V
    .locals 2

    if-eqz p3, :cond_1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    .line 132
    :try_start_0
    sget-object v0, Lcom/umeng/message/service/JobIntentService;->h:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x1

    .line 133
    :try_start_1
    invoke-static {p0, p1, v1, p2}, Lcom/umeng/message/service/JobIntentService;->a(Landroid/content/Context;Landroid/content/ComponentName;ZI)Lcom/umeng/message/service/JobIntentService$f;

    move-result-object p0

    .line 134
    invoke-virtual {p0, p2}, Lcom/umeng/message/service/JobIntentService$f;->a(I)V

    .line 135
    invoke-virtual {p0, p3}, Lcom/umeng/message/service/JobIntentService$f;->a(Landroid/content/Intent;)V

    .line 136
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_0
    :goto_0
    return-void

    .line 128
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p1, "work must not be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static enqueueWork(Landroid/content/Context;Ljava/lang/Class;ILandroid/content/Intent;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Class<",
            "*>;I",
            "Landroid/content/Intent;",
            ")V"
        }
    .end annotation

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    if-eqz p3, :cond_0

    .line 120
    :try_start_0
    new-instance v0, Landroid/content/ComponentName;

    invoke-direct {v0, p0, p1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {p0, v0, p2, p3}, Lcom/umeng/message/service/JobIntentService;->enqueueWork(Landroid/content/Context;Landroid/content/ComponentName;ILandroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method


# virtual methods
.method protected abstract a(Landroid/content/Intent;)V
.end method

.method a(Z)V
    .locals 2

    .line 187
    :try_start_0
    iget-object v0, p0, Lcom/umeng/message/service/JobIntentService;->c:Lcom/umeng/message/service/JobIntentService$a;

    if-nez v0, :cond_2

    .line 188
    new-instance v0, Lcom/umeng/message/service/JobIntentService$a;

    invoke-direct {v0}, Lcom/umeng/message/service/JobIntentService$a;-><init>()V

    iput-object v0, p0, Lcom/umeng/message/service/JobIntentService;->c:Lcom/umeng/message/service/JobIntentService$a;

    .line 189
    iget-object v0, p0, Lcom/umeng/message/service/JobIntentService;->b:Lcom/umeng/message/service/JobIntentService$f;

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 190
    iget-object p1, p0, Lcom/umeng/message/service/JobIntentService;->b:Lcom/umeng/message/service/JobIntentService$f;

    invoke-virtual {p1}, Lcom/umeng/message/service/JobIntentService$f;->b()V

    .line 192
    :cond_0
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0xb

    const/4 v1, 0x0

    if-lt p1, v0, :cond_1

    .line 193
    iget-object p1, p0, Lcom/umeng/message/service/JobIntentService;->c:Lcom/umeng/message/service/JobIntentService$a;

    const/4 v0, 0x1

    new-array v0, v0, [Lcom/umeng/message/service/JobIntentService;

    aput-object p0, v0, v1

    invoke-static {p1, v0}, Lcom/umeng/message/proguard/c;->a(Landroid/os/AsyncTask;[Ljava/lang/Object;)V

    goto :goto_0

    .line 195
    :cond_1
    iget-object p1, p0, Lcom/umeng/message/service/JobIntentService;->c:Lcom/umeng/message/service/JobIntentService$a;

    new-array v0, v1, [Lcom/umeng/message/service/JobIntentService;

    invoke-virtual {p1, v0}, Lcom/umeng/message/service/JobIntentService$a;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    :goto_0
    return-void
.end method

.method a()Z
    .locals 2

    .line 176
    iget-object v0, p0, Lcom/umeng/message/service/JobIntentService;->c:Lcom/umeng/message/service/JobIntentService$a;

    if-eqz v0, :cond_0

    .line 177
    iget-boolean v1, p0, Lcom/umeng/message/service/JobIntentService;->d:Z

    invoke-virtual {v0, v1}, Lcom/umeng/message/service/JobIntentService$a;->cancel(Z)Z

    :cond_0
    const/4 v0, 0x1

    .line 180
    iput-boolean v0, p0, Lcom/umeng/message/service/JobIntentService;->e:Z

    .line 181
    invoke-virtual {p0}, Lcom/umeng/message/service/JobIntentService;->onStopCurrentWork()Z

    move-result v0

    return v0
.end method

.method b()V
    .locals 2

    .line 204
    :try_start_0
    iget-object v0, p0, Lcom/umeng/message/service/JobIntentService;->g:Ljava/util/ArrayList;

    if-eqz v0, :cond_2

    .line 205
    iget-object v0, p0, Lcom/umeng/message/service/JobIntentService;->g:Ljava/util/ArrayList;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x0

    .line 206
    :try_start_1
    iput-object v1, p0, Lcom/umeng/message/service/JobIntentService;->c:Lcom/umeng/message/service/JobIntentService$a;

    .line 207
    iget-object v1, p0, Lcom/umeng/message/service/JobIntentService;->g:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v1, 0x0

    .line 208
    invoke-virtual {p0, v1}, Lcom/umeng/message/service/JobIntentService;->a(Z)V

    goto :goto_0

    .line 209
    :cond_0
    iget-boolean v1, p0, Lcom/umeng/message/service/JobIntentService;->f:Z

    if-nez v1, :cond_1

    .line 210
    iget-object v1, p0, Lcom/umeng/message/service/JobIntentService;->b:Lcom/umeng/message/service/JobIntentService$f;

    invoke-virtual {v1}, Lcom/umeng/message/service/JobIntentService$f;->c()V

    .line 212
    :cond_1
    :goto_0
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_2
    :goto_1
    return-void
.end method

.method c()Lcom/umeng/message/service/JobIntentService$GenericWorkItem;
    .locals 3

    .line 219
    iget-object v0, p0, Lcom/umeng/message/service/JobIntentService;->a:Lcom/umeng/message/service/JobIntentService$CompatJobEngine;

    if-eqz v0, :cond_0

    .line 220
    invoke-interface {v0}, Lcom/umeng/message/service/JobIntentService$CompatJobEngine;->dequeueWork()Lcom/umeng/message/service/JobIntentService$GenericWorkItem;

    move-result-object v0

    return-object v0

    .line 222
    :cond_0
    iget-object v0, p0, Lcom/umeng/message/service/JobIntentService;->g:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 223
    monitor-enter v0

    .line 224
    :try_start_0
    iget-object v2, p0, Lcom/umeng/message/service/JobIntentService;->g:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_1

    iget-object v1, p0, Lcom/umeng/message/service/JobIntentService;->g:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/umeng/message/service/JobIntentService$c;

    :cond_1
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 225
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_2
    return-object v1
.end method

.method public isStopped()Z
    .locals 1

    .line 168
    iget-boolean v0, p0, Lcom/umeng/message/service/JobIntentService;->e:Z

    return v0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 93
    :try_start_0
    iget-object p1, p0, Lcom/umeng/message/service/JobIntentService;->a:Lcom/umeng/message/service/JobIntentService$CompatJobEngine;

    if-eqz p1, :cond_0

    .line 94
    iget-object p1, p0, Lcom/umeng/message/service/JobIntentService;->a:Lcom/umeng/message/service/JobIntentService$CompatJobEngine;

    invoke-interface {p1}, Lcom/umeng/message/service/JobIntentService$CompatJobEngine;->compatGetBinder()Landroid/os/IBinder;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    :cond_0
    return-object v0
.end method

.method public onCreate()V
    .locals 0

    .line 49
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 50
    invoke-direct {p0}, Lcom/umeng/message/service/JobIntentService;->d()V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 106
    :try_start_0
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 107
    iget-object v0, p0, Lcom/umeng/message/service/JobIntentService;->g:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 108
    iget-object v0, p0, Lcom/umeng/message/service/JobIntentService;->g:Ljava/util/ArrayList;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x1

    .line 109
    :try_start_1
    iput-boolean v1, p0, Lcom/umeng/message/service/JobIntentService;->f:Z

    .line 110
    iget-object v1, p0, Lcom/umeng/message/service/JobIntentService;->b:Lcom/umeng/message/service/JobIntentService$f;

    invoke-virtual {v1}, Lcom/umeng/message/service/JobIntentService$f;->c()V

    .line 111
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_0
    :goto_0
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3

    const/4 p2, 0x2

    if-eqz p1, :cond_2

    .line 71
    :try_start_0
    iget-object v0, p0, Lcom/umeng/message/service/JobIntentService;->g:Ljava/util/ArrayList;

    if-eqz v0, :cond_2

    .line 72
    iget-object v0, p0, Lcom/umeng/message/service/JobIntentService;->b:Lcom/umeng/message/service/JobIntentService$f;

    if-nez v0, :cond_0

    .line 73
    invoke-direct {p0}, Lcom/umeng/message/service/JobIntentService;->d()V

    .line 75
    :cond_0
    iget-object v0, p0, Lcom/umeng/message/service/JobIntentService;->b:Lcom/umeng/message/service/JobIntentService$f;

    invoke-virtual {v0}, Lcom/umeng/message/service/JobIntentService$f;->a()V

    .line 76
    iget-object v0, p0, Lcom/umeng/message/service/JobIntentService;->g:Ljava/util/ArrayList;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 77
    :try_start_1
    iget-object v1, p0, Lcom/umeng/message/service/JobIntentService;->g:Ljava/util/ArrayList;

    new-instance v2, Lcom/umeng/message/service/JobIntentService$c;

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    :goto_0
    invoke-direct {v2, p0, p1, p3}, Lcom/umeng/message/service/JobIntentService$c;-><init>(Lcom/umeng/message/service/JobIntentService;Landroid/content/Intent;I)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    .line 78
    invoke-virtual {p0, p1}, Lcom/umeng/message/service/JobIntentService;->a(Z)V

    const/4 p1, 0x3

    .line 79
    monitor-exit v0

    return p1

    :catchall_0
    move-exception p1

    .line 80
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_2
    return p2
.end method

.method public onStopCurrentWork()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public setInterruptIfStopped(Z)V
    .locals 0

    .line 164
    iput-boolean p1, p0, Lcom/umeng/message/service/JobIntentService;->d:Z

    return-void
.end method
