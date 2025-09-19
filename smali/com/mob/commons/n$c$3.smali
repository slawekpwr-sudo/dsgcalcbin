.class Lcom/mob/commons/n$c$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mob/tools/utils/DH$DHResponder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/commons/n$c;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/commons/n$c;


# direct methods
.method constructor <init>(Lcom/mob/commons/n$c;)V
    .locals 0

    .line 148
    iput-object p1, p0, Lcom/mob/commons/n$c$3;->a:Lcom/mob/commons/n$c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResponse(Lcom/mob/tools/utils/DH$DHResponse;)V
    .locals 3

    .line 152
    :try_start_0
    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getDetailNetworkTypeForStatic()Ljava/lang/String;

    move-result-object p1

    const-string v0, "004fEfePfg"

    .line 153
    invoke-static {v0}, Lcom/mob/commons/a/o;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    .line 175
    iget-object p1, p0, Lcom/mob/commons/n$c$3;->a:Lcom/mob/commons/n$c;

    invoke-static {p1}, Lcom/mob/commons/n$c;->c(Lcom/mob/commons/n$c;)V

    return-void

    :cond_0
    :try_start_1
    const-string p1, "004dgVekek"

    .line 156
    invoke-static {p1}, Lcom/mob/commons/a/o;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/mob/commons/b;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v0, :cond_1

    .line 158
    invoke-static {}, Lcom/mob/commons/n;->a()Lcom/mob/commons/n;

    move-result-object p1

    iget-object v1, p0, Lcom/mob/commons/n$c$3;->a:Lcom/mob/commons/n$c;

    invoke-static {v1}, Lcom/mob/commons/n$c;->a(Lcom/mob/commons/n$c;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/mob/commons/n;->a(Lcom/mob/commons/n;Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_1
    const-string p1, "cerr_max"

    const-wide/32 v1, 0x6400000

    .line 160
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/mob/commons/b;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    .line 162
    invoke-static {v0}, Lcom/mob/commons/n;->a(I)Lcom/mob/tools/a;

    move-result-object p1

    invoke-virtual {p1, v1, v2}, Lcom/mob/tools/a;->a(J)V

    :goto_0
    const-string p1, "004YgiVgKekek"

    .line 164
    invoke-static {p1}, Lcom/mob/commons/a/o;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/mob/commons/b;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v0, :cond_2

    .line 166
    invoke-static {}, Lcom/mob/commons/n;->a()Lcom/mob/commons/n;

    move-result-object p1

    iget-object v0, p0, Lcom/mob/commons/n$c$3;->a:Lcom/mob/commons/n$c;

    invoke-static {v0}, Lcom/mob/commons/n$c;->b(Lcom/mob/commons/n$c;)Ljava/lang/Runnable;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/mob/commons/n;->a(Lcom/mob/commons/n;Ljava/lang/Runnable;)Z

    goto :goto_1

    :cond_2
    const-string p1, "serr_max"

    const-wide/32 v0, 0x1400000

    .line 169
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/mob/commons/b;->a(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const/4 p1, 0x2

    .line 170
    invoke-static {p1}, Lcom/mob/commons/n;->a(I)Lcom/mob/tools/a;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Lcom/mob/tools/a;->a(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 173
    :try_start_2
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mob/tools/log/NLog;->w(Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 175
    :goto_1
    iget-object p1, p0, Lcom/mob/commons/n$c$3;->a:Lcom/mob/commons/n$c;

    invoke-static {p1}, Lcom/mob/commons/n$c;->c(Lcom/mob/commons/n$c;)V

    return-void

    :catchall_1
    move-exception p1

    iget-object v0, p0, Lcom/mob/commons/n$c$3;->a:Lcom/mob/commons/n$c;

    invoke-static {v0}, Lcom/mob/commons/n$c;->c(Lcom/mob/commons/n$c;)V

    .line 176
    throw p1
.end method
