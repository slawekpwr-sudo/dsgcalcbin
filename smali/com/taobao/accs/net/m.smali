.class Lcom/taobao/accs/net/m;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/taobao/accs/base/TaoBaseService$ConnectInfo;

.field final synthetic b:Lcom/taobao/accs/base/AccsConnectStateListener;

.field final synthetic c:Lcom/taobao/accs/net/l;


# direct methods
.method constructor <init>(Lcom/taobao/accs/net/l;Lcom/taobao/accs/base/TaoBaseService$ConnectInfo;Lcom/taobao/accs/base/AccsConnectStateListener;)V
    .locals 0

    .line 120
    iput-object p1, p0, Lcom/taobao/accs/net/m;->c:Lcom/taobao/accs/net/l;

    iput-object p2, p0, Lcom/taobao/accs/net/m;->a:Lcom/taobao/accs/base/TaoBaseService$ConnectInfo;

    iput-object p3, p0, Lcom/taobao/accs/net/m;->b:Lcom/taobao/accs/base/AccsConnectStateListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 123
    iget-object v0, p0, Lcom/taobao/accs/net/m;->a:Lcom/taobao/accs/base/TaoBaseService$ConnectInfo;

    iget-boolean v0, v0, Lcom/taobao/accs/base/TaoBaseService$ConnectInfo;->connected:Z

    if-eqz v0, :cond_0

    .line 124
    iget-object v0, p0, Lcom/taobao/accs/net/m;->b:Lcom/taobao/accs/base/AccsConnectStateListener;

    iget-object v1, p0, Lcom/taobao/accs/net/m;->a:Lcom/taobao/accs/base/TaoBaseService$ConnectInfo;

    invoke-interface {v0, v1}, Lcom/taobao/accs/base/AccsConnectStateListener;->onConnected(Lcom/taobao/accs/base/TaoBaseService$ConnectInfo;)V

    goto :goto_0

    .line 126
    :cond_0
    iget-object v0, p0, Lcom/taobao/accs/net/m;->b:Lcom/taobao/accs/base/AccsConnectStateListener;

    iget-object v1, p0, Lcom/taobao/accs/net/m;->a:Lcom/taobao/accs/base/TaoBaseService$ConnectInfo;

    invoke-interface {v0, v1}, Lcom/taobao/accs/base/AccsConnectStateListener;->onDisconnected(Lcom/taobao/accs/base/TaoBaseService$ConnectInfo;)V

    :goto_0
    return-void
.end method
