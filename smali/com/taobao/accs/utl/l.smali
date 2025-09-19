.class public Lcom/taobao/accs/utl/l;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/accs/utl/l$b;,
        Lcom/taobao/accs/utl/l$a;
    }
.end annotation


# static fields
.field public static final STATE_BACK:I = 0x0

.field public static final STATE_FORE:I = 0x1

.field private static final a:Ljava/lang/String;

.field private static volatile b:Lcom/taobao/accs/utl/l;

.field private static c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/taobao/accs/utl/l$a;",
            ">;"
        }
    .end annotation
.end field

.field private static d:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/taobao/accs/utl/l$b;",
            ">;"
        }
    .end annotation
.end field

.field private static e:Landroid/app/Application;

.field private static j:Z


# instance fields
.field private f:I

.field private g:Z

.field private h:I

.field private i:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 18
    const-class v0, Lcom/taobao/accs/utl/l;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/taobao/accs/utl/l;->a:Ljava/lang/String;

    const/4 v0, 0x0

    .line 40
    sput-boolean v0, Lcom/taobao/accs/utl/l;->j:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 34
    iput v0, p0, Lcom/taobao/accs/utl/l;->f:I

    .line 37
    iput v0, p0, Lcom/taobao/accs/utl/l;->h:I

    const/4 v0, 0x1

    .line 38
    iput v0, p0, Lcom/taobao/accs/utl/l;->i:I

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/taobao/accs/utl/l;->c:Ljava/util/ArrayList;

    .line 56
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/taobao/accs/utl/l;->d:Ljava/util/ArrayList;

    return-void
.end method

.method public static a()Lcom/taobao/accs/utl/l;
    .locals 2

    .line 43
    sget-object v0, Lcom/taobao/accs/utl/l;->b:Lcom/taobao/accs/utl/l;

    if-nez v0, :cond_1

    .line 44
    const-class v0, Lcom/taobao/accs/utl/l;

    monitor-enter v0

    .line 45
    :try_start_0
    sget-object v1, Lcom/taobao/accs/utl/l;->b:Lcom/taobao/accs/utl/l;

    if-nez v1, :cond_0

    .line 46
    new-instance v1, Lcom/taobao/accs/utl/l;

    invoke-direct {v1}, Lcom/taobao/accs/utl/l;-><init>()V

    sput-object v1, Lcom/taobao/accs/utl/l;->b:Lcom/taobao/accs/utl/l;

    .line 48
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 51
    :cond_1
    :goto_0
    sget-object v0, Lcom/taobao/accs/utl/l;->b:Lcom/taobao/accs/utl/l;

    return-object v0
.end method

.method static synthetic c()Ljava/util/ArrayList;
    .locals 1

    .line 17
    sget-object v0, Lcom/taobao/accs/utl/l;->d:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic d()Landroid/app/Application;
    .locals 1

    .line 17
    sget-object v0, Lcom/taobao/accs/utl/l;->e:Landroid/app/Application;

    return-object v0
.end method

.method static synthetic e()Ljava/util/ArrayList;
    .locals 1

    .line 17
    sget-object v0, Lcom/taobao/accs/utl/l;->c:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic f()Ljava/lang/String;
    .locals 1

    .line 17
    sget-object v0, Lcom/taobao/accs/utl/l;->a:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public a(Landroid/app/Application;)V
    .locals 1

    .line 168
    sget-object v0, Lcom/taobao/accs/utl/l;->e:Landroid/app/Application;

    if-nez v0, :cond_0

    .line 169
    sput-object p1, Lcom/taobao/accs/client/GlobalClientInfo;->a:Landroid/content/Context;

    .line 170
    sput-object p1, Lcom/taobao/accs/utl/l;->e:Landroid/app/Application;

    .line 171
    invoke-virtual {p1, p0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    :cond_0
    return-void
.end method

.method public a(Lcom/taobao/accs/utl/l$b;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 183
    sget-object v0, Lcom/taobao/accs/utl/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public b()V
    .locals 3

    .line 197
    sget-object v0, Lcom/taobao/accs/utl/l;->c:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    .line 198
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/taobao/accs/utl/l$a;

    .line 199
    invoke-static {}, Lcom/taobao/accs/common/ThreadPoolExecutorFactory;->getScheduledExecutor()Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 202
    :cond_0
    sget-object v0, Lcom/taobao/accs/utl/l;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_1
    return-void
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 2

    .line 61
    iget p1, p0, Lcom/taobao/accs/utl/l;->f:I

    and-int/lit8 p2, p1, 0x1

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p2, v1, :cond_0

    or-int/2addr p1, v1

    .line 63
    iput p1, p0, Lcom/taobao/accs/utl/l;->f:I

    .line 64
    iget p1, p0, Lcom/taobao/accs/utl/l;->f:I

    or-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/accs/utl/l;->f:I

    goto :goto_0

    :cond_0
    and-int/lit8 p2, p1, 0x2

    if-ne p2, v0, :cond_1

    and-int/lit8 p1, p1, -0x3

    .line 67
    iput p1, p0, Lcom/taobao/accs/utl/l;->f:I

    :cond_1
    :goto_0
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 2

    .line 125
    iget-boolean p1, p0, Lcom/taobao/accs/utl/l;->g:Z

    if-eqz p1, :cond_0

    .line 126
    sget-object p1, Lcom/taobao/accs/utl/l;->e:Landroid/app/Application;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/taobao/accs/utl/u;->a(Landroid/content/Context;J)V

    .line 128
    sget-boolean p1, Lcom/taobao/accs/utl/l;->j:Z

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 129
    sput-boolean p1, Lcom/taobao/accs/utl/l;->j:Z

    :cond_0
    const/4 p1, 0x0

    .line 132
    iput-boolean p1, p0, Lcom/taobao/accs/utl/l;->g:Z

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 7

    const-string v0, "AliAgooMsgID"

    .line 73
    iget v1, p0, Lcom/taobao/accs/utl/l;->h:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/taobao/accs/utl/l;->h:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_0

    .line 74
    sget-object v1, Lcom/taobao/accs/utl/l;->a:Ljava/lang/String;

    new-array v4, v2, [Ljava/lang/Object;

    const-string v5, "onActivityStarted back to force"

    invoke-static {v1, v5, v4}, Lcom/taobao/accs/utl/ALog;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 75
    iput-boolean v3, p0, Lcom/taobao/accs/utl/l;->g:Z

    .line 76
    iput v3, p0, Lcom/taobao/accs/utl/l;->i:I

    .line 77
    new-instance v1, Lcom/taobao/accs/utl/m;

    invoke-direct {v1, p0}, Lcom/taobao/accs/utl/m;-><init>(Lcom/taobao/accs/utl/l;)V

    invoke-static {v1}, Lcom/taobao/accs/common/ThreadPoolExecutorFactory;->execute(Ljava/lang/Runnable;)V

    .line 90
    :cond_0
    iget-boolean v1, p0, Lcom/taobao/accs/utl/l;->g:Z

    if-eqz v1, :cond_1

    const/4 v1, 0x4

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 93
    :goto_0
    iget v4, p0, Lcom/taobao/accs/utl/l;->f:I

    const/4 v5, 0x2

    and-int/2addr v4, v5

    if-ne v4, v5, :cond_2

    const/4 v3, 0x2

    :cond_2
    or-int/2addr v1, v3

    if-eqz p1, :cond_5

    .line 94
    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 96
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 97
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 98
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 99
    sget-object v4, Lcom/taobao/accs/utl/l;->a:Ljava/lang/String;

    const-string v5, "onActivityStarted isFromAgoo"

    new-array v6, v2, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lcom/taobao/accs/utl/ALog;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 100
    invoke-virtual {p1, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 101
    new-instance p1, Lcom/taobao/accs/utl/l$a;

    invoke-direct {p1, v3, v1}, Lcom/taobao/accs/utl/l$a;-><init>(Ljava/lang/String;I)V

    .line 104
    invoke-static {}, Lcom/taobao/agoo/TaobaoRegister;->isRegisterSuccess()Z

    move-result v0

    if-nez v0, :cond_4

    sget-boolean v0, Lcom/taobao/accs/init/Launcher_InitAccs;->mIsInited:Z

    if-eqz v0, :cond_3

    goto :goto_1

    .line 108
    :cond_3
    invoke-static {}, Lcom/taobao/accs/common/ThreadPoolExecutorFactory;->getScheduledExecutor()Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    move-result-object v0

    new-instance v1, Lcom/taobao/accs/utl/n;

    invoke-direct {v1, p0, p1}, Lcom/taobao/accs/utl/n;-><init>(Lcom/taobao/accs/utl/l;Lcom/taobao/accs/utl/l$a;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    goto :goto_2

    .line 105
    :cond_4
    :goto_1
    invoke-static {p1}, Lcom/taobao/accs/common/ThreadPoolExecutorFactory;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 118
    sget-object v0, Lcom/taobao/accs/utl/l;->a:Ljava/lang/String;

    new-array v1, v2, [Ljava/lang/Object;

    const-string v2, "onActivityStarted Error:"

    invoke-static {v0, v2, p1, v1}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_5
    :goto_2
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    .line 142
    iget p1, p0, Lcom/taobao/accs/utl/l;->h:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/taobao/accs/utl/l;->h:I

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 143
    iput p1, p0, Lcom/taobao/accs/utl/l;->i:I

    .line 144
    new-instance p1, Lcom/taobao/accs/utl/o;

    invoke-direct {p1, p0}, Lcom/taobao/accs/utl/o;-><init>(Lcom/taobao/accs/utl/l;)V

    invoke-static {p1}, Lcom/taobao/accs/common/ThreadPoolExecutorFactory;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method
