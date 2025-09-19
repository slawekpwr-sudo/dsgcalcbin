.class public Lcom/mob/commons/b/n;
.super Lcom/mob/commons/b/f;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Lcom/mob/commons/b/f;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private f()V
    .locals 3

    .line 65
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "012b%dcceeccecbchcbecceegHc"

    .line 66
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "033bDdcceeccecbchcbecceegDcSeceg7e6ciccch1be4ecfieg1cXgiKfEdiOeOciccch!be"

    invoke-static {v2}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "032b:dcceecedcfGd[ecceegZc,ec!cbhWchdc1dCeceg2hcYci,hHeceg?e0ciccchFbe"

    .line 67
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "025b6dcceecedcf$d!ecceeg0cBec icZci1cMceecViLckdd\'dcEce5e"

    .line 68
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/mob/commons/b/n;->b:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "026bPdcceecedcf_dQecceeg(c0ec4icRciIc:ceeccicfBd?ch:dPeg\'eh"

    .line 69
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 70
    iget-object v1, p0, Lcom/mob/commons/b/n;->a:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    return-void

    :catchall_0
    move-exception v0

    .line 74
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    :cond_0
    return-void
.end method


# virtual methods
.method protected a()Landroid/content/Intent;
    .locals 3

    .line 22
    invoke-direct {p0}, Lcom/mob/commons/b/n;->f()V

    .line 23
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "012b?dcceeccecbchcbecceeg5c"

    .line 24
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "033b8dcceeccecbchcbecceegZc>ecegRe1ciccch\'be=ecfieg?c2dhcbdi\'eOciccchQbe"

    invoke-static {v2}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "033b[dcceecedcf!d<ecceegOc ec+cbhZchdc4dGecedch;d=cbDhOdcecegFeDciccch>be"

    .line 25
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "025b.dcceecedcf?dTecceeg3cGecGicGciUcBceecPiAckddPdcBce5e"

    .line 26
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/mob/commons/b/n;->b:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object v0
.end method

.method protected a(Landroid/os/IBinder;)Lcom/mob/commons/b/f$b;
    .locals 8

    .line 32
    new-instance v0, Lcom/mob/commons/b/f$b;

    invoke-direct {v0}, Lcom/mob/commons/b/f$b;-><init>()V

    const/4 v1, 0x1

    .line 33
    iput-boolean v1, v0, Lcom/mob/commons/b/f$b;->a:Z

    const-string v1, "004Ddc5cMchcb"

    .line 34
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v1, "026bOdcceecedcf\'dNecAfLchedecfieg;c?dhcbdhYdhe*cideOcbe"

    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v1, 0x0

    new-array v7, v1, [Ljava/lang/String;

    const/4 v6, 0x3

    move-object v2, p0

    move-object v4, p1

    invoke-virtual/range {v2 .. v7}, Lcom/mob/commons/b/n;->a(Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;I[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/mob/commons/b/f$b;->b:Ljava/lang/String;

    .line 35
    new-instance p1, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {p1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    .line 36
    iget-object v2, p0, Lcom/mob/commons/b/n;->a:Landroid/content/Context;

    invoke-static {v2}, Lcom/mob/tools/utils/DH;->requester(Landroid/content/Context;)Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v2

    const-string v3, "012bEdcceeccecbchcbecceeg7c"

    .line 37
    invoke-static {v3}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Lcom/mob/tools/utils/DH$RequestBuilder;->getPInfo(Ljava/lang/String;I)Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v1

    new-instance v2, Lcom/mob/commons/b/n$1;

    invoke-direct {v2, p0, p1}, Lcom/mob/commons/b/n$1;-><init>(Lcom/mob/commons/b/n;Ljava/util/concurrent/LinkedBlockingQueue;)V

    .line 38
    invoke-virtual {v1, v2}, Lcom/mob/tools/utils/DH$RequestBuilder;->request(Lcom/mob/tools/utils/DH$DHResponder;)V

    const-wide/16 v1, 0x78

    .line 53
    :try_start_0
    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p1, v1, v2, v3}, Ljava/util/concurrent/LinkedBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    if-eqz p1, :cond_0

    .line 55
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, v0, Lcom/mob/commons/b/f$b;->a:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-object v0
.end method
