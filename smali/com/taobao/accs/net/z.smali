.class Lcom/taobao/accs/net/z;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Lorg/android/spdy/AccsSSLCallback;


# instance fields
.field final synthetic a:Lcom/taobao/accs/net/v;


# direct methods
.method constructor <init>(Lcom/taobao/accs/net/v;)V
    .locals 0

    .line 632
    iput-object p1, p0, Lcom/taobao/accs/net/z;->a:Lcom/taobao/accs/net/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getSSLPublicKey(I[B)[B
    .locals 2

    .line 635
    iget-object p1, p0, Lcom/taobao/accs/net/z;->a:Lcom/taobao/accs/net/v;

    iget-object p1, p1, Lcom/taobao/accs/net/v;->d:Landroid/content/Context;

    iget-object v0, p0, Lcom/taobao/accs/net/z;->a:Lcom/taobao/accs/net/v;

    iget-object v0, v0, Lcom/taobao/accs/net/v;->m:Ljava/lang/String;

    iget-object v1, p0, Lcom/taobao/accs/net/z;->a:Lcom/taobao/accs/net/v;

    iget-object v1, v1, Lcom/taobao/accs/net/v;->b:Ljava/lang/String;

    invoke-static {p1, v0, v1, p2}, Lcom/taobao/accs/utl/UtilityImpl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[B)[B

    move-result-object p1

    return-object p1
.end method
