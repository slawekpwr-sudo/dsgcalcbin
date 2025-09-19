.class public Lcom/umeng/union/internal/t;
.super Lcom/umeng/union/internal/q;
.source "UMAdTrackImpl.java"


# static fields
.field private static final g:Ljava/lang/String; = "Track"

.field private static final h:Lcom/umeng/union/internal/q;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/umeng/union/internal/t;

    invoke-direct {v0}, Lcom/umeng/union/internal/t;-><init>()V

    sput-object v0, Lcom/umeng/union/internal/t;->h:Lcom/umeng/union/internal/q;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/umeng/union/internal/q;-><init>()V

    return-void
.end method

.method public static a()Lcom/umeng/union/internal/q;
    .locals 1

    .line 1
    sget-object v0, Lcom/umeng/union/internal/t;->h:Lcom/umeng/union/internal/q;

    return-object v0
.end method


# virtual methods
.method public a(Lcom/umeng/union/internal/p;IILjava/lang/String;)V
    .locals 7

    .line 112
    new-instance v6, Lcom/umeng/union/internal/t$a;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/umeng/union/internal/t$a;-><init>(Lcom/umeng/union/internal/t;Lcom/umeng/union/internal/p;IILjava/lang/String;)V

    .line 143
    invoke-static {v6}, Lcom/umeng/union/internal/h;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method public declared-synchronized a(Lcom/umeng/union/internal/p;Lcom/umeng/union/internal/r$a;)V
    .locals 7

    monitor-enter p0

    .line 2
    :try_start_0
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "expose_upload"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    .line 6
    :cond_0
    :try_start_1
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "exposed_timeout"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "expose invalid. load -> show timeout, interval:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->h()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz p2, :cond_1

    .line 9
    invoke-virtual {p2, p1}, Lcom/umeng/union/internal/r$a;->a(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    new-array p2, v1, [Ljava/lang/Object;

    aput-object p1, p2, v2

    const-string p1, "Track"

    .line 11
    invoke-static {p1, p2}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    monitor-exit p0

    return-void

    .line 15
    :cond_2
    :try_start_2
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "imp"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 16
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_8

    .line 17
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    :goto_1
    if-ge v4, v3, :cond_3

    .line 19
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v6

    .line 20
    invoke-static {v2, p1, v6}, Lcom/umeng/union/internal/k;->a(ZLcom/umeng/union/internal/p;Ljava/lang/String;)Z

    move-result v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    and-int/2addr v5, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 27
    :cond_3
    :try_start_3
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "expose_upload"

    invoke-virtual {v0, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :catch_0
    nop

    :goto_2
    if-eqz v5, :cond_5

    if-eqz p2, :cond_4

    .line 32
    :try_start_4
    invoke-virtual {p2}, Lcom/umeng/union/internal/r$a;->a()V

    goto :goto_3

    .line 34
    :cond_4
    invoke-static {}, Lcom/umeng/union/internal/z;->a()Lcom/umeng/union/api/UMUnionApi;

    move-result-object p2

    check-cast p2, Lcom/umeng/union/internal/z;

    .line 35
    invoke-virtual {p2}, Lcom/umeng/union/internal/z;->b()Lcom/umeng/union/api/UMUnionApi$AdCallback;

    move-result-object p2

    if-eqz p2, :cond_7

    .line 37
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->s()Lcom/umeng/union/api/UMUnionApi$AdType;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 39
    invoke-virtual {p2, p1}, Lcom/umeng/union/api/UMUnionApi$AdCallback;->onShow(Lcom/umeng/union/api/UMUnionApi$AdType;)V

    goto :goto_3

    :cond_5
    const-string p1, "expose invalid. report fail, please check network!"

    if-eqz p2, :cond_6

    .line 46
    invoke-virtual {p2, p1}, Lcom/umeng/union/internal/r$a;->a(Ljava/lang/String;)V

    goto :goto_3

    :cond_6
    new-array p2, v1, [Ljava/lang/Object;

    aput-object p1, p2, v2

    const-string p1, "Track"

    .line 48
    invoke-static {p1, p2}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :cond_7
    :goto_3
    monitor-exit p0

    return-void

    :cond_8
    :try_start_5
    new-array p1, v1, [Ljava/lang/Object;

    const-string p2, "expose invalid. imp value empty."

    aput-object p2, p1, v2

    const-string p2, "Track"

    .line 49
    invoke-static {p2, p1}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized a(Lcom/umeng/union/internal/p;ZLcom/umeng/union/internal/r$a;)V
    .locals 11

    monitor-enter p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p2, :cond_1

    :try_start_0
    const-string p1, "click invalid. start app fail!"

    if-eqz p3, :cond_0

    .line 50
    invoke-virtual {p3, p1}, Lcom/umeng/union/internal/r$a;->a(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    new-array p2, v0, [Ljava/lang/Object;

    aput-object p1, p2, v1

    const-string p1, "Track"

    .line 52
    invoke-static {p1, p2}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit p0

    return-void

    .line 56
    :cond_1
    :try_start_1
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object p2

    const-string v2, "exposed_timeout"

    invoke-virtual {p2, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_2

    const/16 p2, 0xbb8

    .line 57
    invoke-virtual {p0, p1, p2}, Lcom/umeng/union/internal/q;->b(Lcom/umeng/union/internal/p;I)V

    new-array p1, v0, [Ljava/lang/Object;

    const-string p2, "click invalid. exposed timeout!"

    aput-object p2, p1, v1

    const-string p2, "Track"

    .line 58
    invoke-static {p2, p1}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    .line 61
    :cond_2
    :try_start_2
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object p2

    const-string v2, "clk_tp"

    invoke-virtual {p2, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eq p2, v0, :cond_3

    const/4 v2, 0x2

    if-eq p2, v2, :cond_3

    monitor-exit p0

    return-void

    .line 68
    :cond_3
    :try_start_3
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "click_upload"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_4

    new-array p1, v0, [Ljava/lang/Object;

    const-string p2, "click has report."

    aput-object p2, p1, v1

    const-string p2, "Track"

    .line 69
    invoke-static {p2, p1}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-void

    .line 73
    :cond_4
    :try_start_4
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "clk"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 74
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->g()J

    move-result-wide v3

    if-eqz v2, :cond_a

    .line 76
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-lez v5, :cond_a

    .line 77
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x1

    :goto_1
    if-ge v6, v5, :cond_5

    .line 79
    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v8

    .line 80
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    const-string v10, "__TP__"

    invoke-virtual {v8, v10, v9}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 81
    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v9

    const-string v10, "__CD__"

    invoke-virtual {v8, v10, v9}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 82
    invoke-static {v0, p1, v8}, Lcom/umeng/union/internal/k;->a(ZLcom/umeng/union/internal/p;Ljava/lang/String;)Z

    move-result v8
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    and-int/2addr v7, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 89
    :cond_5
    :try_start_5
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->d()Lorg/json/JSONObject;

    move-result-object p2

    const-string v2, "click_upload"

    invoke-virtual {p2, v2, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_2

    :catch_0
    nop

    :goto_2
    if-eqz v7, :cond_7

    if-eqz p3, :cond_6

    .line 94
    :try_start_6
    invoke-virtual {p3}, Lcom/umeng/union/internal/r$a;->a()V

    goto :goto_3

    .line 96
    :cond_6
    invoke-static {}, Lcom/umeng/union/internal/z;->a()Lcom/umeng/union/api/UMUnionApi;

    move-result-object p2

    check-cast p2, Lcom/umeng/union/internal/z;

    .line 97
    invoke-virtual {p2}, Lcom/umeng/union/internal/z;->b()Lcom/umeng/union/api/UMUnionApi$AdCallback;

    move-result-object p2

    if-eqz p2, :cond_9

    .line 99
    invoke-virtual {p1}, Lcom/umeng/union/internal/p;->s()Lcom/umeng/union/api/UMUnionApi$AdType;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 101
    invoke-virtual {p2, p1}, Lcom/umeng/union/api/UMUnionApi$AdCallback;->onClicked(Lcom/umeng/union/api/UMUnionApi$AdType;)V

    goto :goto_3

    :cond_7
    const-string p1, "click invalid. report fail, please check network!"

    if-eqz p3, :cond_8

    .line 108
    invoke-virtual {p3, p1}, Lcom/umeng/union/internal/r$a;->a(Ljava/lang/String;)V

    goto :goto_3

    :cond_8
    new-array p2, v0, [Ljava/lang/Object;

    aput-object p1, p2, v1

    const-string p1, "Track"

    .line 110
    invoke-static {p1, p2}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :cond_9
    :goto_3
    monitor-exit p0

    return-void

    :cond_a
    :try_start_7
    new-array p1, v0, [Ljava/lang/Object;

    const-string p2, "click invalid. clk value empty!"

    aput-object p2, p1, v1

    const-string p2, "Track"

    .line 111
    invoke-static {p2, p1}, Lcom/umeng/union/common/UMUnionLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
