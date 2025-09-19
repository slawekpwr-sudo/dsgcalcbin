.class public Lcom/umeng/union/internal/b0;
.super Ljava/lang/Object;
.source "UMAdBannerDisplay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/union/internal/b0$f;
    }
.end annotation


# static fields
.field private static a:J

.field private static b:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static c:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/umeng/union/internal/u;",
            ">;"
        }
    .end annotation
.end field

.field private static final d:Lcom/umeng/union/internal/b0$f;

.field private static final e:Lcom/umeng/union/internal/c0;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/umeng/union/internal/b0$f;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/umeng/union/internal/b0$f;-><init>(Lcom/umeng/union/internal/b0$a;)V

    sput-object v0, Lcom/umeng/union/internal/b0;->d:Lcom/umeng/union/internal/b0$f;

    .line 3
    new-instance v0, Lcom/umeng/union/internal/c0;

    invoke-direct {v0}, Lcom/umeng/union/internal/c0;-><init>()V

    sput-object v0, Lcom/umeng/union/internal/b0;->e:Lcom/umeng/union/internal/c0;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a()Lcom/umeng/union/internal/c0;
    .locals 1

    .line 1
    sget-object v0, Lcom/umeng/union/internal/b0;->e:Lcom/umeng/union/internal/c0;

    return-object v0
.end method

.method public static synthetic a(I)V
    .locals 0

    .line 2
    invoke-static {p0}, Lcom/umeng/union/internal/b0;->b(I)V

    return-void
.end method

.method public static a(Landroid/app/Activity;)V
    .locals 3

    .line 4
    :try_start_0
    invoke-static {}, Lcom/umeng/union/internal/h;->a()Landroid/os/Handler;

    move-result-object v0

    sget-object v1, Lcom/umeng/union/internal/b0;->d:Lcom/umeng/union/internal/b0$f;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 5
    sget-object v0, Lcom/umeng/union/internal/b0;->e:Lcom/umeng/union/internal/c0;

    invoke-virtual {v0}, Lcom/umeng/union/internal/c0;->b()Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x805

    .line 6
    invoke-static {v1}, Lcom/umeng/union/internal/b0;->b(I)V

    .line 7
    invoke-virtual {v0, p0}, Lcom/umeng/union/internal/c0;->a(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 10
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "banner dismiss err:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string p0, "Banner"

    invoke-static {p0, v0}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    :goto_0
    const/4 p0, 0x0

    .line 12
    sput-object p0, Lcom/umeng/union/internal/b0;->b:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public static synthetic a(Landroid/app/Activity;Lcom/umeng/union/internal/d0;JLcom/umeng/union/internal/u;)V
    .locals 0

    .line 3
    invoke-static {p0, p1, p2, p3, p4}, Lcom/umeng/union/internal/b0;->b(Landroid/app/Activity;Lcom/umeng/union/internal/d0;JLcom/umeng/union/internal/u;)V

    return-void
.end method

.method public static a(Lcom/umeng/union/internal/d0;JLcom/umeng/union/internal/u;)V
    .locals 2

    .line 13
    invoke-static {}, Lcom/umeng/union/internal/j;->a()Lcom/umeng/union/internal/j;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/union/internal/j;->c()Z

    move-result v0

    if-nez v0, :cond_0

    .line 14
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object p1

    invoke-virtual {p0}, Lcom/umeng/union/internal/d0;->b()Lcom/umeng/union/internal/p;

    move-result-object p0

    const/16 p2, 0x7d3

    invoke-virtual {p1, p0, p2}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V

    return-void

    .line 17
    :cond_0
    invoke-static {}, Lcom/umeng/union/internal/j;->a()Lcom/umeng/union/internal/j;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/union/internal/j;->b()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 18
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 22
    :cond_1
    invoke-static {v0, p0, p1, p2, p3}, Lcom/umeng/union/internal/b0;->c(Landroid/app/Activity;Lcom/umeng/union/internal/d0;JLcom/umeng/union/internal/u;)V

    return-void

    .line 23
    :cond_2
    :goto_0
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object p1

    invoke-virtual {p0}, Lcom/umeng/union/internal/d0;->b()Lcom/umeng/union/internal/p;

    move-result-object p0

    const/16 p2, 0x7d5

    invoke-virtual {p1, p0, p2}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V

    return-void
.end method

.method public static synthetic b()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 1
    sget-object v0, Lcom/umeng/union/internal/b0;->b:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method private static b(I)V
    .locals 6

    .line 9
    sget-object v0, Lcom/umeng/union/internal/b0;->e:Lcom/umeng/union/internal/c0;

    invoke-virtual {v0}, Lcom/umeng/union/internal/c0;->a()Lcom/umeng/union/internal/e0;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 11
    invoke-virtual {v0}, Lcom/umeng/union/internal/e0;->d()Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;

    move-result-object v1

    .line 12
    invoke-virtual {v0}, Lcom/umeng/union/internal/e0;->f()Lcom/umeng/union/internal/p;

    move-result-object v0

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    .line 15
    :try_start_0
    invoke-virtual {v0}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v3, "exposed_duration"

    :try_start_1
    invoke-virtual {v1}, Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;->getDuration()J

    move-result-wide v4

    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 16
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v1

    invoke-virtual {v1, v0, p0}, Lcom/umeng/union/internal/r;->b(Lcom/umeng/union/internal/p;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method private static b(Landroid/app/Activity;Lcom/umeng/union/internal/d0;JLcom/umeng/union/internal/u;)V
    .locals 8

    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    if-nez p4, :cond_0

    goto/16 :goto_0

    .line 17
    :cond_0
    invoke-static {p0}, Lcom/umeng/union/internal/x0;->a(Landroid/app/Activity;)Z

    move-result v0

    const-string v1, "Banner"

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_1

    new-array p0, v3, [Ljava/lang/Object;

    const-string p2, "floating banner: activity window not match skipped."

    aput-object p2, p0, v2

    .line 18
    invoke-static {v1, p0}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 19
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object p0

    invoke-virtual {p1}, Lcom/umeng/union/internal/d0;->b()Lcom/umeng/union/internal/p;

    move-result-object p1

    const/16 p2, 0x7da

    invoke-virtual {p0, p1, p2}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V

    return-void

    .line 22
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sget-wide v6, Lcom/umeng/union/internal/b0;->a:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x3e8

    cmp-long v0, v4, v6

    if-gez v0, :cond_2

    const/4 p0, 0x2

    new-array p0, p0, [Ljava/lang/Object;

    const-string p2, "skipped banner show interval:"

    aput-object p2, p0, v2

    .line 25
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    aput-object p2, p0, v3

    invoke-static {v1, p0}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 26
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object p0

    invoke-virtual {p1}, Lcom/umeng/union/internal/d0;->b()Lcom/umeng/union/internal/p;

    move-result-object p1

    const/16 p2, 0x7d7

    invoke-virtual {p0, p1, p2}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V

    return-void

    .line 29
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sput-wide v0, Lcom/umeng/union/internal/b0;->a:J

    .line 30
    invoke-static {}, Lcom/umeng/union/internal/h;->a()Landroid/os/Handler;

    move-result-object v0

    sget-object v1, Lcom/umeng/union/internal/b0;->d:Lcom/umeng/union/internal/b0$f;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 31
    sget-object v0, Lcom/umeng/union/internal/b0;->e:Lcom/umeng/union/internal/c0;

    invoke-virtual {v0}, Lcom/umeng/union/internal/c0;->b()Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x804

    .line 32
    invoke-static {v2}, Lcom/umeng/union/internal/b0;->b(I)V

    .line 33
    invoke-virtual {v0, p0}, Lcom/umeng/union/internal/c0;->a(Landroid/app/Activity;)V

    .line 35
    :cond_3
    new-instance v2, Lcom/umeng/union/internal/e0;

    invoke-direct {v2, p0, p1}, Lcom/umeng/union/internal/e0;-><init>(Landroid/content/Context;Lcom/umeng/union/internal/d0;)V

    .line 36
    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, p4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v3, Lcom/umeng/union/internal/b0;->c:Ljava/lang/ref/WeakReference;

    .line 37
    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v3, Lcom/umeng/union/internal/b0;->b:Ljava/lang/ref/WeakReference;

    .line 38
    new-instance v3, Lcom/umeng/union/internal/b0$a;

    invoke-direct {v3, v2, p1, p4}, Lcom/umeng/union/internal/b0$a;-><init>(Lcom/umeng/union/internal/e0;Lcom/umeng/union/internal/d0;Lcom/umeng/union/internal/u;)V

    .line 77
    new-instance v4, Lcom/umeng/union/internal/b0$b;

    invoke-direct {v4, p4}, Lcom/umeng/union/internal/b0$b;-><init>(Lcom/umeng/union/internal/u;)V

    .line 99
    invoke-virtual {v2, v4}, Lcom/umeng/union/internal/e0;->b(Landroid/view/View$OnClickListener;)V

    .line 100
    new-instance v4, Lcom/umeng/union/internal/b0$c;

    invoke-direct {v4, p1, v3, p4}, Lcom/umeng/union/internal/b0$c;-><init>(Lcom/umeng/union/internal/d0;Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;Lcom/umeng/union/internal/u;)V

    .line 136
    invoke-virtual {v2, v4}, Lcom/umeng/union/internal/e0;->a(Landroid/view/View$OnClickListener;)V

    .line 137
    invoke-virtual {v2, v3}, Lcom/umeng/union/internal/e0;->a(Lcom/umeng/union/widget/UMNativeLayout$OnStatusListener;)V

    .line 138
    new-instance p1, Lcom/umeng/union/internal/b0$d;

    invoke-direct {p1, p4}, Lcom/umeng/union/internal/b0$d;-><init>(Lcom/umeng/union/internal/u;)V

    .line 160
    invoke-virtual {v2, p1}, Lcom/umeng/union/internal/e0;->c(Landroid/view/View$OnClickListener;)V

    .line 161
    invoke-virtual {v0, v2, p0}, Lcom/umeng/union/internal/c0;->a(Lcom/umeng/union/internal/e0;Landroid/app/Activity;)Z

    move-result p0

    if-eqz p0, :cond_4

    .line 162
    invoke-virtual {v2}, Lcom/umeng/union/internal/e0;->e()Landroid/view/View;

    move-result-object p0

    invoke-static {p0}, Lcom/umeng/union/internal/t0;->a(Landroid/view/View;)V

    .line 163
    invoke-static {}, Lcom/umeng/union/internal/h;->a()Landroid/os/Handler;

    move-result-object p0

    invoke-virtual {p0, v1, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4
    :goto_0
    return-void
.end method

.method public static b(Landroid/app/Activity;)Z
    .locals 2

    .line 2
    sget-object v0, Lcom/umeng/union/internal/b0;->b:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 6
    :cond_0
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_1

    if-ne v0, p0, :cond_1

    .line 8
    sget-object p0, Lcom/umeng/union/internal/b0;->e:Lcom/umeng/union/internal/c0;

    invoke-virtual {p0}, Lcom/umeng/union/internal/c0;->b()Z

    move-result p0

    return p0

    :cond_1
    return v1
.end method

.method public static synthetic c()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 1
    sget-object v0, Lcom/umeng/union/internal/b0;->c:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method public static c(Landroid/app/Activity;Lcom/umeng/union/internal/d0;JLcom/umeng/union/internal/u;)V
    .locals 7

    .line 2
    invoke-static {}, Lcom/umeng/union/internal/r0;->d()Lcom/umeng/union/internal/r0;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/umeng/union/internal/r0;->a(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object p2

    invoke-virtual {p1}, Lcom/umeng/union/internal/d0;->b()Lcom/umeng/union/internal/p;

    move-result-object p1

    const/16 p3, 0x7d6

    invoke-virtual {p2, p1, p3}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V

    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const/4 p2, 0x0

    const-string p3, "current activity not allow show ad:"

    aput-object p3, p1, p2

    .line 4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const/4 p2, 0x1

    aput-object p0, p1, p2

    const-string p0, "Banner"

    invoke-static {p0, p1}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 7
    :cond_0
    new-instance v6, Lcom/umeng/union/internal/b0$e;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-wide v3, p2

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/umeng/union/internal/b0$e;-><init>(Landroid/app/Activity;Lcom/umeng/union/internal/d0;JLcom/umeng/union/internal/u;)V

    .line 23
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0, v6}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static synthetic d()Lcom/umeng/union/internal/b0$f;
    .locals 1

    .line 1
    sget-object v0, Lcom/umeng/union/internal/b0;->d:Lcom/umeng/union/internal/b0$f;

    return-object v0
.end method
