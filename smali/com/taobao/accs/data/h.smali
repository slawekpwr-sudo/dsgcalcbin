.class final Lcom/taobao/accs/data/h;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Landroid/content/Intent;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/taobao/accs/data/h;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/taobao/accs/data/h;->b:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 70
    invoke-static {}, Lcom/taobao/accs/data/g;->a()Lcom/taobao/accs/data/g;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/accs/data/h;->a:Landroid/content/Context;

    iget-object v2, p0, Lcom/taobao/accs/data/h;->b:Landroid/content/Intent;

    invoke-virtual {v0, v1, v2}, Lcom/taobao/accs/data/g;->b(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method
