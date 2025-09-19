.class Lcom/mob/commons/a/e$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mob/tools/utils/DH$DHResponder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/commons/a/e;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/commons/a/e;


# direct methods
.method constructor <init>(Lcom/mob/commons/a/e;)V
    .locals 0

    .line 32
    iput-object p1, p0, Lcom/mob/commons/a/e$1;->a:Lcom/mob/commons/a/e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResponse(Lcom/mob/tools/utils/DH$DHResponse;)V
    .locals 10

    .line 37
    :try_start_0
    iget-object v0, p0, Lcom/mob/commons/a/e$1;->a:Lcom/mob/commons/a/e;

    invoke-static {}, Lcom/mob/tools/utils/DH$SyncMtd;->getModel()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/mob/commons/k;->c:Ljava/lang/String;

    const-class v3, Ljava/util/HashMap;

    invoke-static {v0, v1, v2, v3}, Lcom/mob/commons/a/e;->a(Lcom/mob/commons/a/e;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    if-nez v0, :cond_0

    .line 39
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 41
    :cond_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 42
    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getCPUFreq()Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    const-string v2, "010kiGfeUjRfehifeeh?fj"

    .line 43
    invoke-static {v2}, Lcom/mob/commons/a/o;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getAlbumCount()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getTraffic()Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 45
    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getDeviceMemUsage()Ljava/util/HashMap;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    const-string p1, "010dXekVgejg1flejegYg"

    .line 46
    invoke-static {p1}, Lcom/mob/commons/a/o;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "004hXejgiRj"

    .line 48
    invoke-static {p1}, Lcom/mob/commons/a/o;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    if-nez p1, :cond_1

    .line 50
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 52
    :cond_1
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "004h1ejgiDj"

    .line 53
    invoke-static {v1}, Lcom/mob/commons/a/o;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    iget-object p1, p0, Lcom/mob/commons/a/e$1;->a:Lcom/mob/commons/a/e;

    invoke-static {}, Lcom/mob/tools/utils/DH$SyncMtd;->getModel()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/mob/commons/k;->c:Ljava/lang/String;

    invoke-static {p1, v1, v2, v0}, Lcom/mob/commons/a/e;->a(Lcom/mob/commons/a/e;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 57
    invoke-static {}, Lcom/mob/commons/y;->a()Lcom/mob/commons/y;

    move-result-object p1

    sget-object v1, Lcom/mob/commons/y;->m:Ljava/lang/String;

    const-wide/16 v2, 0x0

    invoke-virtual {p1, v1, v2, v3}, Lcom/mob/commons/y;->b(Ljava/lang/String;J)J

    move-result-wide v4

    .line 58
    iget-object p1, p0, Lcom/mob/commons/a/e$1;->a:Lcom/mob/commons/a/e;

    const-string v1, "004Dedeeeh(i"

    invoke-static {v1}, Lcom/mob/commons/a/o;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide/16 v6, 0xe10

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {p1, v1, v6}, Lcom/mob/commons/a/e;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    const-wide/16 v8, 0x3e8

    mul-long v6, v6, v8

    cmp-long p1, v4, v2

    if-eqz p1, :cond_2

    .line 59
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, v6

    cmp-long p1, v1, v4

    if-ltz p1, :cond_3

    .line 61
    :cond_2
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 63
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    .line 64
    iget-object v0, p0, Lcom/mob/commons/a/e$1;->a:Lcom/mob/commons/a/e;

    const-string v1, "DEXTVARMT"

    invoke-virtual {v0, v1, p1}, Lcom/mob/commons/a/e;->a(Ljava/lang/String;Ljava/util/HashMap;)V

    .line 66
    iget-object p1, p0, Lcom/mob/commons/a/e$1;->a:Lcom/mob/commons/a/e;

    invoke-static {}, Lcom/mob/tools/utils/DH$SyncMtd;->getModel()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/mob/commons/k;->c:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2}, Lcom/mob/commons/a/e;->a(Lcom/mob/commons/a/e;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Z

    .line 68
    invoke-static {}, Lcom/mob/commons/y;->a()Lcom/mob/commons/y;

    move-result-object p1

    sget-object v0, Lcom/mob/commons/y;->m:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Lcom/mob/commons/y;->a(Ljava/lang/String;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 71
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    :cond_3
    :goto_0
    return-void
.end method
