.class public Lcom/umeng/message/MessageSharedPrefs;
.super Ljava/lang/Object;
.source "MessageSharedPrefs.java"


# static fields
.field private static final a:Ljava/lang/String; = "MessageSharedPrefs"

.field private static volatile c:Lcom/umeng/message/MessageSharedPrefs; = null

.field private static final d:Ljava/lang/String; = "k"


# instance fields
.field private final b:Landroid/content/Context;

.field private final e:Lcom/umeng/message/proguard/af;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Lcom/umeng/message/proguard/af;

    const-string v1, "push"

    invoke-direct {v0, v1}, Lcom/umeng/message/proguard/af;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    .line 30
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/umeng/message/MessageSharedPrefs;->b:Landroid/content/Context;

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    :try_start_0
    const-string v0, "type=? and message=? "

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    .line 194
    iget-object p1, p0, Lcom/umeng/message/MessageSharedPrefs;->b:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object p2, Lcom/umeng/message/proguard/ab;->e:Landroid/net/Uri;

    invoke-virtual {p1, p2, v0, v1}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 196
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/umeng/message/MessageSharedPrefs;
    .locals 2

    .line 34
    sget-object v0, Lcom/umeng/message/MessageSharedPrefs;->c:Lcom/umeng/message/MessageSharedPrefs;

    if-nez v0, :cond_1

    .line 35
    const-class v0, Lcom/umeng/message/MessageSharedPrefs;

    monitor-enter v0

    .line 36
    :try_start_0
    sget-object v1, Lcom/umeng/message/MessageSharedPrefs;->c:Lcom/umeng/message/MessageSharedPrefs;

    if-nez v1, :cond_0

    .line 37
    new-instance v1, Lcom/umeng/message/MessageSharedPrefs;

    invoke-direct {v1, p0}, Lcom/umeng/message/MessageSharedPrefs;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/umeng/message/MessageSharedPrefs;->c:Lcom/umeng/message/MessageSharedPrefs;

    .line 39
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 41
    :cond_1
    :goto_0
    sget-object p0, Lcom/umeng/message/MessageSharedPrefs;->c:Lcom/umeng/message/MessageSharedPrefs;

    return-object p0
.end method


# virtual methods
.method public addAlias(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    move-object/from16 v2, p5

    const-string v3, "error"

    const/4 v4, 0x0

    .line 135
    :try_start_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v5

    .line 136
    invoke-static/range {p1 .. p1}, Lcom/umeng/message/proguard/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 137
    invoke-direct {v1, v0, v2}, Lcom/umeng/message/MessageSharedPrefs;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v13, "alias=? and type=? and exclusive=?"

    const/4 v7, 0x3

    new-array v14, v7, [Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v6, v14, v7

    const/4 v7, 0x1

    aput-object v0, v14, v7

    const/4 v7, 0x2

    .line 139
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v15, p3

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, ""

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v14, v7

    const-string v12, "time desc"

    .line 141
    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    sget-object v8, Lcom/umeng/message/proguard/ab;->e:Landroid/net/Uri;

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v9

    move-object v10, v13

    move-object v11, v14

    invoke-virtual/range {v7 .. v12}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v5, "message"

    const-string v7, "exclusive"

    const-string v8, "alias"

    const-string v9, "type"

    const-string v10, "time"

    if-eqz v4, :cond_1

    .line 143
    :try_start_1
    invoke-interface {v4}, Landroid/database/Cursor;->getCount()I

    move-result v11

    if-lez v11, :cond_0

    .line 145
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z

    .line 147
    new-instance v11, Landroid/content/ContentValues;

    invoke-direct {v11}, Landroid/content/ContentValues;-><init>()V

    .line 148
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v11, v10, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 149
    invoke-virtual {v11, v9, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    invoke-virtual {v11, v8, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 151
    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v11, v7, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 152
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v11, v3, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 153
    invoke-virtual {v11, v5, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    iget-object v0, v1, Lcom/umeng/message/MessageSharedPrefs;->b:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v2, Lcom/umeng/message/proguard/ab;->e:Landroid/net/Uri;

    invoke-virtual {v0, v2, v11, v13, v14}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0

    .line 157
    :cond_0
    new-instance v11, Landroid/content/ContentValues;

    invoke-direct {v11}, Landroid/content/ContentValues;-><init>()V

    .line 158
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v11, v10, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 159
    invoke-virtual {v11, v9, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    invoke-virtual {v11, v8, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v11, v7, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 162
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v11, v3, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 163
    invoke-virtual {v11, v5, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    iget-object v0, v1, Lcom/umeng/message/MessageSharedPrefs;->b:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v2, Lcom/umeng/message/proguard/ab;->e:Landroid/net/Uri;

    invoke-virtual {v0, v2, v11}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    goto :goto_0

    .line 168
    :cond_1
    new-instance v11, Landroid/content/ContentValues;

    invoke-direct {v11}, Landroid/content/ContentValues;-><init>()V

    .line 169
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v11, v10, v12}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 170
    invoke-virtual {v11, v9, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    invoke-virtual {v11, v8, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 172
    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v11, v7, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 173
    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v11, v3, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 174
    invoke-virtual {v11, v5, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    iget-object v0, v1, Lcom/umeng/message/MessageSharedPrefs;->b:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v2, Lcom/umeng/message/proguard/ab;->e:Landroid/net/Uri;

    invoke-virtual {v0, v2, v11}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 178
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    if-eqz v4, :cond_2

    .line 181
    :try_start_2
    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

.method public addDeleteAliasInterval(Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 413
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "deleteAlias"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public varargs addTags([Ljava/lang/String;)V
    .locals 6

    .line 293
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 294
    invoke-virtual {p0, v3}, Lcom/umeng/message/MessageSharedPrefs;->isTagSet(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Object;

    aput-object v3, v5, v1

    const-string v3, "UMENG_TAG_%s"

    .line 296
    invoke-static {v3, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 297
    iget-object v5, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    invoke-virtual {v5, v3, v4}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Z)V

    .line 298
    invoke-virtual {p0}, Lcom/umeng/message/MessageSharedPrefs;->getTagCount()I

    move-result v3

    .line 299
    iget-object v5, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    add-int/2addr v3, v4

    const-string v4, "UMENG_TAG_COUNT"

    invoke-virtual {v5, v4, v3}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;I)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public getAddAliasInterval()Ljava/lang/String;
    .locals 3

    .line 398
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "addAlias"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAddTagsInterval()Ljava/lang/String;
    .locals 3

    .line 338
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "addTags"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAddWeightedTagsInterval()Ljava/lang/String;
    .locals 3

    .line 368
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "addWeightedTags"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAppLaunchLogSendPolicy()I
    .locals 3

    .line 118
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "launch_send_policy"

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getDeleteAliasInterval()Ljava/lang/String;
    .locals 3

    .line 418
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "deleteAlias"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDeleteTagsInterval()Ljava/lang/String;
    .locals 3

    .line 348
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "deleteTags"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDeleteWeightedTagsInterval()Ljava/lang/String;
    .locals 3

    .line 378
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "deleteWeightedTags"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDeviceToken()Ljava/lang/String;
    .locals 3

    .line 598
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "device_token"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDisplayNotificationNumber()I
    .locals 3

    .line 65
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "notification_number"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getGetTagsInterval()Ljava/lang/String;
    .locals 3

    .line 358
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "getTags"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLastAdMessageMsgID()Ljava/lang/String;
    .locals 3

    .line 535
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "last_ad_msg_id"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getLastAlias(ILjava/lang/String;)Ljava/lang/String;
    .locals 9

    const-string v0, "alias"

    const-string v1, ""

    const/4 v2, 0x0

    :try_start_0
    const-string v6, "type=? and exclusive=? and (error=? or error = ?)"

    const/4 v3, 0x4

    new-array v7, v3, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p2, v7, v3

    const/4 p2, 0x1

    .line 222
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v7, p2

    const/4 p1, 0x2

    const-string p2, "0"

    aput-object p2, v7, p1

    const/4 p1, 0x3

    const-string p2, "2"

    aput-object p2, v7, p1

    const-string v8, "time desc"

    .line 224
    iget-object p1, p0, Lcom/umeng/message/MessageSharedPrefs;->b:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Lcom/umeng/message/proguard/ab;->e:Landroid/net/Uri;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 226
    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result p1

    if-lez p1, :cond_0

    .line 228
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    .line 229
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result p1

    .line 230
    invoke-interface {v2, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 231
    invoke-static {v1}, Lcom/umeng/message/proguard/d;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    if-eqz v2, :cond_1

    .line 239
    :goto_0
    :try_start_1
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    .line 235
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v2, :cond_1

    goto :goto_0

    :catchall_1
    :cond_1
    :goto_1
    return-object v1

    :goto_2
    if-eqz v2, :cond_2

    .line 239
    :try_start_3
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 243
    :catchall_2
    :cond_2
    throw p1
.end method

.method public getLastMessageMsgID()Ljava/lang/String;
    .locals 3

    .line 527
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "last_msg_id"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getListWeightedTagsInterval()Ljava/lang/String;
    .locals 3

    .line 388
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "listWeightedTags"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMessageAppKey()Ljava/lang/String;
    .locals 3

    .line 79
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "appkey"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMessageAppSecret()Ljava/lang/String;
    .locals 3

    .line 93
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "message_secret"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMessageChannel()Ljava/lang/String;
    .locals 3

    .line 103
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "channel"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMuteDuration()I
    .locals 3

    .line 546
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "mute_duration"

    const/16 v2, 0x3c

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getNoDisturbEndHour()I
    .locals 3

    .line 479
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "end_hour"

    const/4 v2, 0x7

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getNoDisturbEndMinute()I
    .locals 3

    .line 483
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "end_minute"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getNoDisturbStartHour()I
    .locals 3

    .line 471
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "start_hour"

    const/16 v2, 0x17

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getNoDisturbStartMinute()I
    .locals 3

    .line 475
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "start_minute"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getNotificationChannelName()Ljava/lang/String;
    .locals 3

    .line 606
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "notification_channel_default"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNotificationOnForeground()Z
    .locals 3

    .line 550
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "notification_foreground_show"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public getNotificationPlayLights()I
    .locals 3

    .line 574
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "notification_light"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getNotificationPlaySound()I
    .locals 3

    .line 582
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "notification_sound"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getNotificationPlayVibrate()I
    .locals 3

    .line 566
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "notification_vibrate"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getNotificationSilenceChannelName()Ljava/lang/String;
    .locals 3

    .line 614
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "notification_channel_silence"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPushIntentServiceClass()Ljava/lang/String;
    .locals 5

    .line 495
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, ""

    const-string v2, "service_class"

    invoke-virtual {v0, v2, v1}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 496
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 498
    :try_start_0
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, "custom service not exist:"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    aput-object v0, v2, v3

    const/4 v0, 0x2

    const-string v3, " if has removed. pls invoke PushAgent.setPushIntentServiceClass(null)"

    aput-object v3, v2, v0

    const-string v0, "MessageSharedPrefs"

    .line 502
    invoke-static {v0, v2}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-object v1
.end method

.method public getRegisterTimes()I
    .locals 3

    .line 646
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "register_times"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getResourcePackageName()Ljava/lang/String;
    .locals 3

    .line 558
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "res_pkg"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSetAliasInterval()Ljava/lang/String;
    .locals 3

    .line 408
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "setAlias"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTagCount()I
    .locals 3

    .line 328
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "UMENG_TAG_COUNT"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getTagRemain()I
    .locals 3

    .line 426
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "tag_remain"

    const/16 v2, 0x40

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getTagSendPolicy()I
    .locals 3

    .line 126
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "tag_send_policy"

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public hasAppLaunchLogSentToday()Z
    .locals 5

    .line 49
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 51
    :try_start_0
    iget-object v1, p0, Lcom/umeng/message/MessageSharedPrefs;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/umeng/message/proguard/ae;->a(Landroid/content/Context;)Lcom/umeng/message/proguard/ae;

    move-result-object v1

    invoke-virtual {v1}, Lcom/umeng/message/proguard/ae;->c()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/Calendar;->setTimeInMillis(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 53
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 55
    :goto_0
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    const/4 v2, 0x6

    .line 56
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const/4 v4, 0x1

    if-ne v3, v2, :cond_0

    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v1

    if-ne v0, v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    :goto_1
    return v4
.end method

.method public hasResourceDownloaded(Ljava/lang/String;)Z
    .locals 3

    .line 508
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "msg_download_prefix"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public isAliasSet(ILjava/lang/String;Ljava/lang/String;)Z
    .locals 16

    move/from16 v0, p1

    move-object/from16 v1, p3

    const-string v2, "alias"

    const-string v3, "type"

    const-string v4, ",alias:"

    const-string v5, "MessageSharedPrefs"

    .line 251
    invoke-static/range {p2 .. p2}, Lcom/umeng/message/proguard/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    :try_start_0
    const-string v12, "type=? and alias=? and exclusive=? and (error=? or error = ?)"

    const/4 v9, 0x5

    new-array v13, v9, [Ljava/lang/String;

    aput-object v1, v13, v7

    const/4 v15, 0x1

    aput-object v6, v13, v15

    const/4 v9, 0x2

    .line 256
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ""

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v13, v9

    const/4 v9, 0x3

    const-string v10, "0"

    aput-object v10, v13, v9

    const/4 v9, 0x4

    const-string v10, "2"

    aput-object v10, v13, v9

    new-array v9, v15, [Ljava/lang/Object;

    .line 257
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "type:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ",exclusive:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v9, v7

    invoke-static {v5, v9}, Lcom/umeng/message/common/UPLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    move-object/from16 v14, p0

    .line 258
    iget-object v0, v14, Lcom/umeng/message/MessageSharedPrefs;->b:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    sget-object v10, Lcom/umeng/message/proguard/ab;->e:Landroid/net/Uri;

    filled-new-array {v3, v2}, [Ljava/lang/String;

    move-result-object v11

    const/4 v0, 0x0

    move-object v14, v0

    invoke-virtual/range {v9 .. v14}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    if-eqz v8, :cond_0

    .line 260
    invoke-interface {v8}, Landroid/database/Cursor;->getCount()I

    move-result v0

    new-array v9, v15, [Ljava/lang/Object;

    .line 261
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "count:"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    aput-object v10, v9, v7

    invoke-static {v5, v9}, Lcom/umeng/message/common/UPLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    if-lez v0, :cond_0

    .line 263
    invoke-interface {v8}, Landroid/database/Cursor;->moveToFirst()Z

    .line 264
    invoke-interface {v8, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 265
    invoke-interface {v8, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 266
    invoke-interface {v8, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 267
    invoke-interface {v8, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-array v3, v15, [Ljava/lang/Object;

    .line 268
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "typeTmp:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ",aliasTmp:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ",type:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v7

    invoke-static {v5, v3}, Lcom/umeng/message/common/UPLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 269
    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {v2, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    const/4 v7, 0x1

    :cond_0
    if-eqz v8, :cond_1

    .line 280
    :goto_0
    :try_start_1
    invoke-interface {v8}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 276
    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v8, :cond_1

    goto :goto_0

    :catchall_1
    :cond_1
    :goto_1
    return v7

    :goto_2
    if-eqz v8, :cond_2

    .line 280
    :try_start_3
    invoke-interface {v8}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 284
    :catchall_2
    :cond_2
    throw v0
.end method

.method public isBannerEnable()Z
    .locals 3

    .line 642
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "bannerEnable"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isRegistered()Z
    .locals 3

    .line 628
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "has_register"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isTagSet(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "UMENG_TAG_%s"

    .line 323
    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 324
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    invoke-virtual {v0, p1, v1}, Lcom/umeng/message/proguard/af;->b(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method public removeAlias(ILjava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 205
    :try_start_0
    invoke-static {p2}, Lcom/umeng/message/proguard/d;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "type=? and alias=? and exclusive=? "

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p3, v1, v2

    const/4 p3, 0x1

    aput-object p2, v1, p3

    const/4 p2, 0x2

    .line 207
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ""

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, p2

    .line 208
    iget-object p1, p0, Lcom/umeng/message/MessageSharedPrefs;->b:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object p2, Lcom/umeng/message/proguard/ab;->e:Landroid/net/Uri;

    invoke-virtual {p1, p2, v0, v1}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 210
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public removeMessageResourceRecord(Ljava/lang/String;)V
    .locals 3

    .line 516
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "msg_download_prefix"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;)V

    return-void
.end method

.method public varargs removeTags([Ljava/lang/String;)V
    .locals 6

    .line 308
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 309
    invoke-virtual {p0, v3}, Lcom/umeng/message/MessageSharedPrefs;->isTagSet(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v3, v4, v1

    const-string v3, "UMENG_TAG_%s"

    .line 311
    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 312
    iget-object v4, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    invoke-virtual {v4, v3}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;)V

    .line 313
    invoke-virtual {p0}, Lcom/umeng/message/MessageSharedPrefs;->getTagCount()I

    move-result v3

    .line 314
    iget-object v4, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    add-int/lit8 v3, v3, -0x1

    const-string v5, "UMENG_TAG_COUNT"

    invoke-virtual {v4, v5, v3}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;I)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public resetTags()V
    .locals 9

    const/4 v0, 0x0

    .line 432
    :try_start_0
    invoke-static {}, Lcom/umeng/message/proguard/r;->b()Landroid/content/Context;

    move-result-object v1

    .line 433
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 434
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Lcom/umeng/message/proguard/ab;->c:Landroid/net/Uri;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 435
    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v3

    if-lez v3, :cond_1

    .line 436
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "k"

    .line 437
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 438
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "UMENG_TAG"

    .line 439
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 440
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 436
    :cond_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 444
    :goto_1
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_2

    const-string v5, "k=?"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    .line 446
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    aput-object v7, v6, v3

    .line 447
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    sget-object v8, Lcom/umeng/message/proguard/ab;->c:Landroid/net/Uri;

    invoke-virtual {v7, v8, v5, v6}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    if-eqz v0, :cond_4

    .line 453
    :goto_2
    :try_start_1
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    goto :goto_3

    :catchall_0
    move-exception v1

    if-eqz v0, :cond_3

    :try_start_2
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 457
    :catchall_1
    :cond_3
    throw v1

    :catch_0
    if-eqz v0, :cond_4

    goto :goto_2

    :catchall_2
    :cond_4
    :goto_3
    return-void
.end method

.method public setAddAliasInterval(Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 393
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "addAlias"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setAddTagsInterval(Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 333
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "addTags"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setAddWeightedTagsInterval(Ljava/lang/String;)V
    .locals 2

    .line 362
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 363
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "addWeightedTags"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setAppLaunchLogSendPolicy(I)V
    .locals 2

    .line 107
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "launch_send_policy"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;I)V

    return-void
.end method

.method public setBannerEnableSync(Z)V
    .locals 2

    .line 635
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "bannerEnable"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Z)V

    return-void
.end method

.method public setDeleteTagsInterval(Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 343
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "deleteTags"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setDeleteWeightedTagsInterval(Ljava/lang/String;)V
    .locals 2

    .line 372
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 373
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "deleteWeightedTags"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setDeviceToken(Ljava/lang/String;)V
    .locals 2

    const-string v0, "device_token"

    if-nez p1, :cond_0

    .line 591
    iget-object p1, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    invoke-virtual {p1, v0}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 593
    :cond_0
    iget-object v1, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    invoke-virtual {v1, v0, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public setDisplayNotificationNumber(I)V
    .locals 2

    .line 61
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "notification_number"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;I)V

    return-void
.end method

.method public setGetTagsInterval(Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 353
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "getTags"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setLastAdMessageMsgID(Ljava/lang/String;)V
    .locals 2

    .line 531
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "last_ad_msg_id"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setLastMessageMsgID(Ljava/lang/String;)V
    .locals 2

    .line 523
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "last_msg_id"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setListWeightedTagsInterval(Ljava/lang/String;)V
    .locals 2

    .line 382
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 383
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "listWeightedTags"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setMessageAppKey(Ljava/lang/String;)V
    .locals 2

    .line 69
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/umeng/message/proguard/l;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    if-eqz p1, :cond_1

    const-string v0, ""

    .line 70
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 74
    :cond_0
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "appkey"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "appkey is empty!"

    aput-object v1, p1, v0

    const-string v0, "MessageSharedPrefs"

    .line 71
    invoke-static {v0, p1}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2
    :goto_1
    return-void
.end method

.method public setMessageAppSecret(Ljava/lang/String;)V
    .locals 2

    .line 83
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/umeng/message/proguard/l;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    if-eqz p1, :cond_1

    const-string v0, ""

    .line 84
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 88
    :cond_0
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "message_secret"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "message secret is empty!"

    aput-object v1, p1, v0

    const-string v0, "MessageSharedPrefs"

    .line 85
    invoke-static {v0, p1}, Lcom/umeng/message/common/UPLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2
    :goto_1
    return-void
.end method

.method public setMessageChannel(Ljava/lang/String;)V
    .locals 2

    .line 97
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/umeng/message/proguard/l;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 98
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "channel"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setMuteDuration(I)V
    .locals 2

    .line 542
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "mute_duration"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;I)V

    return-void
.end method

.method public setNoDisturbMode(IIII)V
    .locals 2

    .line 464
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "start_hour"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;I)V

    .line 465
    iget-object p1, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v0, "start_minute"

    invoke-virtual {p1, v0, p2}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;I)V

    .line 466
    iget-object p1, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string p2, "end_hour"

    invoke-virtual {p1, p2, p3}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;I)V

    .line 467
    iget-object p1, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string p2, "end_minute"

    invoke-virtual {p1, p2, p4}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;I)V

    return-void
.end method

.method public setNotificationChannelName(Ljava/lang/String;)V
    .locals 2

    .line 602
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "notification_channel_default"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setNotificationOnForeground(Z)V
    .locals 2

    .line 554
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "notification_foreground_show"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Z)V

    return-void
.end method

.method public setNotificationPlayLights(I)V
    .locals 2

    .line 578
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "notification_light"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;I)V

    return-void
.end method

.method public setNotificationPlaySound(I)V
    .locals 2

    .line 586
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "notification_sound"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;I)V

    return-void
.end method

.method public setNotificationPlayVibrate(I)V
    .locals 2

    .line 570
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "notification_vibrate"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;I)V

    return-void
.end method

.method public setNotificationSilenceChannelName(Ljava/lang/String;)V
    .locals 2

    .line 610
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "notification_channel_silence"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setPushIntentServiceClass(Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<U:",
            "Lcom/umeng/message/UmengMessageService;",
            ">(",
            "Ljava/lang/Class<",
            "TU;>;)V"
        }
    .end annotation

    const-string v0, "service_class"

    if-nez p1, :cond_0

    .line 488
    iget-object p1, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    invoke-virtual {p1, v0}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;)V

    goto :goto_0

    .line 490
    :cond_0
    iget-object v1, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v0, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public setRegisterTimes(I)V
    .locals 2

    .line 650
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "register_times"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;I)V

    return-void
.end method

.method public setRegistered(Z)V
    .locals 2

    .line 621
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "has_register"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Z)V

    return-void
.end method

.method public setResourceDownloaded(Ljava/lang/String;)V
    .locals 3

    .line 512
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "msg_download_prefix"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Z)V

    return-void
.end method

.method public setResourcePackageName(Ljava/lang/String;)V
    .locals 2

    .line 562
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "res_pkg"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setSetAliasInterval(Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 403
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "setAlias"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setTagRemain(I)V
    .locals 2

    .line 422
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "tag_remain"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;I)V

    return-void
.end method

.method public setTagSendPolicy(I)V
    .locals 2

    .line 111
    iget-object v0, p0, Lcom/umeng/message/MessageSharedPrefs;->e:Lcom/umeng/message/proguard/af;

    const-string v1, "tag_send_policy"

    invoke-virtual {v0, v1, p1}, Lcom/umeng/message/proguard/af;->a(Ljava/lang/String;I)V

    return-void
.end method
