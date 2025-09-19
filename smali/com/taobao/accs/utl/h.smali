.class final Lcom/taobao/accs/utl/h;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/taobao/accs/base/AccsDataListener;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Z

.field final synthetic d:Z


# direct methods
.method constructor <init>(Lcom/taobao/accs/base/AccsDataListener;Ljava/lang/String;ZZ)V
    .locals 0

    .line 191
    iput-object p1, p0, Lcom/taobao/accs/utl/h;->a:Lcom/taobao/accs/base/AccsDataListener;

    iput-object p2, p0, Lcom/taobao/accs/utl/h;->b:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/taobao/accs/utl/h;->c:Z

    iput-boolean p4, p0, Lcom/taobao/accs/utl/h;->d:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 194
    iget-object v0, p0, Lcom/taobao/accs/utl/h;->a:Lcom/taobao/accs/base/AccsDataListener;

    new-instance v1, Lcom/taobao/accs/base/TaoBaseService$ConnectInfo;

    iget-object v2, p0, Lcom/taobao/accs/utl/h;->b:Ljava/lang/String;

    iget-boolean v3, p0, Lcom/taobao/accs/utl/h;->c:Z

    iget-boolean v4, p0, Lcom/taobao/accs/utl/h;->d:Z

    invoke-direct {v1, v2, v3, v4}, Lcom/taobao/accs/base/TaoBaseService$ConnectInfo;-><init>(Ljava/lang/String;ZZ)V

    invoke-interface {v0, v1}, Lcom/taobao/accs/base/AccsDataListener;->onConnected(Lcom/taobao/accs/base/TaoBaseService$ConnectInfo;)V

    return-void
.end method
