.class Lcom/mob/commons/j$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/commons/j;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/commons/j;


# direct methods
.method constructor <init>(Lcom/mob/commons/j;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/mob/commons/j$1;->a:Lcom/mob/commons/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 7

    .line 86
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    const/4 v2, 0x1

    if-eq v0, v2, :cond_3

    const/4 v3, 0x2

    if-eq v0, v3, :cond_2

    const/4 v3, 0x3

    if-eq v0, v3, :cond_0

    goto :goto_1

    .line 101
    :cond_0
    :try_start_0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/mob/commons/i;

    if-eqz p1, :cond_5

    .line 104
    iget-object v0, p0, Lcom/mob/commons/j$1;->a:Lcom/mob/commons/j;

    invoke-static {v0}, Lcom/mob/commons/j;->b(Lcom/mob/commons/j;)Ljava/util/HashSet;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 105
    iget-object v0, p0, Lcom/mob/commons/j$1;->a:Lcom/mob/commons/j;

    invoke-static {v0}, Lcom/mob/commons/j;->c(Lcom/mob/commons/j;)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-lez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1, v0, v2, v5, v6}, Lcom/mob/commons/i;->a(ZZJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 108
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    goto :goto_1

    .line 97
    :cond_2
    iget-object v0, p0, Lcom/mob/commons/j$1;->a:Lcom/mob/commons/j;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-static {v0, v3, v4, v2}, Lcom/mob/commons/j;->a(Lcom/mob/commons/j;JZ)V

    goto :goto_1

    .line 94
    :cond_3
    iget-object p1, p0, Lcom/mob/commons/j$1;->a:Lcom/mob/commons/j;

    invoke-static {p1, v2}, Lcom/mob/commons/j;->a(Lcom/mob/commons/j;Z)V

    goto :goto_1

    .line 89
    :cond_4
    iget-object p1, p0, Lcom/mob/commons/j$1;->a:Lcom/mob/commons/j;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-static {p1, v2, v3}, Lcom/mob/commons/j;->a(Lcom/mob/commons/j;J)J

    .line 90
    iget-object p1, p0, Lcom/mob/commons/j$1;->a:Lcom/mob/commons/j;

    invoke-static {p1, v1}, Lcom/mob/commons/j;->a(Lcom/mob/commons/j;Z)V

    .line 91
    iget-object p1, p0, Lcom/mob/commons/j$1;->a:Lcom/mob/commons/j;

    invoke-static {p1}, Lcom/mob/commons/j;->a(Lcom/mob/commons/j;)V

    :cond_5
    :goto_1
    return v1
.end method
