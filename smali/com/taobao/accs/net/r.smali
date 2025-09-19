.class Lcom/taobao/accs/net/r;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:I

.field final synthetic b:Z

.field final synthetic c:I

.field final synthetic d:Lcom/taobao/accs/net/j;


# direct methods
.method constructor <init>(Lcom/taobao/accs/net/j;IZI)V
    .locals 0

    .line 423
    iput-object p1, p0, Lcom/taobao/accs/net/r;->d:Lcom/taobao/accs/net/j;

    iput p2, p0, Lcom/taobao/accs/net/r;->a:I

    iput-boolean p3, p0, Lcom/taobao/accs/net/r;->b:Z

    iput p4, p0, Lcom/taobao/accs/net/r;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 426
    iget v0, p0, Lcom/taobao/accs/net/r;->a:I

    if-lez v0, :cond_4

    .line 427
    new-instance v1, Lcom/taobao/accs/data/Message$Id;

    const-string v2, ""

    invoke-direct {v1, v0, v2}, Lcom/taobao/accs/data/Message$Id;-><init>(ILjava/lang/String;)V

    const/4 v0, 0x0

    .line 429
    iget-object v2, p0, Lcom/taobao/accs/net/r;->d:Lcom/taobao/accs/net/j;

    iget-object v2, v2, Lcom/taobao/accs/net/j;->e:Lcom/taobao/accs/data/d;

    invoke-virtual {v2}, Lcom/taobao/accs/data/d;->f()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/taobao/accs/data/Message$Id;

    .line 430
    invoke-virtual {v3, v1}, Lcom/taobao/accs/data/Message$Id;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move-object v0, v3

    :cond_1
    if-eqz v0, :cond_4

    .line 436
    iget-object v1, p0, Lcom/taobao/accs/net/r;->d:Lcom/taobao/accs/net/j;

    iget-object v1, v1, Lcom/taobao/accs/net/j;->e:Lcom/taobao/accs/data/d;

    invoke-virtual {v0}, Lcom/taobao/accs/data/Message$Id;->getDataId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/taobao/accs/data/d;->b(Ljava/lang/String;)Lcom/taobao/accs/data/Message;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 438
    iget-boolean v1, p0, Lcom/taobao/accs/net/r;->b:Z

    if-eqz v1, :cond_3

    .line 440
    iget-object v1, p0, Lcom/taobao/accs/net/r;->d:Lcom/taobao/accs/net/j;

    const/16 v2, 0x7d0

    invoke-virtual {v1, v0, v2}, Lcom/taobao/accs/net/j;->a(Lcom/taobao/accs/data/Message;I)Z

    move-result v1

    if-nez v1, :cond_2

    .line 441
    iget-object v1, p0, Lcom/taobao/accs/net/r;->d:Lcom/taobao/accs/net/j;

    iget-object v1, v1, Lcom/taobao/accs/net/j;->e:Lcom/taobao/accs/data/d;

    iget v2, p0, Lcom/taobao/accs/net/r;->c:I

    invoke-virtual {v1, v0, v2}, Lcom/taobao/accs/data/d;->a(Lcom/taobao/accs/data/Message;I)V

    .line 443
    :cond_2
    invoke-virtual {v0}, Lcom/taobao/accs/data/Message;->getNetPermanceMonitor()Lcom/taobao/accs/ut/monitor/NetPerformanceMonitor;

    move-result-object v0

    if-eqz v0, :cond_4

    const-wide/16 v0, 0x0

    const-string v2, "accs"

    const-string v3, "resend"

    const-string v4, "total_tnet"

    .line 444
    invoke-static {v2, v3, v4, v0, v1}, Lcom/taobao/accs/utl/k;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;D)V

    goto :goto_0

    .line 448
    :cond_3
    iget-object v1, p0, Lcom/taobao/accs/net/r;->d:Lcom/taobao/accs/net/j;

    iget-object v1, v1, Lcom/taobao/accs/net/j;->e:Lcom/taobao/accs/data/d;

    iget v2, p0, Lcom/taobao/accs/net/r;->c:I

    invoke-virtual {v1, v0, v2}, Lcom/taobao/accs/data/d;->a(Lcom/taobao/accs/data/Message;I)V

    .line 453
    :cond_4
    :goto_0
    iget v0, p0, Lcom/taobao/accs/net/r;->a:I

    if-gez v0, :cond_5

    iget-boolean v1, p0, Lcom/taobao/accs/net/r;->b:Z

    if-eqz v1, :cond_5

    .line 454
    iget-object v1, p0, Lcom/taobao/accs/net/r;->d:Lcom/taobao/accs/net/j;

    invoke-virtual {v1, v0}, Lcom/taobao/accs/net/j;->b(I)V

    :cond_5
    return-void
.end method
