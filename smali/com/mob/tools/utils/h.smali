.class public Lcom/mob/tools/utils/h;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mob/tools/utils/h$a;
    }
.end annotation


# static fields
.field private static volatile a:Lcom/mob/tools/utils/h;


# instance fields
.field private b:Landroid/content/BroadcastReceiver;

.field private final c:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/mob/tools/utils/h$a;",
            ">;"
        }
    .end annotation
.end field

.field private volatile d:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 9

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 25
    iput-object v0, p0, Lcom/mob/tools/utils/h;->b:Landroid/content/BroadcastReceiver;

    .line 26
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/mob/tools/utils/h;->c:Ljava/util/concurrent/ConcurrentHashMap;

    const-wide/16 v0, 0x0

    .line 27
    iput-wide v0, p0, Lcom/mob/tools/utils/h;->d:J

    .line 31
    :try_start_0
    new-instance v0, Lcom/mob/tools/utils/h$1;

    invoke-direct {v0, p0}, Lcom/mob/tools/utils/h$1;-><init>(Lcom/mob/tools/utils/h;)V

    iput-object v0, p0, Lcom/mob/tools/utils/h;->b:Landroid/content/BroadcastReceiver;

    .line 36
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.net.wifi.STATE_CHANGE"

    .line 37
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 38
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x2

    if-ge v1, v2, :cond_0

    .line 39
    invoke-static {}, Lcom/mob/MobSDK;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "016AflPh8ggfkhj?khRflihXhehWfkff[h+fl"

    invoke-static {v2}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-array v6, v5, [Ljava/lang/Object;

    iget-object v7, p0, Lcom/mob/tools/utils/h;->b:Landroid/content/BroadcastReceiver;

    aput-object v7, v6, v4

    aput-object v0, v6, v3

    new-array v0, v5, [Ljava/lang/Class;

    const-class v5, Landroid/content/BroadcastReceiver;

    aput-object v5, v0, v4

    const-class v4, Landroid/content/IntentFilter;

    aput-object v4, v0, v3

    invoke-static {v1, v2, v6, v0}, Lcom/mob/tools/utils/ReflectHelper;->invokeInstanceMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;[Ljava/lang/Class;)Ljava/lang/Object;

    goto :goto_0

    .line 42
    :cond_0
    invoke-static {}, Lcom/mob/MobSDK;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "016_fl3h6ggfkhjNkhQflihPheh>fkff;hAfl"

    invoke-static {v2}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x3

    new-array v7, v6, [Ljava/lang/Object;

    iget-object v8, p0, Lcom/mob/tools/utils/h;->b:Landroid/content/BroadcastReceiver;

    aput-object v8, v7, v4

    aput-object v0, v7, v3

    const/4 v0, 0x4

    .line 43
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v7, v5

    new-array v0, v6, [Ljava/lang/Class;

    const-class v6, Landroid/content/BroadcastReceiver;

    aput-object v6, v0, v4

    const-class v4, Landroid/content/IntentFilter;

    aput-object v4, v0, v3

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v0, v5

    .line 42
    invoke-static {v1, v2, v7, v0}, Lcom/mob/tools/utils/ReflectHelper;->invokeInstanceMethod(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;[Ljava/lang/Class;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 46
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method public static a()Lcom/mob/tools/utils/h;
    .locals 2

    .line 51
    sget-object v0, Lcom/mob/tools/utils/h;->a:Lcom/mob/tools/utils/h;

    if-nez v0, :cond_1

    .line 52
    const-class v0, Lcom/mob/tools/utils/h;

    monitor-enter v0

    .line 53
    :try_start_0
    sget-object v1, Lcom/mob/tools/utils/h;->a:Lcom/mob/tools/utils/h;

    if-nez v1, :cond_0

    .line 54
    new-instance v1, Lcom/mob/tools/utils/h;

    invoke-direct {v1}, Lcom/mob/tools/utils/h;-><init>()V

    sput-object v1, Lcom/mob/tools/utils/h;->a:Lcom/mob/tools/utils/h;

    .line 56
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 58
    :cond_1
    :goto_0
    sget-object v0, Lcom/mob/tools/utils/h;->a:Lcom/mob/tools/utils/h;

    return-object v0
.end method

.method static synthetic a(Lcom/mob/tools/utils/h;)Ljava/util/concurrent/ConcurrentHashMap;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/mob/tools/utils/h;->c:Ljava/util/concurrent/ConcurrentHashMap;

    return-object p0
.end method


# virtual methods
.method public a(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5

    if-nez p2, :cond_0

    return-void

    .line 78
    :cond_0
    :try_start_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.net.wifi.STATE_CHANGE"

    .line 79
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "networkInfo"

    .line 80
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 82
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 84
    iget-wide v0, p0, Lcom/mob/tools/utils/h;->d:J

    sub-long v0, p1, v0

    const-wide/16 v2, 0x7d0

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    .line 85
    iput-wide p1, p0, Lcom/mob/tools/utils/h;->d:J

    .line 86
    invoke-static {}, Lcom/mob/commons/a/o;->a()Lcom/mob/commons/a/o;

    move-result-object p1

    const-wide/16 v0, 0x9c4

    new-instance p2, Lcom/mob/tools/utils/h$2;

    invoke-direct {p2, p0}, Lcom/mob/tools/utils/h$2;-><init>(Lcom/mob/tools/utils/h;)V

    invoke-virtual {p1, v0, v1, p2}, Lcom/mob/commons/a/o;->d(JLjava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 123
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    :cond_1
    :goto_0
    return-void
.end method

.method public a(Ljava/lang/String;Lcom/mob/tools/utils/h$a;)V
    .locals 1

    if-eqz p2, :cond_0

    if-eqz p1, :cond_0

    .line 62
    iget-object v0, p0, Lcom/mob/tools/utils/h;->c:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 63
    iget-object v0, p0, Lcom/mob/tools/utils/h;->c:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method
