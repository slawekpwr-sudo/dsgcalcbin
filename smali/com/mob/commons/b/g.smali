.class public Lcom/mob/commons/b/g;
.super Lcom/mob/commons/b/f;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mob/commons/b/g$a;
    }
.end annotation


# instance fields
.field private c:Lcom/mob/commons/b/g$a;

.field private d:Lcom/mob/commons/b/g$a;

.field private e:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 21
    invoke-direct {p0, p1}, Lcom/mob/commons/b/f;-><init>(Landroid/content/Context;)V

    .line 16
    new-instance p1, Lcom/mob/commons/b/g$a;

    const-string v0, "004_dc(c!chcb"

    invoke-static {v0}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/mob/commons/b/g$a;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/mob/commons/b/g;->c:Lcom/mob/commons/b/g$a;

    .line 17
    new-instance p1, Lcom/mob/commons/b/g$a;

    const-string v0, "009LegcfWiiUdcciIheLcb"

    invoke-static {v0}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/mob/commons/b/g$a;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/mob/commons/b/g;->d:Lcom/mob/commons/b/g$a;

    return-void
.end method

.method static synthetic a(Lcom/mob/commons/b/g;)Lcom/mob/commons/b/g$a;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/mob/commons/b/g;->c:Lcom/mob/commons/b/g$a;

    return-object p0
.end method

.method private a(Landroid/content/Context;Lcom/mob/commons/b/g$a;Z)Ljava/lang/String;
    .locals 9

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return-object v0

    :cond_0
    if-nez p3, :cond_1

    .line 39
    invoke-virtual {p2}, Lcom/mob/commons/b/g$a;->b()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 40
    invoke-static {p2}, Lcom/mob/commons/b/g$a;->a(Lcom/mob/commons/b/g$a;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const-string v1, "036b*dcZdhedhjkkbMdcceecceQe4chfccfecde,f(cjce3eZecdc3ied5chcbegcbck!k"

    .line 42
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 45
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 p1, 0x1

    new-array v6, p1, [Ljava/lang/String;

    invoke-static {p2}, Lcom/mob/commons/b/g$a;->b(Lcom/mob/commons/b/g$a;)Ljava/lang/String;

    move-result-object v1

    const/4 v8, 0x0

    aput-object v1, v6, v8

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v1, :cond_6

    .line 47
    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    const-string v2, "005^cc+cf$cf9e"

    .line 49
    invoke-static {v2}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_2

    .line 51
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 52
    invoke-virtual {p2, v2}, Lcom/mob/commons/b/g$a;->a(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v2, v0

    :goto_0
    if-nez p3, :cond_4

    const-string p3, "007eIdbEiIchci-e8cb"

    .line 55
    invoke-static {p3}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-interface {v1, p3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p3

    if-ltz p3, :cond_3

    .line 57
    invoke-interface {v1, p3}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v3

    invoke-virtual {p2, v3, v4}, Lcom/mob/commons/b/g$a;->a(J)V

    :cond_3
    const-string p2, "004b;dccbZe"

    .line 59
    invoke-static {p2}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p2

    if-ltz p2, :cond_4

    .line 61
    invoke-interface {v1, p2}, Landroid/database/Cursor;->getInt(I)I

    move-result p2

    const/16 p3, 0x3e8

    if-eq p2, p3, :cond_4

    .line 63
    invoke-direct {p0}, Lcom/mob/commons/b/g;->f()V

    .line 64
    invoke-direct {p0, v8}, Lcom/mob/commons/b/g;->a(Z)Z

    move-result p2

    if-nez p2, :cond_4

    .line 65
    invoke-direct {p0, p1}, Lcom/mob/commons/b/g;->a(Z)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_4
    if-eqz v1, :cond_5

    .line 84
    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    :cond_5
    return-object v2

    :catchall_1
    move-exception p1

    goto :goto_2

    :cond_6
    if-eqz p3, :cond_7

    :try_start_3
    const-string p3, "1"

    .line 73
    invoke-virtual {p2, p3}, Lcom/mob/commons/b/g$a;->a(Ljava/lang/String;)V

    .line 75
    :cond_7
    invoke-direct {p0, v8}, Lcom/mob/commons/b/g;->a(Z)Z

    move-result p2

    if-eqz p2, :cond_8

    .line 76
    invoke-direct {p0, p1}, Lcom/mob/commons/b/g;->a(Z)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :cond_8
    if-eqz v1, :cond_9

    .line 84
    :goto_1
    :try_start_4
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_3

    :catchall_2
    move-exception p1

    move-object v1, v0

    .line 80
    :goto_2
    :try_start_5
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    if-eqz v1, :cond_9

    goto :goto_1

    :catchall_3
    :cond_9
    :goto_3
    return-object v0

    :catchall_4
    move-exception p1

    if-eqz v1, :cond_a

    .line 84
    :try_start_6
    invoke-interface {v1}, Landroid/database/Cursor;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 87
    :catchall_5
    :cond_a
    throw p1
.end method

.method private a(Z)Z
    .locals 3

    const-string v0, "0"

    if-nez p1, :cond_0

    .line 131
    iget-object p1, p0, Lcom/mob/commons/b/g;->d:Lcom/mob/commons/b/g$a;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/mob/commons/b/g$a;->a()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 132
    iget-object p1, p0, Lcom/mob/commons/b/g;->d:Lcom/mob/commons/b/g$a;

    invoke-virtual {p1}, Lcom/mob/commons/b/g$a;->a()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 134
    :cond_0
    iget-object p1, p0, Lcom/mob/commons/b/g;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/mob/commons/b/g;->d:Lcom/mob/commons/b/g$a;

    const/4 v2, 0x1

    invoke-direct {p0, p1, v1, v2}, Lcom/mob/commons/b/g;->a(Landroid/content/Context;Lcom/mob/commons/b/g$a;Z)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 135
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    return v2
.end method

.method private f()V
    .locals 7

    .line 93
    :try_start_0
    iget-object v0, p0, Lcom/mob/commons/b/g;->e:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_1

    .line 94
    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    const-string v0, "044b3dcceecceZe>chfccfecde]fMcjce!e)ecdcKied$chcbecdkfgdjdhfbdgcgfbfhfddgcgdhejcgfgeidkdggjfd"

    .line 95
    invoke-static {v0}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 96
    new-instance v0, Lcom/mob/commons/b/g$1;

    invoke-direct {v0, p0}, Lcom/mob/commons/b/g$1;-><init>(Lcom/mob/commons/b/g;)V

    iput-object v0, p0, Lcom/mob/commons/b/g;->e:Landroid/content/BroadcastReceiver;

    .line 120
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_0

    .line 121
    iget-object v0, p0, Lcom/mob/commons/b/g;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/mob/commons/b/g;->e:Landroid/content/BroadcastReceiver;

    const-string v2, "048b dcceecceUe!chfccfecdeIfJcjceTe@ecdc4iedZchcbecSie-cicechegegchdcSd^ecfbfhfddgcgdhejcgfgeidkdggjfd"

    invoke-static {v2}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v3, v2, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    goto :goto_0

    .line 123
    :cond_0
    iget-object v1, p0, Lcom/mob/commons/b/g;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/mob/commons/b/g;->e:Landroid/content/BroadcastReceiver;

    const-string v0, "048bCdcceecce\'eVchfccfecdeOf%cjceVeZecdc,iedGchcbec^ieKcicechegegchdcYd\'ecfbfhfddgcgdhejcgfgeidkdggjfd"

    invoke-static {v0}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x4

    invoke-virtual/range {v1 .. v6}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public declared-synchronized d()Ljava/lang/String;
    .locals 3

    monitor-enter p0

    .line 27
    :try_start_0
    iget-object v0, p0, Lcom/mob/commons/b/g;->a:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 28
    monitor-exit p0

    return-object v0

    .line 30
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/mob/commons/b/g;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/mob/commons/b/g;->c:Lcom/mob/commons/b/g$a;

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/mob/commons/b/g;->a(Landroid/content/Context;Lcom/mob/commons/b/g$a;Z)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
