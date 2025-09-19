.class Lcom/taobao/accs/init/e;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljava/util/HashMap;

.field final synthetic b:Lcom/taobao/accs/init/Launcher_Login;


# direct methods
.method constructor <init>(Lcom/taobao/accs/init/Launcher_Login;Ljava/util/HashMap;)V
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/taobao/accs/init/e;->b:Lcom/taobao/accs/init/Launcher_Login;

    iput-object p2, p0, Lcom/taobao/accs/init/e;->a:Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const-string v0, "Launcher_Login"

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    .line 28
    :try_start_0
    iget-object v4, p0, Lcom/taobao/accs/init/e;->a:Ljava/util/HashMap;

    const-string v5, "envIndex"

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 29
    iget-object v5, p0, Lcom/taobao/accs/init/e;->a:Ljava/util/HashMap;

    const-string v6, "onlineAppKey"

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-ne v4, v2, :cond_0

    .line 31
    :try_start_1
    iget-object v1, p0, Lcom/taobao/accs/init/e;->a:Ljava/util/HashMap;

    const-string v4, "preAppKey"

    invoke-virtual {v1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_3

    :catchall_0
    move-exception v1

    move-object v4, v1

    move-object v1, v5

    goto :goto_2

    :cond_0
    const/4 v1, 0x2

    if-ne v4, v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    const/4 v6, 0x3

    if-ne v4, v6, :cond_2

    const/4 v4, 0x1

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    or-int/2addr v1, v4

    if-eqz v1, :cond_3

    .line 33
    iget-object v1, p0, Lcom/taobao/accs/init/e;->a:Ljava/util/HashMap;

    const-string v4, "dailyAppkey"

    invoke-virtual {v1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :cond_3
    move-object v1, v5

    goto :goto_3

    :catchall_1
    move-exception v4

    :goto_2
    :try_start_2
    const-string v5, "login get param error"

    new-array v6, v3, [Ljava/lang/Object;

    .line 36
    invoke-static {v0, v5, v4, v6}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 39
    :goto_3
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "login get appkey null"

    new-array v4, v3, [Ljava/lang/Object;

    .line 40
    invoke-static {v0, v1, v4}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 45
    :cond_4
    sput-boolean v2, Lcom/taobao/accs/init/Launcher_InitAccs;->mForceBindUser:Z

    .line 46
    iget-object v1, p0, Lcom/taobao/accs/init/e;->a:Ljava/util/HashMap;

    const-string/jumbo v2, "userId"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    sput-object v1, Lcom/taobao/accs/init/Launcher_InitAccs;->mUserId:Ljava/lang/String;

    .line 47
    iget-object v1, p0, Lcom/taobao/accs/init/e;->a:Ljava/util/HashMap;

    const-string v2, "sid"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    sput-object v1, Lcom/taobao/accs/init/Launcher_InitAccs;->mSid:Ljava/lang/String;

    .line 48
    invoke-static {}, Lcom/taobao/accs/ACCSClient;->getAccsClient()Lcom/taobao/accs/ACCSClient;

    move-result-object v1

    iget-object v2, p0, Lcom/taobao/accs/init/e;->a:Ljava/util/HashMap;

    const-string v4, "ttid"

    invoke-virtual {v2, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    sget-object v4, Lcom/taobao/accs/init/Launcher_InitAccs;->mAppReceiver:Lcom/taobao/accs/IAppReceiver;

    invoke-virtual {v1, v2, v4}, Lcom/taobao/accs/ACCSClient;->bindApp(Ljava/lang/String;Lcom/taobao/accs/IAppReceiver;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_4

    :catchall_2
    move-exception v1

    new-array v2, v3, [Ljava/lang/Object;

    const-string v3, "login"

    .line 50
    invoke-static {v0, v3, v1, v2}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :goto_4
    return-void
.end method
