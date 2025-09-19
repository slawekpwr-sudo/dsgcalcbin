.class Lcom/mob/commons/a/m$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mob/tools/utils/DH$DHResponder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/commons/a/m;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/commons/a/m;


# direct methods
.method constructor <init>(Lcom/mob/commons/a/m;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/mob/commons/a/m$1;->a:Lcom/mob/commons/a/m;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResponse(Lcom/mob/tools/utils/DH$DHResponse;)V
    .locals 6

    .line 64
    :try_start_0
    iget-object v0, p0, Lcom/mob/commons/a/m$1;->a:Lcom/mob/commons/a/m;

    const/4 v1, 0x0

    new-array v1, v1, [I

    invoke-virtual {p1, v1}, Lcom/mob/tools/utils/DH$DHResponse;->getIA([I)Ljava/util/ArrayList;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/mob/commons/a/m;->a(Lcom/mob/commons/a/m;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object p1

    .line 65
    iget-object v0, p0, Lcom/mob/commons/a/m$1;->a:Lcom/mob/commons/a/m;

    invoke-static {v0}, Lcom/mob/commons/a/m;->a(Lcom/mob/commons/a/m;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 66
    iget-object v0, p0, Lcom/mob/commons/a/m$1;->a:Lcom/mob/commons/a/m;

    iget-object v1, p0, Lcom/mob/commons/a/m$1;->a:Lcom/mob/commons/a/m;

    invoke-static {v1}, Lcom/mob/commons/a/m;->a(Lcom/mob/commons/a/m;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/mob/tools/utils/DH$SyncMtd;->getModel()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, p1, v1, v2}, Lcom/mob/commons/a/m;->a(Lcom/mob/commons/a/m;Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;)Z

    .line 68
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 69
    iget-object v2, p0, Lcom/mob/commons/a/m$1;->a:Lcom/mob/commons/a/m;

    const-string v3, "005jdJee0dj"

    invoke-static {v3}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide/16 v4, 0xe10

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/mob/commons/a/m;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    mul-long v2, v2, v4

    .line 70
    iget-object v4, p0, Lcom/mob/commons/a/m$1;->a:Lcom/mob/commons/a/m;

    invoke-static {v4}, Lcom/mob/commons/a/m;->b(Lcom/mob/commons/a/m;)J

    move-result-wide v4

    sub-long/2addr v0, v4

    cmp-long v4, v0, v2

    if-ltz v4, :cond_1

    .line 71
    iget-object v0, p0, Lcom/mob/commons/a/m$1;->a:Lcom/mob/commons/a/m;

    invoke-static {v0, p1}, Lcom/mob/commons/a/m;->b(Lcom/mob/commons/a/m;Ljava/util/ArrayList;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 72
    iget-object p1, p0, Lcom/mob/commons/a/m$1;->a:Lcom/mob/commons/a/m;

    invoke-static {}, Lcom/mob/commons/y;->a()Lcom/mob/commons/y;

    move-result-object v0

    sget-object v1, Lcom/mob/commons/y;->c:Ljava/lang/String;

    const-wide/16 v2, -0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/mob/commons/y;->b(Ljava/lang/String;J)J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/mob/commons/a/m;->a(Lcom/mob/commons/a/m;J)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 76
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    :cond_1
    :goto_0
    return-void
.end method
