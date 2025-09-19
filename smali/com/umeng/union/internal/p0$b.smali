.class public final Lcom/umeng/union/internal/p0$b;
.super Ljava/lang/Object;
.source "UMAdUndefine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/p0;->b(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/Class;


# direct methods
.method public constructor <init>(Ljava/lang/Class;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/p0$b;->a:Ljava/lang/Class;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 1
    invoke-static {}, Lcom/umeng/union/internal/r0;->d()Lcom/umeng/union/internal/r0;

    move-result-object v0

    iget-object v1, p0, Lcom/umeng/union/internal/p0$b;->a:Ljava/lang/Class;

    invoke-virtual {v0, v1}, Lcom/umeng/union/internal/r0;->a(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 4
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 5
    invoke-static {}, Lcom/umeng/union/internal/r0;->d()Lcom/umeng/union/internal/r0;

    move-result-object v2

    invoke-virtual {v2}, Lcom/umeng/union/internal/r0;->e()J

    move-result-wide v2

    .line 6
    invoke-static {}, Lcom/umeng/union/internal/r0;->d()Lcom/umeng/union/internal/r0;

    move-result-object v4

    invoke-virtual {v4}, Lcom/umeng/union/internal/r0;->f()J

    move-result-wide v4

    sub-long v4, v0, v4

    .line 7
    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v4

    cmp-long v6, v4, v2

    if-gez v6, :cond_1

    return-void

    .line 10
    :cond_1
    invoke-static {}, Lcom/umeng/union/internal/j;->a()Lcom/umeng/union/internal/j;

    move-result-object v2

    invoke-virtual {v2}, Lcom/umeng/union/internal/j;->b()Landroid/app/Activity;

    move-result-object v2

    if-nez v2, :cond_2

    return-void

    .line 14
    :cond_2
    iget-object v3, p0, Lcom/umeng/union/internal/p0$b;->a:Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    return-void

    .line 17
    :cond_3
    invoke-static {}, Lcom/umeng/union/internal/r0;->d()Lcom/umeng/union/internal/r0;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lcom/umeng/union/internal/r0;->c(J)V

    .line 18
    invoke-static {}, Lcom/umeng/union/internal/v;->a()Lcom/umeng/union/api/UMUnionLoadApi;

    move-result-object v0

    check-cast v0, Lcom/umeng/union/internal/v;

    new-instance v1, Lcom/umeng/union/internal/p0$b$a;

    invoke-direct {v1, p0}, Lcom/umeng/union/internal/p0$b$a;-><init>(Lcom/umeng/union/internal/p0$b;)V

    invoke-virtual {v0, v1}, Lcom/umeng/union/internal/v;->a(Lcom/umeng/union/api/UMUnionApi$AdLoadListener;)V

    return-void
.end method
