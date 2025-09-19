.class Lcom/taobao/accs/internal/b;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/taobao/accs/c;

.field final synthetic b:Lcom/taobao/accs/internal/ACCSManagerImpl;


# direct methods
.method constructor <init>(Lcom/taobao/accs/internal/ACCSManagerImpl;Lcom/taobao/accs/c;)V
    .locals 0

    .line 823
    iput-object p1, p0, Lcom/taobao/accs/internal/b;->b:Lcom/taobao/accs/internal/ACCSManagerImpl;

    iput-object p2, p0, Lcom/taobao/accs/internal/b;->a:Lcom/taobao/accs/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 826
    iget-object v0, p0, Lcom/taobao/accs/internal/b;->a:Lcom/taobao/accs/c;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 827
    invoke-interface {v0, v1, v2}, Lcom/taobao/accs/c;->a(ZZ)V

    :cond_0
    return-void
.end method
