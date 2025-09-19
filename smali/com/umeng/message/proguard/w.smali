.class public abstract Lcom/umeng/message/proguard/w;
.super Ljava/lang/Object;
.source "UmengCountDownTimer.java"


# static fields
.field private static final a:Ljava/lang/String;

.field private static final g:I = 0x1

.field private static final h:I = 0x2


# instance fields
.field private final b:J

.field private final c:J

.field private d:J

.field private e:J

.field private f:Z

.field private i:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    const-class v0, Lcom/umeng/message/proguard/w;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/umeng/message/proguard/w;->a:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(JJ)V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 25
    iput-boolean v0, p0, Lcom/umeng/message/proguard/w;->f:Z

    .line 100
    new-instance v0, Lcom/umeng/message/proguard/w$1;

    invoke-direct {v0, p0}, Lcom/umeng/message/proguard/w$1;-><init>(Lcom/umeng/message/proguard/w;)V

    iput-object v0, p0, Lcom/umeng/message/proguard/w;->i:Landroid/os/Handler;

    .line 28
    iput-wide p1, p0, Lcom/umeng/message/proguard/w;->b:J

    .line 29
    iput-wide p3, p0, Lcom/umeng/message/proguard/w;->c:J

    return-void
.end method

.method static synthetic a(Lcom/umeng/message/proguard/w;)Z
    .locals 0

    .line 11
    iget-boolean p0, p0, Lcom/umeng/message/proguard/w;->f:Z

    return p0
.end method

.method static synthetic b(Lcom/umeng/message/proguard/w;)J
    .locals 2

    .line 11
    iget-wide v0, p0, Lcom/umeng/message/proguard/w;->d:J

    return-wide v0
.end method

.method static synthetic c(Lcom/umeng/message/proguard/w;)J
    .locals 2

    .line 11
    iget-wide v0, p0, Lcom/umeng/message/proguard/w;->c:J

    return-wide v0
.end method


# virtual methods
.method public final declared-synchronized a()V
    .locals 2

    monitor-enter p0

    const/4 v0, 0x1

    .line 36
    :try_start_0
    iput-boolean v0, p0, Lcom/umeng/message/proguard/w;->f:Z

    .line 37
    iget-object v1, p0, Lcom/umeng/message/proguard/w;->i:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeMessages(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public abstract a(J)V
.end method

.method public final declared-synchronized b()Lcom/umeng/message/proguard/w;
    .locals 5

    monitor-enter p0

    const/4 v0, 0x0

    .line 44
    :try_start_0
    iput-boolean v0, p0, Lcom/umeng/message/proguard/w;->f:Z

    .line 45
    iget-wide v0, p0, Lcom/umeng/message/proguard/w;->b:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    .line 46
    invoke-virtual {p0}, Lcom/umeng/message/proguard/w;->e()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 47
    monitor-exit p0

    return-object p0

    .line 49
    :cond_0
    :try_start_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/umeng/message/proguard/w;->b:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/umeng/message/proguard/w;->d:J

    .line 50
    iget-object v0, p0, Lcom/umeng/message/proguard/w;->i:Landroid/os/Handler;

    iget-object v1, p0, Lcom/umeng/message/proguard/w;->i:Landroid/os/Handler;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 51
    monitor-exit p0

    return-object p0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final declared-synchronized c()Lcom/umeng/message/proguard/w;
    .locals 5

    monitor-enter p0

    const/4 v0, 0x0

    .line 58
    :try_start_0
    iput-boolean v0, p0, Lcom/umeng/message/proguard/w;->f:Z

    .line 59
    iget-wide v0, p0, Lcom/umeng/message/proguard/w;->d:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/umeng/message/proguard/w;->e:J

    .line 60
    iget-wide v0, p0, Lcom/umeng/message/proguard/w;->e:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    .line 61
    monitor-exit p0

    return-object p0

    .line 63
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/umeng/message/proguard/w;->i:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 64
    iget-object v0, p0, Lcom/umeng/message/proguard/w;->i:Landroid/os/Handler;

    iget-object v1, p0, Lcom/umeng/message/proguard/w;->i:Landroid/os/Handler;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 65
    monitor-exit p0

    return-object p0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final declared-synchronized d()Lcom/umeng/message/proguard/w;
    .locals 5

    monitor-enter p0

    const/4 v0, 0x0

    .line 72
    :try_start_0
    iput-boolean v0, p0, Lcom/umeng/message/proguard/w;->f:Z

    .line 73
    iget-wide v0, p0, Lcom/umeng/message/proguard/w;->e:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    .line 74
    monitor-exit p0

    return-object p0

    .line 76
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/umeng/message/proguard/w;->i:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 77
    iget-wide v0, p0, Lcom/umeng/message/proguard/w;->e:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/umeng/message/proguard/w;->d:J

    .line 78
    iget-object v0, p0, Lcom/umeng/message/proguard/w;->i:Landroid/os/Handler;

    iget-object v1, p0, Lcom/umeng/message/proguard/w;->i:Landroid/os/Handler;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 79
    monitor-exit p0

    return-object p0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public abstract e()V
.end method
