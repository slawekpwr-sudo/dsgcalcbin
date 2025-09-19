.class Lcom/taobao/accs/net/v$a;
.super Ljava/lang/Thread;
.source "Taobao"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/taobao/accs/net/v;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field public a:I

.field b:J

.field final synthetic c:Lcom/taobao/accs/net/v;

.field private final d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/taobao/accs/net/v;Ljava/lang/String;)V
    .locals 0

    .line 656
    iput-object p1, p0, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    .line 657
    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    .line 650
    invoke-virtual {p0}, Lcom/taobao/accs/net/v$a;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    const/4 p1, 0x0

    .line 652
    iput p1, p0, Lcom/taobao/accs/net/v$a;->a:I

    return-void
.end method

.method private a(Z)V
    .locals 10

    .line 661
    iget-object v0, p0, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->b(Lcom/taobao/accs/net/v;)I

    move-result v0

    const-wide/16 v1, 0x1388

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v0, v4, :cond_6

    .line 662
    iget-object v0, p0, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-virtual {v0}, Lcom/taobao/accs/net/v;->d()Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x2

    new-array v6, v5, [Ljava/lang/Object;

    const-string v7, "force"

    aput-object v7, v6, v3

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    aput-object v8, v6, v4

    const-string v8, "tryConnect"

    invoke-static {v0, v8, v6}, Lcom/taobao/accs/utl/ALog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 663
    iget-object v0, p0, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    iget-object v0, v0, Lcom/taobao/accs/net/v;->d:Landroid/content/Context;

    invoke-static {v0}, Lcom/taobao/accs/utl/UtilityImpl;->j(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 664
    iget-object p1, p0, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    new-array v0, v3, [Ljava/lang/Object;

    const-string v1, "Network not available"

    invoke-static {p1, v1, v0}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 668
    iput v3, p0, Lcom/taobao/accs/net/v$a;->a:I

    .line 670
    :cond_1
    iget-object v0, p0, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    const/4 v6, 0x4

    new-array v9, v6, [Ljava/lang/Object;

    aput-object v7, v9, v3

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    aput-object p1, v9, v4

    const-string p1, "failTimes"

    aput-object p1, v9, v5

    iget p1, p0, Lcom/taobao/accs/net/v$a;->a:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v7, 0x3

    aput-object p1, v9, v7

    invoke-static {v0, v8, v9}, Lcom/taobao/accs/utl/ALog;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 671
    iget-object p1, p0, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {p1}, Lcom/taobao/accs/net/v;->b(Lcom/taobao/accs/net/v;)I

    move-result p1

    if-eq p1, v4, :cond_2

    iget p1, p0, Lcom/taobao/accs/net/v$a;->a:I

    if-lt p1, v6, :cond_2

    .line 672
    iget-object p1, p0, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {p1, v4}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;Z)Z

    .line 673
    iget-object p1, p0, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    new-array v0, v5, [Ljava/lang/Object;

    const-string v1, "maxTimes"

    aput-object v1, v0, v3

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v4

    const-string v1, "tryConnect fail"

    invoke-static {p1, v1, v0}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_1

    .line 674
    :cond_2
    iget-object p1, p0, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {p1}, Lcom/taobao/accs/net/v;->b(Lcom/taobao/accs/net/v;)I

    move-result p1

    if-eq p1, v4, :cond_7

    .line 675
    iget-object p1, p0, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    iget p1, p1, Lcom/taobao/accs/net/v;->c:I

    if-ne p1, v4, :cond_3

    iget p1, p0, Lcom/taobao/accs/net/v$a;->a:I

    if-nez p1, :cond_3

    .line 676
    iget-object p1, p0, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    new-array v0, v3, [Ljava/lang/Object;

    const-string v1, "tryConnect in app, no sleep"

    invoke-static {p1, v1, v0}, Lcom/taobao/accs/utl/ALog;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_0

    .line 678
    :cond_3
    iget-object p1, p0, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    new-array v0, v3, [Ljava/lang/Object;

    const-string v5, "tryConnect, need sleep"

    invoke-static {p1, v5, v0}, Lcom/taobao/accs/utl/ALog;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 680
    :try_start_0
    invoke-static {v1, v2}, Lcom/taobao/accs/net/v$a;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 682
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 685
    :goto_0
    iget-object p1, p0, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    const-string v0, ""

    invoke-static {p1, v0}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;Ljava/lang/String;)Ljava/lang/String;

    .line 687
    iget p1, p0, Lcom/taobao/accs/net/v$a;->a:I

    if-ne p1, v7, :cond_4

    .line 688
    iget-object p1, p0, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {p1}, Lcom/taobao/accs/net/v;->e(Lcom/taobao/accs/net/v;)Lcom/taobao/accs/net/g;

    move-result-object p1

    iget-object v0, p0, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-virtual {v0}, Lcom/taobao/accs/net/v;->p()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/taobao/accs/net/g;->b(Ljava/lang/String;)V

    .line 690
    :cond_4
    iget-object p1, p0, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/taobao/accs/net/v;->b(Lcom/taobao/accs/net/v;Ljava/lang/String;)V

    .line 691
    iget-object p1, p0, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {p1}, Lcom/taobao/accs/net/v;->c(Lcom/taobao/accs/net/v;)Lcom/taobao/accs/ut/monitor/SessionMonitor;

    move-result-object p1

    iget v0, p0, Lcom/taobao/accs/net/v$a;->a:I

    invoke-virtual {p1, v0}, Lcom/taobao/accs/ut/monitor/SessionMonitor;->setRetryTimes(I)V

    .line 692
    iget-object p1, p0, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {p1}, Lcom/taobao/accs/net/v;->b(Lcom/taobao/accs/net/v;)I

    move-result p1

    if-eq p1, v4, :cond_5

    .line 693
    iget p1, p0, Lcom/taobao/accs/net/v$a;->a:I

    add-int/2addr p1, v4

    iput p1, p0, Lcom/taobao/accs/net/v$a;->a:I

    .line 694
    iget-object p1, p0, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    new-array v0, v3, [Ljava/lang/Object;

    const-string v1, "try connect fail, ready for reconnect"

    invoke-static {p1, v1, v0}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 695
    invoke-direct {p0, v3}, Lcom/taobao/accs/net/v$a;->a(Z)V

    goto :goto_1

    .line 697
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/taobao/accs/net/v$a;->b:J

    goto :goto_1

    .line 700
    :cond_6
    iget-object p1, p0, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {p1}, Lcom/taobao/accs/net/v;->b(Lcom/taobao/accs/net/v;)I

    move-result p1

    if-ne p1, v4, :cond_7

    .line 701
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/taobao/accs/net/v$a;->b:J

    sub-long/2addr v4, v6

    cmp-long p1, v4, v1

    if-lez p1, :cond_7

    .line 702
    iput v3, p0, Lcom/taobao/accs/net/v$a;->a:I

    :cond_7
    :goto_1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 21

    move-object/from16 v1, p0

    .line 709
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    const-string v4, "NetworkThread run"

    invoke-static {v0, v4, v3}, Lcom/taobao/accs/utl/ALog;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 711
    iput v2, v1, Lcom/taobao/accs/net/v$a;->a:I

    const/4 v0, 0x0

    .line 712
    :goto_0
    iget-object v3, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v3}, Lcom/taobao/accs/net/v;->f(Lcom/taobao/accs/net/v;)Z

    move-result v3

    if-eqz v3, :cond_20

    .line 713
    iget-object v3, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    new-array v4, v2, [Ljava/lang/Object;

    const-string v5, "ready to get message"

    invoke-static {v3, v5, v4}, Lcom/taobao/accs/utl/ALog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 714
    iget-object v3, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v3}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v3

    monitor-enter v3

    .line 715
    :try_start_0
    iget-object v4, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v4}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/LinkedList;->size()I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_e

    if-nez v4, :cond_0

    .line 717
    :try_start_1
    iget-object v4, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    const-string v5, "no message, wait"

    new-array v6, v2, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lcom/taobao/accs/utl/ALog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 718
    iget-object v4, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v4}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_e

    goto :goto_1

    :catch_0
    move-exception v0

    .line 720
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 721
    monitor-exit v3

    goto/16 :goto_e

    .line 724
    :cond_0
    :goto_1
    iget-object v4, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    const-string v5, "try get message"

    new-array v6, v2, [Ljava/lang/Object;

    invoke-static {v4, v5, v6}, Lcom/taobao/accs/utl/ALog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 725
    iget-object v4, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v4}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/LinkedList;->size()I

    move-result v4

    if-eqz v4, :cond_1

    .line 726
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/taobao/accs/data/Message;

    .line 727
    invoke-virtual {v0}, Lcom/taobao/accs/data/Message;->getNetPermanceMonitor()Lcom/taobao/accs/ut/monitor/NetPerformanceMonitor;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 728
    invoke-virtual {v0}, Lcom/taobao/accs/data/Message;->getNetPermanceMonitor()Lcom/taobao/accs/ut/monitor/NetPerformanceMonitor;

    move-result-object v4

    invoke-virtual {v4}, Lcom/taobao/accs/ut/monitor/NetPerformanceMonitor;->onTakeFromQueue()V

    :cond_1
    move-object v4, v0

    .line 731
    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_e

    .line 732
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->f(Lcom/taobao/accs/net/v;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_e

    :cond_2
    if-eqz v4, :cond_1f

    .line 736
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    new-array v3, v2, [Ljava/lang/Object;

    const-string v5, "sendMessage not null"

    invoke-static {v0, v5, v3}, Lcom/taobao/accs/utl/ALog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/16 v3, 0xc9

    const/16 v5, 0x64

    const/4 v6, -0x1

    const/4 v7, 0x1

    .line 739
    :try_start_3
    invoke-virtual {v4}, Lcom/taobao/accs/data/Message;->getType()I

    move-result v0

    .line 740
    iget-object v8, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    const-string v9, "sendMessage"

    const/4 v10, 0x4

    new-array v11, v10, [Ljava/lang/Object;

    const-string v12, "type"

    aput-object v12, v11, v2

    invoke-static {v0}, Lcom/taobao/accs/data/Message$MsgType;->name(I)Ljava/lang/String;

    move-result-object v12

    aput-object v12, v11, v7

    const-string v12, "status"

    const/4 v13, 0x2

    aput-object v12, v11, v13

    iget-object v12, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v12}, Lcom/taobao/accs/net/v;->b(Lcom/taobao/accs/net/v;)I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/4 v14, 0x3

    aput-object v12, v11, v14

    invoke-static {v8, v9, v11}, Lcom/taobao/accs/utl/ALog;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-ne v0, v13, :cond_6

    .line 742
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    iget v0, v0, Lcom/taobao/accs/net/v;->c:I

    if-ne v0, v7, :cond_3

    .line 743
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    const-string v8, "sendMessage INAPP ping, skip"

    new-array v9, v2, [Ljava/lang/Object;

    invoke-static {v0, v8, v9}, Lcom/taobao/accs/utl/ALog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    .line 830
    :try_start_4
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    const-string v3, "send succ, remove it"

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v0, v3, v5}, Lcom/taobao/accs/utl/ALog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 831
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v3

    monitor-enter v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 832
    :try_start_5
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    .line 833
    monitor-exit v3

    goto/16 :goto_d

    :catchall_0
    move-exception v0

    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    move-exception v0

    .line 836
    iget-object v3, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    new-array v5, v2, [Ljava/lang/Object;

    const-string v6, " run finally error"

    invoke-static {v3, v6, v0, v5}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)V

    goto/16 :goto_d

    .line 746
    :cond_3
    :try_start_7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->g(Lcom/taobao/accs/net/v;)J

    move-result-wide v11

    sub-long/2addr v8, v11

    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    iget-object v0, v0, Lcom/taobao/accs/net/v;->d:Landroid/content/Context;

    invoke-static {v0}, Lcom/taobao/accs/net/f;->a(Landroid/content/Context;)Lcom/taobao/accs/net/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/accs/net/f;->b()I

    move-result v0

    sub-int/2addr v0, v7

    mul-int/lit16 v0, v0, 0x3e8

    int-to-long v11, v0

    cmp-long v0, v8, v11

    if-gez v0, :cond_5

    iget-boolean v0, v4, Lcom/taobao/accs/data/Message;->force:Z

    if-eqz v0, :cond_4

    goto :goto_2

    .line 764
    :cond_4
    invoke-direct {v1, v2}, Lcom/taobao/accs/net/v$a;->a(Z)V

    goto/16 :goto_6

    .line 747
    :cond_5
    :goto_2
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    const-string v8, "sendMessage"

    new-array v9, v10, [Ljava/lang/Object;

    const-string v10, "force"

    aput-object v10, v9, v2

    iget-boolean v10, v4, Lcom/taobao/accs/data/Message;->force:Z

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    aput-object v10, v9, v7

    const-string v10, "last ping"

    aput-object v10, v9, v13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    iget-object v12, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v12}, Lcom/taobao/accs/net/v;->g(Lcom/taobao/accs/net/v;)J

    move-result-wide v12

    sub-long/2addr v10, v12

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    aput-object v10, v9, v14

    invoke-static {v0, v8, v9}, Lcom/taobao/accs/utl/ALog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 748
    invoke-direct {v1, v7}, Lcom/taobao/accs/net/v$a;->a(Z)V

    .line 749
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->h(Lcom/taobao/accs/net/v;)Lorg/android/spdy/SpdySession;

    move-result-object v0

    if-eqz v0, :cond_d

    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->b(Lcom/taobao/accs/net/v;)I

    move-result v0

    if-ne v0, v7, :cond_d

    .line 750
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->g(Lcom/taobao/accs/net/v;)J

    move-result-wide v10

    sub-long/2addr v8, v10

    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    iget-object v0, v0, Lcom/taobao/accs/net/v;->d:Landroid/content/Context;

    invoke-static {v0}, Lcom/taobao/accs/net/f;->a(Landroid/content/Context;)Lcom/taobao/accs/net/f;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/accs/net/f;->b()I

    move-result v0

    sub-int/2addr v0, v7

    mul-int/lit16 v0, v0, 0x3e8

    int-to-long v10, v0

    cmp-long v0, v8, v10

    if-ltz v0, :cond_f

    .line 751
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    const-string v8, "sendMessage onSendPing"

    new-array v9, v2, [Ljava/lang/Object;

    invoke-static {v0, v8, v9}, Lcom/taobao/accs/utl/ALog;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 752
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    iget-object v0, v0, Lcom/taobao/accs/net/v;->e:Lcom/taobao/accs/data/d;

    invoke-virtual {v0}, Lcom/taobao/accs/data/d;->a()V

    .line 753
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->h(Lcom/taobao/accs/net/v;)Lorg/android/spdy/SpdySession;

    move-result-object v0

    invoke-virtual {v0}, Lorg/android/spdy/SpdySession;->submitPing()I

    .line 754
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->c(Lcom/taobao/accs/net/v;)Lcom/taobao/accs/ut/monitor/SessionMonitor;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/accs/ut/monitor/SessionMonitor;->onSendPing()V

    .line 756
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-static {v0, v8, v9}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;J)J

    .line 757
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    invoke-static {v0, v8, v9}, Lcom/taobao/accs/net/v;->b(Lcom/taobao/accs/net/v;J)J

    .line 758
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-virtual {v0}, Lcom/taobao/accs/net/v;->f()V

    goto/16 :goto_6

    :cond_6
    if-ne v0, v7, :cond_e

    .line 767
    invoke-direct {v1, v7}, Lcom/taobao/accs/net/v$a;->a(Z)V

    .line 768
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->b(Lcom/taobao/accs/net/v;)I

    move-result v0

    if-ne v0, v7, :cond_d

    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->h(Lcom/taobao/accs/net/v;)Lorg/android/spdy/SpdySession;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 769
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    iget-object v0, v0, Lcom/taobao/accs/net/v;->d:Landroid/content/Context;

    iget-object v8, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    iget v8, v8, Lcom/taobao/accs/net/v;->c:I

    invoke-virtual {v4, v0, v8}, Lcom/taobao/accs/data/Message;->build(Landroid/content/Context;I)[B

    move-result-object v0

    .line 770
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-virtual {v4, v8, v9}, Lcom/taobao/accs/data/Message;->setSendTime(J)V

    .line 771
    array-length v8, v0

    const v9, 0xc000

    if-le v8, v9, :cond_7

    iget-object v8, v4, Lcom/taobao/accs/data/Message;->command:Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    const/16 v9, 0x66

    if-eq v8, v9, :cond_7

    .line 772
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    iget-object v0, v0, Lcom/taobao/accs/net/v;->e:Lcom/taobao/accs/data/d;

    const/4 v8, -0x4

    invoke-virtual {v0, v4, v8}, Lcom/taobao/accs/data/d;->a(Lcom/taobao/accs/data/Message;I)V

    goto/16 :goto_6

    .line 775
    :cond_7
    iget-boolean v8, v4, Lcom/taobao/accs/data/Message;->isAck:Z

    if-eqz v8, :cond_8

    invoke-virtual {v4}, Lcom/taobao/accs/data/Message;->getMsgId()Lcom/taobao/accs/data/Message$Id;

    move-result-object v8

    invoke-virtual {v8}, Lcom/taobao/accs/data/Message$Id;->getId()I

    move-result v8

    neg-int v8, v8

    goto :goto_3

    :cond_8
    invoke-virtual {v4}, Lcom/taobao/accs/data/Message;->getMsgId()Lcom/taobao/accs/data/Message$Id;

    move-result-object v8

    invoke-virtual {v8}, Lcom/taobao/accs/data/Message$Id;->getId()I

    move-result v8

    .line 776
    :goto_3
    iget-object v9, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v9}, Lcom/taobao/accs/net/v;->h(Lcom/taobao/accs/net/v;)Lorg/android/spdy/SpdySession;

    move-result-object v15

    const/16 v17, 0xc8

    const/16 v18, 0x0

    if-nez v0, :cond_9

    const/16 v19, 0x0

    goto :goto_4

    :cond_9
    array-length v9, v0

    move/from16 v19, v9

    :goto_4
    move/from16 v16, v8

    move-object/from16 v20, v0

    invoke-virtual/range {v15 .. v20}, Lorg/android/spdy/SpdySession;->sendCustomControlFrame(IIII[B)I

    .line 777
    iget-object v9, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    const-string v11, "send data"

    const/4 v12, 0x6

    new-array v12, v12, [Ljava/lang/Object;

    const-string v15, "length"

    aput-object v15, v12, v2

    if-nez v0, :cond_a

    const/4 v15, 0x0

    goto :goto_5

    :cond_a
    array-length v15, v0

    :goto_5
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    aput-object v15, v12, v7

    const-string v15, "dataId"

    aput-object v15, v12, v13

    .line 778
    invoke-virtual {v4}, Lcom/taobao/accs/data/Message;->getDataId()Ljava/lang/String;

    move-result-object v15

    aput-object v15, v12, v14

    const-string/jumbo v14, "utdid"

    aput-object v14, v12, v10

    const/4 v10, 0x5

    iget-object v14, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    iget-object v14, v14, Lcom/taobao/accs/net/v;->j:Ljava/lang/String;

    aput-object v14, v12, v10

    .line 777
    invoke-static {v9, v11, v12}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 779
    iget-object v9, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    iget-object v9, v9, Lcom/taobao/accs/net/v;->e:Lcom/taobao/accs/data/d;

    invoke-virtual {v9, v4}, Lcom/taobao/accs/data/d;->a(Lcom/taobao/accs/data/Message;)V

    .line 781
    iget-boolean v9, v4, Lcom/taobao/accs/data/Message;->isAck:Z

    if-eqz v9, :cond_b

    .line 782
    iget-object v9, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    const-string v10, "sendCFrame end ack"

    new-array v11, v13, [Ljava/lang/Object;

    const-string v12, "dataId"

    aput-object v12, v11, v2

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    aput-object v12, v11, v7

    invoke-static {v9, v10, v11}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 783
    iget-object v9, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    iget-object v9, v9, Lcom/taobao/accs/net/v;->l:Ljava/util/LinkedHashMap;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v9, v8, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 786
    :cond_b
    invoke-virtual {v4}, Lcom/taobao/accs/data/Message;->getNetPermanceMonitor()Lcom/taobao/accs/ut/monitor/NetPerformanceMonitor;

    move-result-object v8

    if-eqz v8, :cond_c

    .line 787
    invoke-virtual {v4}, Lcom/taobao/accs/data/Message;->getNetPermanceMonitor()Lcom/taobao/accs/ut/monitor/NetPerformanceMonitor;

    move-result-object v8

    invoke-virtual {v8}, Lcom/taobao/accs/ut/monitor/NetPerformanceMonitor;->onSendData()V

    .line 789
    :cond_c
    iget-object v8, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-virtual {v4}, Lcom/taobao/accs/data/Message;->getDataId()Ljava/lang/String;

    move-result-object v9

    iget-object v10, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    iget-object v10, v10, Lcom/taobao/accs/net/v;->i:Lcom/taobao/accs/AccsClientConfig;

    invoke-virtual {v10}, Lcom/taobao/accs/AccsClientConfig;->isQuickReconnect()Z

    move-result v10

    iget v11, v4, Lcom/taobao/accs/data/Message;->timeout:I

    int-to-long v11, v11

    invoke-virtual {v8, v9, v10, v11, v12}, Lcom/taobao/accs/net/v;->a(Ljava/lang/String;ZJ)V

    .line 791
    iget-object v8, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    iget-object v8, v8, Lcom/taobao/accs/net/v;->e:Lcom/taobao/accs/data/d;

    new-instance v15, Lcom/taobao/accs/ut/monitor/TrafficsMonitor$a;

    iget-object v10, v4, Lcom/taobao/accs/data/Message;->serviceId:Ljava/lang/String;

    invoke-static {}, Lanet/channel/GlobalAppRuntimeInfo;->isAppBackground()Z

    move-result v11

    iget-object v9, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-virtual {v9}, Lcom/taobao/accs/net/v;->p()Ljava/lang/String;

    move-result-object v12

    array-length v0, v0

    int-to-long v13, v0

    move-object v9, v15

    invoke-direct/range {v9 .. v14}, Lcom/taobao/accs/ut/monitor/TrafficsMonitor$a;-><init>(Ljava/lang/String;ZLjava/lang/String;J)V

    invoke-virtual {v8, v15}, Lcom/taobao/accs/data/d;->a(Lcom/taobao/accs/ut/monitor/TrafficsMonitor$a;)V

    goto :goto_6

    :cond_d
    const/4 v8, 0x0

    goto :goto_7

    .line 798
    :cond_e
    invoke-direct {v1, v2}, Lcom/taobao/accs/net/v$a;->a(Z)V

    .line 800
    iget-object v8, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    const-string v9, "skip msg"

    new-array v10, v13, [Ljava/lang/Object;

    const-string v11, "type"

    aput-object v11, v10, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v10, v7

    invoke-static {v8, v9, v10}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    :cond_f
    :goto_6
    const/4 v8, 0x1

    .line 802
    :goto_7
    :try_start_8
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->i(Lcom/taobao/accs/net/v;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    if-nez v8, :cond_14

    .line 813
    :try_start_9
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-virtual {v0}, Lcom/taobao/accs/net/v;->o()V

    .line 814
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->c(Lcom/taobao/accs/net/v;)Lcom/taobao/accs/ut/monitor/SessionMonitor;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 815
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->c(Lcom/taobao/accs/net/v;)Lcom/taobao/accs/ut/monitor/SessionMonitor;

    move-result-object v0

    const-string v8, "send fail"

    invoke-virtual {v0, v8}, Lcom/taobao/accs/ut/monitor/SessionMonitor;->setCloseReason(Ljava/lang/String;)V

    .line 817
    :cond_10
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v8

    monitor-enter v8
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 818
    :try_start_a
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    sub-int/2addr v0, v7

    :goto_8
    if-ltz v0, :cond_13

    .line 819
    iget-object v7, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v7}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/taobao/accs/data/Message;

    if-eqz v7, :cond_12

    .line 820
    iget-object v9, v7, Lcom/taobao/accs/data/Message;->command:Ljava/lang/Integer;

    if-eqz v9, :cond_12

    iget-object v9, v7, Lcom/taobao/accs/data/Message;->command:Ljava/lang/Integer;

    .line 821
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-eq v9, v5, :cond_11

    iget-object v9, v7, Lcom/taobao/accs/data/Message;->command:Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-ne v9, v3, :cond_12

    .line 822
    :cond_11
    iget-object v9, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    iget-object v9, v9, Lcom/taobao/accs/net/v;->e:Lcom/taobao/accs/data/d;

    invoke-virtual {v9, v7, v6}, Lcom/taobao/accs/data/d;->a(Lcom/taobao/accs/data/Message;I)V

    .line 823
    iget-object v7, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v7}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/util/LinkedList;->remove(I)Ljava/lang/Object;

    :cond_12
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    .line 826
    :cond_13
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    const-string v3, "network disconnected, wait"

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v0, v3, v5}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 827
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V

    .line 828
    monitor-exit v8

    goto/16 :goto_d

    :catchall_2
    move-exception v0

    monitor-exit v8
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    :try_start_b
    throw v0

    .line 830
    :cond_14
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    const-string v3, "send succ, remove it"

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v0, v3, v5}, Lcom/taobao/accs/utl/ALog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 831
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v3

    monitor-enter v3
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 832
    :try_start_c
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    .line 833
    monitor-exit v3

    goto/16 :goto_d

    :catchall_3
    move-exception v0

    monitor-exit v3
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    :try_start_d
    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    :catchall_4
    move-exception v0

    .line 836
    iget-object v3, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    new-array v5, v2, [Ljava/lang/Object;

    const-string v6, " run finally error"

    invoke-static {v3, v6, v0, v5}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)V

    goto/16 :goto_d

    :catchall_5
    move-exception v0

    goto :goto_9

    :catchall_6
    move-exception v0

    const/4 v8, 0x1

    :goto_9
    :try_start_e
    const-string v9, "accs"

    const-string v10, "send_fail"

    .line 806
    iget-object v11, v4, Lcom/taobao/accs/data/Message;->serviceId:Ljava/lang/String;

    const-string v12, "1"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v14, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    iget v14, v14, Lcom/taobao/accs/net/v;->c:I

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v9, v10, v11, v12, v13}, Lcom/taobao/accs/utl/k;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 807
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 808
    iget-object v9, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    const-string v10, "service connection run"

    new-array v11, v2, [Ljava/lang/Object;

    invoke-static {v9, v10, v0, v11}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_a

    if-nez v8, :cond_19

    .line 813
    :try_start_f
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-virtual {v0}, Lcom/taobao/accs/net/v;->o()V

    .line 814
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->c(Lcom/taobao/accs/net/v;)Lcom/taobao/accs/ut/monitor/SessionMonitor;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 815
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->c(Lcom/taobao/accs/net/v;)Lcom/taobao/accs/ut/monitor/SessionMonitor;

    move-result-object v0

    const-string v8, "send fail"

    invoke-virtual {v0, v8}, Lcom/taobao/accs/ut/monitor/SessionMonitor;->setCloseReason(Ljava/lang/String;)V

    .line 817
    :cond_15
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v8

    monitor-enter v8
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    .line 818
    :try_start_10
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    sub-int/2addr v0, v7

    :goto_a
    if-ltz v0, :cond_18

    .line 819
    iget-object v7, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v7}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/taobao/accs/data/Message;

    if-eqz v7, :cond_17

    .line 820
    iget-object v9, v7, Lcom/taobao/accs/data/Message;->command:Ljava/lang/Integer;

    if-eqz v9, :cond_17

    iget-object v9, v7, Lcom/taobao/accs/data/Message;->command:Ljava/lang/Integer;

    .line 821
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-eq v9, v5, :cond_16

    iget-object v9, v7, Lcom/taobao/accs/data/Message;->command:Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-ne v9, v3, :cond_17

    .line 822
    :cond_16
    iget-object v9, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    iget-object v9, v9, Lcom/taobao/accs/net/v;->e:Lcom/taobao/accs/data/d;

    invoke-virtual {v9, v7, v6}, Lcom/taobao/accs/data/d;->a(Lcom/taobao/accs/data/Message;I)V

    .line 823
    iget-object v7, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v7}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/util/LinkedList;->remove(I)Ljava/lang/Object;

    :cond_17
    add-int/lit8 v0, v0, -0x1

    goto :goto_a

    .line 826
    :cond_18
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    const-string v3, "network disconnected, wait"

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v0, v3, v5}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 827
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V

    .line 828
    monitor-exit v8

    goto/16 :goto_d

    :catchall_7
    move-exception v0

    monitor-exit v8
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    :try_start_11
    throw v0

    .line 830
    :cond_19
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    const-string v3, "send succ, remove it"

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v0, v3, v5}, Lcom/taobao/accs/utl/ALog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 831
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v3

    monitor-enter v3
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_9

    .line 832
    :try_start_12
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    .line 833
    monitor-exit v3

    goto/16 :goto_d

    :catchall_8
    move-exception v0

    monitor-exit v3
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    :try_start_13
    throw v0
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_9

    :catchall_9
    move-exception v0

    .line 836
    iget-object v3, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    new-array v5, v2, [Ljava/lang/Object;

    const-string v6, " run finally error"

    invoke-static {v3, v6, v0, v5}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)V

    goto/16 :goto_d

    :catchall_a
    move-exception v0

    move-object v9, v0

    if-nez v8, :cond_1e

    .line 813
    :try_start_14
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-virtual {v0}, Lcom/taobao/accs/net/v;->o()V

    .line 814
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->c(Lcom/taobao/accs/net/v;)Lcom/taobao/accs/ut/monitor/SessionMonitor;

    move-result-object v0

    if-eqz v0, :cond_1a

    .line 815
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->c(Lcom/taobao/accs/net/v;)Lcom/taobao/accs/ut/monitor/SessionMonitor;

    move-result-object v0

    const-string v4, "send fail"

    invoke-virtual {v0, v4}, Lcom/taobao/accs/ut/monitor/SessionMonitor;->setCloseReason(Ljava/lang/String;)V

    .line 817
    :cond_1a
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v4

    monitor-enter v4
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_d

    .line 818
    :try_start_15
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    sub-int/2addr v0, v7

    :goto_b
    if-ltz v0, :cond_1d

    .line 819
    iget-object v7, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v7}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/taobao/accs/data/Message;

    if-eqz v7, :cond_1c

    .line 820
    iget-object v8, v7, Lcom/taobao/accs/data/Message;->command:Ljava/lang/Integer;

    if-eqz v8, :cond_1c

    iget-object v8, v7, Lcom/taobao/accs/data/Message;->command:Ljava/lang/Integer;

    .line 821
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-eq v8, v5, :cond_1b

    iget-object v8, v7, Lcom/taobao/accs/data/Message;->command:Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-ne v8, v3, :cond_1c

    .line 822
    :cond_1b
    iget-object v8, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    iget-object v8, v8, Lcom/taobao/accs/net/v;->e:Lcom/taobao/accs/data/d;

    invoke-virtual {v8, v7, v6}, Lcom/taobao/accs/data/d;->a(Lcom/taobao/accs/data/Message;I)V

    .line 823
    iget-object v7, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v7}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/util/LinkedList;->remove(I)Ljava/lang/Object;

    :cond_1c
    add-int/lit8 v0, v0, -0x1

    goto :goto_b

    .line 826
    :cond_1d
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    const-string v3, "network disconnected, wait"

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v0, v3, v5}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 827
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V

    .line 828
    monitor-exit v4

    goto :goto_c

    :catchall_b
    move-exception v0

    monitor-exit v4
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_b

    :try_start_16
    throw v0

    .line 830
    :cond_1e
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    const-string v3, "send succ, remove it"

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v0, v3, v5}, Lcom/taobao/accs/utl/ALog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 831
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v3

    monitor-enter v3
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_d

    .line 832
    :try_start_17
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;)Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    .line 833
    monitor-exit v3

    goto :goto_c

    :catchall_c
    move-exception v0

    monitor-exit v3
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_c

    :try_start_18
    throw v0
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_d

    :catchall_d
    move-exception v0

    .line 836
    iget-object v3, v1, Lcom/taobao/accs/net/v$a;->d:Ljava/lang/String;

    new-array v2, v2, [Ljava/lang/Object;

    const-string v4, " run finally error"

    invoke-static {v3, v4, v0, v2}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 839
    :goto_c
    throw v9

    :cond_1f
    :goto_d
    move-object v0, v4

    goto/16 :goto_0

    :catchall_e
    move-exception v0

    .line 731
    :try_start_19
    monitor-exit v3
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_e

    throw v0

    .line 842
    :cond_20
    :goto_e
    iget-object v0, v1, Lcom/taobao/accs/net/v$a;->c:Lcom/taobao/accs/net/v;

    invoke-virtual {v0}, Lcom/taobao/accs/net/v;->o()V

    return-void
.end method
