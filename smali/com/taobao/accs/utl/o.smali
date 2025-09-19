.class Lcom/taobao/accs/utl/o;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/taobao/accs/utl/l;


# direct methods
.method constructor <init>(Lcom/taobao/accs/utl/l;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lcom/taobao/accs/utl/o;->a:Lcom/taobao/accs/utl/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 147
    invoke-static {}, Lcom/taobao/accs/utl/l;->c()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/taobao/accs/utl/l$b;

    if-eqz v1, :cond_0

    .line 149
    invoke-static {}, Lcom/taobao/accs/utl/l;->d()Landroid/app/Application;

    invoke-interface {v1}, Lcom/taobao/accs/utl/l$b;->b()V

    goto :goto_0

    :cond_1
    return-void
.end method
