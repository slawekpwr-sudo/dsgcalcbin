.class Lcom/taobao/accs/net/t;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Lanet/channel/RequestCb;


# instance fields
.field final synthetic a:Lanet/channel/IAuth$AuthCallback;

.field final synthetic b:Lcom/taobao/accs/net/j$a;


# direct methods
.method constructor <init>(Lcom/taobao/accs/net/j$a;Lanet/channel/IAuth$AuthCallback;)V
    .locals 0

    .line 651
    iput-object p1, p0, Lcom/taobao/accs/net/t;->b:Lcom/taobao/accs/net/j$a;

    iput-object p2, p0, Lcom/taobao/accs/net/t;->a:Lanet/channel/IAuth$AuthCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDataReceive(Lanet/channel/bytes/ByteArray;Z)V
    .locals 0

    return-void
.end method

.method public onFinish(ILjava/lang/String;Lanet/channel/statist/RequestStatistic;)V
    .locals 2

    if-gez p1, :cond_0

    .line 679
    iget-object p2, p0, Lcom/taobao/accs/net/t;->b:Lcom/taobao/accs/net/j$a;

    invoke-static {p2}, Lcom/taobao/accs/net/j$a;->a(Lcom/taobao/accs/net/j$a;)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x2

    new-array p3, p3, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "statusCode"

    aput-object v1, p3, v0

    const/4 v0, 0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, p3, v0

    const-string v0, "auth onFinish"

    invoke-static {p2, v0, p3}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 680
    iget-object p2, p0, Lcom/taobao/accs/net/t;->a:Lanet/channel/IAuth$AuthCallback;

    const-string p3, "onFinish auth fail"

    invoke-interface {p2, p1, p3}, Lanet/channel/IAuth$AuthCallback;->onAuthFail(ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public onResponseCode(ILjava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    .line 654
    iget-object v0, p0, Lcom/taobao/accs/net/t;->b:Lcom/taobao/accs/net/j$a;

    invoke-static {v0}, Lcom/taobao/accs/net/j$a;->a(Lcom/taobao/accs/net/j$a;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, "httpStatusCode"

    aput-object v4, v2, v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x1

    aput-object v4, v2, v5

    const-string v4, "auth"

    invoke-static {v0, v4, v2}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/16 v0, 0xc8

    if-ne p1, v0, :cond_0

    .line 656
    iget-object p1, p0, Lcom/taobao/accs/net/t;->a:Lanet/channel/IAuth$AuthCallback;

    invoke-interface {p1}, Lanet/channel/IAuth$AuthCallback;->onAuthSuccess()V

    .line 657
    iget-object p1, p0, Lcom/taobao/accs/net/t;->b:Lcom/taobao/accs/net/j$a;

    invoke-static {p1}, Lcom/taobao/accs/net/j$a;->b(Lcom/taobao/accs/net/j$a;)Lcom/taobao/accs/net/b;

    move-result-object p1

    instance-of p1, p1, Lcom/taobao/accs/net/j;

    if-eqz p1, :cond_1

    .line 658
    iget-object p1, p0, Lcom/taobao/accs/net/t;->b:Lcom/taobao/accs/net/j$a;

    invoke-static {p1}, Lcom/taobao/accs/net/j$a;->b(Lcom/taobao/accs/net/j$a;)Lcom/taobao/accs/net/b;

    move-result-object p1

    check-cast p1, Lcom/taobao/accs/net/j;

    invoke-static {p1}, Lcom/taobao/accs/net/j;->c(Lcom/taobao/accs/net/j;)V

    goto :goto_0

    .line 661
    :cond_0
    iget-object v0, p0, Lcom/taobao/accs/net/t;->a:Lanet/channel/IAuth$AuthCallback;

    const-string v2, "auth fail"

    invoke-interface {v0, p1, v2}, Lanet/channel/IAuth$AuthCallback;->onAuthFail(ILjava/lang/String;)V

    .line 664
    :cond_1
    :goto_0
    invoke-static {p2}, Lcom/taobao/accs/utl/UtilityImpl;->a(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    .line 665
    iget-object p2, p0, Lcom/taobao/accs/net/t;->b:Lcom/taobao/accs/net/j$a;

    invoke-static {p2}, Lcom/taobao/accs/net/j$a;->a(Lcom/taobao/accs/net/j$a;)Ljava/lang/String;

    move-result-object p2

    new-array v0, v1, [Ljava/lang/Object;

    const-string v1, "header"

    aput-object v1, v0, v3

    aput-object p1, v0, v5

    invoke-static {p2, v4, v0}, Lcom/taobao/accs/utl/ALog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-string/jumbo p2, "x-at"

    .line 666
    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 667
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 668
    iget-object p2, p0, Lcom/taobao/accs/net/t;->b:Lcom/taobao/accs/net/j$a;

    invoke-static {p2}, Lcom/taobao/accs/net/j$a;->b(Lcom/taobao/accs/net/j$a;)Lcom/taobao/accs/net/b;

    move-result-object p2

    iput-object p1, p2, Lcom/taobao/accs/net/b;->k:Ljava/lang/String;

    :cond_2
    return-void
.end method
