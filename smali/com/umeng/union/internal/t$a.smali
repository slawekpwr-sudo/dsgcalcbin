.class public Lcom/umeng/union/internal/t$a;
.super Ljava/lang/Object;
.source "UMAdTrackImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/union/internal/t;->a(Lcom/umeng/union/internal/p;IILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcom/umeng/union/internal/p;

.field public final synthetic b:I

.field public final synthetic c:I

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:Lcom/umeng/union/internal/t;


# direct methods
.method public constructor <init>(Lcom/umeng/union/internal/t;Lcom/umeng/union/internal/p;IILjava/lang/String;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/umeng/union/internal/t$a;->e:Lcom/umeng/union/internal/t;

    iput-object p2, p0, Lcom/umeng/union/internal/t$a;->a:Lcom/umeng/union/internal/p;

    iput p3, p0, Lcom/umeng/union/internal/t$a;->b:I

    iput p4, p0, Lcom/umeng/union/internal/t$a;->c:I

    iput-object p5, p0, Lcom/umeng/union/internal/t$a;->d:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const/4 v0, 0x2

    .line 1
    :try_start_0
    invoke-static {}, Lcom/umeng/union/internal/y;->a()Landroid/content/Context;

    move-result-object v1

    .line 2
    invoke-static {v1}, Lcom/umeng/commonsdk/utils/UMUtils;->getAppkey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 3
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v4, "sid"

    .line 4
    :try_start_1
    iget-object v5, p0, Lcom/umeng/union/internal/t$a;->a:Lcom/umeng/union/internal/p;

    invoke-virtual {v5}, Lcom/umeng/union/internal/p;->n()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-string/jumbo v4, "zid"

    .line 5
    :try_start_2
    invoke-static {v1}, Lcom/umeng/commonsdk/utils/UMUtils;->getZid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v4, "app_key"

    .line 6
    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const-string v4, "slot_type"

    .line 7
    :try_start_3
    iget-object v5, p0, Lcom/umeng/union/internal/t$a;->a:Lcom/umeng/union/internal/p;

    invoke-virtual {v5}, Lcom/umeng/union/internal/p;->s()Lcom/umeng/union/api/UMUnionApi$AdType;

    move-result-object v5

    invoke-static {v5}, Lcom/umeng/union/internal/e;->c(Lcom/umeng/union/api/UMUnionApi$AdType;)I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const-string v4, "ts"

    .line 8
    :try_start_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    const-string v4, "e"

    .line 9
    :try_start_5
    iget v5, p0, Lcom/umeng/union/internal/t$a;->b:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    const-string v4, "code"

    .line 10
    :try_start_6
    iget v5, p0, Lcom/umeng/union/internal/t$a;->c:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    const-string v4, "msg"

    .line 11
    :try_start_7
    iget-object v5, p0, Lcom/umeng/union/internal/t$a;->d:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    const-string v4, "imei_md5"

    .line 12
    :try_start_8
    invoke-static {v1}, Lcom/umeng/union/internal/g;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    const-string v4, "oaid"

    .line 14
    :try_start_9
    invoke-static {v1}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getOaid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    const-string v4, "idfa"

    .line 15
    :try_start_a
    invoke-static {v1}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getIdfa(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 18
    :catchall_0
    :try_start_b
    iget v4, p0, Lcom/umeng/union/internal/t$a;->b:I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    if-ne v4, v0, :cond_0

    const-string v4, "imp_dura"

    .line 19
    :try_start_c
    iget-object v5, p0, Lcom/umeng/union/internal/t$a;->a:Lcom/umeng/union/internal/p;

    invoke-virtual {v5}, Lcom/umeng/union/internal/p;->g()J

    move-result-wide v5

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    :cond_0
    const-string v4, "android_id"

    .line 21
    :try_start_d
    invoke-static {v1}, Lcom/umeng/commonsdk/statistics/common/DeviceConfig;->getAndroidId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 22
    sget-object v1, Lcom/umeng/union/UMUnionConstants;->AD_EVENT_ENDPOINT:Ljava/lang/String;

    invoke-static {v3, v1, v2}, Lcom/umeng/union/internal/k;->a(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const-string v4, "report event:"

    aput-object v4, v2, v3

    .line 24
    iget v3, p0, Lcom/umeng/union/internal/t$a;->b:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    const-string v3, " error:"

    aput-object v3, v2, v0

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    aput-object v0, v2, v1

    const-string v0, "Track"

    invoke-static {v0, v2}, Lcom/umeng/union/common/UMUnionLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method
