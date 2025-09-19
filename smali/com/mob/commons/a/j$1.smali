.class Lcom/mob/commons/a/j$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mob/tools/utils/DH$DHResponder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/commons/a/j;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/commons/a/j;


# direct methods
.method constructor <init>(Lcom/mob/commons/a/j;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/mob/commons/a/j$1;->a:Lcom/mob/commons/a/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResponse(Lcom/mob/tools/utils/DH$DHResponse;)V
    .locals 10

    const/4 v0, 0x0

    :try_start_0
    new-array v1, v0, [I

    .line 59
    invoke-virtual {p1, v1}, Lcom/mob/tools/utils/DH$DHResponse;->getIA([I)Ljava/util/ArrayList;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 61
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/mob/tools/log/NLog;->w(Ljava/lang/Throwable;)I

    .line 62
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 64
    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 68
    :cond_0
    iget-object v1, p0, Lcom/mob/commons/a/j$1;->a:Lcom/mob/commons/a/j;

    invoke-static {v1}, Lcom/mob/commons/a/j;->a(Lcom/mob/commons/a/j;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 70
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 71
    iget-object v3, p0, Lcom/mob/commons/a/j$1;->a:Lcom/mob/commons/a/j;

    const-string v4, "004fGhjSlf"

    invoke-static {v4}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide/32 v5, 0x278d00

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/mob/commons/a/j;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    mul-long v3, v3, v5

    .line 72
    invoke-static {}, Lcom/mob/commons/y;->a()Lcom/mob/commons/y;

    move-result-object v5

    sget-object v6, Lcom/mob/commons/y;->d:Ljava/lang/String;

    const-wide/16 v7, 0x0

    invoke-virtual {v5, v6, v7, v8}, Lcom/mob/commons/y;->b(Ljava/lang/String;J)J

    move-result-wide v5

    .line 73
    iget-object v9, p0, Lcom/mob/commons/a/j$1;->a:Lcom/mob/commons/a/j;

    invoke-static {v9, v1, v2, v5, v6}, Lcom/mob/commons/a/j;->a(Lcom/mob/commons/a/j;JJ)Z

    move-result v9

    sub-long/2addr v1, v3

    cmp-long v3, v1, v5

    if-gez v3, :cond_1

    if-nez v9, :cond_2

    .line 76
    :cond_1
    iget-object v1, p0, Lcom/mob/commons/a/j$1;->a:Lcom/mob/commons/a/j;

    const-string v2, "004f^fe7ih"

    invoke-static {v2}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/mob/commons/a/j;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    const-string v4, "ALSAMT"

    invoke-virtual {v1, v2, v3, v4, p1}, Lcom/mob/commons/a/j;->a(JLjava/lang/String;Ljava/lang/Object;)V

    .line 78
    invoke-static {}, Lcom/mob/commons/y;->a()Lcom/mob/commons/y;

    move-result-object v1

    sget-object v2, Lcom/mob/commons/y;->d:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lcom/mob/commons/y;->a(Ljava/lang/String;J)V

    .line 83
    :cond_2
    sget-object v1, Lcom/mob/commons/k;->f:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/mob/tools/utils/ResHelper;->readArrayListFromFile(Ljava/lang/String;Z)Ljava/util/ArrayList;

    move-result-object v1

    .line 84
    iget-object v3, p0, Lcom/mob/commons/a/j$1;->a:Lcom/mob/commons/a/j;

    invoke-static {v3}, Lcom/mob/commons/a/j;->b(Lcom/mob/commons/a/j;)Z

    move-result v3

    if-nez v3, :cond_3

    iget-object v3, p0, Lcom/mob/commons/a/j$1;->a:Lcom/mob/commons/a/j;

    invoke-static {v3}, Lcom/mob/commons/a/j;->c(Lcom/mob/commons/a/j;)Z

    move-result v3

    if-eqz v3, :cond_4

    :cond_3
    const/4 v0, 0x1

    .line 85
    :cond_4
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 87
    iget-object v1, p0, Lcom/mob/commons/a/j$1;->a:Lcom/mob/commons/a/j;

    invoke-static {v1, p1}, Lcom/mob/commons/a/j;->a(Lcom/mob/commons/a/j;Ljava/util/ArrayList;)V

    goto :goto_1

    :cond_5
    if-eqz v0, :cond_6

    .line 90
    iget-object v2, p0, Lcom/mob/commons/a/j$1;->a:Lcom/mob/commons/a/j;

    invoke-static {v2, v1, p1}, Lcom/mob/commons/a/j;->a(Lcom/mob/commons/a/j;Ljava/util/ArrayList;Ljava/util/ArrayList;)Z

    :cond_6
    :goto_1
    if-eqz v0, :cond_7

    .line 94
    invoke-static {}, Lcom/mob/commons/a/j$a;->a()Lcom/mob/commons/a/j$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/commons/a/j$a;->b()V

    goto :goto_2

    .line 97
    :cond_7
    invoke-static {}, Lcom/mob/commons/a/j$a;->a()Lcom/mob/commons/a/j$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/commons/a/j$a;->c()V

    :goto_2
    return-void
.end method
