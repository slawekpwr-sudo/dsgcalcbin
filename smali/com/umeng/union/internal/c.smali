.class public Lcom/umeng/union/internal/c;
.super Ljava/lang/Object;
.source "UMAdConstants.java"


# static fields
.field public static final a:Ljava/lang/String; = "clicked"

.field public static final b:Ljava/lang/String; = "load_ts"

.field public static final c:Ljava/lang/String; = "exposed_start"

.field public static final d:Ljava/lang/String; = "exposed_duration"

.field public static final e:Ljava/lang/String; = "exposed_timeout"

.field public static final f:Ljava/lang/String; = "exposed_skip"

.field public static final g:Ljava/lang/String; = "exposed_countdown"

.field public static final h:Ljava/lang/String; = "exposed_retry_times"

.field public static final i:Ljava/lang/String; = "um_union"

.field public static final j:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/16 v1, 0x1770

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/umeng/union/internal/c;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
