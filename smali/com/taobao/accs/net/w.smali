.class Lcom/taobao/accs/net/w;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/taobao/accs/data/Message;

.field final synthetic b:Z

.field final synthetic c:Lcom/taobao/accs/net/v;


# direct methods
.method constructor <init>(Lcom/taobao/accs/net/v;Lcom/taobao/accs/data/Message;Z)V
    .locals 0

    .line 156
    iput-object p1, p0, Lcom/taobao/accs/net/w;->c:Lcom/taobao/accs/net/v;

    iput-object p2, p0, Lcom/taobao/accs/net/w;->a:Lcom/taobao/accs/data/Message;

    iput-boolean p3, p0, Lcom/taobao/accs/net/w;->b:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 161
    iget-object v0, p0, Lcom/taobao/accs/net/w;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v0

    monitor-enter v0

    .line 162
    :try_start_0
    iget-object v1, p0, Lcom/taobao/accs/net/w;->c:Lcom/taobao/accs/net/v;

    iget-object v2, p0, Lcom/taobao/accs/net/w;->a:Lcom/taobao/accs/data/Message;

    invoke-static {v1, v2}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;Lcom/taobao/accs/data/Message;)V

    .line 163
    iget-object v1, p0, Lcom/taobao/accs/net/w;->c:Lcom/taobao/accs/net/v;

    invoke-static {v1}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedList;->size()I

    move-result v1

    if-nez v1, :cond_0

    .line 164
    iget-object v1, p0, Lcom/taobao/accs/net/w;->c:Lcom/taobao/accs/net/v;

    invoke-static {v1}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v1

    iget-object v2, p0, Lcom/taobao/accs/net/w;->a:Lcom/taobao/accs/data/Message;

    invoke-virtual {v1, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    .line 166
    :cond_0
    iget-object v1, p0, Lcom/taobao/accs/net/w;->c:Lcom/taobao/accs/net/v;

    invoke-static {v1}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/taobao/accs/data/Message;

    .line 167
    iget-object v2, p0, Lcom/taobao/accs/net/w;->a:Lcom/taobao/accs/data/Message;

    invoke-virtual {v2}, Lcom/taobao/accs/data/Message;->getType()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-eq v2, v3, :cond_3

    iget-object v2, p0, Lcom/taobao/accs/net/w;->a:Lcom/taobao/accs/data/Message;

    invoke-virtual {v2}, Lcom/taobao/accs/data/Message;->getType()I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 172
    :cond_1
    iget-object v2, p0, Lcom/taobao/accs/net/w;->a:Lcom/taobao/accs/data/Message;

    invoke-virtual {v2}, Lcom/taobao/accs/data/Message;->getType()I

    move-result v2

    if-ne v2, v4, :cond_2

    invoke-virtual {v1}, Lcom/taobao/accs/data/Message;->getType()I

    move-result v2

    if-ne v2, v4, :cond_2

    .line 173
    iget-boolean v1, v1, Lcom/taobao/accs/data/Message;->force:Z

    if-nez v1, :cond_4

    iget-object v1, p0, Lcom/taobao/accs/net/w;->a:Lcom/taobao/accs/data/Message;

    iget-boolean v1, v1, Lcom/taobao/accs/data/Message;->force:Z

    if-eqz v1, :cond_4

    .line 174
    iget-object v1, p0, Lcom/taobao/accs/net/w;->c:Lcom/taobao/accs/net/v;

    invoke-static {v1}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    .line 175
    iget-object v1, p0, Lcom/taobao/accs/net/w;->c:Lcom/taobao/accs/net/v;

    invoke-static {v1}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v1

    iget-object v2, p0, Lcom/taobao/accs/net/w;->a:Lcom/taobao/accs/data/Message;

    invoke-virtual {v1, v2}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    goto :goto_1

    .line 178
    :cond_2
    iget-object v1, p0, Lcom/taobao/accs/net/w;->c:Lcom/taobao/accs/net/v;

    invoke-static {v1}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v1

    iget-object v2, p0, Lcom/taobao/accs/net/w;->a:Lcom/taobao/accs/data/Message;

    invoke-virtual {v1, v2}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    goto :goto_1

    .line 168
    :cond_3
    :goto_0
    iget-object v2, p0, Lcom/taobao/accs/net/w;->c:Lcom/taobao/accs/net/v;

    invoke-static {v2}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v2

    iget-object v3, p0, Lcom/taobao/accs/net/w;->a:Lcom/taobao/accs/data/Message;

    invoke-virtual {v2, v3}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    .line 169
    invoke-virtual {v1}, Lcom/taobao/accs/data/Message;->getType()I

    move-result v1

    if-ne v1, v4, :cond_4

    .line 170
    iget-object v1, p0, Lcom/taobao/accs/net/w;->c:Lcom/taobao/accs/net/v;

    invoke-static {v1}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    .line 182
    :cond_4
    :goto_1
    iget-boolean v1, p0, Lcom/taobao/accs/net/w;->b:Z

    if-nez v1, :cond_5

    iget-object v1, p0, Lcom/taobao/accs/net/w;->c:Lcom/taobao/accs/net/v;

    invoke-static {v1}, Lcom/taobao/accs/net/v;->b(Lcom/taobao/accs/net/v;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x3

    if-ne v1, v2, :cond_6

    .line 184
    :cond_5
    :try_start_1
    iget-object v1, p0, Lcom/taobao/accs/net/w;->c:Lcom/taobao/accs/net/v;

    invoke-static {v1}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catch_0
    move-exception v1

    .line 186
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 189
    :cond_6
    :goto_2
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method
