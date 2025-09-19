.class final Lcom/mob/commons/u$1;
.super Lcom/mob/tools/utils/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/commons/u;->a(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Z


# direct methods
.method constructor <init>(Z)V
    .locals 0

    .line 45
    iput-boolean p1, p0, Lcom/mob/commons/u$1;->a:Z

    invoke-direct {p0}, Lcom/mob/tools/utils/e;-><init>()V

    return-void
.end method


# virtual methods
.method protected a()V
    .locals 5

    .line 47
    sget-object v0, Lcom/mob/tools/b/a;->b:Ljava/lang/ThreadLocal;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 48
    invoke-static {}, Lcom/mob/tools/b;->a()V

    const-string v0, "M-"

    .line 49
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 50
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "004Qikkkjkje"

    invoke-static {v0}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 53
    :cond_0
    sget-boolean v0, Lcom/mob/commons/o;->g:Z

    .line 55
    invoke-static {}, Lcom/mob/commons/y;->b()Z

    move-result v2

    const/4 v3, -0x1

    if-eqz v2, :cond_1

    .line 56
    invoke-static {}, Lcom/mob/commons/y;->a()Lcom/mob/commons/y;

    move-result-object v0

    sget-object v2, Lcom/mob/commons/y;->h:Ljava/lang/String;

    sget-boolean v4, Lcom/mob/commons/o;->g:Z

    invoke-virtual {v0, v2, v4}, Lcom/mob/commons/y;->a(Ljava/lang/String;Z)Z

    move-result v0

    .line 57
    invoke-static {}, Lcom/mob/commons/y;->a()Lcom/mob/commons/y;

    move-result-object v2

    sget-object v4, Lcom/mob/commons/y;->i:Ljava/lang/String;

    invoke-virtual {v2, v4, v3}, Lcom/mob/commons/y;->b(Ljava/lang/String;I)I

    move-result v2

    goto :goto_0

    :cond_1
    const/4 v2, -0x1

    .line 60
    :goto_0
    invoke-static {}, Lcom/mob/commons/u;->j()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    if-ne v4, v3, :cond_2

    .line 62
    invoke-static {}, Lcom/mob/commons/u;->j()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    :cond_2
    const/4 v2, 0x0

    if-eqz v0, :cond_4

    .line 64
    invoke-static {}, Lcom/mob/commons/u;->j()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-ne v0, v1, :cond_3

    goto :goto_1

    .line 69
    :cond_3
    iget-boolean v0, p0, Lcom/mob/commons/u$1;->a:Z

    invoke-static {v2, v0}, Lcom/mob/commons/u;->a(ZZ)V

    goto :goto_2

    .line 66
    :cond_4
    :goto_1
    iget-boolean v0, p0, Lcom/mob/commons/u$1;->a:Z

    invoke-static {v1, v0}, Lcom/mob/commons/u;->a(ZZ)V

    .line 71
    :goto_2
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v3, p0, Lcom/mob/commons/u$1;->a:Z

    if-eqz v3, :cond_5

    const-string v3, "002IflNh"

    invoke-static {v3}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    :cond_5
    const-string v3, ""

    :goto_3
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "init cfg over. py "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/mob/commons/u;->j()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v3}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    .line 72
    sget-object v0, Lcom/mob/tools/b/a;->b:Ljava/lang/ThreadLocal;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    return-void
.end method
