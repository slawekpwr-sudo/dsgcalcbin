.class Lcom/mob/commons/a/r$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mob/tools/utils/h$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/commons/a/r;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/commons/a/r;


# direct methods
.method constructor <init>(Lcom/mob/commons/a/r;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/mob/commons/a/r$1;->a:Lcom/mob/commons/a/r;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 12

    .line 40
    iget-object v0, p0, Lcom/mob/commons/a/r$1;->a:Lcom/mob/commons/a/r;

    invoke-virtual {v0}, Lcom/mob/commons/a/r;->e()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 43
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/mob/commons/a/r$1;->a:Lcom/mob/commons/a/r;

    invoke-static {v2}, Lcom/mob/commons/a/r;->a(Lcom/mob/commons/a/r;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-string/jumbo v2, "wsct"

    const/16 v3, 0x12c

    .line 44
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mob/commons/b;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    mul-int/lit16 v2, v2, 0x3e8

    int-to-long v2, v2

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    .line 46
    iget-object v0, p0, Lcom/mob/commons/a/r$1;->a:Lcom/mob/commons/a/r;

    invoke-static {v0}, Lcom/mob/commons/a/r;->b(Lcom/mob/commons/a/r;)V

    goto :goto_0

    .line 48
    :cond_0
    iget-object v4, p0, Lcom/mob/commons/a/r$1;->a:Lcom/mob/commons/a/r;

    invoke-static {v4}, Lcom/mob/commons/a/r;->c(Lcom/mob/commons/a/r;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    if-nez v4, :cond_1

    .line 49
    iget-object v4, p0, Lcom/mob/commons/a/r$1;->a:Lcom/mob/commons/a/r;

    invoke-static {v4}, Lcom/mob/commons/a/r;->c(Lcom/mob/commons/a/r;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v4

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndSet(I)I

    .line 51
    invoke-static {}, Lcom/mob/commons/a/o;->a()Lcom/mob/commons/a/o;

    move-result-object v6

    sub-long/2addr v2, v0

    const-wide/16 v0, 0x3e8

    div-long v7, v2, v0

    const-class v9, Lcom/mob/commons/a/r;

    const/4 v0, 0x2

    new-array v10, v0, [Ljava/lang/Object;

    const/4 v0, 0x0

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v10, v0

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    aput-object v0, v10, v5

    const/4 v11, 0x0

    invoke-virtual/range {v6 .. v11}, Lcom/mob/commons/a/o;->a(JLjava/lang/Class;[Ljava/lang/Object;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 55
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    :cond_1
    :goto_0
    return-void
.end method
