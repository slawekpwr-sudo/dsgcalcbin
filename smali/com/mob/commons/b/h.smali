.class public Lcom/mob/commons/b/h;
.super Lcom/mob/commons/b/f;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 9
    invoke-direct {p0, p1}, Lcom/mob/commons/b/f;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected a()Landroid/content/Intent;
    .locals 3

    .line 17
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "023dNfeeggeheehejgeed)gKeeejUdg.ejedgiSg@ekeeej%dg"

    .line 18
    invoke-static {v1}, Lcom/mob/commons/a/o;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "039dEfeeggeheehejgeed[g[eeejPdg1ejedgiUg4ekeeejAdg2gegl6gIeeej+dgWejedfk?gPekeeejGdg"

    invoke-static {v2}, Lcom/mob/commons/a/o;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object v0
.end method

.method public a(Landroid/os/IBinder;)Lcom/mob/commons/b/f$b;
    .locals 9

    const-string v0, "042dRfeeggeheehejgeedJg^eeejNdgDejedgiKg_ekeeej^dgMgefjgl]g)eeej,dgBejedfjGfjg7ekfg>edg"

    .line 23
    invoke-static {v0}, Lcom/mob/commons/a/o;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 24
    new-instance v7, Lcom/mob/commons/b/f$b;

    invoke-direct {v7}, Lcom/mob/commons/b/f$b;-><init>()V

    const-string v1, "004^feEeRejed"

    .line 25
    invoke-static {v1}, Lcom/mob/commons/a/o;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v8, 0x0

    new-array v6, v8, [Ljava/lang/String;

    const/4 v5, 0x1

    move-object v1, p0

    move-object v3, p1

    move-object v4, v0

    invoke-virtual/range {v1 .. v6}, Lcom/mob/commons/b/h;->a(Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;I[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v7, Lcom/mob/commons/b/f$b;->b:Ljava/lang/String;

    const-string v1, "0096giehKkkAfeek,jgYed"

    .line 26
    invoke-static {v1}, Lcom/mob/commons/a/o;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {p0, v1, p1, v0, v2}, Lcom/mob/commons/b/h;->a(Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;I)I

    move-result p1

    if-eqz p1, :cond_0

    const/4 v8, 0x1

    :cond_0
    iput-boolean v8, v7, Lcom/mob/commons/b/f$b;->a:Z

    return-object v7
.end method

.method protected c()J
    .locals 2

    const-wide/16 v0, 0xbb8

    return-wide v0
.end method
