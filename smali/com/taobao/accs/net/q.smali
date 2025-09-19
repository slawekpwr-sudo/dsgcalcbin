.class Lcom/taobao/accs/net/q;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:I

.field final synthetic b:[B

.field final synthetic c:Lanet/channel/session/TnetSpdySession;

.field final synthetic d:Lcom/taobao/accs/net/j;


# direct methods
.method constructor <init>(Lcom/taobao/accs/net/j;I[BLanet/channel/session/TnetSpdySession;)V
    .locals 0

    .line 395
    iput-object p1, p0, Lcom/taobao/accs/net/q;->d:Lcom/taobao/accs/net/j;

    iput p2, p0, Lcom/taobao/accs/net/q;->a:I

    iput-object p3, p0, Lcom/taobao/accs/net/q;->b:[B

    iput-object p4, p0, Lcom/taobao/accs/net/q;->c:Lanet/channel/session/TnetSpdySession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 399
    iget v0, p0, Lcom/taobao/accs/net/q;->a:I

    const/4 v1, 0x0

    const/16 v2, 0xc8

    if-ne v0, v2, :cond_1

    .line 401
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 402
    iget-object v0, p0, Lcom/taobao/accs/net/q;->d:Lcom/taobao/accs/net/j;

    iget-object v0, v0, Lcom/taobao/accs/net/j;->e:Lcom/taobao/accs/data/d;

    iget-object v4, p0, Lcom/taobao/accs/net/q;->b:[B

    iget-object v5, p0, Lcom/taobao/accs/net/q;->c:Lanet/channel/session/TnetSpdySession;

    invoke-virtual {v5}, Lanet/channel/session/TnetSpdySession;->getHost()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Lcom/taobao/accs/data/d;->a([BLjava/lang/String;)V

    .line 403
    iget-object v0, p0, Lcom/taobao/accs/net/q;->d:Lcom/taobao/accs/net/j;

    iget-object v0, v0, Lcom/taobao/accs/net/j;->e:Lcom/taobao/accs/data/d;

    invoke-virtual {v0}, Lcom/taobao/accs/data/d;->g()Lcom/taobao/accs/ut/a/d;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 405
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/taobao/accs/ut/a/d;->c:Ljava/lang/String;

    .line 406
    iget-object v2, p0, Lcom/taobao/accs/net/q;->d:Lcom/taobao/accs/net/j;

    iget v2, v2, Lcom/taobao/accs/net/j;->c:I

    if-nez v2, :cond_0

    const-string v2, "service"

    goto :goto_0

    :cond_0
    const-string v2, "inapp"

    :goto_0
    iput-object v2, v0, Lcom/taobao/accs/ut/a/d;->g:Ljava/lang/String;

    .line 407
    invoke-virtual {v0}, Lcom/taobao/accs/ut/a/d;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 410
    iget-object v2, p0, Lcom/taobao/accs/net/q;->d:Lcom/taobao/accs/net/j;

    invoke-virtual {v2}, Lcom/taobao/accs/net/j;->d()Ljava/lang/String;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    const-string v3, "onDataReceive "

    invoke-static {v2, v3, v0, v1}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 411
    invoke-static {}, Lcom/taobao/accs/utl/UTMini;->getInstance()Lcom/taobao/accs/utl/UTMini;

    move-result-object v1

    const v2, 0x101d1

    invoke-static {v0}, Lcom/taobao/accs/utl/UtilityImpl;->a(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "DATA_RECEIVE"

    invoke-virtual {v1, v2, v3, v0}, Lcom/taobao/accs/utl/UTMini;->commitEvent(ILjava/lang/String;Ljava/lang/Object;)V

    goto :goto_1

    .line 414
    :cond_1
    iget-object v0, p0, Lcom/taobao/accs/net/q;->d:Lcom/taobao/accs/net/j;

    invoke-virtual {v0}, Lcom/taobao/accs/net/j;->d()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "drop frame len:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/taobao/accs/net/q;->b:[B

    array-length v3, v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " frameType"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/taobao/accs/net/q;->a:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v2, v1}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2
    :goto_1
    return-void
.end method
