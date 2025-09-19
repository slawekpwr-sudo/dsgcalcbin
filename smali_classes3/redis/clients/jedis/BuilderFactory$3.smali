.class final Lredis/clients/jedis/BuilderFactory$3;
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
        "[B>;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Lredis/clients/jedis/Builder;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic build(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 36
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BuilderFactory$3;->build(Ljava/lang/Object;)[B

    move-result-object p1

    return-object p1
.end method

.method public build(Ljava/lang/Object;)[B
    .locals 0

    .line 38
    check-cast p1, [B

    check-cast p1, [B

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    const-string v0, "byte[]"

    return-object v0
.end method
