.class public Lcom/umeng/union/internal/s;
.super Lcom/umeng/union/internal/r;
.source "UMAdTrackApiImpl.java"


# static fields
.field private static a:Lcom/umeng/union/internal/s;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/umeng/union/internal/r;-><init>()V

    return-void
.end method

.method public static b()Lcom/umeng/union/internal/r;
    .locals 2

    .line 1
    sget-object v0, Lcom/umeng/union/internal/s;->a:Lcom/umeng/union/internal/s;

    if-nez v0, :cond_1

    .line 2
    const-class v0, Lcom/umeng/union/internal/s;

    monitor-enter v0

    .line 3
    :try_start_0
    sget-object v1, Lcom/umeng/union/internal/s;->a:Lcom/umeng/union/internal/s;

    if-nez v1, :cond_0

    .line 4
    new-instance v1, Lcom/umeng/union/internal/s;

    invoke-direct {v1}, Lcom/umeng/union/internal/s;-><init>()V

    sput-object v1, Lcom/umeng/union/internal/s;->a:Lcom/umeng/union/internal/s;

    .line 6
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 8
    :cond_1
    :goto_0
    sget-object v0, Lcom/umeng/union/internal/s;->a:Lcom/umeng/union/internal/s;

    return-object v0
.end method


# virtual methods
.method public a(Lcom/umeng/union/api/UMUnionApi$AdType;Ljava/lang/String;)V
    .locals 1

    .line 1
    new-instance v0, Lcom/umeng/union/internal/s$a;

    invoke-direct {v0, p0, p1, p2}, Lcom/umeng/union/internal/s$a;-><init>(Lcom/umeng/union/internal/s;Lcom/umeng/union/api/UMUnionApi$AdType;Ljava/lang/String;)V

    .line 11
    invoke-static {v0}, Lcom/umeng/union/internal/h;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Lcom/umeng/union/internal/p;I)V
    .locals 1

    .line 19
    new-instance v0, Lcom/umeng/union/internal/s$f;

    invoke-direct {v0, p0, p1, p2}, Lcom/umeng/union/internal/s$f;-><init>(Lcom/umeng/union/internal/s;Lcom/umeng/union/internal/p;I)V

    .line 25
    invoke-static {v0}, Lcom/umeng/union/internal/h;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Lcom/umeng/union/internal/p;Lcom/umeng/union/internal/r$a;)V
    .locals 1

    .line 12
    new-instance v0, Lcom/umeng/union/internal/s$b;

    invoke-direct {v0, p0, p1, p2}, Lcom/umeng/union/internal/s$b;-><init>(Lcom/umeng/union/internal/s;Lcom/umeng/union/internal/p;Lcom/umeng/union/internal/r$a;)V

    .line 18
    invoke-static {v0}, Lcom/umeng/union/internal/h;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Lcom/umeng/union/internal/p;Ljava/lang/String;I)V
    .locals 1

    .line 26
    new-instance v0, Lcom/umeng/union/internal/s$h;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/umeng/union/internal/s$h;-><init>(Lcom/umeng/union/internal/s;Lcom/umeng/union/internal/p;Ljava/lang/String;I)V

    .line 32
    invoke-static {v0}, Lcom/umeng/union/internal/h;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Lcom/umeng/union/internal/p;ZLcom/umeng/union/internal/r$a;)V
    .locals 1

    .line 33
    new-instance v0, Lcom/umeng/union/internal/s$i;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/umeng/union/internal/s$i;-><init>(Lcom/umeng/union/internal/s;Lcom/umeng/union/internal/p;ZLcom/umeng/union/internal/r$a;)V

    .line 39
    invoke-static {v0}, Lcom/umeng/union/internal/h;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method public b(Lcom/umeng/union/internal/p;I)V
    .locals 1

    .line 9
    new-instance v0, Lcom/umeng/union/internal/s$c;

    invoke-direct {v0, p0, p1, p2}, Lcom/umeng/union/internal/s$c;-><init>(Lcom/umeng/union/internal/s;Lcom/umeng/union/internal/p;I)V

    .line 15
    invoke-static {v0}, Lcom/umeng/union/internal/h;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method public b(Lcom/umeng/union/internal/p;Ljava/lang/String;I)V
    .locals 1

    .line 16
    new-instance v0, Lcom/umeng/union/internal/s$g;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/umeng/union/internal/s$g;-><init>(Lcom/umeng/union/internal/s;Lcom/umeng/union/internal/p;Ljava/lang/String;I)V

    .line 22
    invoke-static {v0}, Lcom/umeng/union/internal/h;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method public c(Lcom/umeng/union/internal/p;I)V
    .locals 1

    .line 1
    new-instance v0, Lcom/umeng/union/internal/s$e;

    invoke-direct {v0, p0, p1, p2}, Lcom/umeng/union/internal/s$e;-><init>(Lcom/umeng/union/internal/s;Lcom/umeng/union/internal/p;I)V

    .line 7
    invoke-static {v0}, Lcom/umeng/union/internal/h;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method public d(Lcom/umeng/union/internal/p;I)V
    .locals 1

    .line 1
    new-instance v0, Lcom/umeng/union/internal/s$d;

    invoke-direct {v0, p0, p1, p2}, Lcom/umeng/union/internal/s$d;-><init>(Lcom/umeng/union/internal/s;Lcom/umeng/union/internal/p;I)V

    .line 7
    invoke-static {v0}, Lcom/umeng/union/internal/h;->d(Ljava/lang/Runnable;)V

    return-void
.end method
