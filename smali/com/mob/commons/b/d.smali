.class public Lcom/mob/commons/b/d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mob/commons/b/d$a;
    }
.end annotation


# static fields
.field private static a:Lcom/mob/commons/b/f;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)Lcom/mob/commons/b/d$a;
    .locals 5

    .line 115
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 116
    invoke-static {}, Lcom/mob/commons/b/d$a;->values()[Lcom/mob/commons/b/d$a;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 117
    invoke-static {v3}, Lcom/mob/commons/b/d$a;->a(Lcom/mob/commons/b/d$a;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-static {v3}, Lcom/mob/commons/b/d$a;->a(Lcom/mob/commons/b/d$a;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-object v3

    .line 122
    :cond_2
    invoke-static {}, Lcom/mob/commons/b/d;->a()Z

    move-result p0

    if-nez p0, :cond_4

    invoke-static {}, Lcom/mob/commons/b/d;->b()Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_2

    .line 125
    :cond_3
    sget-object p0, Lcom/mob/commons/b/d$a;->a:Lcom/mob/commons/b/d$a;

    return-object p0

    .line 123
    :cond_4
    :goto_2
    sget-object p0, Lcom/mob/commons/b/d$a;->o:Lcom/mob/commons/b/d$a;

    return-object p0
.end method

.method public static a(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    :try_start_0
    const-string v0, "027fg5feflgffkfehfgfhjhfglfmhj:khBfhikflgfNlh\'fl;kMfk?h^hj"

    .line 157
    invoke-static {v0}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "003=gg-hk"

    .line 158
    invoke-static {v1}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 159
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    const/4 v1, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v5

    .line 160
    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const-string p0, ""

    return-object p0
.end method

.method public static declared-synchronized a(Landroid/content/Context;)V
    .locals 3

    const-class v0, Lcom/mob/commons/b/d;

    monitor-enter v0

    .line 18
    :try_start_0
    sget-object v1, Lcom/mob/commons/b/d;->a:Lcom/mob/commons/b/f;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 19
    monitor-exit v0

    return-void

    .line 22
    :cond_0
    :try_start_1
    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sget-object v2, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/mob/commons/b/d;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/mob/commons/b/d$a;

    move-result-object v1

    .line 23
    sget-object v2, Lcom/mob/commons/b/d$a;->a:Lcom/mob/commons/b/d$a;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v1, v2, :cond_1

    .line 25
    monitor-exit v0

    return-void

    .line 28
    :cond_1
    :try_start_2
    sget-object v2, Lcom/mob/commons/b/d$1;->a:[I

    invoke-virtual {v1}, Lcom/mob/commons/b/d$a;->ordinal()I

    move-result v1

    aget v1, v2, v1

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 75
    :pswitch_0
    new-instance v1, Lcom/mob/commons/b/n;

    invoke-direct {v1, p0}, Lcom/mob/commons/b/n;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/mob/commons/b/d;->a:Lcom/mob/commons/b/f;

    goto :goto_0

    .line 69
    :pswitch_1
    new-instance v1, Lcom/mob/commons/b/i;

    invoke-direct {v1, p0}, Lcom/mob/commons/b/i;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/mob/commons/b/d;->a:Lcom/mob/commons/b/f;

    goto :goto_0

    .line 65
    :pswitch_2
    new-instance v1, Lcom/mob/commons/b/g;

    invoke-direct {v1, p0}, Lcom/mob/commons/b/g;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/mob/commons/b/d;->a:Lcom/mob/commons/b/f;

    goto :goto_0

    .line 60
    :pswitch_3
    new-instance v1, Lcom/mob/commons/b/k;

    invoke-direct {v1, p0}, Lcom/mob/commons/b/k;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/mob/commons/b/d;->a:Lcom/mob/commons/b/f;

    goto :goto_0

    .line 56
    :pswitch_4
    new-instance v1, Lcom/mob/commons/b/a;

    invoke-direct {v1, p0}, Lcom/mob/commons/b/a;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/mob/commons/b/d;->a:Lcom/mob/commons/b/f;

    goto :goto_0

    .line 52
    :pswitch_5
    new-instance v1, Lcom/mob/commons/b/h;

    invoke-direct {v1, p0}, Lcom/mob/commons/b/h;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/mob/commons/b/d;->a:Lcom/mob/commons/b/f;

    goto :goto_0

    .line 47
    :pswitch_6
    new-instance v1, Lcom/mob/commons/b/j;

    invoke-direct {v1, p0}, Lcom/mob/commons/b/j;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/mob/commons/b/d;->a:Lcom/mob/commons/b/f;

    goto :goto_0

    .line 41
    :pswitch_7
    new-instance v1, Lcom/mob/commons/b/e;

    invoke-direct {v1, p0}, Lcom/mob/commons/b/e;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/mob/commons/b/d;->a:Lcom/mob/commons/b/f;

    goto :goto_0

    .line 36
    :pswitch_8
    new-instance v1, Lcom/mob/commons/b/l;

    invoke-direct {v1, p0}, Lcom/mob/commons/b/l;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/mob/commons/b/d;->a:Lcom/mob/commons/b/f;

    goto :goto_0

    .line 32
    :pswitch_9
    new-instance v1, Lcom/mob/commons/b/m;

    invoke-direct {v1, p0}, Lcom/mob/commons/b/m;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/mob/commons/b/d;->a:Lcom/mob/commons/b/f;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 79
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private static a()Z
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "021Dflgfhfhgfifk$i.fehfghfl,hhCfh@hNhfBif8hgQhi"

    .line 135
    invoke-static {v1}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mob/commons/b/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 136
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "008Xhnihigigiligiegl"

    invoke-static {v2}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :catchall_0
    :cond_0
    return v0
.end method

.method private static b()Z
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "015Eflgfhfhjhjfifkhf$lBflgffefi(ek"

    .line 149
    invoke-static {v1}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mob/commons/b/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 150
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "0070fi%gLfn:gWgfhh9g"

    invoke-static {v2}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    const/4 v0, 0x1

    :catchall_0
    :cond_0
    return v0
.end method

.method public static b(Landroid/content/Context;)Z
    .locals 0

    .line 82
    invoke-static {p0}, Lcom/mob/commons/b/d;->a(Landroid/content/Context;)V

    .line 83
    sget-object p0, Lcom/mob/commons/b/d;->a:Lcom/mob/commons/b/f;

    if-eqz p0, :cond_0

    .line 84
    invoke-virtual {p0}, Lcom/mob/commons/b/f;->e()Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static c(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    .line 90
    invoke-static {p0}, Lcom/mob/commons/b/d;->a(Landroid/content/Context;)V

    .line 91
    sget-object p0, Lcom/mob/commons/b/d;->a:Lcom/mob/commons/b/f;

    if-eqz p0, :cond_0

    .line 92
    invoke-virtual {p0}, Lcom/mob/commons/b/f;->d()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static d(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 98
    invoke-static {p0}, Lcom/mob/commons/b/d;->a(Landroid/content/Context;)V

    .line 99
    sget-object p0, Lcom/mob/commons/b/d;->a:Lcom/mob/commons/b/f;

    if-eqz p0, :cond_0

    .line 100
    invoke-virtual {p0}, Lcom/mob/commons/b/f;->d()Ljava/lang/String;

    move-result-object p0

    .line 101
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 103
    :try_start_0
    invoke-static {}, Lcom/mob/tools/utils/DH$SyncMtd;->getManufacturer()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mob/tools/utils/Data;->MD5(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 104
    invoke-static {v0, p0}, Lcom/mob/tools/utils/Data;->AES128Encode(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception v0

    .line 106
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method
