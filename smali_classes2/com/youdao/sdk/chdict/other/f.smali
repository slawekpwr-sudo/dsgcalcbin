.class public Lcom/youdao/sdk/chdict/other/f;
.super Lcom/youdao/sdk/chdict/other/g;
.source "SourceFile"


# static fields
.field private static a:Lcom/youdao/sdk/chdict/other/f;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/youdao/sdk/chdict/other/g;-><init>()V

    return-void
.end method

.method public static declared-synchronized a()Lcom/youdao/sdk/chdict/other/f;
    .locals 2

    const-class v0, Lcom/youdao/sdk/chdict/other/f;

    monitor-enter v0

    .line 26
    :try_start_0
    sget-object v1, Lcom/youdao/sdk/chdict/other/f;->a:Lcom/youdao/sdk/chdict/other/f;

    if-nez v1, :cond_0

    .line 27
    new-instance v1, Lcom/youdao/sdk/chdict/other/f;

    invoke-direct {v1}, Lcom/youdao/sdk/chdict/other/f;-><init>()V

    sput-object v1, Lcom/youdao/sdk/chdict/other/f;->a:Lcom/youdao/sdk/chdict/other/f;

    .line 29
    :cond_0
    sget-object v1, Lcom/youdao/sdk/chdict/other/f;->a:Lcom/youdao/sdk/chdict/other/f;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public declared-synchronized a(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/youdao/sdk/chdict/other/h;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    const-string v0, "select key,val from data where key=?"

    .line 34
    invoke-virtual {p0, p1}, Lcom/youdao/sdk/chdict/other/f;->a(Landroid/database/sqlite/SQLiteDatabase;)Lcom/youdao/sdk/chdict/other/e;

    move-result-object p1

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p2, v2, v3

    invoke-virtual {p1, v0, v2}, Lcom/youdao/sdk/chdict/other/e;->a(Ljava/lang/String;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 38
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 39
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 40
    aget-object v2, v0, v3

    .line 41
    aget-object v0, v0, v1

    .line 42
    new-instance v4, Lcom/youdao/sdk/chdict/other/h;

    invoke-direct {v4, v2, v0}, Lcom/youdao/sdk/chdict/other/h;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 45
    :cond_0
    monitor-exit p0

    return-object p2

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
