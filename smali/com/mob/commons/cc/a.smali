.class public Lcom/mob/commons/cc/a;
.super Ljava/lang/Object;


# static fields
.field private static final a:Lcom/mob/commons/cc/p;

.field private static final b:Lcom/mob/commons/cc/i;

.field private static volatile c:Lcom/mob/commons/cc/l;

.field private static volatile d:Lcom/mob/commons/cc/l;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 20
    new-instance v0, Lcom/mob/commons/cc/p;

    invoke-direct {v0}, Lcom/mob/commons/cc/p;-><init>()V

    sput-object v0, Lcom/mob/commons/cc/a;->a:Lcom/mob/commons/cc/p;

    .line 21
    new-instance v0, Lcom/mob/commons/cc/i;

    invoke-direct {v0}, Lcom/mob/commons/cc/i;-><init>()V

    sput-object v0, Lcom/mob/commons/cc/a;->b:Lcom/mob/commons/cc/i;

    .line 28
    :try_start_0
    new-instance v0, Lcom/mob/commons/cc/l;

    new-instance v1, Lcom/mob/commons/cc/a$1;

    invoke-direct {v1}, Lcom/mob/commons/cc/a$1;-><init>()V

    invoke-direct {v0, v1}, Lcom/mob/commons/cc/l;-><init>(Lcom/mob/commons/cc/l$a;)V

    sput-object v0, Lcom/mob/commons/cc/a;->c:Lcom/mob/commons/cc/l;

    .line 39
    new-instance v0, Lcom/mob/commons/cc/l;

    new-instance v1, Lcom/mob/commons/cc/a$2;

    invoke-direct {v1}, Lcom/mob/commons/cc/a$2;-><init>()V

    invoke-direct {v0, v1}, Lcom/mob/commons/cc/l;-><init>(Lcom/mob/commons/cc/l$a;)V

    sput-object v0, Lcom/mob/commons/cc/a;->d:Lcom/mob/commons/cc/l;

    .line 45
    sget-object v0, Lcom/mob/commons/cc/a;->c:Lcom/mob/commons/cc/l;

    const-string v1, "tt"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/cc/l;->a(Ljava/lang/String;Ljava/util/ArrayList;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public static a()I
    .locals 1

    .line 50
    invoke-static {}, Lcom/mob/commons/cc/v;->a()I

    move-result v0

    return v0
.end method

.method public static varargs a(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/util/LinkedList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "[",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/LinkedList<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 82
    check-cast p0, Lcom/mob/commons/cc/x;

    invoke-virtual {p0, p1}, Lcom/mob/commons/cc/x;->b([Ljava/lang/Object;)Ljava/util/LinkedList;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/reflect/Method;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 66
    invoke-static {v0}, Lcom/mob/commons/cc/v;->a([Ljava/lang/String;)Lcom/mob/commons/cc/v$c;

    move-result-object p1

    invoke-static {p1, p0, p2, p3}, Lcom/mob/commons/cc/a;->a(Lcom/mob/commons/cc/v$c;Landroid/content/Context;Ljava/lang/String;Ljava/lang/reflect/Method;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;Ljava/util/HashMap;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 70
    invoke-static {v0}, Lcom/mob/commons/cc/v;->a([Ljava/lang/String;)Lcom/mob/commons/cc/v$c;

    move-result-object p1

    const-string v0, "ss_dhMap"

    .line 71
    invoke-virtual {p1, v0, p3}, Lcom/mob/commons/cc/v$c;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/mob/commons/cc/v$d;

    move-result-object p3

    const-string v0, "ss_dataMaps"

    invoke-virtual {p3, v0, p4}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/mob/commons/cc/v$d;

    const/4 p3, 0x0

    .line 72
    invoke-static {p1, p0, p2, p3}, Lcom/mob/commons/cc/a;->a(Lcom/mob/commons/cc/v$c;Landroid/content/Context;Ljava/lang/String;Ljava/lang/reflect/Method;)V

    return-void
.end method

.method public static a(Landroid/content/Context;[BLjava/lang/String;Ljava/lang/reflect/Method;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 62
    invoke-static {v0}, Lcom/mob/commons/cc/v;->a([[B)Lcom/mob/commons/cc/v$c;

    move-result-object p1

    invoke-static {p1, p0, p2, p3}, Lcom/mob/commons/cc/a;->a(Lcom/mob/commons/cc/v$c;Landroid/content/Context;Ljava/lang/String;Ljava/lang/reflect/Method;)V

    return-void
.end method

.method private static a(Lcom/mob/commons/cc/v$c;Landroid/content/Context;Ljava/lang/String;Ljava/lang/reflect/Method;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const-string v0, "012)fb2ie9ci+ch$chdc^dSdiGeh"

    .line 86
    invoke-static {v0}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-class v1, Lcom/mob/commons/cc/i;

    invoke-virtual {p0, v0, v1}, Lcom/mob/commons/cc/v$c;->a(Ljava/lang/String;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    const-string v1, "003Tfidgdj"

    .line 87
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/mob/commons/cc/c;

    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/String;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    const-string v1, "0043fidifhei"

    .line 88
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/mob/commons/cc/f;

    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/String;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    const-string v1, "0159dieheiJcdWcb\'feHcidj(gAciJec<cb"

    .line 89
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/mob/tools/MobHandlerThread;

    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/String;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    const-string v1, "019WdiehehcidcHcPcbRbc;egYh@fePebeAchcc+e^ci"

    .line 90
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/mob/commons/cc/h;

    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/String;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    const-string v1, "017Gdiehfgdc)dhedh fe6e8egdc!f^cc2eUci"

    .line 91
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/mob/commons/cc/k;

    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/String;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    const-string v1, "0194diehdi9eQciccchDbe3fgdc<ddebh@chdcFd"

    .line 92
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/mob/commons/cc/n;

    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/String;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    const-string v1, "017-diehfgdc-dhedh@fbedegAe=ciccBeZci"

    .line 93
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/mob/commons/cc/j;

    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/String;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    const-string v1, "0172diehdg(eh0eedccickfg<cff9ed,cbZck"

    .line 94
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/mob/commons/cc/m;

    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/String;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    const-string v1, "0098dieheiDcdJcb%feQci"

    .line 95
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/mob/commons/cc/l;

    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/String;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    const-string v1, "003)fidgfg"

    .line 96
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/mob/tools/network/NetCommunicator;

    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/String;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    const-string v1, "0043fidgdjfb"

    .line 97
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/mob/tools/network/NetworkHelper$NetworkTimeOut;

    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/String;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    const-class v1, Lcom/mob/commons/cc/h;

    const-class v2, Lcom/mob/commons/cc/h;

    .line 98
    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/Class;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    const-class v1, Lcom/mob/commons/cc/j;

    const-class v2, Lcom/mob/commons/cc/j;

    .line 99
    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/Class;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    const-class v1, Lcom/mob/commons/cc/n;

    const-class v2, Lcom/mob/commons/cc/o;

    .line 100
    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/Class;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    const-class v1, Lcom/mob/commons/cc/m;

    const-class v2, Lcom/mob/commons/cc/m;

    .line 101
    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/Class;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    const-class v1, Lcom/mob/commons/cc/p;

    const-class v2, Lcom/mob/commons/cc/p;

    .line 102
    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/Class;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    const-class v1, Lcom/mob/commons/cc/i;

    const-class v2, Lcom/mob/commons/cc/i;

    .line 103
    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/Class;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    const-class v1, Lcom/mob/commons/cc/c;

    const-class v2, Lcom/mob/commons/cc/c;

    .line 104
    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/Class;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    const-class v1, Lcom/mob/commons/cc/f;

    const-class v2, Lcom/mob/commons/cc/g;

    .line 105
    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/Class;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    const-class v1, Landroid/content/Context;

    const-class v2, Lcom/mob/commons/cc/b;

    .line 106
    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/Class;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    const-class v1, Landroid/content/pm/PackageManager;

    const-class v2, Lcom/mob/commons/cc/e;

    .line 107
    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/Class;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    const-class v1, Landroid/app/NotificationManager;

    const-class v2, Lcom/mob/commons/cc/d;

    .line 108
    invoke-virtual {v0, v1, v2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/Class;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    sget-object v1, Lcom/mob/commons/cc/a;->b:Lcom/mob/commons/cc/i;

    const-string v2, "ss_opSet"

    .line 109
    invoke-virtual {v0, v2, v1}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    sget-object v1, Lcom/mob/commons/cc/a;->a:Lcom/mob/commons/cc/p;

    const-string v2, "ss_suls"

    .line 110
    invoke-virtual {v0, v2, v1}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/mob/commons/cc/v$d;

    move-result-object v0

    const-string v1, "015*egegcgCb8dc[dheIdbNh^fhUcZciBcLce"

    .line 111
    invoke-static {v1}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/mob/commons/cc/v$d;

    move-result-object p1

    const-string v0, "014.egegcgeg,hc@ci]hMfhScDciHc0ceeg"

    .line 112
    invoke-static {v0}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/mob/commons/cc/v$d;

    move-result-object p1

    const-string p2, "0129egegcgeg:hc=ciZh3djchce e"

    .line 113
    invoke-static {p2}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/mob/commons/cc/v$d;

    move-result-object p1

    const-string p2, "006Megegcgcecb\'i"

    .line 114
    invoke-static {p2}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, p3}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/mob/commons/cc/v$d;

    move-result-object p1

    const-string p2, "016bPdccecedcXdci4ecegcbckec)b9cbQb"

    .line 115
    invoke-static {p2}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/String;)Lcom/mob/commons/cc/v$d;

    .line 116
    invoke-virtual {p0}, Lcom/mob/commons/cc/v$c;->a()V

    return-void
.end method

.method static synthetic b()Lcom/mob/commons/cc/l;
    .locals 1

    .line 19
    sget-object v0, Lcom/mob/commons/cc/a;->d:Lcom/mob/commons/cc/l;

    return-object v0
.end method
