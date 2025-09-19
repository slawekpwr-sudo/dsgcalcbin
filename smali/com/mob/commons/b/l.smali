.class public Lcom/mob/commons/b/l;
.super Lcom/mob/commons/b/f;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mob/commons/b/l$a;
    }
.end annotation


# instance fields
.field private c:Lcom/mob/commons/b/l$a;

.field private d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 18
    invoke-direct {p0, p1}, Lcom/mob/commons/b/f;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 14
    iput-object p1, p0, Lcom/mob/commons/b/l;->c:Lcom/mob/commons/b/l$a;

    const-string p1, "100215079"

    .line 19
    iput-object p1, p0, Lcom/mob/commons/b/l;->d:Ljava/lang/String;

    .line 21
    sget-object p1, Lcom/mob/commons/o;->k:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 22
    sget-object p1, Lcom/mob/commons/o;->k:Ljava/lang/String;

    iput-object p1, p0, Lcom/mob/commons/b/l;->d:Ljava/lang/String;

    .line 24
    :cond_0
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "oamt vivo appid: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mob/commons/b/l;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1, v0, v1}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    :try_start_0
    const-string v0, "027fg-feflgffkfehfgfhjhfglfmhj9kh)fhikflgf\'lh[fl%k>fkLh*hj"

    .line 33
    invoke-static {v0}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "003]gg_hk"

    .line 34
    invoke-static {v1}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Ljava/lang/String;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v5

    const-string p1, "007$fi_gKfn+g2gfhhSg"

    invoke-static {p1}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v2, v6

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    .line 36
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    return-object p2
.end method

.method static synthetic a(Lcom/mob/commons/b/l;ZI)V
    .locals 0

    .line 12
    invoke-direct {p0, p1, p2}, Lcom/mob/commons/b/l;->a(ZI)V

    return-void
.end method

.method private a(ZI)V
    .locals 0

    .line 84
    :try_start_0
    invoke-virtual {p0, p2}, Lcom/mob/commons/b/l;->a(I)Ljava/lang/String;

    move-result-object p1

    if-nez p2, :cond_0

    .line 86
    invoke-virtual {p0, p1}, Lcom/mob/commons/b/l;->a(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private b(I)Ljava/lang/String;
    .locals 0

    if-nez p1, :cond_0

    const-string p1, "051e-gf^gkhgkmnneIgffhhffffkffgfhffffhhjhfgkfeikflgffffkfe]hBfl3nQgkfe$hgk%fkghfk<hPflgkfeBnViegngkhm"

    .line 77
    invoke-static {p1}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method private c(I)V
    .locals 3

    if-nez p1, :cond_0

    .line 93
    iget-object p1, p0, Lcom/mob/commons/b/l;->c:Lcom/mob/commons/b/l$a;

    if-nez p1, :cond_0

    .line 94
    new-instance p1, Lcom/mob/commons/b/l$a;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/mob/commons/b/l$a;-><init>(Lcom/mob/commons/b/l;I)V

    iput-object p1, p0, Lcom/mob/commons/b/l;->c:Lcom/mob/commons/b/l$a;

    .line 95
    iget-object p1, p0, Lcom/mob/commons/b/l;->a:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-direct {p0, v0}, Lcom/mob/commons/b/l;->b(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/mob/commons/b/l;->c:Lcom/mob/commons/b/l$a;

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public a(I)Ljava/lang/String;
    .locals 8

    .line 48
    invoke-direct {p0, p1}, Lcom/mob/commons/b/l;->b(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 54
    :cond_0
    :try_start_0
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    .line 55
    iget-object v0, p0, Lcom/mob/commons/b/l;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    if-eqz v0, :cond_2

    .line 56
    :try_start_1
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "005*ffQfi(fi(h"

    .line 57
    invoke-static {v2}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v0, :cond_1

    .line 64
    :try_start_2
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 68
    :catchall_0
    :cond_1
    :try_start_3
    invoke-direct {p0, p1}, Lcom/mob/commons/b/l;->c(I)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    return-object v1

    :catchall_2
    move-exception v2

    goto :goto_1

    :cond_2
    if-eqz v0, :cond_3

    .line 64
    :goto_0
    :try_start_4
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 68
    :catchall_3
    :cond_3
    :try_start_5
    invoke-direct {p0, p1}, Lcom/mob/commons/b/l;->c(I)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_2

    :catchall_4
    move-exception v2

    move-object v0, v1

    .line 60
    :goto_1
    :try_start_6
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    if-eqz v0, :cond_3

    goto :goto_0

    :catchall_5
    :goto_2
    return-object v1

    :catchall_6
    move-exception v1

    if-eqz v0, :cond_4

    .line 64
    :try_start_7
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    .line 68
    :catchall_7
    :cond_4
    :try_start_8
    invoke-direct {p0, p1}, Lcom/mob/commons/b/l;->c(I)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    .line 70
    :catchall_8
    throw v1
.end method

.method protected b()Lcom/mob/commons/b/f$b;
    .locals 2

    .line 42
    new-instance v0, Lcom/mob/commons/b/f$b;

    invoke-direct {v0}, Lcom/mob/commons/b/f$b;-><init>()V

    const/4 v1, 0x0

    .line 43
    invoke-virtual {p0, v1}, Lcom/mob/commons/b/l;->a(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/mob/commons/b/f$b;->b:Ljava/lang/String;

    return-object v0
.end method

.method public declared-synchronized e()Z
    .locals 3

    monitor-enter p0

    :try_start_0
    const-string v0, "1"

    const-string v1, "034lh5flhjfkhjAkThfhjfmhjhffkfe0hgkDfkghfk:h<flfkfehfhjfi3ll*gfflQkhBfe"

    .line 28
    invoke-static {v1}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "0"

    invoke-direct {p0, v1, v2}, Lcom/mob/commons/b/l;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
