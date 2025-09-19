.class Lcom/mob/tools/a/j$20;
.super Lcom/mob/tools/a/j$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/tools/a/j;->be()Ljava/util/ArrayList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mob/tools/a/j$a<",
        "Ljava/util/ArrayList<",
        "Ljava/util/HashMap<",
        "Ljava/lang/String;",
        "Ljava/lang/Object;",
        ">;>;>;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/tools/a/j;


# direct methods
.method constructor <init>(Lcom/mob/tools/a/j;Ljava/util/ArrayList;J)V
    .locals 0

    .line 1378
    iput-object p1, p0, Lcom/mob/tools/a/j$20;->a:Lcom/mob/tools/a/j;

    invoke-direct {p0, p2, p3, p4}, Lcom/mob/tools/a/j$a;-><init>(Ljava/lang/Object;J)V

    return-void
.end method


# virtual methods
.method protected a()Ljava/util/ArrayList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1382
    iget-object v0, p0, Lcom/mob/tools/a/j$20;->a:Lcom/mob/tools/a/j;

    const-string v1, "android.permission.CHANGE_WIFI_STATE"

    invoke-virtual {v0, v1}, Lcom/mob/tools/a/j;->h(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mob/tools/a/j$20;->a:Lcom/mob/tools/a/j;

    const-string v2, "android.permission.ACCESS_WIFI_STATE"

    .line 1383
    invoke-virtual {v0, v2}, Lcom/mob/tools/a/j;->h(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1384
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    .line 1385
    iget-object v2, p0, Lcom/mob/tools/a/j$20;->a:Lcom/mob/tools/a/j;

    invoke-virtual {v2, v0}, Lcom/mob/tools/a/j;->a(Ljava/util/concurrent/BlockingQueue;)V

    .line 1386
    iget-object v2, p0, Lcom/mob/tools/a/j$20;->a:Lcom/mob/tools/a/j;

    invoke-virtual {v2}, Lcom/mob/tools/a/j;->P()Z

    const-wide/16 v2, 0x4e20

    .line 1389
    :try_start_0
    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, v2, v3, v4}, Ljava/util/concurrent/BlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 1391
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_0

    .line 1393
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1394
    iget-object v0, p0, Lcom/mob/tools/a/j$20;->a:Lcom/mob/tools/a/j;

    invoke-virtual {v0}, Lcom/mob/tools/a/j;->O()Ljava/util/ArrayList;

    move-result-object v1

    :cond_0
    return-object v1
.end method

.method protected synthetic b()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1378
    invoke-virtual {p0}, Lcom/mob/tools/a/j$20;->a()Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method
