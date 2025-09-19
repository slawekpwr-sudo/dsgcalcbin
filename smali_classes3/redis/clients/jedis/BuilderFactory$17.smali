.class final Lredis/clients/jedis/BuilderFactory$17;
.super Lredis/clients/jedis/Builder;
.source "BuilderFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lredis/clients/jedis/BuilderFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/jedis/Builder<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 306
    invoke-direct {p0}, Lredis/clients/jedis/Builder;-><init>()V

    return-void
.end method

.method private evalResult(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 318
    instance-of v0, p1, Ljava/util/List;

    if-eqz v0, :cond_1

    .line 319
    check-cast p1, Ljava/util/List;

    .line 320
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 321
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 322
    invoke-direct {p0, v1}, Lredis/clients/jedis/BuilderFactory$17;->evalResult(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0

    :cond_1
    return-object p1
.end method


# virtual methods
.method public build(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 310
    invoke-direct {p0, p1}, Lredis/clients/jedis/BuilderFactory$17;->evalResult(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    const-string v0, "Eval<Object>"

    return-object v0
.end method
