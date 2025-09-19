.class public Lcom/umeng/union/internal/j;
.super Ljava/lang/Object;
.source "UMUnionActivityMonitor.java"


# static fields
.field private static final a:Lcom/umeng/union/internal/j;


# instance fields
.field private b:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private final c:Landroid/os/Handler;

.field private d:Z

.field private e:Z

.field private f:Z

.field private g:Lcom/umeng/union/internal/i;

.field private final h:Ljava/lang/Runnable;

.field private final i:Landroid/app/Application$ActivityLifecycleCallbacks;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/umeng/union/internal/j;

    invoke-direct {v0}, Lcom/umeng/union/internal/j;-><init>()V

    sput-object v0, Lcom/umeng/union/internal/j;->a:Lcom/umeng/union/internal/j;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/umeng/union/internal/j;->c:Landroid/os/Handler;

    const/4 v0, 0x1

    .line 35
    iput-boolean v0, p0, Lcom/umeng/union/internal/j;->d:Z

    const/4 v0, 0x0

    .line 36
    iput-boolean v0, p0, Lcom/umeng/union/internal/j;->e:Z

    .line 37
    iput-boolean v0, p0, Lcom/umeng/union/internal/j;->f:Z

    .line 47
    new-instance v0, Lcom/umeng/union/internal/j$a;

    invoke-direct {v0, p0}, Lcom/umeng/union/internal/j$a;-><init>(Lcom/umeng/union/internal/j;)V

    iput-object v0, p0, Lcom/umeng/union/internal/j;->h:Ljava/lang/Runnable;

    .line 54
    new-instance v0, Lcom/umeng/union/internal/j$b;

    invoke-direct {v0, p0}, Lcom/umeng/union/internal/j$b;-><init>(Lcom/umeng/union/internal/j;)V

    iput-object v0, p0, Lcom/umeng/union/internal/j;->i:Landroid/app/Application$ActivityLifecycleCallbacks;

    return-void
.end method

.method public static a()Lcom/umeng/union/internal/j;
    .locals 1

    .line 4
    sget-object v0, Lcom/umeng/union/internal/j;->a:Lcom/umeng/union/internal/j;

    return-object v0
.end method

.method public static synthetic a(Lcom/umeng/union/internal/j;Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 3
    iput-object p1, p0, Lcom/umeng/union/internal/j;->b:Ljava/lang/ref/WeakReference;

    return-object p1
.end method

.method private declared-synchronized a(Landroid/app/Application;)V
    .locals 0

    monitor-enter p0

    .line 5
    :try_start_0
    invoke-direct {p0, p1}, Lcom/umeng/union/internal/j;->b(Landroid/app/Application;)V

    .line 6
    invoke-virtual {p0}, Lcom/umeng/union/internal/j;->d()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public static a(Landroid/content/Context;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 7
    invoke-static {}, Lcom/umeng/union/internal/j;->a()Lcom/umeng/union/internal/j;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Landroid/app/Application;

    invoke-direct {v0, p0}, Lcom/umeng/union/internal/j;->a(Landroid/app/Application;)V

    :cond_0
    return-void
.end method

.method public static synthetic a(Lcom/umeng/union/internal/j;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/umeng/union/internal/j;->e:Z

    return p0
.end method

.method public static synthetic a(Lcom/umeng/union/internal/j;Z)Z
    .locals 0

    .line 2
    iput-boolean p1, p0, Lcom/umeng/union/internal/j;->e:Z

    return p1
.end method

.method private declared-synchronized b(Landroid/app/Application;)V
    .locals 1

    monitor-enter p0

    if-eqz p1, :cond_0

    .line 3
    :try_start_0
    iget-boolean v0, p0, Lcom/umeng/union/internal/j;->f:Z

    if-nez v0, :cond_0

    .line 4
    iget-object v0, p0, Lcom/umeng/union/internal/j;->i:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-virtual {p1, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    const/4 p1, 0x1

    .line 5
    iput-boolean p1, p0, Lcom/umeng/union/internal/j;->f:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1

    :cond_0
    :goto_0
    monitor-exit p0

    return-void
.end method

.method public static b(Landroid/content/Context;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 6
    invoke-static {}, Lcom/umeng/union/internal/j;->a()Lcom/umeng/union/internal/j;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Landroid/app/Application;

    invoke-direct {v0, p0}, Lcom/umeng/union/internal/j;->b(Landroid/app/Application;)V

    :cond_0
    return-void
.end method

.method public static synthetic b(Lcom/umeng/union/internal/j;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/umeng/union/internal/j;->d:Z

    return p0
.end method

.method public static synthetic b(Lcom/umeng/union/internal/j;Z)Z
    .locals 0

    .line 2
    iput-boolean p1, p0, Lcom/umeng/union/internal/j;->d:Z

    return p1
.end method

.method public static synthetic c(Lcom/umeng/union/internal/j;)Lcom/umeng/union/internal/i;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/umeng/union/internal/j;->g:Lcom/umeng/union/internal/i;

    return-object p0
.end method

.method public static synthetic d(Lcom/umeng/union/internal/j;)Ljava/lang/Runnable;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/umeng/union/internal/j;->h:Ljava/lang/Runnable;

    return-object p0
.end method

.method public static synthetic e(Lcom/umeng/union/internal/j;)Landroid/os/Handler;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/umeng/union/internal/j;->c:Landroid/os/Handler;

    return-object p0
.end method


# virtual methods
.method public b()Landroid/app/Activity;
    .locals 1

    .line 7
    iget-object v0, p0, Lcom/umeng/union/internal/j;->b:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    .line 8
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public c()Z
    .locals 1

    .line 2
    iget-boolean v0, p0, Lcom/umeng/union/internal/j;->e:Z

    return v0
.end method

.method public declared-synchronized d()V
    .locals 1

    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/umeng/union/internal/j;->g:Lcom/umeng/union/internal/i;

    if-nez v0, :cond_0

    .line 3
    new-instance v0, Lcom/umeng/union/internal/i;

    invoke-direct {v0}, Lcom/umeng/union/internal/i;-><init>()V

    iput-object v0, p0, Lcom/umeng/union/internal/j;->g:Lcom/umeng/union/internal/i;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
