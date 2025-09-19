.class final Lcom/taobao/accs/utl/i;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/taobao/accs/base/AccsDataListener;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Z

.field final synthetic d:Z

.field final synthetic e:I

.field final synthetic f:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/taobao/accs/base/AccsDataListener;Ljava/lang/String;ZZILjava/lang/String;)V
    .locals 0

    .line 198
    iput-object p1, p0, Lcom/taobao/accs/utl/i;->a:Lcom/taobao/accs/base/AccsDataListener;

    iput-object p2, p0, Lcom/taobao/accs/utl/i;->b:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/taobao/accs/utl/i;->c:Z

    iput-boolean p4, p0, Lcom/taobao/accs/utl/i;->d:Z

    iput p5, p0, Lcom/taobao/accs/utl/i;->e:I

    iput-object p6, p0, Lcom/taobao/accs/utl/i;->f:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 201
    iget-object v0, p0, Lcom/taobao/accs/utl/i;->a:Lcom/taobao/accs/base/AccsDataListener;

    new-instance v7, Lcom/taobao/accs/base/TaoBaseService$ConnectInfo;

    iget-object v2, p0, Lcom/taobao/accs/utl/i;->b:Ljava/lang/String;

    iget-boolean v3, p0, Lcom/taobao/accs/utl/i;->c:Z

    iget-boolean v4, p0, Lcom/taobao/accs/utl/i;->d:Z

    iget v5, p0, Lcom/taobao/accs/utl/i;->e:I

    iget-object v6, p0, Lcom/taobao/accs/utl/i;->f:Ljava/lang/String;

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lcom/taobao/accs/base/TaoBaseService$ConnectInfo;-><init>(Ljava/lang/String;ZZILjava/lang/String;)V

    invoke-interface {v0, v7}, Lcom/taobao/accs/base/AccsDataListener;->onDisconnected(Lcom/taobao/accs/base/TaoBaseService$ConnectInfo;)V

    return-void
.end method
