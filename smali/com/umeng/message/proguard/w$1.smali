.class Lcom/umeng/message/proguard/w$1;
.super Landroid/os/Handler;
.source "UmengCountDownTimer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/umeng/message/proguard/w;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/umeng/message/proguard/w;


# direct methods
.method constructor <init>(Lcom/umeng/message/proguard/w;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/umeng/message/proguard/w$1;->a:Lcom/umeng/message/proguard/w;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 8

    .line 105
    iget-object v0, p0, Lcom/umeng/message/proguard/w$1;->a:Lcom/umeng/message/proguard/w;

    monitor-enter v0

    .line 106
    :try_start_0
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-ne p1, v1, :cond_4

    .line 107
    iget-object p1, p0, Lcom/umeng/message/proguard/w$1;->a:Lcom/umeng/message/proguard/w;

    invoke-static {p1}, Lcom/umeng/message/proguard/w;->a(Lcom/umeng/message/proguard/w;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 108
    monitor-exit v0

    return-void

    .line 111
    :cond_0
    iget-object p1, p0, Lcom/umeng/message/proguard/w$1;->a:Lcom/umeng/message/proguard/w;

    invoke-static {p1}, Lcom/umeng/message/proguard/w;->b(Lcom/umeng/message/proguard/w;)J

    move-result-wide v2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-gtz p1, :cond_1

    .line 114
    iget-object p1, p0, Lcom/umeng/message/proguard/w$1;->a:Lcom/umeng/message/proguard/w;

    invoke-virtual {p1}, Lcom/umeng/message/proguard/w;->e()V

    goto :goto_1

    .line 115
    :cond_1
    iget-object p1, p0, Lcom/umeng/message/proguard/w$1;->a:Lcom/umeng/message/proguard/w;

    invoke-static {p1}, Lcom/umeng/message/proguard/w;->c(Lcom/umeng/message/proguard/w;)J

    move-result-wide v6

    cmp-long p1, v2, v6

    if-gez p1, :cond_2

    .line 116
    iget-object p1, p0, Lcom/umeng/message/proguard/w$1;->a:Lcom/umeng/message/proguard/w;

    invoke-virtual {p1, v2, v3}, Lcom/umeng/message/proguard/w;->a(J)V

    .line 117
    invoke-virtual {p0, v1}, Lcom/umeng/message/proguard/w$1;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1, v2, v3}, Lcom/umeng/message/proguard/w$1;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_1

    .line 119
    :cond_2
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 120
    iget-object p1, p0, Lcom/umeng/message/proguard/w$1;->a:Lcom/umeng/message/proguard/w;

    invoke-virtual {p1, v2, v3}, Lcom/umeng/message/proguard/w;->a(J)V

    .line 123
    iget-object p1, p0, Lcom/umeng/message/proguard/w$1;->a:Lcom/umeng/message/proguard/w;

    invoke-static {p1}, Lcom/umeng/message/proguard/w;->c(Lcom/umeng/message/proguard/w;)J

    move-result-wide v2

    add-long/2addr v6, v2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    sub-long/2addr v6, v2

    :goto_0
    cmp-long p1, v6, v4

    if-gez p1, :cond_3

    .line 127
    iget-object p1, p0, Lcom/umeng/message/proguard/w$1;->a:Lcom/umeng/message/proguard/w;

    invoke-static {p1}, Lcom/umeng/message/proguard/w;->c(Lcom/umeng/message/proguard/w;)J

    move-result-wide v2

    add-long/2addr v6, v2

    goto :goto_0

    .line 129
    :cond_3
    invoke-virtual {p0, v1}, Lcom/umeng/message/proguard/w$1;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1, v6, v7}, Lcom/umeng/message/proguard/w$1;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 134
    :cond_4
    :goto_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
