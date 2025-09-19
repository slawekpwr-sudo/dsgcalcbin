.class public Lcom/mob/tools/utils/DH$RequestBuilder;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mob/tools/utils/DH;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RequestBuilder"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mob/tools/utils/DH$RequestBuilder$a;
    }
.end annotation


# instance fields
.field private final a:Landroid/content/Context;

.field private final b:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/mob/tools/utils/DH$RequestBuilder$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 198
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 199
    iput-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    .line 200
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    return-void
.end method

.method synthetic constructor <init>(Landroid/content/Context;Lcom/mob/tools/utils/DH$1;)V
    .locals 0

    .line 184
    invoke-direct {p0, p1}, Lcom/mob/tools/utils/DH$RequestBuilder;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private a()Lcom/mob/tools/utils/DH$DHResponse;
    .locals 8

    .line 261
    new-instance v0, Lcom/mob/tools/utils/DH$DHResponse;

    invoke-direct {v0}, Lcom/mob/tools/utils/DH$DHResponse;-><init>()V

    const/4 v1, 0x0

    .line 262
    :goto_0
    iget-object v2, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 264
    iget-object v2, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    invoke-virtual {v2, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v3, 0x0

    .line 266
    :try_start_0
    iget-object v4, v2, Lcom/mob/tools/utils/DH$RequestBuilder$a;->a:Ljava/lang/String;

    iget-object v5, v2, Lcom/mob/tools/utils/DH$RequestBuilder$a;->a:Ljava/lang/String;

    iget-object v6, v2, Lcom/mob/tools/utils/DH$RequestBuilder$a;->b:[Ljava/lang/Object;

    invoke-direct {p0, v5, v6}, Lcom/mob/tools/utils/DH$RequestBuilder;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Lcom/mob/tools/utils/DH$DHResponse;->a(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 278
    iget-object v4, v0, Lcom/mob/tools/utils/DH$DHResponse;->errors:Lcom/mob/tools/utils/DH$DHResponse$Error;

    iget-object v2, v2, Lcom/mob/tools/utils/DH$RequestBuilder$a;->a:Ljava/lang/String;

    invoke-static {v4, v2, v3}, Lcom/mob/tools/utils/DH$DHResponse$Error;->a(Lcom/mob/tools/utils/DH$DHResponse$Error;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    :catchall_0
    move-exception v4

    const/4 v5, 0x1

    .line 269
    :try_start_1
    iget-object v6, v0, Lcom/mob/tools/utils/DH$DHResponse;->errors:Lcom/mob/tools/utils/DH$DHResponse$Error;

    iget-object v7, v2, Lcom/mob/tools/utils/DH$RequestBuilder$a;->a:Ljava/lang/String;

    invoke-static {v6, v7, v4}, Lcom/mob/tools/utils/DH$DHResponse$Error;->a(Lcom/mob/tools/utils/DH$DHResponse$Error;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 273
    :try_start_2
    iget-object v2, v2, Lcom/mob/tools/utils/DH$RequestBuilder$a;->a:Ljava/lang/String;

    invoke-virtual {v0, v2, v3, v5}, Lcom/mob/tools/utils/DH$DHResponse;->a(Ljava/lang/String;Ljava/lang/Object;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    .line 275
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_2
    move-exception v1

    .line 273
    :try_start_3
    iget-object v2, v2, Lcom/mob/tools/utils/DH$RequestBuilder$a;->a:Ljava/lang/String;

    invoke-virtual {v0, v2, v3, v5}, Lcom/mob/tools/utils/DH$DHResponse;->a(Ljava/lang/String;Ljava/lang/Object;Z)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v0

    .line 275
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    .line 280
    :goto_2
    throw v1

    :cond_0
    return-object v0
.end method

.method static synthetic a(Lcom/mob/tools/utils/DH$RequestBuilder;)Lcom/mob/tools/utils/DH$DHResponse;
    .locals 0

    .line 184
    invoke-direct {p0}, Lcom/mob/tools/utils/DH$RequestBuilder;->a()Lcom/mob/tools/utils/DH$DHResponse;

    move-result-object p0

    return-object p0
.end method

.method private a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const-string v0, "cird"

    .line 286
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 287
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->a()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_0
    const-string v0, "gsimt"

    .line 288
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 289
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->r()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const-string v0, "gsimtfce"

    .line 290
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const-string v2, "params illegal: "

    const/4 v3, 0x0

    if-eqz v0, :cond_3

    if-eqz p2, :cond_2

    .line 291
    array-length p1, p2

    if-ne p1, v1, :cond_2

    .line 292
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 293
    iget-object p2, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p2}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/mob/tools/a/a;->c(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 295
    :cond_2
    new-instance p1, Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    const-string v0, "gbsi"

    .line 297
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 298
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->s()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4
    const-string v0, "gbsifce"

    .line 299
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    if-eqz p2, :cond_5

    .line 300
    array-length p1, p2

    if-ne p1, v1, :cond_5

    .line 301
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 302
    iget-object p2, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p2}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/mob/tools/a/a;->d(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 304
    :cond_5
    new-instance p1, Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6
    const-string v0, "gdvci"

    .line 306
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 307
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->ax()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7
    const-string v0, "gimi"

    .line 308
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 309
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->n()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_8
    const-string v0, "qriei"

    .line 310
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 311
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->C()[Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_9
    const-string v0, "gstmpts"

    .line 312
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    if-eqz p2, :cond_a

    .line 313
    array-length p1, p2

    if-ne p1, v1, :cond_a

    .line 314
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/String;

    .line 315
    iget-object p2, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p2}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/mob/tools/a/a;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 317
    :cond_a
    new-instance p1, Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_b
    const-string v0, "gsrln"

    .line 319
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 320
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->l()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_c
    const-string v0, "gscsz"

    .line 321
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 322
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->ad()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_d
    const-string v0, "gcrie"

    .line 323
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 324
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->t()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_e
    const-string v0, "gcriefce"

    .line 325
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    if-eqz p2, :cond_f

    .line 326
    array-length p1, p2

    if-ne p1, v1, :cond_f

    .line 327
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 328
    iget-object p2, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p2}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/mob/tools/a/a;->e(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 330
    :cond_f
    new-instance p1, Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_10
    const-string v0, "gcrnm"

    .line 332
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 333
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->u()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_11
    const-string v0, "gcrnmfce"

    .line 334
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    if-eqz p2, :cond_12

    .line 335
    array-length p1, p2

    if-ne p1, v1, :cond_12

    .line 336
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 337
    iget-object p2, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p2}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/mob/tools/a/a;->f(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 339
    :cond_12
    new-instance p1, Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_13
    const-string v0, "gssn"

    .line 341
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 342
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->v()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_14
    const-string v0, "gbhnm"

    .line 343
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 344
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->D()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_15
    const-string v0, "gsnmd"

    .line 345
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 346
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->aD()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_16
    const-string v0, "gsnmdfp"

    .line 347
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    if-eqz p2, :cond_17

    .line 348
    array-length p1, p2

    if-ne p1, v1, :cond_17

    .line 349
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/String;

    .line 350
    iget-object p2, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p2}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/mob/tools/a/a;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 352
    :cond_17
    new-instance p1, Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_18
    const-string v0, "gneyp"

    .line 354
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 355
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->ae()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_19
    const-string v0, "gneypfce"

    .line 356
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    if-eqz p2, :cond_1a

    .line 357
    array-length p1, p2

    if-ne p1, v1, :cond_1a

    .line 358
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 359
    iget-object p2, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p2}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/mob/tools/a/a;->g(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 361
    :cond_1a
    new-instance p1, Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1b
    const-string v0, "cknavbl"

    .line 363
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 364
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->ah()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_1c
    const-string v0, "gnktpfs"

    .line 365
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 366
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->af()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1d
    const-string v0, "gdtlnktpfs"

    .line 367
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 368
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->ag()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1e
    const-string v0, "gdvk"

    .line 369
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 370
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->ay()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1f
    const-string v0, "gdvkfc"

    .line 371
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    if-eqz p2, :cond_20

    .line 372
    array-length p1, p2

    if-ne p1, v1, :cond_20

    .line 373
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 374
    iget-object p2, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p2}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/mob/tools/a/a;->i(Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 376
    :cond_20
    new-instance p1, Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_21
    const-string v0, "gpnmmt"

    .line 378
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 379
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->aF()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_22
    const-string v0, "gpnmfp"

    .line 380
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    if-eqz p2, :cond_23

    .line 381
    array-length p1, p2

    if-ne p1, v1, :cond_23

    .line 382
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/String;

    .line 383
    iget-object p2, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p2}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/mob/tools/a/a;->g(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 385
    :cond_23
    new-instance p1, Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_24
    const-string v0, "gia"

    .line 387
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    if-eqz p2, :cond_25

    .line 388
    array-length p1, p2

    if-ne p1, v1, :cond_25

    .line 389
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 390
    iget-object p2, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p2}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/mob/tools/a/a;->h(Z)Ljava/util/ArrayList;

    move-result-object p1

    return-object p1

    .line 392
    :cond_25
    new-instance p1, Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_26
    const-string v0, "gsl"

    .line 394
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 395
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->aw()Ljava/util/ArrayList;

    move-result-object p1

    return-object p1

    :cond_27
    const-string v0, "sdcsta"

    .line 396
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28

    .line 397
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_28
    const-string v0, "gscpt"

    .line 398
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 399
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->aC()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_29
    const-string v0, "gavti"

    .line 400
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 401
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->m()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2a
    const-string v0, "gisi"

    .line 402
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 403
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->p()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2b
    const-string v0, "qryisi"

    .line 404
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 405
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->q()[Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2c
    const-string v0, "glctn"

    .line 406
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v4, 0x3

    const/4 v5, 0x2

    if-eqz v0, :cond_2e

    if-eqz p2, :cond_2d

    .line 407
    array-length p1, p2

    if-ne p1, v4, :cond_2d

    .line 408
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 409
    aget-object v0, p2, v1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 410
    aget-object p2, p2, v5

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    .line 411
    iget-object v1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object v1

    invoke-interface {v1, p1, v0, p2}, Lcom/mob/tools/a/a;->a(IIZ)Landroid/location/Location;

    move-result-object p1

    return-object p1

    .line 413
    :cond_2d
    new-instance p1, Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2e
    const-string v0, "gcld"

    .line 415
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 416
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->E()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_2f
    const-string v0, "gcllc"

    .line 417
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    .line 418
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->F()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_30
    const-string v0, "gpcmt"

    .line 419
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 420
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->G()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_31
    const-string v0, "gcmlt"

    .line 421
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    .line 422
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->H()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_32
    const-string v0, "gcmln"

    .line 423
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    .line 424
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->I()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_33
    const-string v0, "gcmbd"

    .line 425
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 426
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->J()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_34
    const-string v0, "gcmsd"

    .line 427
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_35

    .line 428
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->K()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_35
    const-string v0, "gcmnd"

    .line 429
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_36

    .line 430
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->L()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_36
    const-string v0, "gnbclin"

    .line 431
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    .line 432
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->M()Ljava/util/ArrayList;

    move-result-object p1

    return-object p1

    :cond_37
    const-string v0, "gdvtp"

    .line 433
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38

    .line 434
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->B()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_38
    const-string v0, "gdfrspg"

    .line 435
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a

    if-eqz p2, :cond_39

    .line 436
    array-length p1, p2

    if-ne p1, v1, :cond_39

    .line 437
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/String;

    .line 438
    iget-object p2, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p2}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/mob/tools/a/a;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 440
    :cond_39
    new-instance p1, Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3a
    const-string v0, "grsvps"

    .line 442
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    if-eqz p2, :cond_3b

    .line 443
    array-length p1, p2

    if-ne p1, v1, :cond_3b

    .line 444
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/String;

    .line 445
    iget-object p2, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p2}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/mob/tools/a/a;->d(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 447
    :cond_3b
    new-instance p1, Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3c
    const-string v0, "tpact"

    .line 449
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v6, 0x0

    if-eqz v0, :cond_3d

    return-object v6

    :cond_3d
    const-string/jumbo v0, "wmcwi"

    .line 451
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 452
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->N()Ljava/util/HashMap;

    move-result-object p1

    return-object p1

    :cond_3e
    const-string v0, "gavlwls"

    .line 453
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 454
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->O()Ljava/util/ArrayList;

    move-result-object p1

    return-object p1

    :cond_3f
    const-string v0, "scwls"

    .line 455
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_40

    .line 456
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->P()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_40
    const-string v0, "ipgist"

    .line 457
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_42

    if-eqz p2, :cond_41

    .line 458
    array-length p1, p2

    if-ne p1, v1, :cond_41

    .line 459
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/String;

    .line 460
    iget-object p2, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p2}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/mob/tools/a/a;->e(Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 462
    :cond_41
    new-instance p1, Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_42
    const-string v0, "gcuin"

    .line 464
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_43

    .line 465
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->U()Ljava/util/HashMap;

    move-result-object p1

    return-object p1

    :cond_43
    const-string v0, "gtydvin"

    .line 466
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 467
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->V()Ljava/util/ArrayList;

    move-result-object p1

    return-object p1

    :cond_44
    const-string v0, "gbtrstt"

    .line 468
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_45

    .line 469
    new-instance p1, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {p1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    .line 470
    new-instance p2, Lcom/mob/tools/utils/DH$RequestBuilder$2;

    invoke-direct {p2, p0, p1}, Lcom/mob/tools/utils/DH$RequestBuilder$2;-><init>(Lcom/mob/tools/utils/DH$RequestBuilder;Ljava/util/concurrent/BlockingQueue;)V

    .line 481
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object v0

    invoke-interface {v0, p2}, Lcom/mob/tools/a/a;->a(Landroid/os/Handler$Callback;)V

    const-wide/16 v0, 0x1388

    .line 482
    sget-object p2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {p1, v0, v1, p2}, Ljava/util/concurrent/BlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_45
    const-string v0, "gsnbtns"

    .line 483
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_46

    .line 484
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->W()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_46
    const-string v0, "gsnbtmd"

    .line 485
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_47

    .line 486
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->X()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_47
    const-string v0, "gqmkn"

    .line 487
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_48

    .line 488
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->Y()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_48
    const-string v0, "gszin"

    .line 489
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_49

    .line 490
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->Z()Ljava/util/HashMap;

    move-result-object p1

    return-object p1

    :cond_49
    const-string v0, "gmrin"

    .line 491
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 492
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->aa()Ljava/util/HashMap;

    move-result-object p1

    return-object p1

    :cond_4a
    const-string v0, "gmivsn"

    .line 493
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 494
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->w()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4b
    const-string v0, "gabct"

    .line 495
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4c

    .line 496
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->ab()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_4c
    const-string v0, "cx"

    .line 497
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4d

    .line 498
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->b()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_4d
    const-string v0, "ckpd"

    .line 499
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    .line 500
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->c()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_4e
    const-string/jumbo v0, "ubenbl"

    .line 501
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4f

    .line 502
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->h()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_4f
    const-string v0, "dvenbl"

    .line 503
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50

    .line 504
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->g()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_50
    const-string v0, "ckua"

    .line 505
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_51

    .line 506
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->f()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_51
    const-string/jumbo v0, "vnmt"

    .line 507
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_52

    .line 508
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->e()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_52
    const-string v0, "degb"

    .line 509
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_53

    .line 510
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->d()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_53
    const-string v0, "iwpxy"

    .line 511
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_54

    .line 512
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->i()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_54
    const-string v0, "gcrslt"

    .line 513
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_55

    .line 514
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->aj()Ljava/util/ArrayList;

    move-result-object p1

    return-object p1

    :cond_55
    const-string v0, "gspt"

    .line 515
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_56

    .line 516
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->al()Ljava/util/HashMap;

    move-result-object p1

    return-object p1

    :cond_56
    const-string v0, "gcfre"

    .line 517
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_57

    .line 518
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->am()Ljava/util/HashMap;

    move-result-object p1

    return-object p1

    :cond_57
    const-string v0, "gctp"

    .line 519
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    .line 520
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->an()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_58
    const-string v0, "gflv"

    .line 521
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_59

    .line 522
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->ao()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_59
    const-string v0, "gtrc"

    .line 523
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 524
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->ap()Ljava/util/HashMap;

    move-result-object p1

    return-object p1

    :cond_5a
    const-string v0, "gbsbd"

    .line 525
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5b

    .line 526
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->aq()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_5b
    const-string v0, "gbfspy"

    .line 527
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5c

    .line 528
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->ar()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_5c
    const-string v0, "gbplfo"

    .line 529
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5d

    .line 530
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->as()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_5d
    const-string v0, "gdntp"

    .line 531
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5e

    .line 532
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->ai()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_5e
    const-string v0, "gdltmpg"

    .line 533
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5f

    .line 534
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->az()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_5f
    const-string v0, "gdltm"

    .line 535
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_60

    .line 536
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->aA()Ljava/util/HashMap;

    move-result-object p1

    return-object p1

    :cond_60
    const-string v0, "gmlt"

    .line 537
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_61

    .line 538
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->aB()Ljava/util/ArrayList;

    move-result-object p1

    return-object p1

    :cond_61
    const-string v0, "ismlt"

    .line 539
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_62

    .line 540
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->j()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_62
    const-string v0, "gdvmua"

    .line 541
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_63

    .line 542
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->at()Ljava/util/HashMap;

    move-result-object p1

    return-object p1

    :cond_63
    const-string v0, "ifkps"

    .line 543
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    if-eqz p2, :cond_64

    .line 544
    array-length p1, p2

    if-ne p1, v1, :cond_64

    .line 545
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/String;

    .line 546
    iget-object p2, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p2}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/mob/tools/a/a;->a(Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 548
    :cond_64
    new-instance p1, Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_65
    const-string v0, "rgwsr"

    .line 550
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_67

    if-eqz p2, :cond_66

    .line 551
    array-length p1, p2

    if-ne p1, v1, :cond_66

    .line 552
    aget-object p1, p2, v3

    check-cast p1, Ljava/util/concurrent/BlockingQueue;

    .line 553
    iget-object p2, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p2}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/mob/tools/a/a;->a(Ljava/util/concurrent/BlockingQueue;)V

    return-object v6

    .line 556
    :cond_66
    new-instance p1, Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_67
    const-string v0, "qritsvc"

    .line 558
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_69

    if-eqz p2, :cond_68

    .line 559
    array-length p1, p2

    if-ne p1, v5, :cond_68

    .line 560
    aget-object p1, p2, v3

    check-cast p1, Landroid/content/Intent;

    .line 561
    aget-object p2, p2, v1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 562
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/mob/tools/a/a;->a(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 564
    :cond_68
    new-instance p1, Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_69
    const-string v0, "rsaciy"

    .line 566
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6b

    if-eqz p2, :cond_6a

    .line 567
    array-length p1, p2

    if-ne p1, v5, :cond_6a

    .line 568
    aget-object p1, p2, v3

    check-cast p1, Landroid/content/Intent;

    .line 569
    aget-object p2, p2, v1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 570
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/mob/tools/a/a;->b(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object p1

    return-object p1

    .line 572
    :cond_6a
    new-instance p1, Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6b
    const-string v0, "gpgif"

    .line 574
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6d

    if-eqz p2, :cond_6c

    .line 575
    array-length p1, p2

    if-ne p1, v5, :cond_6c

    .line 576
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/String;

    .line 577
    aget-object p2, p2, v1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 578
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object v0

    invoke-interface {v0, v3, v3, p1, p2}, Lcom/mob/tools/a/a;->a(ZILjava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    return-object p1

    .line 580
    :cond_6c
    new-instance p1, Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6d
    const-string v0, "gpgiffcin"

    .line 582
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6f

    if-eqz p2, :cond_6e

    .line 583
    array-length p1, p2

    if-ne p1, v4, :cond_6e

    .line 584
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 585
    aget-object v0, p2, v1

    check-cast v0, Ljava/lang/String;

    .line 586
    aget-object p2, p2, v5

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 587
    iget-object v1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object v1

    invoke-interface {v1, p1, v3, v0, p2}, Lcom/mob/tools/a/a;->a(ZILjava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    return-object p1

    .line 589
    :cond_6e
    new-instance p1, Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6f
    const-string v0, "gpgifstrg"

    .line 591
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_71

    if-eqz p2, :cond_70

    .line 592
    array-length p1, p2

    if-ne p1, v4, :cond_70

    .line 593
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 594
    aget-object v0, p2, v1

    check-cast v0, Ljava/lang/String;

    .line 595
    aget-object p2, p2, v5

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 596
    iget-object v1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object v1

    invoke-interface {v1, v3, p1, v0, p2}, Lcom/mob/tools/a/a;->a(ZILjava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    return-object p1

    .line 598
    :cond_70
    new-instance p1, Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_71
    const-string v0, "giads"

    .line 600
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_72

    .line 601
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->au()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_72
    const-string v0, "gdvda"

    .line 602
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_73

    .line 603
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->aN()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_73
    const-string v0, "gdvdtnas"

    .line 604
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_74

    .line 605
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->aO()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_74
    const-string v0, "galtut"

    .line 606
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_75

    .line 607
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->aP()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1

    :cond_75
    const-string v0, "gbrdm"

    .line 608
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_76

    .line 609
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->aQ()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_76
    const-string v0, "gdvme"

    .line 610
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_77

    .line 611
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->aR()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_77
    const-string v0, "gdpyd"

    .line 612
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_78

    .line 613
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->aS()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_78
    const-string v0, "gfgrnt"

    .line 614
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_79

    .line 615
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->aT()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_79
    const-string v0, "grivsn"

    .line 616
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7a

    .line 617
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->aU()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7a
    const-string v0, "gcrup"

    .line 618
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7b

    .line 619
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->aV()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7b
    const-string v0, "gcifm"

    .line 620
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7c

    .line 621
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->aW()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7c
    const-string v0, "godm"

    .line 622
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7d

    .line 623
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->aX()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7d
    const-string v0, "godhm"

    .line 624
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7e

    .line 625
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->aY()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_7e
    const-string v0, "gadm"

    .line 626
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7f

    return-object v6

    :cond_7f
    const-string v0, "gvdm"

    .line 628
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_80

    return-object v6

    :cond_80
    const-string v0, "gudm"

    .line 630
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_81

    return-object v6

    :cond_81
    const-string v0, "galdm"

    .line 632
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_82

    .line 633
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->bc()Ljava/util/HashMap;

    move-result-object p1

    return-object p1

    :cond_82
    const-string v0, "gtaif"

    .line 634
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_83

    .line 635
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->bd()Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    return-object p1

    :cond_83
    const-string v0, "gtaifok"

    .line 636
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_84

    .line 637
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->be()Ljava/util/ArrayList;

    move-result-object p1

    return-object p1

    :cond_84
    const-string v0, "gtaifprm"

    .line 638
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_86

    if-eqz p2, :cond_85

    .line 639
    array-length p1, p2

    if-ne p1, v5, :cond_85

    .line 640
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/String;

    .line 641
    aget-object p2, p2, v1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 642
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/mob/tools/a/a;->a(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    return-object p1

    .line 644
    :cond_85
    new-instance p1, Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_86
    const-string v0, "gtaifprmfce"

    .line 646
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    if-eqz p2, :cond_87

    .line 647
    array-length p1, p2

    if-ne p1, v4, :cond_87

    .line 648
    aget-object p1, p2, v3

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 649
    aget-object v0, p2, v1

    check-cast v0, Ljava/lang/String;

    .line 650
    aget-object p2, p2, v5

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 651
    iget-object v1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object v1

    invoke-interface {v1, p1, v0, p2}, Lcom/mob/tools/a/a;->a(ZLjava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    return-object p1

    .line 653
    :cond_87
    new-instance p1, Ljava/lang/Throwable;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_88
    const-string p2, "gtdrd"

    .line 655
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_89

    .line 656
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->bf()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_89
    const-string p2, "gtbtm"

    .line 657
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_8a

    .line 658
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->bg()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_8a
    const-string p2, "gtupm"

    .line 659
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_8b

    .line 660
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->bh()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_8b
    const-string p2, "gtbdt"

    .line 661
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_8c

    .line 662
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->bi()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    return-object p1

    :cond_8c
    const-string p2, "gtscnin"

    .line 663
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_8d

    .line 664
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->bj()D

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    return-object p1

    :cond_8d
    const-string p2, "gtscnppi"

    .line 665
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_8e

    .line 666
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->bk()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_8e
    const-string p2, "ishmos"

    .line 667
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_8f

    .line 668
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->bl()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_8f
    const-string p2, "gthmosv"

    .line 669
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_90

    .line 670
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->bm()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_90
    const-string p2, "gthmosdtlv"

    .line 671
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_91

    .line 672
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->bn()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_91
    const-string p2, "gthmpmst"

    .line 673
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_92

    .line 674
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->bo()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_92
    const-string p2, "gthmepmst"

    .line 675
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_93

    .line 676
    iget-object p1, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/a/c;->a(Landroid/content/Context;)Lcom/mob/tools/a/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/a/c;->b()Lcom/mob/tools/a/a;

    move-result-object p1

    invoke-interface {p1}, Lcom/mob/tools/a/a;->bp()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :cond_93
    return-object v6
.end method


# virtual methods
.method public checkNetworkAvailable()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 876
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "cknavbl"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public checkPad()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1251
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "ckpd"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public checkUA()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1279
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "ckua"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public cx()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1241
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "cx"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public debugable()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1297
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "degb"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public devEnable()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1271
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "dvenbl"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getAD()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1703
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gadm"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getAInfo()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1743
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gtaif"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getAInfoForPkg(Ljava/lang/String;I)Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 4

    .line 1765
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v2, p2

    const-string p1, "gtaifprm"

    const/4 p2, 0x0

    invoke-direct {v1, p1, v2, p2}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getAInfoForPkgForce(ZLjava/lang/String;I)Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 4

    .line 1777
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 p1, 0x1

    aput-object p2, v2, p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v2, p2

    const-string p1, "gtaifprmfce"

    const/4 p2, 0x0

    invoke-direct {v1, p1, v2, p2}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getALLD()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1733
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "galdm"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getAdvertisingID()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 964
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gavti"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getAlbumCount()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1231
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gabct"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getAppLastUpdateTime()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1603
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "galtut"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getAppName()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 919
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gpnmmt"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getAppNameForPkg(Ljava/lang/String;)Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 4

    .line 930
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string p1, "gpnmfp"

    const/4 v3, 0x0

    invoke-direct {v1, p1, v2, v3}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getAvailableWifiList()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1122
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gavlwls"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getAvailableWifiListOneKey()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1753
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gtaifok"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getBaseband()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1370
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gbsbd"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getBatteryState()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1164
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gbtrstt"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getBdT()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1797
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gtbdt"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getBluetoothName()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 831
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gbhnm"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getBoard()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1613
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gbrdm"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getBoardFromSysProperty()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1380
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gbfspy"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getBoardPlatform()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1390
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gbplfo"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getBssid()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 719
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gbsi"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getBssidForce(Z)Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 4

    .line 728
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string p1, "gbsifce"

    const/4 v3, 0x0

    invoke-direct {v1, p1, v2, v3}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getBtM()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1787
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gtbtm"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getCInfo()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1673
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gcifm"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getCPUFreq()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1330
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gcfre"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getCPUInfo()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1148
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gcuin"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getCPUType()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1338
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gctp"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getCamResolution()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1314
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gcrslt"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getCarrier()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 793
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gcrie"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getCarrierForce(Z)Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 4

    .line 800
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string p1, "gcriefce"

    const/4 v3, 0x0

    invoke-direct {v1, p1, v2, v3}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getCarrierName()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 810
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gcrnm"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getCarrierNameForce(Z)Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 4

    .line 815
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string p1, "gcrnmfce"

    const/4 v3, 0x0

    invoke-direct {v1, p1, v2, v3}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getCdmaBid()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1040
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gcmbd"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getCdmaLat()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1024
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gcmlt"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getCdmaLon()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1032
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gcmln"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getCdmaNid()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1056
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gcmnd"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getCdmaSid()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1048
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gcmsd"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getCellId()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1000
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gcld"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getCellLac()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1008
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gcllc"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getCgroup()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1663
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gcrup"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getCurrentWifiInfo()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1112
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string/jumbo v3, "wmcwi"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getDataNtType()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1400
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gdntp"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getDefaultIM()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1424
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gdltm"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getDefaultIMPkg()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1414
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gdltmpg"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getDefaultResolvePkg(Ljava/lang/String;)Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 4

    .line 1083
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string p1, "gdfrspg"

    const/4 v3, 0x0

    invoke-direct {v1, p1, v2, v3}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getDetailNetworkTypeForStatic()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 893
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gdtlnktpfs"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getDeviceData()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1584
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gdvda"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getDeviceDataNotAES()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1594
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gdvdtnas"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getDeviceId()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 739
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gdvci"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getDeviceKey()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 901
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gdvk"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getDeviceKeyFromCache(Z)Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 4

    .line 912
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string p1, "gdvkfc"

    const/4 v3, 0x0

    invoke-direct {v1, p1, v2, v3}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getDeviceMemUsage()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1481
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gdvmua"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getDeviceName()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1623
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gdvme"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getDeviceType()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1072
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gdvtp"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getDisplayId()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1633
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gdpyd"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getDrID()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1782
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gtdrd"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getFingerprint()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1643
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gfgrnt"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getFlavor()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1348
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gflv"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getHmEPMState()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1832
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gthmepmst"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getHmOsDetailedVer()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1822
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gthmosdtlv"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getHmOsVer()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1817
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gthmosv"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getHmPMState()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1827
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gthmpmst"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getIA(Z)Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 4

    .line 940
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string p1, "gia"

    const/4 v3, 0x0

    invoke-direct {v1, p1, v2, v3}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getIMEI()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 747
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gimi"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getIMList()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1436
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gmlt"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getIMSI()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 974
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gisi"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getIPAddress()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1575
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "giads"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getLocation(IIZ)Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 4

    .line 992
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v2, p2

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v2, p2

    const-string p1, "glctn"

    const/4 p2, 0x0

    invoke-direct {v1, p1, v2, p2}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getMIUIVersion()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1221
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gmivsn"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getMemoryInfo()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1211
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gmrin"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getNeighboringCellInfo()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1064
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gnbclin"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getNetworkType()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 858
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gneyp"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getNetworkTypeForStatic()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 884
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gnktpfs"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getNetworkTypeForce(Z)Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 4

    .line 866
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string p1, "gneypfce"

    const/4 v3, 0x0

    invoke-direct {v1, p1, v2, v3}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getOD()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1683
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "godm"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getODH()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1693
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "godhm"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getPInfo(Ljava/lang/String;I)Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 4

    .line 1539
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v2, p2

    const-string p1, "gpgif"

    const/4 p2, 0x0

    invoke-direct {v1, p1, v2, p2}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getPInfoForce(ZLjava/lang/String;I)Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 4

    .line 1552
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 p1, 0x1

    aput-object p2, v2, p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v2, p2

    const-string p1, "gpgiffcin"

    const/4 p2, 0x0

    invoke-direct {v1, p1, v2, p2}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getPInfoStrategy(ILjava/lang/String;I)Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 4

    .line 1565
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 p1, 0x1

    aput-object p2, v2, p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x2

    aput-object p1, v2, p2

    const-string p1, "gpgifstrg"

    const/4 p2, 0x0

    invoke-direct {v1, p1, v2, p2}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getPsc()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1016
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gpcmt"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getQemuKernel()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1188
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gqmkn"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getRadioVersion()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1653
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "grivsn"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getResolvePkgs(Ljava/lang/String;)Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 4

    .line 1094
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string p1, "grsvps"

    const/4 v3, 0x0

    invoke-direct {v1, p1, v2, v3}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getSA()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 950
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gsl"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getSSID()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 697
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gsimt"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getSSIDForce(Z)Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 4

    .line 707
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string p1, "gsimtfce"

    const/4 v3, 0x0

    invoke-direct {v1, p1, v2, v3}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getScreenBrightness()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1172
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gsnbtns"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getScreenBrightnessMode()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1180
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gsnbtmd"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getScreenInch()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1802
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gtscnin"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getScreenPpi()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1807
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gtscnppi"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getScreenSize()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 785
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gscsz"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getSdcardState()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 957
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "sdcsta"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getSerialno()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 776
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gsrln"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getSignMD5()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 839
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gsnmd"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getSignMD5ForPkg(Ljava/lang/String;)Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 4

    .line 850
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string p1, "gsnmdfp"

    const/4 v3, 0x0

    invoke-direct {v1, p1, v2, v3}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getSimSerialNumber()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 823
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gssn"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getSizeInfo()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1201
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gszin"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getSupport()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1322
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gspt"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getSystemProperties(Ljava/lang/String;)Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 4

    .line 768
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string p1, "gstmpts"

    const/4 v3, 0x0

    invoke-direct {v1, p1, v2, v3}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getTTYDriversInfo()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1156
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gtydvin"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getTopActivity()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1102
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "tpact"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getTraffic()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1360
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gtrc"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getUD()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1723
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gudm"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getUpM()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1792
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gtupm"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public getVD()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1713
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "gvdm"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public isFakePass(Ljava/lang/String;)Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 4

    .line 1495
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string p1, "ifkps"

    const/4 v3, 0x0

    invoke-direct {v1, p1, v2, v3}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public isHmOs()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1812
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "ishmos"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public isPackageInstalled(Ljava/lang/String;)Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 4

    .line 1140
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string p1, "ipgist"

    const/4 v3, 0x0

    invoke-direct {v1, p1, v2, v3}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public isRooted()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 687
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "cird"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public isSmlt()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1445
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "ismlt"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public isWifiProxy()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1305
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "iwpxy"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public queryIMEI()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 757
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "qriei"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public queryIMSI()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 984
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "qryisi"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public queryIntentServices(Landroid/content/Intent;I)Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 4

    .line 1515
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v2, p2

    const-string p1, "qritsvc"

    const/4 p2, 0x0

    invoke-direct {v1, p1, v2, p2}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public registerWifiScanReceiver(Ljava/util/concurrent/BlockingQueue;)Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Boolean;",
            ">;)",
            "Lcom/mob/tools/utils/DH$RequestBuilder;"
        }
    .end annotation

    .line 1504
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const-string p1, "rgwsr"

    const/4 v3, 0x0

    invoke-direct {v1, p1, v2, v3}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public request(Lcom/mob/tools/utils/DH$DHResponder;)V
    .locals 8

    .line 205
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 206
    :goto_0
    sget-object v1, Lcom/mob/tools/b/a;->b:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Ljava/lang/Boolean;

    .line 207
    sget-object v1, Lcom/mob/tools/b/a;->c:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Ljava/lang/Boolean;

    .line 208
    new-instance v7, Lcom/mob/tools/utils/DH$RequestBuilder$1;

    move-object v1, v7

    move-object v2, p0

    move-object v5, p1

    move v6, v0

    invoke-direct/range {v1 .. v6}, Lcom/mob/tools/utils/DH$RequestBuilder$1;-><init>(Lcom/mob/tools/utils/DH$RequestBuilder;Ljava/lang/Boolean;Ljava/lang/Boolean;Lcom/mob/tools/utils/DH$DHResponder;Z)V

    if-eqz v0, :cond_1

    .line 248
    sget-object v0, Lcom/mob/commons/w;->g:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, v7}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 250
    :cond_1
    invoke-interface {v7}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 253
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    if-eqz p1, :cond_2

    .line 255
    new-instance v0, Lcom/mob/tools/utils/DH$DHResponse;

    invoke-direct {v0}, Lcom/mob/tools/utils/DH$DHResponse;-><init>()V

    invoke-interface {p1, v0}, Lcom/mob/tools/utils/DH$DHResponder;->onResponse(Lcom/mob/tools/utils/DH$DHResponse;)V

    :cond_2
    :goto_1
    return-void
.end method

.method public resolveActivity(Landroid/content/Intent;I)Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 4

    .line 1527
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x1

    aput-object p1, v2, p2

    const-string p1, "rsaciy"

    const/4 p2, 0x0

    invoke-direct {v1, p1, v2, p2}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public scanWifiList()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1132
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "scwls"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public usbEnable()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1261
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string/jumbo v3, "ubenbl"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public vpn()Lcom/mob/tools/utils/DH$RequestBuilder;
    .locals 5

    .line 1287
    iget-object v0, p0, Lcom/mob/tools/utils/DH$RequestBuilder;->b:Ljava/util/LinkedList;

    new-instance v1, Lcom/mob/tools/utils/DH$RequestBuilder$a;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string/jumbo v3, "vnmt"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/mob/tools/utils/DH$RequestBuilder$a;-><init>(Ljava/lang/String;[Ljava/lang/Object;Lcom/mob/tools/utils/DH$1;)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method
