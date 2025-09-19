.class Lcom/taobao/accs/init/c;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/taobao/accs/init/Launcher_InitAccs;


# direct methods
.method constructor <init>(Lcom/taobao/accs/init/Launcher_InitAccs;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/taobao/accs/init/c;->a:Lcom/taobao/accs/init/Launcher_InitAccs;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 107
    :try_start_0
    invoke-static {}, Lcom/taobao/accs/ACCSClient;->getAccsClient()Lcom/taobao/accs/ACCSClient;

    move-result-object v0

    new-instance v1, Lcom/taobao/accs/init/Launcher_InitAccs$a;

    invoke-direct {v1}, Lcom/taobao/accs/init/Launcher_InitAccs$a;-><init>()V

    invoke-virtual {v0, v1}, Lcom/taobao/accs/ACCSClient;->setLoginInfo(Lcom/taobao/accs/ILoginInfo;)V

    .line 108
    invoke-static {}, Lcom/taobao/accs/ACCSClient;->getAccsClient()Lcom/taobao/accs/ACCSClient;

    move-result-object v0

    sget-object v1, Lcom/taobao/accs/init/Launcher_InitAccs;->mTtid:Ljava/lang/String;

    sget-object v2, Lcom/taobao/accs/init/Launcher_InitAccs;->mAppReceiver:Lcom/taobao/accs/IAppReceiver;

    invoke-virtual {v0, v1, v2}, Lcom/taobao/accs/ACCSClient;->bindApp(Ljava/lang/String;Lcom/taobao/accs/IAppReceiver;)V

    .line 109
    invoke-static {}, Lcom/taobao/accs/utl/l;->a()Lcom/taobao/accs/utl/l;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/accs/utl/l;->b()V
    :try_end_0
    .catch Lcom/taobao/accs/AccsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "Launcher_InitAccs"

    const-string v3, "bindApp"

    .line 111
    invoke-static {v2, v3, v0, v1}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method
