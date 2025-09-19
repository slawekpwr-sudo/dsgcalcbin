.class final Lcom/mob/commons/b$7;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mob/tools/utils/DH$DHResponder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/commons/b;->b(Lcom/mob/tools/utils/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/tools/utils/b;


# direct methods
.method constructor <init>(Lcom/mob/tools/utils/b;)V
    .locals 0

    .line 694
    iput-object p1, p0, Lcom/mob/commons/b$7;->a:Lcom/mob/tools/utils/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResponse(Lcom/mob/tools/utils/DH$DHResponse;)V
    .locals 14

    .line 697
    sget-object v0, Lcom/mob/tools/b/a;->b:Ljava/lang/ThreadLocal;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 699
    :try_start_0
    invoke-static {p1}, Lcom/mob/commons/b;->a(Lcom/mob/tools/utils/DH$DHResponse;)Ljava/util/HashMap;

    move-result-object v0

    const-wide/16 v1, 0x2

    const-wide/16 v3, 0x1

    move-wide v7, v1

    move-wide v5, v3

    :cond_0
    :goto_0
    if-eqz v0, :cond_1

    .line 702
    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v9, :cond_3

    :cond_1
    const-wide/16 v9, 0x3e8

    mul-long v9, v9, v5

    .line 704
    :try_start_1
    invoke-static {v9, v10}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 706
    :try_start_2
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v9

    invoke-virtual {v9, v0}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    .line 708
    :goto_1
    invoke-static {p1}, Lcom/mob/commons/b;->a(Lcom/mob/tools/utils/DH$DHResponse;)Ljava/util/HashMap;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 709
    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_0

    .line 710
    :cond_2
    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->checkNetworkAvailable()Z

    move-result v9

    if-eqz v9, :cond_5

    const-wide/16 v10, 0x0

    cmp-long v12, v7, v10

    if-gtz v12, :cond_4

    .line 728
    :cond_3
    iget-object p1, p0, Lcom/mob/commons/b$7;->a:Lcom/mob/tools/utils/b;

    invoke-virtual {p1, v0}, Lcom/mob/tools/utils/b;->a(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :cond_4
    sub-long/2addr v7, v3

    :cond_5
    mul-long v5, v5, v1

    const-wide/16 v10, 0x8

    if-nez v9, :cond_6

    cmp-long v9, v5, v10

    if-gez v9, :cond_6

    move-wide v5, v10

    :cond_6
    const-wide/16 v12, 0x12c

    cmp-long v9, v5, v12

    if-lez v9, :cond_0

    move-wide v5, v10

    goto :goto_0

    :catchall_1
    move-exception p1

    .line 730
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    .line 731
    iget-object p1, p0, Lcom/mob/commons/b$7;->a:Lcom/mob/tools/utils/b;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/mob/tools/utils/b;->a(Ljava/lang/Object;)V

    :goto_2
    return-void
.end method
