.class public Lcom/umeng/union/internal/r0;
.super Ljava/lang/Object;
.source "UMAdSetting.java"


# static fields
.field private static final a:Ljava/lang/String; = "auto"

.field private static final b:Ljava/lang/String; = "interval"

.field private static final c:Ljava/lang/String; = "delay"

.field private static final d:Ljava/lang/String; = "req"

.field private static final e:Ljava/lang/String; = "et"

.field private static final f:Ljava/lang/String; = "bl"

.field private static final g:Ljava/lang/String; = "as"

.field private static final h:Ljava/lang/String; = "an"

.field private static final i:Ljava/lang/String; = "res"

.field private static volatile j:Lcom/umeng/union/internal/r0;


# instance fields
.field private final k:Lcom/umeng/union/internal/s0;

.field private volatile l:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Lcom/umeng/union/internal/s0;

    const-string v1, "ads"

    invoke-direct {v0, v1}, Lcom/umeng/union/internal/s0;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/umeng/union/internal/r0;->k:Lcom/umeng/union/internal/s0;

    return-void
.end method

.method private a(Ljava/util/Set;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 3
    iget-object v0, p0, Lcom/umeng/union/internal/r0;->k:Lcom/umeng/union/internal/s0;

    const-string v1, "bl"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/union/internal/s0;->b(Ljava/lang/String;Ljava/util/Set;)V

    return-void
.end method

.method private b()Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 3
    iget-object v0, p0, Lcom/umeng/union/internal/r0;->k:Lcom/umeng/union/internal/s0;

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    const-string v2, "bl"

    invoke-virtual {v0, v2, v1}, Lcom/umeng/union/internal/s0;->a(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public static d()Lcom/umeng/union/internal/r0;
    .locals 2

    .line 1
    sget-object v0, Lcom/umeng/union/internal/r0;->j:Lcom/umeng/union/internal/r0;

    if-nez v0, :cond_1

    .line 2
    const-class v0, Lcom/umeng/union/internal/r0;

    monitor-enter v0

    .line 3
    :try_start_0
    sget-object v1, Lcom/umeng/union/internal/r0;->j:Lcom/umeng/union/internal/r0;

    if-nez v1, :cond_0

    .line 4
    new-instance v1, Lcom/umeng/union/internal/r0;

    invoke-direct {v1}, Lcom/umeng/union/internal/r0;-><init>()V

    sput-object v1, Lcom/umeng/union/internal/r0;->j:Lcom/umeng/union/internal/r0;

    .line 6
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 8
    :cond_1
    :goto_0
    sget-object v0, Lcom/umeng/union/internal/r0;->j:Lcom/umeng/union/internal/r0;

    return-object v0
.end method


# virtual methods
.method public a()I
    .locals 3

    .line 26
    iget-object v0, p0, Lcom/umeng/union/internal/r0;->k:Lcom/umeng/union/internal/s0;

    const-string v1, "an"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/umeng/union/internal/s0;->a(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public a(II)V
    .locals 2

    .line 24
    iget-object v0, p0, Lcom/umeng/union/internal/r0;->k:Lcom/umeng/union/internal/s0;

    const-string v1, "as"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/union/internal/s0;->b(Ljava/lang/String;I)V

    .line 25
    iget-object p1, p0, Lcom/umeng/union/internal/r0;->k:Lcom/umeng/union/internal/s0;

    const-string v0, "an"

    invoke-virtual {p1, v0, p2}, Lcom/umeng/union/internal/s0;->b(Ljava/lang/String;I)V

    return-void
.end method

.method public a(J)V
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_0

    return-void

    .line 2
    :cond_0
    iget-object v0, p0, Lcom/umeng/union/internal/r0;->k:Lcom/umeng/union/internal/s0;

    const-string v1, "delay"

    invoke-virtual {v0, v1, p1, p2}, Lcom/umeng/union/internal/s0;->b(Ljava/lang/String;J)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 2

    .line 27
    iget-object v0, p0, Lcom/umeng/union/internal/r0;->k:Lcom/umeng/union/internal/s0;

    const-string v1, "res"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/union/internal/s0;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;>;)V"
        }
    .end annotation

    .line 4
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    if-eqz p1, :cond_1

    .line 5
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 6
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;

    if-eqz v1, :cond_0

    .line 8
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 12
    :cond_1
    monitor-enter p0

    .line 13
    :try_start_0
    invoke-direct {p0, v0}, Lcom/umeng/union/internal/r0;->a(Ljava/util/Set;)V

    .line 14
    iput-object v0, p0, Lcom/umeng/union/internal/r0;->l:Ljava/util/Set;

    .line 15
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public a(Z)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/r0;->k:Lcom/umeng/union/internal/s0;

    const-string v1, "auto"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/union/internal/s0;->b(Ljava/lang/String;Z)V

    return-void
.end method

.method public a(Ljava/lang/Class;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/app/Activity;",
            ">;)Z"
        }
    .end annotation

    .line 16
    monitor-enter p0

    .line 17
    :try_start_0
    iget-object v0, p0, Lcom/umeng/union/internal/r0;->l:Ljava/util/Set;

    if-nez v0, :cond_0

    .line 18
    invoke-static {}, Lcom/umeng/union/internal/r0;->d()Lcom/umeng/union/internal/r0;

    move-result-object v0

    invoke-direct {v0}, Lcom/umeng/union/internal/r0;->b()Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/umeng/union/internal/r0;->l:Ljava/util/Set;

    .line 20
    :cond_0
    iget-object v0, p0, Lcom/umeng/union/internal/r0;->l:Ljava/util/Set;

    .line 21
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    .line 22
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1

    :catchall_0
    move-exception p1

    .line 23
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public b(J)V
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gtz v2, :cond_0

    return-void

    .line 1
    :cond_0
    iget-object v0, p0, Lcom/umeng/union/internal/r0;->k:Lcom/umeng/union/internal/s0;

    const-string v1, "interval"

    invoke-virtual {v0, v1, p1, p2}, Lcom/umeng/union/internal/s0;->b(Ljava/lang/String;J)V

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/umeng/union/internal/r0;->k:Lcom/umeng/union/internal/s0;

    const-string v1, "et"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/union/internal/s0;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public c()J
    .locals 4

    .line 2
    iget-object v0, p0, Lcom/umeng/union/internal/r0;->k:Lcom/umeng/union/internal/s0;

    const-string v1, "delay"

    const-wide/16 v2, 0x7

    invoke-virtual {v0, v1, v2, v3}, Lcom/umeng/union/internal/s0;->a(Ljava/lang/String;J)J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    const-wide/16 v2, 0x1388

    .line 3
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public c(J)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/r0;->k:Lcom/umeng/union/internal/s0;

    const-string v1, "req"

    invoke-virtual {v0, v1, p1, p2}, Lcom/umeng/union/internal/s0;->b(Ljava/lang/String;J)V

    return-void
.end method

.method public e()J
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/r0;->k:Lcom/umeng/union/internal/s0;

    const-string v1, "interval"

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Lcom/umeng/union/internal/s0;->a(Ljava/lang/String;J)J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    const-wide/32 v2, 0xea60

    .line 2
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public f()J
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/r0;->k:Lcom/umeng/union/internal/s0;

    const-string v1, "req"

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/umeng/union/internal/s0;->a(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public g()Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/r0;->k:Lcom/umeng/union/internal/s0;

    const-string v1, "res"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/umeng/union/internal/s0;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public h()Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/r0;->k:Lcom/umeng/union/internal/s0;

    const-string v1, "et"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/umeng/union/internal/s0;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public i()Z
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/r0;->k:Lcom/umeng/union/internal/s0;

    const/4 v1, 0x0

    const-string v2, "as"

    invoke-virtual {v0, v2, v1}, Lcom/umeng/union/internal/s0;->a(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method public j()Z
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/umeng/union/internal/r0;->k:Lcom/umeng/union/internal/s0;

    const-string v1, "auto"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/umeng/union/internal/s0;->a(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method
