.class public Lcom/umeng/message/proguard/o;
.super Ljava/lang/Object;
.source "UPushActivityMonitor.java"


# static fields
.field private static final a:Lcom/umeng/message/proguard/o;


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

.field private g:Lcom/umeng/message/proguard/n;

.field private final h:Ljava/lang/Runnable;

.field private final i:Landroid/app/Application$ActivityLifecycleCallbacks;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    new-instance v0, Lcom/umeng/message/proguard/o;

    invoke-direct {v0}, Lcom/umeng/message/proguard/o;-><init>()V

    sput-object v0, Lcom/umeng/message/proguard/o;->a:Lcom/umeng/message/proguard/o;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/umeng/message/proguard/o;->c:Landroid/os/Handler;

    const/4 v0, 0x1

    .line 37
    iput-boolean v0, p0, Lcom/umeng/message/proguard/o;->d:Z

    const/4 v0, 0x0

    .line 38
    iput-boolean v0, p0, Lcom/umeng/message/proguard/o;->e:Z

    .line 39
    iput-boolean v0, p0, Lcom/umeng/message/proguard/o;->f:Z

    .line 49
    new-instance v0, Lcom/umeng/message/proguard/o$1;

    invoke-direct {v0, p0}, Lcom/umeng/message/proguard/o$1;-><init>(Lcom/umeng/message/proguard/o;)V

    iput-object v0, p0, Lcom/umeng/message/proguard/o;->h:Ljava/lang/Runnable;

    .line 56
    new-instance v0, Lcom/umeng/message/proguard/o$2;

    invoke-direct {v0, p0}, Lcom/umeng/message/proguard/o$2;-><init>(Lcom/umeng/message/proguard/o;)V

    iput-object v0, p0, Lcom/umeng/message/proguard/o;->i:Landroid/app/Application$ActivityLifecycleCallbacks;

    return-void
.end method

.method public static a()Lcom/umeng/message/proguard/o;
    .locals 1

    .line 19
    sget-object v0, Lcom/umeng/message/proguard/o;->a:Lcom/umeng/message/proguard/o;

    return-object v0
.end method

.method static synthetic a(Lcom/umeng/message/proguard/o;Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 11
    iput-object p1, p0, Lcom/umeng/message/proguard/o;->b:Ljava/lang/ref/WeakReference;

    return-object p1
.end method

.method static synthetic a(Lcom/umeng/message/proguard/o;)Z
    .locals 0

    .line 11
    iget-boolean p0, p0, Lcom/umeng/message/proguard/o;->e:Z

    return p0
.end method

.method static synthetic a(Lcom/umeng/message/proguard/o;Z)Z
    .locals 0

    .line 11
    iput-boolean p1, p0, Lcom/umeng/message/proguard/o;->e:Z

    return p1
.end method

.method static synthetic b(Lcom/umeng/message/proguard/o;)Z
    .locals 0

    .line 11
    iget-boolean p0, p0, Lcom/umeng/message/proguard/o;->d:Z

    return p0
.end method

.method static synthetic b(Lcom/umeng/message/proguard/o;Z)Z
    .locals 0

    .line 11
    iput-boolean p1, p0, Lcom/umeng/message/proguard/o;->d:Z

    return p1
.end method

.method static synthetic c(Lcom/umeng/message/proguard/o;)Lcom/umeng/message/proguard/n;
    .locals 0

    .line 11
    iget-object p0, p0, Lcom/umeng/message/proguard/o;->g:Lcom/umeng/message/proguard/n;

    return-object p0
.end method

.method static synthetic d(Lcom/umeng/message/proguard/o;)Ljava/lang/Runnable;
    .locals 0

    .line 11
    iget-object p0, p0, Lcom/umeng/message/proguard/o;->h:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic e(Lcom/umeng/message/proguard/o;)Landroid/os/Handler;
    .locals 0

    .line 11
    iget-object p0, p0, Lcom/umeng/message/proguard/o;->c:Landroid/os/Handler;

    return-object p0
.end method


# virtual methods
.method public declared-synchronized a(Landroid/app/Application;)V
    .locals 1

    monitor-enter p0

    if-eqz p1, :cond_0

    .line 25
    :try_start_0
    iget-boolean v0, p0, Lcom/umeng/message/proguard/o;->f:Z

    if-nez v0, :cond_0

    .line 26
    iget-object v0, p0, Lcom/umeng/message/proguard/o;->i:Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-virtual {p1, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    const/4 p1, 0x1

    .line 27
    iput-boolean p1, p0, Lcom/umeng/message/proguard/o;->f:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 32
    :catchall_0
    :cond_0
    monitor-exit p0

    return-void
.end method

.method public declared-synchronized b()V
    .locals 1

    monitor-enter p0

    .line 44
    :try_start_0
    iget-object v0, p0, Lcom/umeng/message/proguard/o;->g:Lcom/umeng/message/proguard/n;

    if-nez v0, :cond_0

    .line 45
    new-instance v0, Lcom/umeng/message/proguard/n;

    invoke-direct {v0}, Lcom/umeng/message/proguard/n;-><init>()V

    iput-object v0, p0, Lcom/umeng/message/proguard/o;->g:Lcom/umeng/message/proguard/n;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 47
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public c()Z
    .locals 1

    .line 112
    iget-boolean v0, p0, Lcom/umeng/message/proguard/o;->e:Z

    return v0
.end method

.method public d()Landroid/app/Activity;
    .locals 1

    .line 117
    iget-object v0, p0, Lcom/umeng/message/proguard/o;->b:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    .line 118
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method
