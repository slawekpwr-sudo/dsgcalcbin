.class Lcom/xiaomi/push/cs;
.super Landroid/os/Handler;


# instance fields
.field final synthetic a:Lcom/xiaomi/push/bk;


# direct methods
.method public constructor <init>(Lcom/xiaomi/push/bk;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Lcom/xiaomi/push/cs;->a:Lcom/xiaomi/push/bk;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    iget p1, p1, Landroid/os/Message;->what:I

    const/16 v0, 0x65

    if-eq p1, v0, :cond_1

    const/16 v0, 0x66

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/xiaomi/push/bl;->a()Lcom/xiaomi/push/bl;

    move-result-object p1

    invoke-virtual {p1}, Lcom/xiaomi/push/bl;->b()V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/xiaomi/push/cs;->a:Lcom/xiaomi/push/bk;

    invoke-static {p1}, Lcom/xiaomi/push/bk;->b(Lcom/xiaomi/push/bk;)V

    :goto_0
    return-void
.end method
