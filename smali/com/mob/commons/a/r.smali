.class public Lcom/mob/commons/a/r;
.super Lcom/mob/commons/a/c;


# instance fields
.field private volatile c:J

.field private volatile d:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public constructor <init>()V
    .locals 8

    const-string v0, "002(ggPh"

    .line 26
    invoke-static {v0}, Lcom/mob/commons/a/o;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v0, "004DggAh1giek"

    invoke-static {v0}, Lcom/mob/commons/a/o;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide/16 v3, 0x0

    const-wide/16 v6, 0x12c

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/mob/commons/a/c;-><init>(Ljava/lang/String;JLjava/lang/String;J)V

    const-wide/16 v0, 0x0

    .line 21
    iput-wide v0, p0, Lcom/mob/commons/a/r;->c:J

    .line 23
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/mob/commons/a/r;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 27
    invoke-virtual {p0}, Lcom/mob/commons/a/r;->c()V

    return-void
.end method

.method static synthetic a(Lcom/mob/commons/a/r;)J
    .locals 2

    .line 20
    iget-wide v0, p0, Lcom/mob/commons/a/r;->c:J

    return-wide v0
.end method

.method static synthetic b(Lcom/mob/commons/a/r;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/mob/commons/a/r;->m()V

    return-void
.end method

.method static synthetic c(Lcom/mob/commons/a/r;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/mob/commons/a/r;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method private m()V
    .locals 2

    .line 63
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mob/commons/a/r;->c:J

    .line 64
    new-instance v0, Lcom/mob/commons/a/r$2;

    invoke-direct {v0, p0}, Lcom/mob/commons/a/r$2;-><init>(Lcom/mob/commons/a/r;)V

    invoke-static {v0}, Lcom/mob/commons/s;->a(Lcom/mob/tools/utils/b;)V

    return-void
.end method


# virtual methods
.method protected a()V
    .locals 3

    .line 31
    iget-object v0, p0, Lcom/mob/commons/a/r;->a:Ljava/lang/Object;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mob/commons/a/r;->a:Ljava/lang/Object;

    instance-of v0, v0, Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    .line 32
    iget-object v0, p0, Lcom/mob/commons/a/r;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 33
    iget-object v0, p0, Lcom/mob/commons/a/r;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 36
    :cond_0
    invoke-direct {p0}, Lcom/mob/commons/a/r;->m()V

    .line 37
    invoke-static {}, Lcom/mob/tools/utils/h;->a()Lcom/mob/tools/utils/h;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/mob/commons/a/r$1;

    invoke-direct {v2, p0}, Lcom/mob/commons/a/r$1;-><init>(Lcom/mob/commons/a/r;)V

    invoke-virtual {v0, v1, v2}, Lcom/mob/tools/utils/h;->a(Ljava/lang/String;Lcom/mob/tools/utils/h$a;)V

    return-void
.end method
