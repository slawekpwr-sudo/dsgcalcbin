.class public Lcom/umeng/union/internal/o0$b$a$a;
.super Ljava/lang/Object;
.source "UMAdSplash.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/o0$b$a;->onAttached()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/internal/o0$b$a;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/o0$b$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/o0$b$a$a;->a:Lcom/umeng/union/internal/o0$b$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1
    :try_start_0
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/o0$b$a$a;->a:Lcom/umeng/union/internal/o0$b$a;

    iget-object v1, v1, Lcom/umeng/union/internal/o0$b$a;->e:Lcom/umeng/union/internal/o0$b;

    iget-object v1, v1, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    new-instance v2, Lcom/umeng/union/internal/o0$b$a$a$a;

    invoke-direct {v2, p0}, Lcom/umeng/union/internal/o0$b$a$a$a;-><init>(Lcom/umeng/union/internal/o0$b$a$a;)V

    invoke-virtual {v0, v1, v2}, Lcom/umeng/union/internal/r;->a(Lcom/umeng/union/internal/p;Lcom/umeng/union/internal/r$a;)V

    .line 19
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$a$a;->a:Lcom/umeng/union/internal/o0$b$a;

    iget v1, v0, Lcom/umeng/union/internal/o0$b$a;->a:I

    mul-int/lit8 v1, v1, 0x4b

    div-int/lit8 v1, v1, 0x64

    .line 25
    iget-object v2, v0, Lcom/umeng/union/internal/o0$b$a;->b:Landroid/view/ViewGroup;

    iget v0, v0, Lcom/umeng/union/internal/o0$b$a;->c:I

    invoke-static {v2, v0, v1}, Lcom/umeng/union/internal/u0;->a(Landroid/view/View;II)I

    move-result v0

    if-eqz v0, :cond_0

    .line 27
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v1

    iget-object v2, p0, Lcom/umeng/union/internal/o0$b$a$a;->a:Lcom/umeng/union/internal/o0$b$a;

    iget-object v2, v2, Lcom/umeng/union/internal/o0$b$a;->e:Lcom/umeng/union/internal/o0$b;

    iget-object v2, v2, Lcom/umeng/union/internal/o0$b;->b:Lcom/umeng/union/internal/p;

    invoke-virtual {v1, v2, v0}, Lcom/umeng/union/internal/r;->a(Lcom/umeng/union/internal/p;I)V

    .line 29
    :cond_0
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$a$a;->a:Lcom/umeng/union/internal/o0$b$a;

    iget-object v0, v0, Lcom/umeng/union/internal/o0$b$a;->e:Lcom/umeng/union/internal/o0$b;

    iget-object v0, v0, Lcom/umeng/union/internal/o0$b;->f:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$a$a;->a:Lcom/umeng/union/internal/o0$b$a;

    iget-object v0, v0, Lcom/umeng/union/internal/o0$b$a;->e:Lcom/umeng/union/internal/o0$b;

    iget-object v0, v0, Lcom/umeng/union/internal/o0$b;->g:Lcom/umeng/union/internal/o0;

    invoke-static {v0}, Lcom/umeng/union/internal/o0;->a(Lcom/umeng/union/internal/o0;)Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 30
    invoke-static {}, Lcom/umeng/union/internal/h;->a()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/o0$b$a$a;->a:Lcom/umeng/union/internal/o0$b$a;

    iget-object v1, v1, Lcom/umeng/union/internal/o0$b$a;->e:Lcom/umeng/union/internal/o0$b;

    iget-object v1, v1, Lcom/umeng/union/internal/o0$b;->g:Lcom/umeng/union/internal/o0;

    invoke-static {v1}, Lcom/umeng/union/internal/o0;->a(Lcom/umeng/union/internal/o0;)Ljava/lang/Runnable;

    move-result-object v1

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 32
    :cond_1
    iget-object v0, p0, Lcom/umeng/union/internal/o0$b$a$a;->a:Lcom/umeng/union/internal/o0$b$a;

    iget-object v0, v0, Lcom/umeng/union/internal/o0$b$a;->d:Lcom/umeng/union/internal/n0;

    if-eqz v0, :cond_2

    .line 33
    invoke-virtual {v0}, Lcom/umeng/union/internal/n0;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 39
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2
    :goto_0
    return-void
.end method
