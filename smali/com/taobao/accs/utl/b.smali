.class final Lcom/taobao/accs/utl/b;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/taobao/accs/base/AccsDataListener;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:I

.field final synthetic d:Landroid/content/Intent;


# direct methods
.method constructor <init>(Lcom/taobao/accs/base/AccsDataListener;Ljava/lang/String;ILandroid/content/Intent;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lcom/taobao/accs/utl/b;->a:Lcom/taobao/accs/base/AccsDataListener;

    iput-object p2, p0, Lcom/taobao/accs/utl/b;->b:Ljava/lang/String;

    iput p3, p0, Lcom/taobao/accs/utl/b;->c:I

    iput-object p4, p0, Lcom/taobao/accs/utl/b;->d:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 65
    iget-object v0, p0, Lcom/taobao/accs/utl/b;->a:Lcom/taobao/accs/base/AccsDataListener;

    iget-object v1, p0, Lcom/taobao/accs/utl/b;->b:Ljava/lang/String;

    iget v2, p0, Lcom/taobao/accs/utl/b;->c:I

    iget-object v3, p0, Lcom/taobao/accs/utl/b;->d:Landroid/content/Intent;

    invoke-static {v3}, Lcom/taobao/accs/utl/a;->b(Landroid/content/Intent;)Lcom/taobao/accs/base/TaoBaseService$ExtraInfo;

    move-result-object v3

    invoke-interface {v0, v1, v2, v3}, Lcom/taobao/accs/base/AccsDataListener;->onBind(Ljava/lang/String;ILcom/taobao/accs/base/TaoBaseService$ExtraInfo;)V

    return-void
.end method
