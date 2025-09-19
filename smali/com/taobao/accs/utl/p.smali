.class public Lcom/taobao/accs/utl/p;
.super Lcom/taobao/accs/utl/v;
.source "Taobao"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Lcom/taobao/accs/utl/v;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 2

    .line 10
    invoke-static {}, Lcom/taobao/accs/utl/UtilityImpl;->f()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 11
    iget-object v1, p0, Lcom/taobao/accs/utl/p;->a:Lcom/taobao/accs/utl/v;

    if-eqz v1, :cond_0

    .line 12
    iget-object v0, p0, Lcom/taobao/accs/utl/p;->a:Lcom/taobao/accs/utl/v;

    invoke-virtual {v0}, Lcom/taobao/accs/utl/v;->a()Ljava/lang/String;

    move-result-object v0

    :cond_0
    return-object v0
.end method
