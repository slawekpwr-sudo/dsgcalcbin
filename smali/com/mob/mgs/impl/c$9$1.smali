.class Lcom/mob/mgs/impl/c$9$1;
.super Lcom/mob/tools/utils/b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/mgs/impl/c$9;->onResponse(Lcom/mob/tools/utils/DH$DHResponse;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mob/tools/utils/b<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/mgs/impl/c$9;


# direct methods
.method constructor <init>(Lcom/mob/mgs/impl/c$9;)V
    .locals 0

    .line 186
    iput-object p1, p0, Lcom/mob/mgs/impl/c$9$1;->a:Lcom/mob/mgs/impl/c$9;

    invoke-direct {p0}, Lcom/mob/tools/utils/b;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Boolean;)V
    .locals 3

    .line 190
    :try_start_0
    invoke-static {}, Lcom/mob/mgs/impl/e;->a()Lcom/mob/mgs/impl/e;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[GD] checkAndInitGuardParams:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mob/mgs/impl/e;->a(Ljava/lang/String;)V

    .line 191
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 193
    iget-object p1, p0, Lcom/mob/mgs/impl/c$9$1;->a:Lcom/mob/mgs/impl/c$9;

    iget-object p1, p1, Lcom/mob/mgs/impl/c$9;->a:Lcom/mob/mgs/impl/c;

    invoke-virtual {p1}, Lcom/mob/mgs/impl/c;->c()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 195
    new-instance p1, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {p1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    .line 197
    invoke-static {}, Lcom/mob/mgs/impl/e;->a()Lcom/mob/mgs/impl/e;

    move-result-object v0

    const-string v1, "[GD] registerServerSocket"

    invoke-virtual {v0, v1}, Lcom/mob/mgs/impl/e;->a(Ljava/lang/String;)V

    .line 198
    invoke-static {}, Lcom/mob/mgs/impl/a;->a()Lcom/mob/mgs/impl/a;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mob/mgs/impl/a;->a(Ljava/util/concurrent/BlockingQueue;)V

    .line 199
    invoke-interface {p1}, Ljava/util/concurrent/BlockingQueue;->take()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 200
    invoke-static {}, Lcom/mob/mgs/impl/e;->a()Lcom/mob/mgs/impl/e;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[GD] registerServerSocket: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mob/mgs/impl/e;->a(Ljava/lang/String;)V

    if-eqz p1, :cond_1

    .line 203
    iget-object p1, p0, Lcom/mob/mgs/impl/c$9$1;->a:Lcom/mob/mgs/impl/c$9;

    iget-object p1, p1, Lcom/mob/mgs/impl/c$9;->a:Lcom/mob/mgs/impl/c;

    iget-object v0, p0, Lcom/mob/mgs/impl/c$9$1;->a:Lcom/mob/mgs/impl/c$9;

    iget-object v0, v0, Lcom/mob/mgs/impl/c$9;->a:Lcom/mob/mgs/impl/c;

    invoke-static {v0}, Lcom/mob/mgs/impl/c;->b(Lcom/mob/mgs/impl/c;)Z

    move-result v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/mob/mgs/impl/c;->a(Lcom/mob/mgs/impl/c;ZLjava/lang/String;)V

    .line 205
    iget-object p1, p0, Lcom/mob/mgs/impl/c$9$1;->a:Lcom/mob/mgs/impl/c$9;

    iget-object p1, p1, Lcom/mob/mgs/impl/c$9;->a:Lcom/mob/mgs/impl/c;

    invoke-static {p1}, Lcom/mob/mgs/impl/c;->b(Lcom/mob/mgs/impl/c;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-wide/16 v0, 0x1f4

    .line 206
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 207
    iget-object p1, p0, Lcom/mob/mgs/impl/c$9$1;->a:Lcom/mob/mgs/impl/c$9;

    iget-object p1, p1, Lcom/mob/mgs/impl/c$9;->a:Lcom/mob/mgs/impl/c;

    invoke-static {p1}, Lcom/mob/mgs/impl/c;->c(Lcom/mob/mgs/impl/c;)V

    :cond_0
    return-void

    .line 212
    :cond_1
    invoke-static {}, Lcom/mob/mgs/impl/e;->a()Lcom/mob/mgs/impl/e;

    move-result-object p1

    const-string v0, "[Guard] registerClientSocket"

    invoke-virtual {p1, v0}, Lcom/mob/mgs/impl/e;->a(Ljava/lang/String;)V

    .line 214
    invoke-static {}, Lcom/mob/mgs/impl/a;->a()Lcom/mob/mgs/impl/a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/mgs/impl/a;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 217
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    :cond_2
    :goto_0
    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .locals 0

    .line 186
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/mob/mgs/impl/c$9$1;->a(Ljava/lang/Boolean;)V

    return-void
.end method
