.class public Lcom/umeng/message/proguard/ae;
.super Ljava/lang/Object;
.source "MsgLogStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/umeng/message/proguard/ae$c;,
        Lcom/umeng/message/proguard/ae$b;,
        Lcom/umeng/message/proguard/ae$a;
    }
.end annotation


# static fields
.field private static final A:Ljava/lang/String; = "MsgLogStore"

.field private static B:Lcom/umeng/message/proguard/ae; = null

.field private static final D:Ljava/lang/String; = " Asc "

.field private static final E:Ljava/lang/String; = " Desc "

.field public static final a:Ljava/lang/String; = " And "

.field public static final b:Ljava/lang/String; = "MsgLogStore.db"

.field public static final c:I = 0x7

.field public static final d:Ljava/lang/String; = "MsgLogStore"

.field public static final e:Ljava/lang/String; = "MsgLogIdTypeStore"

.field public static final f:Ljava/lang/String; = "MsgLogStoreForAgoo"

.field public static final g:Ljava/lang/String; = "MsgLogIdTypeStoreForAgoo"

.field public static final h:Ljava/lang/String; = "MsgConfigInfo"

.field public static final i:Ljava/lang/String; = "InAppLogStore"

.field public static final j:Ljava/lang/String; = "MsgId"

.field public static final k:Ljava/lang/String; = "MsgType"

.field public static final l:Ljava/lang/String; = "ActionType"

.field public static final m:Ljava/lang/String; = "pa"

.field public static final n:Ljava/lang/String; = "Time"

.field public static final o:Ljava/lang/String; = "TaskId"

.field public static final p:Ljava/lang/String; = "MsgStatus"

.field public static final q:Ljava/lang/String; = "SerialNo"

.field public static final r:Ljava/lang/String; = "AppLaunchAt"

.field public static final s:Ljava/lang/String; = "UpdateResponse"

.field public static final t:Ljava/lang/String; = "NumDisplay"

.field public static final u:Ljava/lang/String; = "NumOpenFull"

.field public static final v:Ljava/lang/String; = "NumOpenTop"

.field public static final w:Ljava/lang/String; = "NumOpenBottom"

.field public static final x:Ljava/lang/String; = "NumClose"

.field public static final y:Ljava/lang/String; = "NumDuration"

.field public static final z:Ljava/lang/String; = "NumCustom"


# instance fields
.field private final C:Landroid/content/Context;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/umeng/message/proguard/ae;->C:Landroid/content/Context;

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/umeng/message/proguard/ae;
    .locals 1

    .line 29
    sget-object v0, Lcom/umeng/message/proguard/ae;->B:Lcom/umeng/message/proguard/ae;

    if-nez v0, :cond_0

    .line 30
    new-instance v0, Lcom/umeng/message/proguard/ae;

    invoke-direct {v0, p0}, Lcom/umeng/message/proguard/ae;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/umeng/message/proguard/ae;->B:Lcom/umeng/message/proguard/ae;

    .line 32
    :cond_0
    sget-object p0, Lcom/umeng/message/proguard/ae;->B:Lcom/umeng/message/proguard/ae;

    return-object p0
.end method


# virtual methods
.method public a()Ljava/util/ArrayList;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/umeng/message/proguard/ae$a;",
            ">;"
        }
    .end annotation

    .line 55
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 57
    iget-object v1, p0, Lcom/umeng/message/proguard/ae;->C:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/umeng/message/proguard/ab;->g:Landroid/net/Uri;

    const-string v7, "Time Asc "

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    .line 61
    :cond_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    :goto_0
    if-eqz v2, :cond_1

    .line 63
    new-instance v2, Lcom/umeng/message/proguard/ae$a;

    invoke-direct {v2, v1}, Lcom/umeng/message/proguard/ae$a;-><init>(Landroid/database/Cursor;)V

    .line 64
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 65
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    goto :goto_0

    .line 67
    :cond_1
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    return-object v0
.end method

.method public a(J)V
    .locals 9

    const-string v0, "AppLaunchAt"

    const/4 v1, 0x0

    .line 138
    :try_start_0
    iget-object v2, p0, Lcom/umeng/message/proguard/ae;->C:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Lcom/umeng/message/proguard/ab;->k:Landroid/net/Uri;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 141
    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v3

    .line 142
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 144
    :goto_0
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 145
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ""

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, v0, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    if-lez v3, :cond_1

    .line 147
    iget-object p1, p0, Lcom/umeng/message/proguard/ae;->C:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object p2, Lcom/umeng/message/proguard/ab;->k:Landroid/net/Uri;

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v2, v0, v0}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_1

    .line 149
    :cond_1
    iget-object p1, p0, Lcom/umeng/message/proguard/ae;->C:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object p2, Lcom/umeng/message/proguard/ab;->k:Landroid/net/Uri;

    invoke-virtual {p1, p2, v2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    .line 152
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "set appLaunchAt"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p2, v1

    const-string p1, "MsgLogStore"

    invoke-static {p1, p2}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_1
    return-void
.end method

.method public a(Ljava/lang/String;)Z
    .locals 5

    .line 107
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x1

    new-array v2, v0, [Ljava/lang/String;

    aput-object p1, v2, v1

    .line 112
    iget-object p1, p0, Lcom/umeng/message/proguard/ae;->C:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object v3, Lcom/umeng/message/proguard/ab;->j:Landroid/net/Uri;

    const-string v4, "MsgId=?"

    invoke-virtual {p1, v3, v4, v2}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public a(Ljava/lang/String;IJLjava/lang/String;)Z
    .locals 8

    .line 43
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    if-nez p5, :cond_1

    const-string p5, ""

    :cond_1
    move-object v7, p5

    .line 49
    new-instance p5, Lcom/umeng/message/proguard/ae$a;

    move-object v2, p5

    move-object v3, p1

    move v4, p2

    move-wide v5, p3

    invoke-direct/range {v2 .. v7}, Lcom/umeng/message/proguard/ae$a;-><init>(Ljava/lang/String;IJLjava/lang/String;)V

    .line 50
    iget-object p1, p0, Lcom/umeng/message/proguard/ae;->C:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object p2, Lcom/umeng/message/proguard/ab;->g:Landroid/net/Uri;

    invoke-virtual {p5}, Lcom/umeng/message/proguard/ae$a;->a()Landroid/content/ContentValues;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    .line 72
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p2, v0, p1

    .line 77
    iget-object p2, p0, Lcom/umeng/message/proguard/ae;->C:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    sget-object v2, Lcom/umeng/message/proguard/ab;->i:Landroid/net/Uri;

    const-string v3, "MsgId=? And MsgStatus=?"

    invoke-virtual {p2, v2, v3, v0}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p2

    if-ne p2, p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    .line 98
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 101
    :cond_0
    new-instance v0, Lcom/umeng/message/proguard/ae$c;

    invoke-direct {v0, p1, p2, p3}, Lcom/umeng/message/proguard/ae$c;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    iget-object p1, p0, Lcom/umeng/message/proguard/ae;->C:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    sget-object p2, Lcom/umeng/message/proguard/ab;->j:Landroid/net/Uri;

    invoke-virtual {v0}, Lcom/umeng/message/proguard/ae$c;->a()Landroid/content/ContentValues;

    move-result-object p3

    invoke-virtual {p1, p2, p3}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public b()Ljava/util/ArrayList;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/umeng/message/proguard/ae$b;",
            ">;"
        }
    .end annotation

    .line 82
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 84
    iget-object v1, p0, Lcom/umeng/message/proguard/ae;->C:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/umeng/message/proguard/ab;->i:Landroid/net/Uri;

    const-string v7, "Time Asc "

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 86
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    :goto_0
    if-eqz v2, :cond_0

    .line 88
    new-instance v2, Lcom/umeng/message/proguard/ae$b;

    invoke-direct {v2, v1}, Lcom/umeng/message/proguard/ae$b;-><init>(Landroid/database/Cursor;)V

    .line 89
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 90
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    goto :goto_0

    .line 92
    :cond_0
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_1
    return-object v0
.end method

.method public c()J
    .locals 13

    const-string v0, "AppLaunchAt"

    const-string v1, "MsgLogStore"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-wide/16 v4, 0x0

    .line 118
    :try_start_0
    iget-object v6, p0, Lcom/umeng/message/proguard/ae;->C:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    sget-object v8, Lcom/umeng/message/proguard/ab;->k:Landroid/net/Uri;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-virtual/range {v7 .. v12}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v6

    if-nez v6, :cond_0

    return-wide v4

    .line 122
    :cond_0
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 125
    invoke-interface {v6, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v6, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    goto :goto_0

    :cond_1
    move-wide v7, v4

    .line 127
    :goto_0
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    new-array v0, v3, [Ljava/lang/Object;

    .line 128
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "appLaunchAt="

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v0, v2

    invoke-static {v1, v0}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v7

    :catchall_0
    move-exception v0

    new-array v3, v3, [Ljava/lang/Object;

    .line 131
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "get appLaunchAt"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v2

    invoke-static {v1, v3}, Lcom/umeng/message/common/UPLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-wide v4
.end method
