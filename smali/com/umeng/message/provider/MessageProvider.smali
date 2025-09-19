.class public Lcom/umeng/message/provider/MessageProvider;
.super Landroid/content/ContentProvider;
.source "MessageProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/message/provider/MessageProvider$b;,
        Lcom/umeng/message/provider/MessageProvider$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "MessageProvider"

.field private static final e:I = 0x1

.field private static final f:I = 0x2

.field private static final g:I = 0x3

.field private static final h:I = 0x4

.field private static final i:I = 0x5

.field private static final j:I = 0x6

.field private static final k:I = 0x7

.field private static final l:I = 0x8

.field private static final m:I = 0x9

.field private static final n:I = 0xa

.field private static final o:I = 0xb


# instance fields
.field private final b:Landroid/content/UriMatcher;

.field private c:Lcom/umeng/message/provider/MessageProvider$a;

.field private d:Lcom/umeng/message/provider/MessageProvider$b;

.field private p:Landroid/content/SharedPreferences;

.field private q:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 33
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 36
    new-instance v0, Landroid/content/UriMatcher;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Landroid/content/UriMatcher;-><init>(I)V

    iput-object v0, p0, Lcom/umeng/message/provider/MessageProvider;->b:Landroid/content/UriMatcher;

    const/4 v0, 0x0

    .line 54
    iput-object v0, p0, Lcom/umeng/message/provider/MessageProvider;->q:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public applyBatch(Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/content/ContentProviderOperation;",
            ">;)[",
            "Landroid/content/ContentProviderResult;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/content/OperationApplicationException;
        }
    .end annotation

    const-string v0, "notifyChange endTransaction..uri:"

    const-string v1, "MessageProvider"

    .line 577
    iget-object v2, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    if-nez v2, :cond_0

    .line 578
    invoke-super {p0, p1}, Landroid/content/ContentProvider;->applyBatch(Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;

    move-result-object p1

    return-object p1

    .line 580
    :cond_0
    invoke-virtual {v2}, Lcom/umeng/message/provider/MessageProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    if-nez v2, :cond_1

    .line 582
    invoke-super {p0, p1}, Landroid/content/ContentProvider;->applyBatch(Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 585
    :try_start_0
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 586
    invoke-super {p0, p1}, Landroid/content/ContentProvider;->applyBatch(Ljava/util/ArrayList;)[Landroid/content/ContentProviderResult;

    move-result-object v6

    .line 587
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 590
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 593
    :try_start_1
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move-object v2, v5

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/ContentProviderOperation;

    .line 594
    invoke-virtual {v7}, Landroid/content/ContentProviderOperation;->getUri()Landroid/net/Uri;

    move-result-object v8

    invoke-virtual {v8, v2}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    goto :goto_0

    .line 597
    :cond_2
    invoke-virtual {v7}, Landroid/content/ContentProviderOperation;->getUri()Landroid/net/Uri;

    move-result-object v2

    .line 598
    invoke-virtual {p0}, Lcom/umeng/message/provider/MessageProvider;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    invoke-virtual {v7}, Landroid/content/ContentProviderOperation;->getUri()Landroid/net/Uri;

    move-result-object v9

    invoke-virtual {v8, v9, v5}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    new-array v8, v4, [Ljava/lang/Object;

    .line 599
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Landroid/content/ContentProviderOperation;->getUri()Landroid/net/Uri;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v8, v3

    invoke-static {v1, v8}, Lcom/umeng/message/common/UPLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_3
    return-object v6

    :catchall_1
    move-exception v6

    .line 590
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 593
    :try_start_2
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move-object v2, v5

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/ContentProviderOperation;

    .line 594
    invoke-virtual {v7}, Landroid/content/ContentProviderOperation;->getUri()Landroid/net/Uri;

    move-result-object v8

    invoke-virtual {v8, v2}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    goto :goto_1

    .line 597
    :cond_4
    invoke-virtual {v7}, Landroid/content/ContentProviderOperation;->getUri()Landroid/net/Uri;

    move-result-object v2

    .line 598
    invoke-virtual {p0}, Lcom/umeng/message/provider/MessageProvider;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    invoke-virtual {v7}, Landroid/content/ContentProviderOperation;->getUri()Landroid/net/Uri;

    move-result-object v9

    invoke-virtual {v8, v9, v5}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    new-array v8, v4, [Ljava/lang/Object;

    .line 599
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Landroid/content/ContentProviderOperation;->getUri()Landroid/net/Uri;

    move-result-object v7

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v8, v3

    invoke-static {v1, v8}, Lcom/umeng/message/common/UPLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    .line 603
    :catchall_2
    :cond_5
    throw v6
.end method

.method public delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 4

    const/4 v0, 0x0

    .line 391
    :try_start_0
    iget-object v1, p0, Lcom/umeng/message/provider/MessageProvider;->b:Landroid/content/UriMatcher;

    invoke-virtual {v1, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const-string v2, "MsgAlias"

    const/4 v3, 0x0

    packed-switch v1, :pswitch_data_0

    :pswitch_0
    const/4 p2, 0x0

    goto/16 :goto_2

    .line 474
    :pswitch_1
    :try_start_1
    iget-object v1, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    if-nez v1, :cond_0

    return v0

    .line 477
    :cond_0
    iget-object v1, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    invoke-virtual {v1}, Lcom/umeng/message/provider/MessageProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    const-string v2, "InAppLogStore"

    .line 481
    invoke-virtual {v1, v2, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p2

    goto/16 :goto_2

    .line 463
    :pswitch_2
    iget-object v1, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    if-nez v1, :cond_2

    return v0

    .line 466
    :cond_2
    iget-object v1, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    invoke-virtual {v1}, Lcom/umeng/message/provider/MessageProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    if-nez v1, :cond_3

    return v0

    :cond_3
    const-string v2, "MsgLogIdTypeStoreForAgoo"

    .line 470
    invoke-virtual {v1, v2, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p2

    goto/16 :goto_2

    .line 452
    :pswitch_3
    iget-object v1, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    if-nez v1, :cond_4

    return v0

    .line 455
    :cond_4
    iget-object v1, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    invoke-virtual {v1}, Lcom/umeng/message/provider/MessageProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    if-nez v1, :cond_5

    return v0

    :cond_5
    const-string v2, "MsgLogStoreForAgoo"

    .line 459
    invoke-virtual {v1, v2, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p2

    goto/16 :goto_2

    .line 441
    :pswitch_4
    iget-object v1, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    if-nez v1, :cond_6

    return v0

    .line 444
    :cond_6
    iget-object v1, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    invoke-virtual {v1}, Lcom/umeng/message/provider/MessageProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    if-nez v1, :cond_7

    return v0

    :cond_7
    const-string v2, "MsgLogIdTypeStore"

    .line 448
    invoke-virtual {v1, v2, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p2

    goto :goto_2

    .line 430
    :pswitch_5
    iget-object v1, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    if-nez v1, :cond_8

    return v0

    .line 433
    :cond_8
    iget-object v1, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    invoke-virtual {v1}, Lcom/umeng/message/provider/MessageProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    if-nez v1, :cond_9

    return v0

    :cond_9
    const-string v2, "MsgLogStore"

    .line 437
    invoke-virtual {v1, v2, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p2

    goto :goto_2

    .line 419
    :pswitch_6
    iget-object p2, p0, Lcom/umeng/message/provider/MessageProvider;->c:Lcom/umeng/message/provider/MessageProvider$a;

    if-nez p2, :cond_a

    return v0

    .line 422
    :cond_a
    iget-object p2, p0, Lcom/umeng/message/provider/MessageProvider;->c:Lcom/umeng/message/provider/MessageProvider$a;

    invoke-virtual {p2}, Lcom/umeng/message/provider/MessageProvider$a;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p2

    if-nez p2, :cond_b

    return v0

    .line 426
    :cond_b
    invoke-virtual {p2, v2, v3, v3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p2

    goto :goto_2

    .line 408
    :pswitch_7
    iget-object v1, p0, Lcom/umeng/message/provider/MessageProvider;->c:Lcom/umeng/message/provider/MessageProvider$a;

    if-nez v1, :cond_c

    return v0

    .line 411
    :cond_c
    iget-object v1, p0, Lcom/umeng/message/provider/MessageProvider;->c:Lcom/umeng/message/provider/MessageProvider$a;

    invoke-virtual {v1}, Lcom/umeng/message/provider/MessageProvider$a;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    if-nez v1, :cond_d

    return v0

    .line 415
    :cond_d
    invoke-virtual {v1, v2, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p2

    goto :goto_2

    .line 393
    :pswitch_8
    iget-object p1, p0, Lcom/umeng/message/provider/MessageProvider;->p:Landroid/content/SharedPreferences;

    if-nez p1, :cond_e

    return v0

    :cond_e
    if-eqz p3, :cond_11

    .line 396
    array-length p1, p3

    if-nez p1, :cond_f

    goto :goto_1

    .line 399
    :cond_f
    iget-object p1, p0, Lcom/umeng/message/provider/MessageProvider;->p:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 400
    array-length p2, p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v1, p2, :cond_10

    :try_start_2
    aget-object v3, p3, v1

    .line 401
    invoke-interface {p1, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 404
    :cond_10
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return v2

    :catchall_0
    move-exception p1

    move p2, v2

    goto :goto_3

    :cond_11
    :goto_1
    return v0

    :goto_2
    if-eqz p2, :cond_12

    .line 488
    :try_start_3
    invoke-virtual {p0}, Lcom/umeng/message/provider/MessageProvider;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p3

    invoke-virtual {p3, p1, v3}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception p1

    goto :goto_3

    :catchall_2
    move-exception p1

    const/4 p2, 0x0

    :goto_3
    const/4 p3, 0x2

    new-array p3, p3, [Ljava/lang/Object;

    const-string v1, "delete() "

    aput-object v1, p3, v0

    .line 491
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    aput-object p1, p3, v0

    const-string p1, "MessageProvider"

    invoke-static {p1, p3}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_12
    :goto_4
    return p2

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public getType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 1

    .line 225
    iget-object v0, p0, Lcom/umeng/message/provider/MessageProvider;->b:Landroid/content/UriMatcher;

    invoke-virtual {v0, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    const/16 v0, 0xb

    if-eq p1, v0, :cond_0

    const/4 v0, 0x7

    if-eq p1, v0, :cond_0

    const/16 v0, 0x8

    if-eq p1, v0, :cond_0

    const/16 v0, 0x9

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    const-string/jumbo p1, "vnd.android.cursor.dir/vnd.umeng.message"

    return-object p1
.end method

.method public insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .locals 5

    const/4 v0, 0x0

    .line 244
    :try_start_0
    iget-object v1, p0, Lcom/umeng/message/provider/MessageProvider;->b:Landroid/content/UriMatcher;

    invoke-virtual {v1, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result p1

    const-wide/16 v1, 0x0

    const/4 v3, 0x5

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_0

    .line 364
    :pswitch_1
    iget-object p1, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    if-nez p1, :cond_0

    return-object v0

    .line 367
    :cond_0
    iget-object p1, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    invoke-virtual {p1}, Lcom/umeng/message/provider/MessageProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    if-nez p1, :cond_1

    return-object v0

    :cond_1
    const-string v4, "InAppLogStore"

    .line 371
    invoke-virtual {p1, v4, v0, p2, v3}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    move-result-wide p1

    cmp-long v3, p1, v1

    if-lez v3, :cond_13

    .line 373
    sget-object v1, Lcom/umeng/message/proguard/ab;->l:Landroid/net/Uri;

    invoke-static {v1, p1, p2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 350
    :pswitch_2
    iget-object p1, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    if-nez p1, :cond_2

    return-object v0

    .line 353
    :cond_2
    iget-object p1, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    invoke-virtual {p1}, Lcom/umeng/message/provider/MessageProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    if-nez p1, :cond_3

    return-object v0

    :cond_3
    const-string v4, "MsgConfigInfo"

    .line 357
    invoke-virtual {p1, v4, v0, p2, v3}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    move-result-wide p1

    cmp-long v3, p1, v1

    if-lez v3, :cond_13

    .line 359
    sget-object v1, Lcom/umeng/message/proguard/ab;->k:Landroid/net/Uri;

    invoke-static {v1, p1, p2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 336
    :pswitch_3
    iget-object p1, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    if-nez p1, :cond_4

    return-object v0

    .line 339
    :cond_4
    iget-object p1, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    invoke-virtual {p1}, Lcom/umeng/message/provider/MessageProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    if-nez p1, :cond_5

    return-object v0

    :cond_5
    const-string v4, "MsgLogIdTypeStoreForAgoo"

    .line 343
    invoke-virtual {p1, v4, v0, p2, v3}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    move-result-wide p1

    cmp-long v3, p1, v1

    if-lez v3, :cond_13

    .line 345
    sget-object v1, Lcom/umeng/message/proguard/ab;->j:Landroid/net/Uri;

    invoke-static {v1, p1, p2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 322
    :pswitch_4
    iget-object p1, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    if-nez p1, :cond_6

    return-object v0

    .line 325
    :cond_6
    iget-object p1, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    invoke-virtual {p1}, Lcom/umeng/message/provider/MessageProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    if-nez p1, :cond_7

    return-object v0

    :cond_7
    const-string v4, "MsgLogStoreForAgoo"

    .line 329
    invoke-virtual {p1, v4, v0, p2, v3}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    move-result-wide p1

    cmp-long v3, p1, v1

    if-lez v3, :cond_13

    .line 331
    sget-object v1, Lcom/umeng/message/proguard/ab;->i:Landroid/net/Uri;

    invoke-static {v1, p1, p2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 308
    :pswitch_5
    iget-object p1, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    if-nez p1, :cond_8

    return-object v0

    .line 311
    :cond_8
    iget-object p1, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    invoke-virtual {p1}, Lcom/umeng/message/provider/MessageProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    if-nez p1, :cond_9

    return-object v0

    :cond_9
    const-string v4, "MsgLogIdTypeStore"

    .line 315
    invoke-virtual {p1, v4, v0, p2, v3}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    move-result-wide p1

    cmp-long v3, p1, v1

    if-lez v3, :cond_13

    .line 317
    sget-object v1, Lcom/umeng/message/proguard/ab;->h:Landroid/net/Uri;

    invoke-static {v1, p1, p2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p1

    return-object p1

    .line 292
    :pswitch_6
    iget-object p1, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    if-nez p1, :cond_a

    return-object v0

    .line 295
    :cond_a
    iget-object p1, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    invoke-virtual {p1}, Lcom/umeng/message/provider/MessageProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    if-nez p1, :cond_b

    return-object v0

    :cond_b
    const-string v4, "MsgLogStore"

    .line 299
    invoke-virtual {p1, v4, v0, p2, v3}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    move-result-wide p1

    cmp-long v3, p1, v1

    if-lez v3, :cond_13

    .line 301
    sget-object v1, Lcom/umeng/message/proguard/ab;->g:Landroid/net/Uri;

    invoke-static {v1, p1, p2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p1

    .line 302
    invoke-virtual {p0}, Lcom/umeng/message/provider/MessageProvider;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    invoke-virtual {p2, p1, v0}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    return-object p1

    .line 262
    :pswitch_7
    iget-object p1, p0, Lcom/umeng/message/provider/MessageProvider;->c:Lcom/umeng/message/provider/MessageProvider$a;

    if-nez p1, :cond_c

    return-object v0

    .line 265
    :cond_c
    iget-object p1, p0, Lcom/umeng/message/provider/MessageProvider;->c:Lcom/umeng/message/provider/MessageProvider$a;

    invoke-virtual {p1}, Lcom/umeng/message/provider/MessageProvider$a;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    if-nez p1, :cond_d

    return-object v0

    :cond_d
    const-string v4, "MsgAlias"

    .line 269
    invoke-virtual {p1, v4, v0, p2, v3}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    move-result-wide p1

    cmp-long v3, p1, v1

    if-lez v3, :cond_13

    .line 271
    sget-object v1, Lcom/umeng/message/proguard/ab;->e:Landroid/net/Uri;

    invoke-static {v1, p1, p2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p1

    .line 272
    invoke-virtual {p0}, Lcom/umeng/message/provider/MessageProvider;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    invoke-virtual {p2, p1, v0}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    return-object p1

    .line 278
    :pswitch_8
    iget-object p1, p0, Lcom/umeng/message/provider/MessageProvider;->p:Landroid/content/SharedPreferences;

    if-nez p1, :cond_e

    return-object v0

    :cond_e
    if-nez p2, :cond_f

    return-object v0

    :cond_f
    const-string p1, "k"

    .line 284
    invoke-virtual {p2, p1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v1, "v"

    .line 285
    invoke-virtual {p2, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 286
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_10

    .line 287
    iget-object v1, p0, Lcom/umeng/message/provider/MessageProvider;->p:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_10
    return-object v0

    .line 246
    :pswitch_9
    iget-object p1, p0, Lcom/umeng/message/provider/MessageProvider;->c:Lcom/umeng/message/provider/MessageProvider$a;

    if-nez p1, :cond_11

    return-object v0

    .line 249
    :cond_11
    iget-object p1, p0, Lcom/umeng/message/provider/MessageProvider;->c:Lcom/umeng/message/provider/MessageProvider$a;

    invoke-virtual {p1}, Lcom/umeng/message/provider/MessageProvider$a;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    if-nez p1, :cond_12

    return-object v0

    :cond_12
    const-string v4, "MessageStore"

    .line 253
    invoke-virtual {p1, v4, v0, p2, v3}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    move-result-wide p1

    cmp-long v3, p1, v1

    if-lez v3, :cond_13

    .line 255
    sget-object v1, Lcom/umeng/message/proguard/ab;->b:Landroid/net/Uri;

    invoke-static {v1, p1, p2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p1

    .line 256
    invoke-virtual {p0}, Lcom/umeng/message/provider/MessageProvider;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    invoke-virtual {p2, p1, v0}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v1, 0x0

    const-string v2, "insert() "

    aput-object v2, p2, v1

    const/4 v1, 0x1

    .line 382
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p2, v1

    const-string p1, "MessageProvider"

    invoke-static {p1, p2}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_13
    :goto_0
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public onCreate()Z
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x1

    .line 59
    :try_start_0
    invoke-virtual {p0}, Lcom/umeng/message/provider/MessageProvider;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 60
    invoke-static {v3}, Lcom/umeng/message/proguard/r;->a(Landroid/content/Context;)V

    const-string/jumbo v4, "umeng_push"

    .line 61
    invoke-virtual {v3, v4, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    iput-object v4, p0, Lcom/umeng/message/provider/MessageProvider;->p:Landroid/content/SharedPreferences;

    .line 62
    new-instance v4, Lcom/umeng/message/provider/MessageProvider$a;

    invoke-direct {v4, v3}, Lcom/umeng/message/provider/MessageProvider$a;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/umeng/message/provider/MessageProvider;->c:Lcom/umeng/message/provider/MessageProvider$a;

    .line 63
    new-instance v4, Lcom/umeng/message/provider/MessageProvider$b;

    invoke-direct {v4, v3}, Lcom/umeng/message/provider/MessageProvider$b;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    .line 64
    sget-object v3, Lcom/umeng/message/proguard/ab;->a:Ljava/lang/String;

    .line 65
    iget-object v4, p0, Lcom/umeng/message/provider/MessageProvider;->b:Landroid/content/UriMatcher;

    const-string v5, "MessageStores"

    invoke-virtual {v4, v3, v5, v2}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 66
    iget-object v4, p0, Lcom/umeng/message/provider/MessageProvider;->b:Landroid/content/UriMatcher;

    const-string v5, "MsgSp"

    invoke-virtual {v4, v3, v5, v1}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 67
    iget-object v4, p0, Lcom/umeng/message/provider/MessageProvider;->b:Landroid/content/UriMatcher;

    const-string v5, "UnionUa"

    const/16 v6, 0xb

    invoke-virtual {v4, v3, v5, v6}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 68
    iget-object v4, p0, Lcom/umeng/message/provider/MessageProvider;->b:Landroid/content/UriMatcher;

    const-string v5, "MsgAlias"

    const/4 v6, 0x3

    invoke-virtual {v4, v3, v5, v6}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 69
    iget-object v4, p0, Lcom/umeng/message/provider/MessageProvider;->b:Landroid/content/UriMatcher;

    const-string v5, "MsgAliasDeleteAll"

    const/4 v6, 0x4

    invoke-virtual {v4, v3, v5, v6}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 70
    iget-object v4, p0, Lcom/umeng/message/provider/MessageProvider;->b:Landroid/content/UriMatcher;

    const-string v5, "MsgLogStores"

    const/4 v6, 0x5

    invoke-virtual {v4, v3, v5, v6}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 71
    iget-object v4, p0, Lcom/umeng/message/provider/MessageProvider;->b:Landroid/content/UriMatcher;

    const-string v5, "MsgLogIdTypeStores"

    const/4 v6, 0x6

    invoke-virtual {v4, v3, v5, v6}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 72
    iget-object v4, p0, Lcom/umeng/message/provider/MessageProvider;->b:Landroid/content/UriMatcher;

    const-string v5, "MsgLogStoreForAgoos"

    const/4 v6, 0x7

    invoke-virtual {v4, v3, v5, v6}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 73
    iget-object v4, p0, Lcom/umeng/message/provider/MessageProvider;->b:Landroid/content/UriMatcher;

    const-string v5, "MsgLogIdTypeStoreForAgoos"

    const/16 v6, 0x8

    invoke-virtual {v4, v3, v5, v6}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 74
    iget-object v4, p0, Lcom/umeng/message/provider/MessageProvider;->b:Landroid/content/UriMatcher;

    const-string v5, "MsgConfigInfos"

    const/16 v6, 0x9

    invoke-virtual {v4, v3, v5, v6}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V

    .line 75
    iget-object v4, p0, Lcom/umeng/message/provider/MessageProvider;->b:Landroid/content/UriMatcher;

    const-string v5, "InAppLogStores"

    const/16 v6, 0xa

    invoke-virtual {v4, v3, v5, v6}, Landroid/content/UriMatcher;->addURI(Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    new-array v1, v1, [Ljava/lang/Object;

    const-string v4, "onCreate() "

    aput-object v4, v1, v0

    .line 77
    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v2

    const-string v0, "MessageProvider"

    invoke-static {v0, v1}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return v2
.end method

.method public query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 14

    move-object v1, p0

    move-object v0, p1

    move-object/from16 v6, p4

    const/4 v10, 0x2

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x0

    .line 86
    :try_start_0
    iget-object v2, v1, Lcom/umeng/message/provider/MessageProvider;->b:Landroid/content/UriMatcher;

    invoke-virtual {v2, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v2

    packed-switch v2, :pswitch_data_0

    :pswitch_0
    return-object v13

    :pswitch_1
    const-string/jumbo v0, "ua"

    .line 91
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 92
    new-instance v2, Landroid/database/MatrixCursor;

    invoke-direct {v2, v0}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 93
    iget-object v0, v1, Lcom/umeng/message/provider/MessageProvider;->q:Ljava/lang/String;

    if-eqz v0, :cond_0

    new-array v0, v11, [Ljava/lang/Object;

    .line 95
    iget-object v3, v1, Lcom/umeng/message/provider/MessageProvider;->q:Ljava/lang/String;

    aput-object v3, v0, v12

    .line 96
    invoke-virtual {v2, v0}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    return-object v2

    .line 100
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v3, 0x11

    if-lt v0, v3, :cond_1

    .line 102
    :try_start_1
    invoke-virtual {p0}, Lcom/umeng/message/provider/MessageProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/webkit/WebSettings;->getDefaultUserAgent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_1
    move-object v0, v13

    :goto_0
    if-nez v0, :cond_2

    :try_start_2
    const-string v0, ""

    .line 109
    :cond_2
    iput-object v0, v1, Lcom/umeng/message/provider/MessageProvider;->q:Ljava/lang/String;

    new-array v3, v11, [Ljava/lang/Object;

    aput-object v0, v3, v12

    .line 112
    invoke-virtual {v2, v3}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    return-object v2

    .line 201
    :pswitch_2
    iget-object v2, v1, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    if-nez v2, :cond_3

    return-object v13

    .line 204
    :cond_3
    iget-object v2, v1, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    invoke-virtual {v2}, Lcom/umeng/message/provider/MessageProvider$b;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    if-nez v2, :cond_4

    return-object v13

    :cond_4
    const-string v3, "InAppLogStore"

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v9, p5

    .line 208
    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    goto/16 :goto_1

    .line 190
    :pswitch_3
    iget-object v2, v1, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    if-nez v2, :cond_5

    return-object v13

    .line 193
    :cond_5
    iget-object v2, v1, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    invoke-virtual {v2}, Lcom/umeng/message/provider/MessageProvider$b;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    if-nez v2, :cond_6

    return-object v13

    :cond_6
    const-string v3, "MsgConfigInfo"

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v9, p5

    .line 197
    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    goto/16 :goto_1

    .line 179
    :pswitch_4
    iget-object v2, v1, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    if-nez v2, :cond_7

    return-object v13

    .line 182
    :cond_7
    iget-object v2, v1, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    invoke-virtual {v2}, Lcom/umeng/message/provider/MessageProvider$b;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    if-nez v2, :cond_8

    return-object v13

    :cond_8
    const-string v3, "MsgLogIdTypeStoreForAgoo"

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v9, p5

    .line 186
    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    goto :goto_1

    .line 168
    :pswitch_5
    iget-object v2, v1, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    if-nez v2, :cond_9

    return-object v13

    .line 171
    :cond_9
    iget-object v2, v1, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    invoke-virtual {v2}, Lcom/umeng/message/provider/MessageProvider$b;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    if-nez v2, :cond_a

    return-object v13

    :cond_a
    const-string v3, "MsgLogStoreForAgoo"

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v9, p5

    .line 175
    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    goto :goto_1

    .line 157
    :pswitch_6
    iget-object v2, v1, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    if-nez v2, :cond_b

    return-object v13

    .line 160
    :cond_b
    iget-object v2, v1, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    invoke-virtual {v2}, Lcom/umeng/message/provider/MessageProvider$b;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    if-nez v2, :cond_c

    return-object v13

    :cond_c
    const-string v3, "MsgLogStore"

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v9, p5

    .line 164
    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    goto :goto_1

    .line 146
    :pswitch_7
    iget-object v2, v1, Lcom/umeng/message/provider/MessageProvider;->c:Lcom/umeng/message/provider/MessageProvider$a;

    if-nez v2, :cond_d

    return-object v13

    .line 149
    :cond_d
    iget-object v2, v1, Lcom/umeng/message/provider/MessageProvider;->c:Lcom/umeng/message/provider/MessageProvider$a;

    invoke-virtual {v2}, Lcom/umeng/message/provider/MessageProvider$a;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    if-nez v2, :cond_e

    return-object v13

    :cond_e
    const-string v3, "MsgAlias"

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v9, p5

    .line 153
    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    :goto_1
    move-object v13, v2

    if-eqz v13, :cond_16

    .line 215
    invoke-virtual {p0}, Lcom/umeng/message/provider/MessageProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-interface {v13, v2, p1}, Landroid/database/Cursor;->setNotificationUri(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    goto/16 :goto_5

    .line 116
    :pswitch_8
    iget-object v0, v1, Lcom/umeng/message/provider/MessageProvider;->p:Landroid/content/SharedPreferences;

    if-nez v0, :cond_f

    return-object v13

    :cond_f
    const-string v0, "k"

    const-string/jumbo v2, "v"

    .line 119
    filled-new-array {v0, v2}, [Ljava/lang/String;

    move-result-object v0

    .line 120
    new-instance v2, Landroid/database/MatrixCursor;

    invoke-direct {v2, v0}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 121
    iget-object v0, v1, Lcom/umeng/message/provider/MessageProvider;->p:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    if-eqz v6, :cond_13

    .line 122
    array-length v3, v6

    if-nez v3, :cond_10

    goto :goto_3

    .line 134
    :cond_10
    array-length v3, v6

    const/4 v4, 0x0

    :goto_2
    if-ge v4, v3, :cond_12

    aget-object v5, v6, v4

    .line 135
    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    .line 136
    instance-of v8, v7, Ljava/lang/String;

    if-eqz v8, :cond_11

    new-array v8, v10, [Ljava/lang/Object;

    aput-object v5, v8, v12

    aput-object v7, v8, v11

    .line 140
    invoke-virtual {v2, v8}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    :cond_11
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_12
    return-object v2

    .line 123
    :cond_13
    :goto_3
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_14
    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_15

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 124
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    .line 125
    instance-of v6, v5, Ljava/lang/String;

    if-eqz v6, :cond_14

    new-array v6, v10, [Ljava/lang/Object;

    aput-object v4, v6, v12

    aput-object v5, v6, v11

    .line 129
    invoke-virtual {v2, v6}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_4

    :cond_15
    return-object v2

    :pswitch_9
    return-object v13

    :catchall_1
    move-exception v0

    new-array v2, v10, [Ljava/lang/Object;

    const-string v3, "query() "

    aput-object v3, v2, v12

    .line 218
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v2, v11

    const-string v0, "MessageProvider"

    invoke-static {v0, v2}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_16
    :goto_5
    return-object v13

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_0
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 10

    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 500
    :try_start_0
    iget-object v3, p0, Lcom/umeng/message/provider/MessageProvider;->b:Landroid/content/UriMatcher;

    invoke-virtual {v3, p1}, Landroid/content/UriMatcher;->match(Landroid/net/Uri;)I

    move-result v3

    if-eq v3, v1, :cond_e

    if-eq v3, v0, :cond_9

    const/4 v4, 0x3

    if-eq v3, v4, :cond_6

    const/16 v4, 0x9

    if-eq v3, v4, :cond_3

    const/16 v4, 0xa

    if-eq v3, v4, :cond_0

    const/4 p2, 0x0

    goto/16 :goto_1

    .line 553
    :cond_0
    iget-object v3, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    if-nez v3, :cond_1

    return v2

    .line 556
    :cond_1
    iget-object v3, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    invoke-virtual {v3}, Lcom/umeng/message/provider/MessageProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v4

    if-nez v4, :cond_2

    return v2

    :cond_2
    const-string v5, "InAppLogStore"

    const/4 v9, 0x5

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    .line 560
    invoke-virtual/range {v4 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->updateWithOnConflict(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;I)I

    move-result p2

    goto/16 :goto_1

    .line 542
    :cond_3
    iget-object v3, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    if-nez v3, :cond_4

    return v2

    .line 545
    :cond_4
    iget-object v3, p0, Lcom/umeng/message/provider/MessageProvider;->d:Lcom/umeng/message/provider/MessageProvider$b;

    invoke-virtual {v3}, Lcom/umeng/message/provider/MessageProvider$b;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v4

    if-nez v4, :cond_5

    return v2

    :cond_5
    const-string v5, "MsgConfigInfo"

    const/4 v9, 0x5

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    .line 549
    invoke-virtual/range {v4 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->updateWithOnConflict(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;I)I

    move-result p2

    goto :goto_1

    .line 531
    :cond_6
    iget-object v3, p0, Lcom/umeng/message/provider/MessageProvider;->c:Lcom/umeng/message/provider/MessageProvider$a;

    if-nez v3, :cond_7

    return v2

    .line 534
    :cond_7
    iget-object v3, p0, Lcom/umeng/message/provider/MessageProvider;->c:Lcom/umeng/message/provider/MessageProvider$a;

    invoke-virtual {v3}, Lcom/umeng/message/provider/MessageProvider$a;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v4

    if-nez v4, :cond_8

    return v2

    :cond_8
    const-string v5, "MsgAlias"

    const/4 v9, 0x5

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    .line 538
    invoke-virtual/range {v4 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->updateWithOnConflict(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;I)I

    move-result p2

    goto :goto_1

    .line 513
    :cond_9
    iget-object p1, p0, Lcom/umeng/message/provider/MessageProvider;->p:Landroid/content/SharedPreferences;

    if-nez p1, :cond_a

    return v2

    :cond_a
    if-nez p2, :cond_b

    return v2

    :cond_b
    if-eqz p4, :cond_d

    .line 519
    array-length p1, p4

    if-nez p1, :cond_c

    goto :goto_0

    .line 522
    :cond_c
    aget-object p1, p4, v2

    const-string/jumbo p3, "v"

    .line 523
    invoke-virtual {p2, p3}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 524
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_d

    .line 525
    iget-object p3, p0, Lcom/umeng/message/provider/MessageProvider;->p:Landroid/content/SharedPreferences;

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-interface {p3, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v1

    :cond_d
    :goto_0
    return v2

    .line 502
    :cond_e
    iget-object v3, p0, Lcom/umeng/message/provider/MessageProvider;->c:Lcom/umeng/message/provider/MessageProvider$a;

    if-nez v3, :cond_f

    return v2

    .line 505
    :cond_f
    iget-object v3, p0, Lcom/umeng/message/provider/MessageProvider;->c:Lcom/umeng/message/provider/MessageProvider$a;

    invoke-virtual {v3}, Lcom/umeng/message/provider/MessageProvider$a;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v4

    if-nez v4, :cond_10

    return v2

    :cond_10
    const-string v5, "MessageStore"

    const/4 v9, 0x5

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    .line 509
    invoke-virtual/range {v4 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->updateWithOnConflict(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;I)I

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :goto_1
    if-lez p2, :cond_11

    .line 567
    :try_start_1
    invoke-virtual {p0}, Lcom/umeng/message/provider/MessageProvider;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p3

    const/4 p4, 0x0

    invoke-virtual {p3, p1, p4}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception p1

    goto :goto_2

    :catchall_1
    move-exception p1

    const/4 p2, 0x0

    :goto_2
    new-array p3, v0, [Ljava/lang/Object;

    const-string/jumbo p4, "update() "

    aput-object p4, p3, v2

    .line 570
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p3, v1

    const-string p1, "MessageProvider"

    invoke-static {p1, p3}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_11
    :goto_3
    return p2
.end method
