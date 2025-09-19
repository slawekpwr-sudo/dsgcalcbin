.class public Lcom/mob/commons/b/a;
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
    .locals 4

    .line 14
    new-instance v0, Landroid/content/Intent;

    const-string v1, "030b3dcceec)cFegcfegecceegAcCecTcbhKchdcTdGecdkfgfgfddidicgejdhej"

    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 15
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "029b*dcceecVcGegcfegecceeg?cNecdicf_iifeTce]edhcNcicjejdhej"

    invoke-static {v2}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "053bAdcceecMcOegcfegecceeg-cCecdicfGiifeLce\'edhcZcicjejdhejecdicf-iife8ce>edhc_cicjejdhejdi6e*ciccch-be"

    invoke-static {v3}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    return-object v0
.end method

.method public a(Landroid/os/IBinder;)Lcom/mob/commons/b/f$b;
    .locals 8

    .line 21
    new-instance v0, Lcom/mob/commons/b/f$b;

    invoke-direct {v0}, Lcom/mob/commons/b/f$b;-><init>()V

    const-string v1, "004<dc;c7chcb"

    .line 22
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v1, "047b<dcceec:cFegcfegecceeg(cGecdicfRiife4ceWedhc0cicjejdhejecdhejchcbdkchcbAf[dh dhe8cide]cbe"

    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v1, 0x0

    new-array v7, v1, [Ljava/lang/String;

    const/4 v6, 0x3

    move-object v2, p0

    move-object v4, p1

    invoke-virtual/range {v2 .. v7}, Lcom/mob/commons/b/a;->a(Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;I[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/mob/commons/b/f$b;->b:Ljava/lang/String;

    const-string v2, "011VchegdicfAiiJdcciOhe!cb"

    .line 23
    invoke-static {v2}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "047bKdcceecOcOegcfegecceegNcAecdicfYiife7ce edhcOcicjejdhejecdhejchcbdkchcb^f>dh9dheHcide5cbe"

    invoke-static {v3}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {p0, v2, p1, v3, v4}, Lcom/mob/commons/b/a;->a(Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;I)I

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    iput-boolean v1, v0, Lcom/mob/commons/b/f$b;->a:Z

    return-object v0
.end method
