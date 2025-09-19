.class public Lcom/taobao/accs/internal/c;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Lcom/taobao/accs/c;


# instance fields
.field private a:Lcom/taobao/accs/net/b;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 3

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Lcom/taobao/accs/net/j;

    sget-object v1, Lcom/taobao/accs/client/GlobalClientInfo;->a:Landroid/content/Context;

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, p1}, Lcom/taobao/accs/net/j;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    iput-object v0, p0, Lcom/taobao/accs/internal/c;->a:Lcom/taobao/accs/net/b;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/taobao/accs/internal/c;->a:Lcom/taobao/accs/net/b;

    invoke-virtual {v0}, Lcom/taobao/accs/net/b;->a()V

    return-void
.end method

.method public a(Lcom/taobao/accs/AccsClientConfig;)V
    .locals 2

    .line 94
    iget-object v0, p0, Lcom/taobao/accs/internal/c;->a:Lcom/taobao/accs/net/b;

    instance-of v1, v0, Lcom/taobao/accs/net/j;

    if-eqz v1, :cond_0

    .line 95
    check-cast v0, Lcom/taobao/accs/net/j;

    invoke-virtual {v0, p1}, Lcom/taobao/accs/net/j;->a(Lcom/taobao/accs/AccsClientConfig;)V

    :cond_0
    return-void
.end method

.method public a(Lcom/taobao/accs/base/AccsConnectStateListener;)V
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/taobao/accs/internal/c;->a:Lcom/taobao/accs/net/b;

    invoke-virtual {v0, p1}, Lcom/taobao/accs/net/b;->a(Lcom/taobao/accs/base/AccsConnectStateListener;)V

    return-void
.end method

.method public a(Lcom/taobao/accs/data/Message;I)V
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/taobao/accs/internal/c;->a:Lcom/taobao/accs/net/b;

    invoke-virtual {v0, p1, p2}, Lcom/taobao/accs/net/b;->b(Lcom/taobao/accs/data/Message;I)V

    return-void
.end method

.method public a(Lcom/taobao/accs/data/Message;Z)V
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/taobao/accs/internal/c;->a:Lcom/taobao/accs/net/b;

    invoke-virtual {v0, p1, p2}, Lcom/taobao/accs/net/b;->b(Lcom/taobao/accs/data/Message;Z)V

    return-void
.end method

.method public a(ZZ)V
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/taobao/accs/internal/c;->a:Lcom/taobao/accs/net/b;

    invoke-virtual {v0, p1, p2}, Lcom/taobao/accs/net/b;->a(ZZ)V

    return-void
.end method

.method public a(Ljava/lang/String;)Z
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/taobao/accs/internal/c;->a:Lcom/taobao/accs/net/b;

    invoke-virtual {v0, p1}, Lcom/taobao/accs/net/b;->a(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/taobao/accs/internal/c;->a:Lcom/taobao/accs/net/b;

    invoke-virtual {v0}, Lcom/taobao/accs/net/b;->j()Lcom/taobao/accs/client/b;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/taobao/accs/client/b;->b(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public b(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/taobao/accs/internal/c;->a:Lcom/taobao/accs/net/b;

    invoke-virtual {v0, p1}, Lcom/taobao/accs/net/b;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public b()V
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/taobao/accs/internal/c;->a:Lcom/taobao/accs/net/b;

    invoke-virtual {v0}, Lcom/taobao/accs/net/b;->k()V

    return-void
.end method

.method public b(Lcom/taobao/accs/base/AccsConnectStateListener;)V
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/taobao/accs/internal/c;->a:Lcom/taobao/accs/net/b;

    invoke-virtual {v0, p1}, Lcom/taobao/accs/net/b;->b(Lcom/taobao/accs/base/AccsConnectStateListener;)V

    return-void
.end method

.method public c()Ljava/lang/String;
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/taobao/accs/internal/c;->a:Lcom/taobao/accs/net/b;

    invoke-virtual {v0}, Lcom/taobao/accs/net/b;->i()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public c(Ljava/lang/String;)V
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/taobao/accs/internal/c;->a:Lcom/taobao/accs/net/b;

    iput-object p1, v0, Lcom/taobao/accs/net/b;->a:Ljava/lang/String;

    return-void
.end method

.method public d()Ljava/lang/String;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/taobao/accs/internal/c;->a:Lcom/taobao/accs/net/b;

    iget-object v0, v0, Lcom/taobao/accs/net/b;->i:Lcom/taobao/accs/AccsClientConfig;

    invoke-virtual {v0}, Lcom/taobao/accs/AccsClientConfig;->getAppSecret()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public d(Ljava/lang/String;)V
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/taobao/accs/internal/c;->a:Lcom/taobao/accs/net/b;

    iput-object p1, v0, Lcom/taobao/accs/net/b;->b:Ljava/lang/String;

    return-void
.end method

.method public e()Ljava/lang/String;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/taobao/accs/internal/c;->a:Lcom/taobao/accs/net/b;

    iget-object v0, v0, Lcom/taobao/accs/net/b;->i:Lcom/taobao/accs/AccsClientConfig;

    invoke-virtual {v0}, Lcom/taobao/accs/AccsClientConfig;->getStoreId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public e(Ljava/lang/String;)Z
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/taobao/accs/internal/c;->a:Lcom/taobao/accs/net/b;

    invoke-virtual {v0}, Lcom/taobao/accs/net/b;->j()Lcom/taobao/accs/client/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/taobao/accs/client/b;->c(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public f()Z
    .locals 1

    .line 136
    iget-object v0, p0, Lcom/taobao/accs/internal/c;->a:Lcom/taobao/accs/net/b;

    invoke-virtual {v0}, Lcom/taobao/accs/net/b;->m()Z

    move-result v0

    return v0
.end method

.method public f(Ljava/lang/String;)Z
    .locals 1

    .line 106
    iget-object v0, p0, Lcom/taobao/accs/internal/c;->a:Lcom/taobao/accs/net/b;

    invoke-virtual {v0}, Lcom/taobao/accs/net/b;->j()Lcom/taobao/accs/client/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/taobao/accs/client/b;->d(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
