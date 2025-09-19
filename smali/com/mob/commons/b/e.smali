.class public Lcom/mob/commons/b/e;
.super Lcom/mob/commons/b/f;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 10
    invoke-direct {p0, p1}, Lcom/mob/commons/b/f;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected a()Landroid/content/Intent;
    .locals 2

    .line 13
    new-instance v0, Landroid/content/Intent;

    const-string v1, "036aAcbbddbbecbbabgdfdbcbPhdcCba(d=bbbg(ad3dbeaegeccfcgdichbfchecedeecgefec"

    invoke-static {v1}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "015a2cbbddb@fMbeObYddRd,bgdbQfVddbgba"

    .line 14
    invoke-static {v1}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    return-object v0
.end method

.method public a(Landroid/os/IBinder;)Lcom/mob/commons/b/f$b;
    .locals 8

    const-string v0, "053a=cbbddbbecbbabgdfdbcb)hdc8ba+d@bbbg,adSdbDb$bgbaEePdbeaDhdcXdi dZbbbgPadNcgbaXdcg,bgcdbg_dCbhchVd8bhbbbgJad"

    .line 19
    invoke-static {v0}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 20
    new-instance v7, Lcom/mob/commons/b/f$b;

    invoke-direct {v7}, Lcom/mob/commons/b/f$b;-><init>()V

    const-string v1, "004Xcb.b[bgba"

    .line 21
    invoke-static {v1}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v1, 0x0

    new-array v6, v1, [Ljava/lang/String;

    const/4 v5, 0x1

    move-object v1, p0

    move-object v3, p1

    move-object v4, v0

    invoke-virtual/range {v1 .. v6}, Lcom/mob/commons/b/e;->a(Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;I[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v7, Lcom/mob/commons/b/f$b;->b:Ljava/lang/String;

    const-string v1, "024>bgdfdabgbdbgJg0cjbacibh?ba>bjbgFcAccecWcbFdcVedAba"

    .line 22
    invoke-static {v1}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {p0, v1, p1, v0, v2}, Lcom/mob/commons/b/e;->a(Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;I)I

    .line 23
    iget-object p1, v7, Lcom/mob/commons/b/f$b;->b:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, v7, Lcom/mob/commons/b/f$b;->a:Z

    return-object v7
.end method
