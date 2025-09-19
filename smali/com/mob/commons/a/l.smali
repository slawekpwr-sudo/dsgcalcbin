.class public Lcom/mob/commons/a/l;
.super Lcom/mob/commons/a/c;


# static fields
.field private static c:Lcom/mob/commons/i;


# direct methods
.method public constructor <init>()V
    .locals 7

    const-string v1, "p"

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    move-object v0, p0

    .line 16
    invoke-direct/range {v0 .. v6}, Lcom/mob/commons/a/c;-><init>(Ljava/lang/String;JLjava/lang/String;J)V

    const/4 v0, 0x0

    .line 17
    invoke-virtual {p0, v0}, Lcom/mob/commons/a/l;->a(I)V

    .line 18
    invoke-virtual {p0}, Lcom/mob/commons/a/l;->c()V

    return-void
.end method

.method private static declared-synchronized m()Z
    .locals 3

    const-class v0, Lcom/mob/commons/a/l;

    monitor-enter v0

    .line 38
    :try_start_0
    sget-object v1, Lcom/mob/commons/a/l;->c:Lcom/mob/commons/i;

    if-nez v1, :cond_0

    .line 39
    new-instance v1, Lcom/mob/commons/a/l$1;

    invoke-direct {v1}, Lcom/mob/commons/a/l$1;-><init>()V

    sput-object v1, Lcom/mob/commons/a/l;->c:Lcom/mob/commons/i;

    .line 47
    invoke-static {}, Lcom/mob/commons/j;->a()Lcom/mob/commons/j;

    move-result-object v1

    sget-object v2, Lcom/mob/commons/a/l;->c:Lcom/mob/commons/i;

    invoke-virtual {v1, v2}, Lcom/mob/commons/j;->a(Lcom/mob/commons/i;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x1

    .line 48
    monitor-exit v0

    return v1

    :cond_0
    const/4 v1, 0x0

    .line 50
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method protected a()V
    .locals 4

    .line 22
    invoke-virtual {p0}, Lcom/mob/commons/a/l;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 24
    invoke-static {}, Lcom/mob/commons/a/l;->m()Z

    return-void

    .line 27
    :cond_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "004h6cj*ie"

    .line 28
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "PVMT"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "0086cbBcheh4chce$e"

    .line 29
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/mob/commons/a/l;->a:Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    invoke-static {}, Lcom/mob/commons/h;->a()Lcom/mob/commons/h;

    move-result-object v1

    iget-object v1, v1, Lcom/mob/commons/h;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_1

    .line 31
    invoke-static {}, Lcom/mob/commons/h;->a()Lcom/mob/commons/h;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mob/commons/h;->c()Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 32
    invoke-static {}, Lcom/mob/commons/h;->a()Lcom/mob/commons/h;

    move-result-object v1

    iget-object v1, v1, Lcom/mob/commons/h;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    .line 34
    :cond_1
    invoke-static {}, Lcom/mob/commons/d;->a()Lcom/mob/commons/d;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3, v0}, Lcom/mob/commons/d;->a(JLjava/util/HashMap;)V

    return-void
.end method
