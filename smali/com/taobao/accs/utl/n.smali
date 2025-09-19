.class Lcom/taobao/accs/utl/n;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/taobao/accs/utl/l$a;

.field final synthetic b:Lcom/taobao/accs/utl/l;


# direct methods
.method constructor <init>(Lcom/taobao/accs/utl/l;Lcom/taobao/accs/utl/l$a;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lcom/taobao/accs/utl/n;->b:Lcom/taobao/accs/utl/l;

    iput-object p2, p0, Lcom/taobao/accs/utl/n;->a:Lcom/taobao/accs/utl/l$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 112
    invoke-static {}, Lcom/taobao/accs/utl/l;->e()Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/accs/utl/n;->a:Lcom/taobao/accs/utl/l$a;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method
