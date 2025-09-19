.class public Lcom/mob/commons/b/k;
.super Lcom/mob/commons/b/f;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 13
    invoke-direct {p0, p1}, Lcom/mob/commons/b/f;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected a()Landroid/content/Intent;
    .locals 3

    .line 18
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "035eIgffhhfhj<fMfhhjfiIg^gghf8fg]feflgffkfehffe^h<fffk6eh0fkfehjChIflfffkOeh"

    .line 19
    invoke-static {v1}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "051eAgffhhfhj$f6fhhjfiSg*gghf%fg%feflgffkfehffeUh-fffk-eh0fkfehjOh.flfffk*eh:hfhm?h7fffkPeh,gkfegl!hYflfffk)eh"

    invoke-static {v2}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object v0
.end method

.method protected a(Landroid/os/IBinder;)Lcom/mob/commons/b/f$b;
    .locals 9

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    :try_start_0
    const-string v1, "052e2gffhhfhj,fUfhhjfi=gCgghf1fgAfeflgffkfehffe5h fffk9eh;fkfehjJh7flfffk<ehBhfgkhm:h6fffkUeh;gkfeglWhFflfffk0eh"

    .line 28
    invoke-static {v1}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 31
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    :cond_0
    const/4 v1, 0x0

    .line 33
    :goto_0
    new-instance v2, Lcom/mob/commons/b/f$b;

    invoke-direct {v2}, Lcom/mob/commons/b/f$b;-><init>()V

    .line 34
    iput-boolean v1, v2, Lcom/mob/commons/b/f$b;->a:Z

    .line 35
    iget-object v1, p0, Lcom/mob/commons/b/k;->b:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/mob/commons/b/k;->a:Landroid/content/Context;

    if-eqz v1, :cond_1

    .line 36
    iget-object v1, p0, Lcom/mob/commons/b/k;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/mob/commons/b/k;->b:Ljava/lang/String;

    :cond_1
    const-string v1, "004Xgf7fQfkfe"

    .line 38
    invoke-static {v1}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v1, "052eCgffhhfhj=f$fhhjfi3g[gghf_fg=feflgffkfehffe*h_fffk8ehMfkfehjQh0flfffk?eh_hfgkhm7h0fffk=eh:gkfegl9hUflfffk:eh"

    invoke-static {v1}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    new-array v8, v0, [Ljava/lang/String;

    move-object v3, p0

    move-object v5, p1

    invoke-virtual/range {v3 .. v8}, Lcom/mob/commons/b/k;->a(Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;I[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lcom/mob/commons/b/f$b;->b:Ljava/lang/String;

    return-object v2
.end method
