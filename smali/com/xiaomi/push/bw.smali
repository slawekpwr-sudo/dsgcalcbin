.class Lcom/xiaomi/push/bw;
.super Landroid/os/Handler;


# instance fields
.field final synthetic a:Lcom/xiaomi/push/bv;


# direct methods
.method public constructor <init>(Lcom/xiaomi/push/bv;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/push/bw;->a:Lcom/xiaomi/push/bv;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4

    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0xc8

    if-eq v0, v1, :cond_2

    const/16 v1, 0xc9

    if-eq v0, v1, :cond_0

    goto :goto_2

    :cond_0
    iget-object v0, p0, Lcom/xiaomi/push/bw;->a:Lcom/xiaomi/push/bv;

    invoke-static {v0}, Lcom/xiaomi/push/bv;->a(Lcom/xiaomi/push/bv;)Ljava/util/List;

    move-result-object v0

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/xiaomi/push/bw;->a:Lcom/xiaomi/push/bv;

    invoke-static {v1}, Lcom/xiaomi/push/bv;->a(Lcom/xiaomi/push/bv;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/xiaomi/push/bt;

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/net/NetworkInfo;

    invoke-interface {v2, v3}, Lcom/xiaomi/push/bt;->b(Landroid/net/NetworkInfo;)V

    goto :goto_0

    :cond_1
    monitor-exit v0

    goto :goto_2

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_2
    iget-object v0, p0, Lcom/xiaomi/push/bw;->a:Lcom/xiaomi/push/bv;

    invoke-static {v0}, Lcom/xiaomi/push/bv;->a(Lcom/xiaomi/push/bv;)Ljava/util/List;

    move-result-object v0

    monitor-enter v0

    :try_start_1
    iget-object v1, p0, Lcom/xiaomi/push/bw;->a:Lcom/xiaomi/push/bv;

    invoke-static {v1}, Lcom/xiaomi/push/bv;->a(Lcom/xiaomi/push/bv;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/xiaomi/push/bt;

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/net/NetworkInfo;

    invoke-interface {v2, v3}, Lcom/xiaomi/push/bt;->a(Landroid/net/NetworkInfo;)V

    goto :goto_1

    :cond_3
    monitor-exit v0

    :goto_2
    return-void

    :catchall_1
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p1
.end method
