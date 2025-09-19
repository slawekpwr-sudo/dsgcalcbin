.class public Lcom/umeng/union/UMUnionProvider;
.super Landroid/content/ContentProvider;
.source "UMUnionProvider.java"


# static fields
.field private static final a:Ljava/lang/String; = "Provider"

.field private static final b:I = 0x2

.field private static final c:I = 0xb


# instance fields
.field private final d:Landroid/content/UriMatcher;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 17
    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    iput-object v0, p0, Lcom/umeng/union/UMUnionProvider;->d:Landroid/content/UriMatcher;

    return-void
.end method

.method private static a(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".umeng.union"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static b(Landroid/content/Context;)Landroid/net/Uri;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "content://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/umeng/union/UMUnionProvider;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/sp"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method public static c(Landroid/content/Context;)Landroid/net/Uri;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "content://"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/umeng/union/UMUnionProvider;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "/ua"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 2

    const/4 p2, 0x2

    const/4 v0, 0x0

    .line 1
    :try_start_0
    iget-object v1, p0, Lcom/umeng/union/UMUnionProvider;->d:Landroid/content/UriMatcher;

    invoke-virtual {v1, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result p1

    if-ne p1, p2, :cond_2

    if-eqz p3, :cond_1

    .line 2
    array-length p1, p3

    if-nez p1, :cond_0

    goto :goto_0

    .line 5
    :cond_0
    invoke-static {}, Lcom/umeng/union/internal/q0;->b()Lcom/umeng/union/internal/q0;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/umeng/union/internal/q0;->a([Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :cond_1
    :goto_0
    return v0

    :catchall_0
    move-exception p1

    new-array p2, p2, [Ljava/lang/Object;

    const-string p3, "delete() "

    aput-object p3, p2, v0

    .line 8
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x1

    aput-object p1, p2, p3

    const-string p1, "Provider"

    invoke-static {p1, p2}, Lcom/umeng/union/common/UMUnionLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2
    return v0
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/umeng/union/UMUnionProvider;->d:Landroid/content/UriMatcher;

    invoke-virtual {v0, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result p1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const/16 v0, 0xb

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    const-string/jumbo p1, "union"

    return-object p1
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 3

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 1
    :try_start_0
    iget-object v2, p0, Lcom/umeng/union/UMUnionProvider;->d:Landroid/content/UriMatcher;

    invoke-virtual {v2, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result p1

    if-ne p1, v0, :cond_1

    if-nez p2, :cond_0

    return-object v1

    :cond_0
    const-string p1, "k"

    .line 5
    invoke-virtual {p2, p1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v2, "v"

    .line 6
    invoke-virtual {p2, v2}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 7
    invoke-static {}, Lcom/umeng/union/internal/q0;->b()Lcom/umeng/union/internal/q0;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Lcom/umeng/union/internal/q0;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception p1

    new-array p2, v0, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v2, "insert() "

    aput-object v2, p2, v0

    .line 11
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    aput-object p1, p2, v0

    const-string p1, "Provider"

    invoke-static {p1, p2}, Lcom/umeng/union/common/UMUnionLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    return-object v1
.end method

.method public onCreate()Z
    .locals 6

    const/4 v0, 0x1

    const/4 v1, 0x2

    .line 1
    :try_start_0
    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 2
    invoke-static {v2}, Lcom/umeng/union/internal/y;->b(Landroid/content/Context;)V

    .line 3
    invoke-static {v2}, Lcom/umeng/union/UMUnionProvider;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 4
    iget-object v4, p0, Lcom/umeng/union/UMUnionProvider;->d:Landroid/content/UriMatcher;

    invoke-static {v2}, Lcom/umeng/union/UMUnionProvider;->b(Landroid/content/Context;)Landroid/net/Uri;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v3, v5, v1}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 5
    iget-object v4, p0, Lcom/umeng/union/UMUnionProvider;->d:Landroid/content/UriMatcher;

    invoke-static {v2}, Lcom/umeng/union/UMUnionProvider;->c(Landroid/content/Context;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0xb

    invoke-virtual {v4, v3, v2, v5}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, "onCreate() "

    aput-object v4, v1, v3

    .line 7
    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    const-string v2, "Provider"

    invoke-static {v2, v1}, Lcom/umeng/union/common/UMUnionLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return v0
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 6

    const/4 p2, 0x2

    const/4 p3, 0x1

    const/4 p5, 0x0

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/umeng/union/UMUnionProvider;->d:Landroid/content/UriMatcher;

    invoke-virtual {v0, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result p1

    if-eq p1, p2, :cond_1

    const/16 p4, 0xb

    if-eq p1, p4, :cond_0

    goto/16 :goto_3

    :cond_0
    const-string/jumbo p1, "ua"

    .line 3
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    .line 4
    new-instance p4, Landroid/database/MatrixCursor;

    invoke-direct {p4, p1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    new-array p1, p3, [Ljava/lang/Object;

    .line 6
    invoke-static {}, Lcom/umeng/union/internal/w0;->b()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, p5

    .line 7
    invoke-virtual {p4, p1}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    return-object p4

    :cond_1
    const-string p1, "k"

    const-string/jumbo v0, "v"

    .line 11
    filled-new-array {p1, v0}, [Ljava/lang/String;

    move-result-object p1

    .line 12
    new-instance v0, Landroid/database/MatrixCursor;

    invoke-direct {v0, p1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 13
    invoke-static {}, Lcom/umeng/union/internal/q0;->b()Lcom/umeng/union/internal/q0;

    move-result-object p1

    invoke-virtual {p1}, Lcom/umeng/union/internal/q0;->a()Ljava/util/Map;

    move-result-object p1

    if-eqz p4, :cond_5

    .line 14
    array-length v1, p4

    if-nez v1, :cond_2

    goto :goto_1

    .line 26
    :cond_2
    array-length v1, p4

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    aget-object v3, p4, v2

    .line 27
    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 28
    instance-of v5, v4, Ljava/lang/String;

    if-eqz v5, :cond_3

    new-array v5, p2, [Ljava/lang/Object;

    aput-object v3, v5, p5

    aput-object v4, v5, p3

    .line 32
    invoke-virtual {v0, v5}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return-object v0

    .line 33
    :cond_5
    :goto_1
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p4

    invoke-interface {p4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :cond_6
    :goto_2
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 34
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 35
    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :cond_6

    new-array v3, p2, [Ljava/lang/Object;

    aput-object v1, v3, p5

    aput-object v2, v3, p3

    .line 39
    invoke-virtual {v0, v3}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :cond_7
    return-object v0

    :catchall_0
    move-exception p1

    new-array p2, p2, [Ljava/lang/Object;

    const-string p4, "query() "

    aput-object p4, p2, p5

    .line 59
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p2, p3

    const-string p1, "Provider"

    invoke-static {p1, p2}, Lcom/umeng/union/common/UMUnionLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_3
    const/4 p1, 0x0

    return-object p1
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 3

    const/4 p3, 0x1

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 1
    :try_start_0
    iget-object v2, p0, Lcom/umeng/union/UMUnionProvider;->d:Landroid/content/UriMatcher;

    invoke-virtual {v2, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result p1

    if-ne p1, v0, :cond_3

    if-nez p2, :cond_0

    return v1

    :cond_0
    if-eqz p4, :cond_2

    .line 5
    array-length p1, p4

    if-nez p1, :cond_1

    goto :goto_0

    .line 8
    :cond_1
    aget-object p1, p4, v1

    const-string/jumbo p4, "v"

    .line 9
    invoke-virtual {p2, p4}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 10
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p4

    if-nez p4, :cond_2

    .line 11
    invoke-static {}, Lcom/umeng/union/internal/q0;->b()Lcom/umeng/union/internal/q0;

    move-result-object p4

    invoke-virtual {p4, p1, p2}, Lcom/umeng/union/internal/q0;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p3

    :cond_2
    :goto_0
    return v1

    :catchall_0
    move-exception p1

    new-array p2, v0, [Ljava/lang/Object;

    const-string/jumbo p4, "update() "

    aput-object p4, p2, v1

    .line 17
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p2, p3

    const-string p1, "Provider"

    invoke-static {p1, p2}, Lcom/umeng/union/common/UMUnionLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3
    return v1
.end method
