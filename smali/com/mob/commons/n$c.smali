.class Lcom/mob/commons/n$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mob/commons/n;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "c"
.end annotation


# static fields
.field private static final a:[Lcom/mob/commons/n$c;


# instance fields
.field private b:Ljava/lang/Runnable;

.field private c:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/mob/commons/n$c;

    .line 93
    sput-object v0, Lcom/mob/commons/n$c;->a:[Lcom/mob/commons/n$c;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    new-instance v0, Lcom/mob/commons/n$c$1;

    invoke-direct {v0, p0}, Lcom/mob/commons/n$c$1;-><init>(Lcom/mob/commons/n$c;)V

    iput-object v0, p0, Lcom/mob/commons/n$c;->b:Ljava/lang/Runnable;

    .line 103
    new-instance v0, Lcom/mob/commons/n$c$2;

    invoke-direct {v0, p0}, Lcom/mob/commons/n$c$2;-><init>(Lcom/mob/commons/n$c;)V

    iput-object v0, p0, Lcom/mob/commons/n$c;->c:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic a()Lcom/mob/commons/n$c;
    .locals 1

    .line 91
    invoke-static {}, Lcom/mob/commons/n$c;->b()Lcom/mob/commons/n$c;

    move-result-object v0

    return-object v0
.end method

.method static synthetic a(Lcom/mob/commons/n$c;)Ljava/lang/Runnable;
    .locals 0

    .line 91
    iget-object p0, p0, Lcom/mob/commons/n$c;->b:Ljava/lang/Runnable;

    return-object p0
.end method

.method private static b()Lcom/mob/commons/n$c;
    .locals 4

    .line 111
    sget-object v0, Lcom/mob/commons/n$c;->a:[Lcom/mob/commons/n$c;

    .line 112
    monitor-enter v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x2

    if-ge v1, v2, :cond_1

    .line 115
    :try_start_0
    aget-object v2, v0, v1

    if-eqz v2, :cond_0

    const/4 v3, 0x0

    .line 117
    aput-object v3, v0, v1

    .line 118
    monitor-exit v0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 121
    :cond_1
    new-instance v1, Lcom/mob/commons/n$c;

    invoke-direct {v1}, Lcom/mob/commons/n$c;-><init>()V

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 122
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method static synthetic b(Lcom/mob/commons/n$c;)Ljava/lang/Runnable;
    .locals 0

    .line 91
    iget-object p0, p0, Lcom/mob/commons/n$c;->c:Ljava/lang/Runnable;

    return-object p0
.end method

.method private c()V
    .locals 3

    .line 127
    :try_start_0
    sget-object v0, Lcom/mob/commons/n$c;->a:[Lcom/mob/commons/n$c;

    .line 128
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x2

    if-ge v1, v2, :cond_1

    .line 130
    :try_start_1
    aget-object v2, v0, v1

    if-nez v2, :cond_0

    .line 131
    aput-object p0, v0, v1

    .line 132
    monitor-exit v0

    return-void

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 135
    :cond_1
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :goto_1
    return-void
.end method

.method static synthetic c(Lcom/mob/commons/n$c;)V
    .locals 0

    .line 91
    invoke-direct {p0}, Lcom/mob/commons/n$c;->c()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 143
    invoke-static {}, Lcom/mob/commons/b;->c()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 146
    :cond_0
    invoke-static {}, Lcom/mob/MobSDK;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mob/tools/utils/DH;->requester(Landroid/content/Context;)Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    .line 147
    invoke-virtual {v0}, Lcom/mob/tools/utils/DH$RequestBuilder;->getDetailNetworkTypeForStatic()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    new-instance v1, Lcom/mob/commons/n$c$3;

    invoke-direct {v1, p0}, Lcom/mob/commons/n$c$3;-><init>(Lcom/mob/commons/n$c;)V

    .line 148
    invoke-virtual {v0, v1}, Lcom/mob/tools/utils/DH$RequestBuilder;->request(Lcom/mob/tools/utils/DH$DHResponder;)V

    return-void
.end method
