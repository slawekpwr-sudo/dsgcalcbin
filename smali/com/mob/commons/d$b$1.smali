.class Lcom/mob/commons/d$b$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mob/tools/utils/DH$DHResponder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/commons/d$b;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/commons/d$b;


# direct methods
.method constructor <init>(Lcom/mob/commons/d$b;)V
    .locals 0

    .line 255
    iput-object p1, p0, Lcom/mob/commons/d$b$1;->a:Lcom/mob/commons/d$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResponse(Lcom/mob/tools/utils/DH$DHResponse;)V
    .locals 4

    const/16 v0, 0x32

    :try_start_0
    new-array v0, v0, [[Ljava/lang/String;

    .line 260
    iget-object v1, p0, Lcom/mob/commons/d$b$1;->a:Lcom/mob/commons/d$b;

    invoke-static {v1, v0}, Lcom/mob/commons/d$b;->a(Lcom/mob/commons/d$b;[[Ljava/lang/String;)I

    move-result v1

    :goto_0
    if-lez v1, :cond_3

    .line 262
    iget-object v2, p0, Lcom/mob/commons/d$b$1;->a:Lcom/mob/commons/d$b;

    invoke-static {v2, v0, v1, p1}, Lcom/mob/commons/d$b;->a(Lcom/mob/commons/d$b;[[Ljava/lang/String;ILcom/mob/tools/utils/DH$DHResponse;)Landroid/util/SparseArray;

    move-result-object v2

    .line 263
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, p0, Lcom/mob/commons/d$b$1;->a:Lcom/mob/commons/d$b;

    iget-boolean v3, v3, Lcom/mob/commons/d$b;->a:Z

    if-eqz v3, :cond_0

    .line 264
    invoke-static {}, Lcom/mob/commons/a/o;->a()Lcom/mob/commons/a/o;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/commons/a/o;->d()V

    goto :goto_1

    .line 267
    :cond_0
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-lez v3, :cond_1

    .line 268
    iget-object v3, p0, Lcom/mob/commons/d$b$1;->a:Lcom/mob/commons/d$b;

    invoke-static {v3, v2}, Lcom/mob/commons/d$b;->a(Lcom/mob/commons/d$b;Landroid/util/SparseArray;)I

    .line 270
    :cond_1
    array-length v2, v0

    if-ge v1, v2, :cond_2

    goto :goto_1

    .line 273
    :cond_2
    iget-object v1, p0, Lcom/mob/commons/d$b$1;->a:Lcom/mob/commons/d$b;

    invoke-static {v1, v0}, Lcom/mob/commons/d$b;->a(Lcom/mob/commons/d$b;[[Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 276
    :try_start_1
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 278
    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/mob/commons/d$b$1;->a:Lcom/mob/commons/d$b;

    invoke-static {p1}, Lcom/mob/commons/d$b;->a(Lcom/mob/commons/d$b;)V

    return-void

    :catchall_1
    move-exception p1

    iget-object v0, p0, Lcom/mob/commons/d$b$1;->a:Lcom/mob/commons/d$b;

    invoke-static {v0}, Lcom/mob/commons/d$b;->a(Lcom/mob/commons/d$b;)V

    .line 279
    throw p1
.end method
