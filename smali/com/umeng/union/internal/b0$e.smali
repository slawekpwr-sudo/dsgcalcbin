.class public final Lcom/umeng/union/internal/b0$e;
.super Ljava/lang/Object;
.source "UMAdBannerDisplay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/b0;->c(Landroid/app/Activity;Lcom/umeng/union/internal/d0;JLcom/umeng/union/internal/u;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Lcom/umeng/union/internal/d0;

.field public final synthetic c:J

.field public final synthetic d:Lcom/umeng/union/internal/u;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lcom/umeng/union/internal/d0;JLcom/umeng/union/internal/u;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/b0$e;->a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/umeng/union/internal/b0$e;->b:Lcom/umeng/union/internal/d0;

    iput-wide p3, p0, Lcom/umeng/union/internal/b0$e;->c:J

    iput-object p5, p0, Lcom/umeng/union/internal/b0$e;->d:Lcom/umeng/union/internal/u;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1
    :try_start_0
    invoke-static {}, Lcom/umeng/union/internal/j;->a()Lcom/umeng/union/internal/j;

    move-result-object v0

    invoke-virtual {v0}, Lcom/umeng/union/internal/j;->b()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2
    iget-object v1, p0, Lcom/umeng/union/internal/b0$e;->a:Landroid/app/Activity;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eq v1, v0, :cond_0

    const-string v0, "Banner"

    const/4 v1, 0x1

    :try_start_1
    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "activity not top skip."

    aput-object v3, v1, v2

    .line 3
    invoke-static {v0, v1}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 4
    invoke-static {}, Lcom/umeng/union/internal/r;->a()Lcom/umeng/union/internal/r;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/b0$e;->b:Lcom/umeng/union/internal/d0;

    invoke-virtual {v1}, Lcom/umeng/union/internal/d0;->b()Lcom/umeng/union/internal/p;

    move-result-object v1

    const/16 v2, 0x7d4

    invoke-virtual {v0, v1, v2}, Lcom/umeng/union/internal/r;->d(Lcom/umeng/union/internal/p;I)V

    return-void

    .line 7
    :cond_0
    iget-object v0, p0, Lcom/umeng/union/internal/b0$e;->a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/umeng/union/internal/b0$e;->b:Lcom/umeng/union/internal/d0;

    iget-wide v2, p0, Lcom/umeng/union/internal/b0$e;->c:J

    iget-object v4, p0, Lcom/umeng/union/internal/b0$e;->d:Lcom/umeng/union/internal/u;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/umeng/union/internal/b0;->a(Landroid/app/Activity;Lcom/umeng/union/internal/d0;JLcom/umeng/union/internal/u;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 9
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void
.end method
