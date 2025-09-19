.class public Lcom/umeng/union/internal/b0$a$a;
.super Ljava/lang/Object;
.source "UMAdBannerDisplay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/b0$a;->onAttached()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/internal/b0$a;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/b0$a;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/b0$a$a;->a:Lcom/umeng/union/internal/b0$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1
    :try_start_0
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/b0$a$a;->a:Lcom/umeng/union/internal/b0$a;

    iget-object v1, v1, Lcom/umeng/union/internal/b0$a;->b:Lcom/umeng/union/internal/d0;

    invoke-virtual {v1}, Lcom/umeng/union/internal/d0;->b()Lcom/umeng/union/internal/p;

    move-result-object v1

    new-instance v2, Lcom/umeng/union/internal/b0$a$a$a;

    invoke-direct {v2, p0}, Lcom/umeng/union/internal/b0$a$a$a;-><init>(Lcom/umeng/union/internal/b0$a$a;)V

    invoke-virtual {v0, v1, v2}, Lcom/umeng/union/internal/r;->a(Lcom/umeng/union/internal/p;Lcom/umeng/union/internal/r$a;)V

    .line 18
    iget-object v0, p0, Lcom/umeng/union/internal/b0$a$a;->a:Lcom/umeng/union/internal/b0$a;

    iget-object v0, v0, Lcom/umeng/union/internal/b0$a;->a:Lcom/umeng/union/internal/e0;

    invoke-virtual {v0}, Lcom/umeng/union/internal/e0;->e()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x14

    invoke-static {v0, v1, v1}, Lcom/umeng/union/internal/u0;->a(Landroid/view/View;II)I

    move-result v0

    if-eqz v0, :cond_0

    .line 20
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v1

    iget-object v2, p0, Lcom/umeng/union/internal/b0$a$a;->a:Lcom/umeng/union/internal/b0$a;

    iget-object v2, v2, Lcom/umeng/union/internal/b0$a;->b:Lcom/umeng/union/internal/d0;

    invoke-virtual {v2}, Lcom/umeng/union/internal/d0;->b()Lcom/umeng/union/internal/p;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/umeng/union/internal/r;->a(Lcom/umeng/union/internal/p;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 23
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method
