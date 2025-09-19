.class Lcom/mob/commons/a$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mob/tools/utils/DH$DHResponder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/commons/a;->a(Lcom/mob/commons/MobProduct;Lcom/mob/tools/utils/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/commons/MobProduct;

.field final synthetic b:Lcom/mob/tools/utils/b;

.field final synthetic c:Lcom/mob/commons/a;


# direct methods
.method constructor <init>(Lcom/mob/commons/a;Lcom/mob/commons/MobProduct;Lcom/mob/tools/utils/b;)V
    .locals 0

    .line 138
    iput-object p1, p0, Lcom/mob/commons/a$1;->c:Lcom/mob/commons/a;

    iput-object p2, p0, Lcom/mob/commons/a$1;->a:Lcom/mob/commons/MobProduct;

    iput-object p3, p0, Lcom/mob/commons/a$1;->b:Lcom/mob/tools/utils/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResponse(Lcom/mob/tools/utils/DH$DHResponse;)V
    .locals 11

    const/4 v0, 0x0

    .line 144
    :try_start_0
    iget-object v1, p0, Lcom/mob/commons/a$1;->c:Lcom/mob/commons/a;

    invoke-static {v1}, Lcom/mob/commons/a;->a(Lcom/mob/commons/a;)[B

    move-result-object v1

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 145
    :try_start_1
    iget-object v2, p0, Lcom/mob/commons/a$1;->c:Lcom/mob/commons/a;

    sget-object v3, Lcom/mob/commons/e;->a:Ljava/lang/String;

    invoke-static {v2, v3, p1}, Lcom/mob/commons/a;->a(Lcom/mob/commons/a;Ljava/lang/String;Lcom/mob/tools/utils/DH$DHResponse;)Ljava/lang/String;

    move-result-object v2

    .line 146
    iget-object v3, p0, Lcom/mob/commons/a$1;->c:Lcom/mob/commons/a;

    invoke-static {v3}, Lcom/mob/commons/a;->b(Lcom/mob/commons/a;)Ljava/util/HashMap;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_0

    const-string v6, "004Bfefifkfe"

    .line 150
    invoke-static {v6}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v2, v6}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    xor-int/2addr v6, v5

    const-string v7, "0047fefifkfe"

    .line 153
    invoke-static {v7}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    const/4 v6, 0x0

    .line 156
    :goto_0
    iget-object v7, p0, Lcom/mob/commons/a$1;->c:Lcom/mob/commons/a;

    invoke-static {v7, v3, v6, p1}, Lcom/mob/commons/a;->a(Lcom/mob/commons/a;Ljava/util/HashMap;ZLcom/mob/tools/utils/DH$DHResponse;)Z

    move-result v6

    .line 157
    iget-object v7, p0, Lcom/mob/commons/a$1;->c:Lcom/mob/commons/a;

    invoke-static {v7}, Lcom/mob/commons/a;->c(Lcom/mob/commons/a;)Z

    move-result v7

    .line 158
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "map: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v10, "\nisCh: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v10, "\nisG: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-array v10, v4, [Ljava/lang/Object;

    invoke-virtual {v8, v9, v10}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    .line 159
    iget-object v8, p0, Lcom/mob/commons/a$1;->c:Lcom/mob/commons/a;

    if-nez v6, :cond_1

    if-eqz v7, :cond_2

    :cond_1
    const/4 v4, 0x1

    :cond_2
    invoke-static {v8, v4}, Lcom/mob/commons/a;->a(Lcom/mob/commons/a;Z)Z

    .line 160
    iget-object v4, p0, Lcom/mob/commons/a$1;->c:Lcom/mob/commons/a;

    invoke-static {v4}, Lcom/mob/commons/a;->d(Lcom/mob/commons/a;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 161
    iget-object v2, p0, Lcom/mob/commons/a$1;->c:Lcom/mob/commons/a;

    invoke-static {v2, v3, p1}, Lcom/mob/commons/a;->a(Lcom/mob/commons/a;Ljava/util/HashMap;Lcom/mob/tools/utils/DH$DHResponse;)V

    const/4 v2, 0x1

    .line 164
    :cond_3
    iget-object v4, p0, Lcom/mob/commons/a$1;->c:Lcom/mob/commons/a;

    iget-object v6, p0, Lcom/mob/commons/a$1;->a:Lcom/mob/commons/MobProduct;

    invoke-static {v4, v3, v6, p1}, Lcom/mob/commons/a;->a(Lcom/mob/commons/a;Ljava/util/HashMap;Lcom/mob/commons/MobProduct;Lcom/mob/tools/utils/DH$DHResponse;)Z

    move-result v4

    if-eqz v4, :cond_4

    const/4 v2, 0x1

    .line 167
    :cond_4
    iget-object v4, p0, Lcom/mob/commons/a$1;->c:Lcom/mob/commons/a;

    invoke-static {v4}, Lcom/mob/commons/a;->d(Lcom/mob/commons/a;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 169
    iget-object v4, p0, Lcom/mob/commons/a$1;->c:Lcom/mob/commons/a;

    const-string v5, "004Rfefifkfe"

    invoke-static {v5}, Lcom/mob/commons/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v4, v3, v5, p1}, Lcom/mob/commons/a;->a(Lcom/mob/commons/a;Ljava/util/HashMap;Ljava/lang/String;Lcom/mob/tools/utils/DH$DHResponse;)V

    :cond_5
    if-eqz v2, :cond_6

    .line 174
    iget-object p1, p0, Lcom/mob/commons/a$1;->c:Lcom/mob/commons/a;

    invoke-static {p1, v3}, Lcom/mob/commons/a;->a(Lcom/mob/commons/a;Ljava/util/HashMap;)V

    .line 176
    :cond_6
    monitor-exit v1

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    .line 178
    :try_start_3
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 180
    :goto_1
    iget-object p1, p0, Lcom/mob/commons/a$1;->b:Lcom/mob/tools/utils/b;

    invoke-virtual {p1, v0}, Lcom/mob/tools/utils/b;->a(Ljava/lang/Object;)V

    return-void

    :catchall_2
    move-exception p1

    iget-object v1, p0, Lcom/mob/commons/a$1;->b:Lcom/mob/tools/utils/b;

    invoke-virtual {v1, v0}, Lcom/mob/tools/utils/b;->a(Ljava/lang/Object;)V

    .line 181
    throw p1
.end method
