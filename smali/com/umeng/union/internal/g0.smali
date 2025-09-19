.class public Lcom/umeng/union/internal/g0;
.super Ljava/lang/Object;
.source "UMAdFloatingIconManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/union/internal/g0$c;,
        Lcom/umeng/union/internal/g0$d;
    }
.end annotation


# instance fields
.field private a:Lcom/umeng/union/internal/g0$d;

.field private b:Lcom/umeng/union/internal/z0;

.field private c:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/FrameLayout;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/umeng/union/internal/g0$a;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/umeng/union/internal/g0;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/umeng/union/internal/g0;)Lcom/umeng/union/internal/g0$d;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/umeng/union/internal/g0;->a:Lcom/umeng/union/internal/g0$d;

    return-object p0
.end method

.method public static a()Lcom/umeng/union/internal/g0;
    .locals 1

    .line 3
    invoke-static {}, Lcom/umeng/union/internal/g0$c;->a()Lcom/umeng/union/internal/g0;

    move-result-object v0

    return-object v0
.end method

.method private a(Landroid/view/View;)Z
    .locals 2

    .line 4
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    if-lt v0, v1, :cond_0

    .line 5
    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p1

    return p1

    .line 7
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private b()Landroid/widget/FrameLayout;
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/umeng/union/internal/g0;->c:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 5
    :cond_0
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    return-object v0
.end method

.method private c(Landroid/app/Activity;)Landroid/widget/FrameLayout;
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 2
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const v1, 0x1020002

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 4
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-object v0
.end method


# virtual methods
.method public a(Landroid/app/Activity;)V
    .locals 1

    .line 30
    invoke-virtual {p0}, Lcom/umeng/union/internal/g0;->d()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 33
    :cond_0
    invoke-direct {p0, p1}, Lcom/umeng/union/internal/g0;->c(Landroid/app/Activity;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/umeng/union/internal/g0;->a(Landroid/app/Activity;Landroid/widget/FrameLayout;)V

    return-void
.end method

.method public a(Landroid/app/Activity;Landroid/graphics/Bitmap;Lcom/umeng/union/internal/p;)V
    .locals 1

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    if-eqz p3, :cond_1

    .line 8
    iget-object v0, p0, Lcom/umeng/union/internal/g0;->b:Lcom/umeng/union/internal/z0;

    if-nez v0, :cond_0

    .line 9
    new-instance v0, Lcom/umeng/union/internal/z0;

    invoke-direct {v0, p1}, Lcom/umeng/union/internal/z0;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/umeng/union/internal/g0;->b:Lcom/umeng/union/internal/z0;

    .line 11
    :cond_0
    iget-object v0, p0, Lcom/umeng/union/internal/g0;->b:Lcom/umeng/union/internal/z0;

    invoke-virtual {v0, p2}, Lcom/umeng/union/internal/z0;->setAdImage(Landroid/graphics/Bitmap;)V

    .line 12
    iget-object p2, p0, Lcom/umeng/union/internal/g0;->b:Lcom/umeng/union/internal/z0;

    new-instance v0, Lcom/umeng/union/internal/g0$a;

    invoke-direct {v0, p0}, Lcom/umeng/union/internal/g0$a;-><init>(Lcom/umeng/union/internal/g0;)V

    invoke-virtual {p2, v0}, Lcom/umeng/union/internal/z0;->setIconClickListener(Landroid/view/View$OnClickListener;)V

    .line 20
    iget-object p2, p0, Lcom/umeng/union/internal/g0;->b:Lcom/umeng/union/internal/z0;

    new-instance v0, Lcom/umeng/union/internal/g0$b;

    invoke-direct {v0, p0}, Lcom/umeng/union/internal/g0$b;-><init>(Lcom/umeng/union/internal/g0;)V

    invoke-virtual {p2, v0}, Lcom/umeng/union/internal/z0;->setCloseClickListener(Landroid/view/View$OnClickListener;)V

    .line 28
    iget-object p2, p0, Lcom/umeng/union/internal/g0;->b:Lcom/umeng/union/internal/z0;

    invoke-virtual {p3}, Lcom/umeng/union/internal/p;->t()Z

    move-result p3

    invoke-virtual {p2, p3}, Lcom/umeng/union/internal/z0;->setAdMarkVisibility(Z)V

    .line 29
    invoke-virtual {p0, p1}, Lcom/umeng/union/internal/g0;->a(Landroid/app/Activity;)V

    :cond_1
    return-void
.end method

.method public a(Landroid/app/Activity;Landroid/widget/FrameLayout;)V
    .locals 4

    if-eqz p2, :cond_7

    .line 34
    iget-object v0, p0, Lcom/umeng/union/internal/g0;->b:Lcom/umeng/union/internal/z0;

    if-nez v0, :cond_0

    goto :goto_1

    .line 38
    :cond_0
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-ne v0, p2, :cond_1

    return-void

    .line 41
    :cond_1
    iget-object v0, p0, Lcom/umeng/union/internal/g0;->b:Lcom/umeng/union/internal/z0;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 42
    iget-object v0, p0, Lcom/umeng/union/internal/g0;->b:Lcom/umeng/union/internal/z0;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/umeng/union/internal/g0;->b:Lcom/umeng/union/internal/z0;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_2
    const-string v0, "FloatingIcon"

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_6

    .line 45
    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_0

    .line 49
    :cond_3
    invoke-static {p1}, Lcom/umeng/union/internal/x0;->a(Landroid/app/Activity;)Z

    move-result v3

    if-eqz v3, :cond_4

    new-array p1, v2, [Ljava/lang/Object;

    const-string p2, "float icon: activity window not match skipped."

    aput-object p2, p1, v1

    .line 50
    invoke-static {v0, p1}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 54
    :cond_4
    invoke-static {}, Lcom/umeng/union/internal/r0;->d()Lcom/umeng/union/internal/r0;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/umeng/union/internal/r0;->a(Ljava/lang/Class;)Z

    move-result p1

    if-eqz p1, :cond_5

    return-void

    .line 57
    :cond_5
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/umeng/union/internal/g0;->c:Ljava/lang/ref/WeakReference;

    .line 58
    iget-object p1, p0, Lcom/umeng/union/internal/g0;->b:Lcom/umeng/union/internal/z0;

    invoke-virtual {p2, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_6
    :goto_0
    new-array p1, v2, [Ljava/lang/Object;

    const-string p2, "activity has finished skip."

    aput-object p2, p1, v1

    .line 59
    invoke-static {v0, p1}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 60
    :cond_7
    :goto_1
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/umeng/union/internal/g0;->c:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public a(Landroid/widget/FrameLayout;)V
    .locals 2

    .line 61
    iget-object v0, p0, Lcom/umeng/union/internal/g0;->b:Lcom/umeng/union/internal/z0;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    invoke-direct {p0, v0}, Lcom/umeng/union/internal/g0;->a(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 62
    iget-object v0, p0, Lcom/umeng/union/internal/g0;->b:Lcom/umeng/union/internal/z0;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 63
    iput-object v1, p0, Lcom/umeng/union/internal/g0;->b:Lcom/umeng/union/internal/z0;

    .line 65
    :cond_0
    invoke-direct {p0}, Lcom/umeng/union/internal/g0;->b()Landroid/widget/FrameLayout;

    move-result-object v0

    if-ne v0, p1, :cond_1

    .line 66
    iput-object v1, p0, Lcom/umeng/union/internal/g0;->c:Ljava/lang/ref/WeakReference;

    :cond_1
    return-void
.end method

.method public a(Lcom/umeng/union/internal/g0$d;)V
    .locals 0

    .line 2
    iput-object p1, p0, Lcom/umeng/union/internal/g0;->a:Lcom/umeng/union/internal/g0$d;

    return-void
.end method

.method public b(Landroid/app/Activity;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/umeng/union/internal/g0;->c(Landroid/app/Activity;)Landroid/widget/FrameLayout;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/umeng/union/internal/g0;->a(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method public c()Lcom/umeng/union/internal/z0;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/g0;->b:Lcom/umeng/union/internal/z0;

    return-object v0
.end method

.method public d()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/g0;->b:Lcom/umeng/union/internal/z0;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
