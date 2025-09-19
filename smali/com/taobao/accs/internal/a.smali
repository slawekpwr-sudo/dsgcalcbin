.class Lcom/taobao/accs/internal/a;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Lcom/taobao/accs/utl/l$b;


# instance fields
.field final synthetic a:Lcom/taobao/accs/internal/ACCSManagerImpl;


# direct methods
.method constructor <init>(Lcom/taobao/accs/internal/ACCSManagerImpl;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/taobao/accs/internal/a;->a:Lcom/taobao/accs/internal/ACCSManagerImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 4

    const/4 v0, 0x0

    .line 65
    :try_start_0
    invoke-static {}, Lcom/taobao/accs/internal/ACCSManagerImpl;->d()Ljava/lang/String;

    move-result-object v1

    const-string v2, "onForeState"

    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 66
    iget-object v1, p0, Lcom/taobao/accs/internal/a;->a:Lcom/taobao/accs/internal/ACCSManagerImpl;

    invoke-static {v1}, Lcom/taobao/accs/internal/ACCSManagerImpl;->a(Lcom/taobao/accs/internal/ACCSManagerImpl;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/taobao/accs/AccsClientConfig;->getConfigByTag(Ljava/lang/String;)Lcom/taobao/accs/AccsClientConfig;

    move-result-object v1

    .line 67
    invoke-virtual {v1}, Lcom/taobao/accs/AccsClientConfig;->isForePingEnable()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 68
    iget-object v1, p0, Lcom/taobao/accs/internal/a;->a:Lcom/taobao/accs/internal/ACCSManagerImpl;

    iget-object v2, p0, Lcom/taobao/accs/internal/a;->a:Lcom/taobao/accs/internal/ACCSManagerImpl;

    invoke-static {v2}, Lcom/taobao/accs/internal/ACCSManagerImpl;->b(Lcom/taobao/accs/internal/ACCSManagerImpl;)Lcom/taobao/accs/c;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/taobao/accs/internal/ACCSManagerImpl;->a(Lcom/taobao/accs/internal/ACCSManagerImpl;Lcom/taobao/accs/c;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 71
    invoke-static {}, Lcom/taobao/accs/internal/ACCSManagerImpl;->d()Ljava/lang/String;

    move-result-object v2

    new-array v0, v0, [Ljava/lang/Object;

    const-string v3, "onForeState error, Error:"

    invoke-static {v2, v3, v1, v0}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public b()V
    .locals 3

    .line 77
    invoke-static {}, Lcom/taobao/accs/internal/ACCSManagerImpl;->d()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "onBackState"

    invoke-static {v0, v2, v1}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
