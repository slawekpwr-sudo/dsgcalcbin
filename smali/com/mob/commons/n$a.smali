.class Lcom/mob/commons/n$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mob/commons/n;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# static fields
.field private static final a:[Lcom/mob/commons/n$a;


# instance fields
.field private b:I

.field private c:I

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/mob/commons/n$a;

    .line 362
    sput-object v0, Lcom/mob/commons/n$a;->a:[Lcom/mob/commons/n$a;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 360
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Lcom/mob/commons/n$a;
    .locals 1

    .line 360
    invoke-static {}, Lcom/mob/commons/n$a;->b()Lcom/mob/commons/n$a;

    move-result-object v0

    return-object v0
.end method

.method private static b()Lcom/mob/commons/n$a;
    .locals 4

    .line 369
    sget-object v0, Lcom/mob/commons/n$a;->a:[Lcom/mob/commons/n$a;

    .line 370
    monitor-enter v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x2

    if-ge v1, v2, :cond_1

    .line 373
    :try_start_0
    aget-object v2, v0, v1

    if-eqz v2, :cond_0

    const/4 v3, 0x0

    .line 375
    aput-object v3, v0, v1

    .line 376
    monitor-exit v0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 379
    :cond_1
    new-instance v1, Lcom/mob/commons/n$a;

    invoke-direct {v1}, Lcom/mob/commons/n$a;-><init>()V

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 380
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private b(IILjava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 420
    invoke-static {}, Lcom/mob/commons/n;->a()Lcom/mob/commons/n;

    move-result-object v0

    new-instance v7, Lcom/mob/commons/n$a$1;

    move-object v1, v7

    move-object v2, p0

    move v3, p1

    move-object v4, p3

    move v5, p2

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/mob/commons/n$a$1;-><init>(Lcom/mob/commons/n$a;ILjava/lang/String;ILjava/lang/String;)V

    invoke-static {v0, v7}, Lcom/mob/commons/n;->a(Lcom/mob/commons/n;Ljava/lang/Runnable;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 442
    invoke-static {}, Lcom/mob/commons/u;->b()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 443
    sget-object p1, Lcom/mob/commons/w;->c:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-static {}, Lcom/mob/commons/n$c;->a()Lcom/mob/commons/n$c;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method private c()V
    .locals 3

    .line 385
    :try_start_0
    sget-object v0, Lcom/mob/commons/n$a;->a:[Lcom/mob/commons/n$a;

    .line 386
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x2

    if-ge v1, v2, :cond_1

    .line 388
    :try_start_1
    aget-object v2, v0, v1

    if-nez v2, :cond_0

    .line 389
    aput-object p0, v0, v1

    .line 390
    monitor-exit v0

    return-void

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 393
    :cond_1
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :goto_1
    return-void
.end method


# virtual methods
.method public a(IILjava/lang/String;Ljava/lang/String;)Lcom/mob/commons/n$a;
    .locals 0

    .line 399
    iput p1, p0, Lcom/mob/commons/n$a;->b:I

    .line 400
    iput p2, p0, Lcom/mob/commons/n$a;->c:I

    .line 401
    iput-object p3, p0, Lcom/mob/commons/n$a;->d:Ljava/lang/String;

    .line 402
    iput-object p4, p0, Lcom/mob/commons/n$a;->e:Ljava/lang/String;

    return-object p0
.end method

.method public run()V
    .locals 4

    .line 409
    :try_start_0
    iget v0, p0, Lcom/mob/commons/n$a;->b:I

    iget v1, p0, Lcom/mob/commons/n$a;->c:I

    iget-object v2, p0, Lcom/mob/commons/n$a;->d:Ljava/lang/String;

    iget-object v3, p0, Lcom/mob/commons/n$a;->e:Ljava/lang/String;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/mob/commons/n$a;->b(IILjava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 411
    :try_start_1
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mob/tools/log/NLog;->w(Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 413
    :goto_0
    invoke-direct {p0}, Lcom/mob/commons/n$a;->c()V

    return-void

    :catchall_1
    move-exception v0

    invoke-direct {p0}, Lcom/mob/commons/n$a;->c()V

    .line 414
    throw v0
.end method
