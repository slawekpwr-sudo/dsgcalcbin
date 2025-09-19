.class public Lcom/mob/commons/a/h$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mob/commons/a/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field private static volatile d:Lcom/mob/commons/a/h$a;


# instance fields
.field private a:J

.field private b:J

.field private c:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/mob/commons/a/h$a;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 113
    invoke-static {}, Lcom/mob/tools/utils/c;->a()Lcom/mob/tools/utils/c;

    move-result-object v0

    new-instance v1, Lcom/mob/commons/a/h$a$1;

    invoke-direct {v1, p0}, Lcom/mob/commons/a/h$a$1;-><init>(Lcom/mob/commons/a/h$a;)V

    invoke-virtual {v0, v1}, Lcom/mob/tools/utils/c;->a(Lcom/mob/tools/utils/c$a;)V

    return-void
.end method

.method static synthetic a(Lcom/mob/commons/a/h$a;)J
    .locals 2

    .line 94
    iget-wide v0, p0, Lcom/mob/commons/a/h$a;->a:J

    return-wide v0
.end method

.method static synthetic a(Lcom/mob/commons/a/h$a;J)J
    .locals 0

    .line 94
    iput-wide p1, p0, Lcom/mob/commons/a/h$a;->a:J

    return-wide p1
.end method

.method public static a()Lcom/mob/commons/a/h$a;
    .locals 2

    .line 102
    sget-object v0, Lcom/mob/commons/a/h$a;->d:Lcom/mob/commons/a/h$a;

    if-nez v0, :cond_1

    .line 103
    const-class v0, Lcom/mob/commons/a/h$a;

    monitor-enter v0

    .line 104
    :try_start_0
    sget-object v1, Lcom/mob/commons/a/h$a;->d:Lcom/mob/commons/a/h$a;

    if-nez v1, :cond_0

    .line 105
    new-instance v1, Lcom/mob/commons/a/h$a;

    invoke-direct {v1}, Lcom/mob/commons/a/h$a;-><init>()V

    sput-object v1, Lcom/mob/commons/a/h$a;->d:Lcom/mob/commons/a/h$a;

    .line 107
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 109
    :cond_1
    :goto_0
    sget-object v0, Lcom/mob/commons/a/h$a;->d:Lcom/mob/commons/a/h$a;

    return-object v0
.end method

.method private b()V
    .locals 2

    .line 133
    iget-object v0, p0, Lcom/mob/commons/a/h$a;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndSet(I)I

    return-void
.end method

.method static synthetic b(Lcom/mob/commons/a/h$a;)V
    .locals 0

    .line 94
    invoke-direct {p0}, Lcom/mob/commons/a/h$a;->b()V

    return-void
.end method

.method private c()V
    .locals 5

    .line 137
    iget-object v0, p0, Lcom/mob/commons/a/h$a;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/mob/commons/a/h$a;->b:J

    sub-long/2addr v0, v2

    const/16 v2, 0x78

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "gpdi"

    invoke-static {v3, v2}, Lcom/mob/commons/b;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    mul-int/lit16 v2, v2, 0x3e8

    int-to-long v2, v2

    cmp-long v4, v0, v2

    if-ltz v4, :cond_0

    .line 138
    invoke-direct {p0}, Lcom/mob/commons/a/h$a;->d()V

    :cond_0
    return-void
.end method

.method static synthetic c(Lcom/mob/commons/a/h$a;)V
    .locals 0

    .line 94
    invoke-direct {p0}, Lcom/mob/commons/a/h$a;->c()V

    return-void
.end method

.method private d()V
    .locals 11

    .line 146
    invoke-static {}, Lcom/mob/tools/utils/c;->a()Lcom/mob/tools/utils/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/utils/c;->c()Landroid/location/Location;

    move-result-object v0

    .line 147
    iget-object v1, p0, Lcom/mob/commons/a/h$a;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    .line 148
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/mob/commons/a/h$a;->b:J

    .line 149
    invoke-static {}, Lcom/mob/tools/utils/c;->a()Lcom/mob/tools/utils/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mob/tools/utils/c;->b()Landroid/location/Location;

    move-result-object v1

    .line 152
    :try_start_0
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[cl] comp cur "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v5}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    if-eqz v0, :cond_1

    if-eqz v1, :cond_0

    .line 153
    invoke-virtual {v0, v1}, Landroid/location/Location;->distanceTo(Landroid/location/Location;)F

    move-result v1

    const-string v2, "gped"

    const/16 v3, 0xa

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mob/commons/b;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-float v2, v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_1

    .line 154
    :cond_0
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v1

    const-string v2, "[cl] curl != lasl"

    new-array v3, v4, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    .line 156
    invoke-static {}, Lcom/mob/tools/utils/c;->a()Lcom/mob/tools/utils/c;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mob/tools/utils/c;->a(Landroid/location/Location;)V

    .line 157
    invoke-static {}, Lcom/mob/commons/a/o;->a()Lcom/mob/commons/a/o;

    move-result-object v5

    const-wide/16 v6, 0x0

    const-class v8, Lcom/mob/commons/a/h;

    const/4 v1, 0x2

    new-array v9, v1, [Ljava/lang/Object;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v9, v4

    const/4 v1, 0x1

    aput-object v0, v9, v1

    const/4 v10, 0x0

    invoke-virtual/range {v5 .. v10}, Lcom/mob/commons/a/o;->a(JLjava/lang/Class;[Ljava/lang/Object;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 160
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    :cond_1
    :goto_0
    return-void
.end method
