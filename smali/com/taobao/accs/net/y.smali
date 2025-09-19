.class Lcom/taobao/accs/net/y;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/taobao/accs/net/v;


# direct methods
.method constructor <init>(Lcom/taobao/accs/net/v;Ljava/lang/String;)V
    .locals 0

    .line 560
    iput-object p1, p0, Lcom/taobao/accs/net/y;->b:Lcom/taobao/accs/net/v;

    iput-object p2, p0, Lcom/taobao/accs/net/y;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 564
    iget-object v0, p0, Lcom/taobao/accs/net/y;->a:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/taobao/accs/net/y;->b:Lcom/taobao/accs/net/v;

    invoke-static {v1}, Lcom/taobao/accs/net/v;->d(Lcom/taobao/accs/net/v;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 565
    iget-object v0, p0, Lcom/taobao/accs/net/y;->b:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->b(Lcom/taobao/accs/net/v;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 566
    iget-object v0, p0, Lcom/taobao/accs/net/y;->b:Lcom/taobao/accs/net/v;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/taobao/accs/net/v;->a(Lcom/taobao/accs/net/v;Z)Z

    .line 567
    iget-object v0, p0, Lcom/taobao/accs/net/y;->b:Lcom/taobao/accs/net/v;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/taobao/accs/net/v;->b(Lcom/taobao/accs/net/v;Z)Z

    .line 568
    iget-object v0, p0, Lcom/taobao/accs/net/y;->b:Lcom/taobao/accs/net/v;

    invoke-virtual {v0}, Lcom/taobao/accs/net/v;->o()V

    .line 569
    iget-object v0, p0, Lcom/taobao/accs/net/y;->b:Lcom/taobao/accs/net/v;

    invoke-static {v0}, Lcom/taobao/accs/net/v;->c(Lcom/taobao/accs/net/v;)Lcom/taobao/accs/ut/monitor/SessionMonitor;

    move-result-object v0

    const-string v1, "conn timeout"

    invoke-virtual {v0, v1}, Lcom/taobao/accs/ut/monitor/SessionMonitor;->setCloseReason(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
