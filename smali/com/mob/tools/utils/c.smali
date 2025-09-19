.class public Lcom/mob/tools/utils/c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mob/tools/utils/c$a;
    }
.end annotation


# static fields
.field private static a:Lcom/mob/tools/utils/c;


# instance fields
.field private b:Landroid/location/Location;

.field private c:Landroid/location/Location;

.field private d:Landroid/location/LocationManager;

.field private e:Landroid/location/LocationListener;

.field private f:J

.field private g:Lcom/mob/tools/utils/c$a;

.field private volatile h:Landroid/location/Location;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Lcom/mob/tools/utils/c$1;

    invoke-direct {v0, p0}, Lcom/mob/tools/utils/c$1;-><init>(Lcom/mob/tools/utils/c;)V

    iput-object v0, p0, Lcom/mob/tools/utils/c;->e:Landroid/location/LocationListener;

    return-void
.end method

.method static synthetic a(Lcom/mob/tools/utils/c;J)J
    .locals 0

    .line 21
    iput-wide p1, p0, Lcom/mob/tools/utils/c;->f:J

    return-wide p1
.end method

.method static synthetic a(Lcom/mob/tools/utils/c;Landroid/location/Location;)Landroid/location/Location;
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/mob/tools/utils/c;->c:Landroid/location/Location;

    return-object p1
.end method

.method private a(Z)Landroid/location/Location;
    .locals 4

    if-nez p1, :cond_0

    .line 295
    iget-object p1, p0, Lcom/mob/tools/utils/c;->b:Landroid/location/Location;

    if-eqz p1, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/mob/tools/utils/c;->f:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x2bf20

    cmp-long p1, v0, v2

    if-gtz p1, :cond_0

    .line 296
    new-instance p1, Landroid/location/Location;

    iget-object v0, p0, Lcom/mob/tools/utils/c;->b:Landroid/location/Location;

    invoke-direct {p1, v0}, Landroid/location/Location;-><init>(Landroid/location/Location;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method static synthetic a(Lcom/mob/tools/utils/c;)Landroid/location/LocationManager;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/mob/tools/utils/c;->d:Landroid/location/LocationManager;

    return-object p0
.end method

.method public static a()Lcom/mob/tools/utils/c;
    .locals 2

    .line 72
    sget-object v0, Lcom/mob/tools/utils/c;->a:Lcom/mob/tools/utils/c;

    if-nez v0, :cond_1

    .line 73
    const-class v0, Lcom/mob/tools/utils/c;

    monitor-enter v0

    .line 74
    :try_start_0
    sget-object v1, Lcom/mob/tools/utils/c;->a:Lcom/mob/tools/utils/c;

    if-nez v1, :cond_0

    .line 75
    new-instance v1, Lcom/mob/tools/utils/c;

    invoke-direct {v1}, Lcom/mob/tools/utils/c;-><init>()V

    sput-object v1, Lcom/mob/tools/utils/c;->a:Lcom/mob/tools/utils/c;

    .line 77
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 79
    :cond_1
    :goto_0
    sget-object v0, Lcom/mob/tools/utils/c;->a:Lcom/mob/tools/utils/c;

    return-object v0
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;J)V
    .locals 4

    .line 258
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x19

    if-gt v0, v1, :cond_0

    .line 259
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mob/tools/utils/c;->b(Landroid/content/Context;Ljava/lang/String;J)V

    goto :goto_0

    .line 262
    :cond_0
    :try_start_0
    invoke-static {p1, p2, p3, p4}, Lcom/mob/tools/a/i;->a(Landroid/content/Context;Ljava/lang/String;J)Landroid/location/Location;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 264
    new-instance v1, Landroid/location/Location;

    invoke-direct {v1, v0}, Landroid/location/Location;-><init>(Landroid/location/Location;)V

    iput-object v1, p0, Lcom/mob/tools/utils/c;->c:Landroid/location/Location;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 267
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[Unit] cur binerr "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    .line 268
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mob/tools/utils/c;->b(Landroid/content/Context;Ljava/lang/String;J)V

    :cond_1
    :goto_0
    return-void
.end method

.method private b(Landroid/content/Context;IIZ)Landroid/location/Location;
    .locals 6

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "039bcCbabhcbbgbadbKhd\'bhbdbgdfdfbgcbOcZdbcjefefecchchbfdjcgcfecbfdaeaefcjcicgeacf"

    .line 185
    invoke-static {v1}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mob/tools/utils/DH$SyncMtd;->checkPermission(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_1

    const-string v1, "041bcSbabhcbbgbadb*hdYbhbdbgdfdfbgcbYc%dbcjefefecchchbfefeacjedchecbfdaeaefcjcicgeacf"

    .line 186
    invoke-static {v1}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mob/tools/utils/DH$SyncMtd;->checkPermission(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    if-eqz v1, :cond_8

    .line 188
    iget-object v1, p0, Lcom/mob/tools/utils/c;->d:Landroid/location/LocationManager;

    if-nez v1, :cond_2

    const-string v1, "location"

    .line 189
    invoke-static {v1}, Lcom/mob/tools/utils/DH$SyncMtd;->getSystemServiceSafe(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/location/LocationManager;

    iput-object v1, p0, Lcom/mob/tools/utils/c;->d:Landroid/location/LocationManager;

    .line 191
    :cond_2
    iget-object v1, p0, Lcom/mob/tools/utils/c;->d:Landroid/location/LocationManager;

    if-nez v1, :cond_3

    return-object v0

    .line 195
    :cond_3
    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-eqz p2, :cond_4

    const/4 v1, 0x1

    goto :goto_2

    :cond_4
    const/4 v1, 0x0

    :goto_2
    if-eqz v1, :cond_5

    .line 198
    :try_start_1
    iget-object v1, p0, Lcom/mob/tools/utils/c;->d:Landroid/location/LocationManager;

    const-string v4, "gps"

    invoke-virtual {v1, v4}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, "0039ccShHdf"

    .line 199
    invoke-static {v1}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    mul-int/lit16 p2, p2, 0x3e8

    int-to-long v4, p2

    invoke-direct {p0, p1, v1, v4, v5}, Lcom/mob/tools/utils/c;->a(Landroid/content/Context;Ljava/lang/String;J)V

    goto :goto_3

    :catchall_0
    move-exception p1

    goto :goto_4

    :cond_5
    :goto_3
    if-eqz p3, :cond_6

    const/4 v2, 0x1

    :cond_6
    if-eqz v2, :cond_7

    .line 204
    iget-object p2, p0, Lcom/mob/tools/utils/c;->d:Landroid/location/LocationManager;

    const-string v1, "network"

    invoke-virtual {p2, v1}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_7

    const-string p2, "007cdgAddcbbhbj"

    .line 205
    invoke-static {p2}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    mul-int/lit16 p3, p3, 0x3e8

    int-to-long v1, p3

    invoke-direct {p0, p1, p2, v1, v2}, Lcom/mob/tools/utils/c;->a(Landroid/content/Context;Ljava/lang/String;J)V

    .line 207
    :cond_7
    monitor-exit p0

    goto :goto_5

    :goto_4
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1

    .line 210
    :cond_8
    :goto_5
    iget-object p1, p0, Lcom/mob/tools/utils/c;->c:Landroid/location/Location;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    if-nez p1, :cond_9

    if-eqz p4, :cond_9

    :try_start_3
    const-string p1, "003Hcc(hTdf"

    .line 212
    invoke-static {p1}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mob/tools/utils/c;->b(Ljava/lang/String;)Landroid/location/Location;

    move-result-object p1

    iput-object p1, p0, Lcom/mob/tools/utils/c;->c:Landroid/location/Location;

    .line 213
    iget-object p1, p0, Lcom/mob/tools/utils/c;->c:Landroid/location/Location;

    if-nez p1, :cond_9

    const-string p1, "007cdg5ddcbbhbj"

    .line 214
    invoke-static {p1}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mob/tools/utils/c;->b(Ljava/lang/String;)Landroid/location/Location;

    move-result-object p1

    iput-object p1, p0, Lcom/mob/tools/utils/c;->c:Landroid/location/Location;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_6

    :catchall_1
    move-exception p1

    .line 217
    :try_start_4
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/mob/tools/log/NLog;->w(Ljava/lang/Throwable;)I

    .line 221
    :cond_9
    :goto_6
    iget-object p1, p0, Lcom/mob/tools/utils/c;->c:Landroid/location/Location;

    if-eqz p1, :cond_a

    .line 222
    new-instance p1, Landroid/location/Location;

    iget-object p2, p0, Lcom/mob/tools/utils/c;->c:Landroid/location/Location;

    invoke-direct {p1, p2}, Landroid/location/Location;-><init>(Landroid/location/Location;)V

    iput-object p1, p0, Lcom/mob/tools/utils/c;->b:Landroid/location/Location;

    .line 224
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/mob/tools/utils/c;->f:J

    .line 225
    new-instance p1, Landroid/location/Location;

    iget-object p2, p0, Lcom/mob/tools/utils/c;->c:Landroid/location/Location;

    invoke-direct {p1, p2}, Landroid/location/Location;-><init>(Landroid/location/Location;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 227
    :try_start_5
    iput-object v0, p0, Lcom/mob/tools/utils/c;->c:Landroid/location/Location;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_8

    :catchall_2
    move-exception p2

    move-object v0, p1

    move-object p1, p2

    goto :goto_7

    :catchall_3
    move-exception p1

    .line 230
    :goto_7
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    :cond_a
    move-object p1, v0

    :goto_8
    return-object p1
.end method

.method static synthetic b(Lcom/mob/tools/utils/c;Landroid/location/Location;)Landroid/location/Location;
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/mob/tools/utils/c;->b:Landroid/location/Location;

    return-object p1
.end method

.method private b(Ljava/lang/String;)Landroid/location/Location;
    .locals 2

    .line 237
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x19

    if-gt v0, v1, :cond_0

    .line 239
    :try_start_0
    invoke-static {}, Lcom/mob/MobSDK;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mob/tools/a/m;->a(Landroid/content/Context;)Lcom/mob/tools/a/m;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/a/m;->a()Lcom/mob/tools/a/l;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/mob/tools/a/l;->b(Ljava/lang/String;)Landroid/location/Location;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 241
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    goto :goto_0

    .line 245
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/mob/MobSDK;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/mob/tools/a/i;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/location/Location;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    .line 248
    :catchall_1
    :try_start_2
    invoke-static {}, Lcom/mob/MobSDK;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mob/tools/a/m;->a(Landroid/content/Context;)Lcom/mob/tools/a/m;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/a/m;->a()Lcom/mob/tools/a/l;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/mob/tools/a/l;->b(Ljava/lang/String;)Landroid/location/Location;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception p1

    .line 250
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    :goto_0
    const/4 p1, 0x0

    :goto_1
    return-object p1
.end method

.method private b(Landroid/content/Context;Ljava/lang/String;J)V
    .locals 6

    .line 275
    :try_start_0
    invoke-static {p1}, Lcom/mob/tools/a/m;->a(Landroid/content/Context;)Lcom/mob/tools/a/m;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/m;->a()Lcom/mob/tools/a/l;

    move-result-object v0

    const-wide/16 v2, 0x3e8

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/mob/tools/utils/c;->e:Landroid/location/LocationListener;

    move-object v1, p2

    invoke-interface/range {v0 .. v5}, Lcom/mob/tools/a/l;->a(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    .line 276
    invoke-virtual {p0, p3, p4}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 278
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    .line 281
    :goto_0
    iget-object p1, p0, Lcom/mob/tools/utils/c;->d:Landroid/location/LocationManager;

    iget-object p2, p0, Lcom/mob/tools/utils/c;->e:Landroid/location/LocationListener;

    invoke-virtual {p1, p2}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    return-void
.end method

.method static synthetic b(Lcom/mob/tools/utils/c;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/mob/tools/utils/c;->e()V

    return-void
.end method

.method private d()V
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "039bc8babhcbbgbadbHhd9bhbdbgdfdfbgcb6cJdbcjefefecchchbfdjcgcfecbfdaeaefcjcicgeacf"

    .line 108
    invoke-static {v1}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mob/tools/utils/DH$SyncMtd;->checkPermission(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 110
    iget-object v1, p0, Lcom/mob/tools/utils/c;->d:Landroid/location/LocationManager;

    if-nez v1, :cond_0

    const-string v1, "location"

    .line 111
    invoke-static {v1}, Lcom/mob/tools/utils/DH$SyncMtd;->getSystemServiceSafe(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/location/LocationManager;

    iput-object v1, p0, Lcom/mob/tools/utils/c;->d:Landroid/location/LocationManager;

    .line 113
    :cond_0
    iget-object v1, p0, Lcom/mob/tools/utils/c;->d:Landroid/location/LocationManager;

    if-nez v1, :cond_1

    return-void

    .line 116
    :cond_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-ge v1, v2, :cond_2

    .line 117
    invoke-static {}, Lcom/mob/commons/a/o;->a()Lcom/mob/commons/a/o;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mob/commons/a/o;->b()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/mob/tools/utils/c$2;

    invoke-direct {v2, p0}, Lcom/mob/tools/utils/c$2;-><init>(Lcom/mob/tools/utils/c;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 137
    :cond_2
    iget-object v1, p0, Lcom/mob/tools/utils/c;->d:Landroid/location/LocationManager;

    new-instance v2, Lcom/mob/tools/utils/c$3;

    invoke-direct {v2, p0}, Lcom/mob/tools/utils/c$3;-><init>(Lcom/mob/tools/utils/c;)V

    .line 143
    invoke-static {}, Lcom/mob/commons/a/o;->a()Lcom/mob/commons/a/o;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mob/commons/a/o;->b()Landroid/os/Handler;

    move-result-object v3

    .line 137
    invoke-virtual {v1, v2, v3}, Landroid/location/LocationManager;->registerGnssStatusCallback(Landroid/location/GnssStatus$Callback;Landroid/os/Handler;)Z

    .line 144
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v1

    const-string v2, "[cl] rg sus >= 31"

    new-array v3, v0, [Ljava/lang/Object;

    invoke-virtual {v1, v2, v3}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 148
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "[cl]"

    aput-object v4, v3, v0

    const-string v0, "%s"

    invoke-virtual {v2, v1, v0, v3}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;Ljava/lang/Object;[Ljava/lang/Object;)I

    :cond_3
    :goto_0
    return-void
.end method

.method private e()V
    .locals 5

    .line 319
    :try_start_0
    iget-object v0, p0, Lcom/mob/tools/utils/c;->g:Lcom/mob/tools/utils/c$a;

    if-eqz v0, :cond_0

    .line 320
    iget-object v0, p0, Lcom/mob/tools/utils/c;->g:Lcom/mob/tools/utils/c$a;

    invoke-interface {v0}, Lcom/mob/tools/utils/c$a;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 323
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, "[cl]"

    aput-object v4, v2, v3

    const-string v3, "%s"

    invoke-virtual {v1, v0, v3, v2}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;Ljava/lang/Object;[Ljava/lang/Object;)I

    :cond_0
    :goto_0
    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;IIZ)Landroid/location/Location;
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    .line 96
    invoke-virtual/range {v0 .. v5}, Lcom/mob/tools/utils/c;->a(Landroid/content/Context;IIZZ)Landroid/location/Location;

    move-result-object p1

    return-object p1
.end method

.method public a(Landroid/content/Context;IIZZ)Landroid/location/Location;
    .locals 2

    .line 168
    invoke-direct {p0, p5}, Lcom/mob/tools/utils/c;->a(Z)Landroid/location/Location;

    move-result-object v0

    if-nez v0, :cond_1

    .line 171
    const-class v1, Lcom/mob/tools/utils/c;

    monitor-enter v1

    .line 172
    :try_start_0
    invoke-direct {p0, p5}, Lcom/mob/tools/utils/c;->a(Z)Landroid/location/Location;

    move-result-object p5

    if-nez p5, :cond_0

    .line 174
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/mob/tools/utils/c;->b(Landroid/content/Context;IIZ)Landroid/location/Location;

    move-result-object p1

    move-object v0, p1

    goto :goto_0

    :cond_0
    move-object v0, p5

    .line 176
    :goto_0
    monitor-exit v1

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_1
    :goto_1
    return-object v0
.end method

.method public a(Landroid/location/Location;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 309
    iput-object p1, p0, Lcom/mob/tools/utils/c;->h:Landroid/location/Location;

    :cond_0
    return-void
.end method

.method public a(Lcom/mob/tools/utils/c$a;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/mob/tools/utils/c;->g:Lcom/mob/tools/utils/c$a;

    .line 100
    invoke-direct {p0}, Lcom/mob/tools/utils/c;->d()V

    return-void
.end method

.method public a(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "003XccLhEdf"

    .line 336
    invoke-static {v1}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 337
    invoke-static {}, Lcom/mob/MobSDK;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object v1

    const-string v2, "039bc6babhcbbgbadbQhdFbhbdbgdfdfbgcb3c,dbcjefefecchchbfdjcgcfecbfdaeaefcjcicgeacf"

    invoke-static {v2}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/mob/tools/a/a;->h(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    :cond_0
    const-string v1, "007cdg*ddcbbhbj"

    .line 338
    invoke-static {v1}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 339
    invoke-static {}, Lcom/mob/MobSDK;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object v1

    const-string v2, "039bcJbabhcbbgbadb:hdXbhbdbgdfdfbgcbZcQdbcjefefecchchbfdjcgcfecbfdaeaefcjcicgeacf"

    invoke-static {v2}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/mob/tools/a/a;->h(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    const-string v1, "007cdg@ddcbbhbj"

    .line 340
    invoke-static {v1}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 341
    invoke-static {}, Lcom/mob/MobSDK;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    const-string v1, "041bcKbabhcbbgbadb*hd%bhbdbgdfdfbgcb7c>dbcjefefecchchbfefeacjedchecbfdaeaefcjcicgeacf"

    invoke-static {v1}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Lcom/mob/tools/a/a;->h(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_3

    :cond_2
    const/4 v0, 0x1

    :cond_3
    return v0

    :catchall_0
    move-exception p1

    .line 343
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    return v0
.end method

.method public b()Landroid/location/Location;
    .locals 1

    .line 314
    iget-object v0, p0, Lcom/mob/tools/utils/c;->h:Landroid/location/Location;

    return-object v0
.end method

.method public c()Landroid/location/Location;
    .locals 1

    const-string v0, "003%ccVh)df"

    .line 330
    invoke-static {v0}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mob/tools/utils/c;->b(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v0

    return-object v0
.end method
