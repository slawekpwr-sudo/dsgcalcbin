.class Lcom/taobao/accs/net/p;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/taobao/accs/net/j;


# direct methods
.method constructor <init>(Lcom/taobao/accs/net/j;)V
    .locals 0

    .line 331
    iput-object p1, p0, Lcom/taobao/accs/net/p;->a:Lcom/taobao/accs/net/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 334
    iget-object v0, p0, Lcom/taobao/accs/net/p;->a:Lcom/taobao/accs/net/j;

    iget-boolean v0, v0, Lcom/taobao/accs/net/j;->g:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 336
    :try_start_0
    iget-object v1, p0, Lcom/taobao/accs/net/p;->a:Lcom/taobao/accs/net/j;

    iget-object v1, v1, Lcom/taobao/accs/net/j;->i:Lcom/taobao/accs/AccsClientConfig;

    invoke-virtual {v1}, Lcom/taobao/accs/AccsClientConfig;->getAppKey()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lanet/channel/SessionCenter;->getInstance(Ljava/lang/String;)Lanet/channel/SessionCenter;

    move-result-object v1

    iget-object v2, p0, Lcom/taobao/accs/net/p;->a:Lcom/taobao/accs/net/j;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/taobao/accs/net/j;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lanet/channel/entity/ConnType$TypeLevel;->SPDY:Lanet/channel/entity/ConnType$TypeLevel;

    const-wide/16 v4, 0x0

    invoke-virtual {v1, v2, v3, v4, v5}, Lanet/channel/SessionCenter;->get(Ljava/lang/String;Lanet/channel/entity/ConnType$TypeLevel;J)Lanet/channel/Session;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 338
    iget-object v2, p0, Lcom/taobao/accs/net/p;->a:Lcom/taobao/accs/net/j;

    invoke-virtual {v2}, Lcom/taobao/accs/net/j;->d()Ljava/lang/String;

    move-result-object v2

    const-string v3, "try session ping"

    new-array v4, v0, [Ljava/lang/Object;

    invoke-static {v2, v3, v4}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 339
    iget-object v2, p0, Lcom/taobao/accs/net/p;->a:Lcom/taobao/accs/net/j;

    iget-object v2, v2, Lcom/taobao/accs/net/j;->i:Lcom/taobao/accs/AccsClientConfig;

    invoke-virtual {v2}, Lcom/taobao/accs/AccsClientConfig;->getPingTimeout()I

    move-result v2

    const/4 v3, 0x1

    if-lez v2, :cond_0

    .line 341
    invoke-virtual {v1, v3, v2}, Lanet/channel/Session;->ping(ZI)V

    goto :goto_0

    .line 343
    :cond_0
    invoke-virtual {v1, v3}, Lanet/channel/Session;->ping(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 348
    iget-object v2, p0, Lcom/taobao/accs/net/p;->a:Lcom/taobao/accs/net/j;

    invoke-virtual {v2}, Lcom/taobao/accs/net/j;->d()Ljava/lang/String;

    move-result-object v2

    new-array v0, v0, [Ljava/lang/Object;

    const-string v3, "ping error"

    invoke-static {v2, v3, v1, v0}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method
