.class public Lcom/mob/commons/cc/i;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mob/commons/cc/r;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/mob/commons/cc/r<",
        "Lcom/mob/commons/cc/i;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/mob/commons/cc/i;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;[Z[Ljava/lang/Object;[Ljava/lang/Throwable;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mob/commons/cc/i;",
            "Ljava/lang/Class<",
            "Lcom/mob/commons/cc/i;",
            ">;",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            "[Z[",
            "Ljava/lang/Object;",
            "[",
            "Ljava/lang/Throwable;",
            ")Z"
        }
    .end annotation

    const-string p1, "andOperation"

    .line 13
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 p2, 0x2

    const/4 p5, 0x1

    const/4 p7, 0x0

    if-eqz p1, :cond_1

    array-length p1, p4

    if-ne p1, p2, :cond_1

    .line 14
    aget-object p1, p4, p7

    if-eqz p1, :cond_0

    aget-object p1, p4, p7

    instance-of p1, p1, Ljava/lang/Integer;

    if-eqz p1, :cond_0

    aget-object p1, p4, p5

    if-eqz p1, :cond_0

    aget-object p1, p4, p5

    instance-of p1, p1, Ljava/lang/Integer;

    if-eqz p1, :cond_0

    .line 15
    aget-object p1, p4, p7

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    aget-object p2, p4, p5

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    and-int/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p6, p7

    goto/16 :goto_0

    .line 16
    :cond_0
    aget-object p1, p4, p7

    if-eqz p1, :cond_d

    aget-object p1, p4, p7

    instance-of p1, p1, Ljava/lang/Long;

    if-eqz p1, :cond_d

    aget-object p1, p4, p5

    if-eqz p1, :cond_d

    aget-object p1, p4, p5

    instance-of p1, p1, Ljava/lang/Long;

    if-eqz p1, :cond_d

    .line 17
    aget-object p1, p4, p7

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    aget-object p3, p4, p5

    check-cast p3, Ljava/lang/Long;

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide p3

    and-long/2addr p1, p3

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, p6, p7

    goto/16 :goto_0

    :cond_1
    const-string p1, "orOperation"

    .line 19
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    array-length p1, p4

    if-ne p1, p2, :cond_3

    .line 20
    aget-object p1, p4, p7

    if-eqz p1, :cond_2

    aget-object p1, p4, p7

    instance-of p1, p1, Ljava/lang/Integer;

    if-eqz p1, :cond_2

    aget-object p1, p4, p5

    if-eqz p1, :cond_2

    aget-object p1, p4, p5

    instance-of p1, p1, Ljava/lang/Integer;

    if-eqz p1, :cond_2

    .line 21
    aget-object p1, p4, p7

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    aget-object p2, p4, p5

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    or-int/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p6, p7

    goto/16 :goto_0

    .line 22
    :cond_2
    aget-object p1, p4, p7

    if-eqz p1, :cond_d

    aget-object p1, p4, p7

    instance-of p1, p1, Ljava/lang/Long;

    if-eqz p1, :cond_d

    aget-object p1, p4, p5

    if-eqz p1, :cond_d

    aget-object p1, p4, p5

    instance-of p1, p1, Ljava/lang/Long;

    if-eqz p1, :cond_d

    .line 23
    aget-object p1, p4, p7

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    aget-object p3, p4, p5

    check-cast p3, Ljava/lang/Long;

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide p3

    or-long/2addr p1, p3

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, p6, p7

    goto/16 :goto_0

    :cond_3
    const-string p1, "rMoveOperation"

    .line 25
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    array-length p1, p4

    if-ne p1, p2, :cond_5

    .line 26
    aget-object p1, p4, p7

    if-eqz p1, :cond_4

    aget-object p1, p4, p7

    instance-of p1, p1, Ljava/lang/Integer;

    if-eqz p1, :cond_4

    aget-object p1, p4, p5

    if-eqz p1, :cond_4

    aget-object p1, p4, p5

    instance-of p1, p1, Ljava/lang/Integer;

    if-eqz p1, :cond_4

    .line 27
    aget-object p1, p4, p7

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    aget-object p2, p4, p5

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    shr-int/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p6, p7

    goto/16 :goto_0

    .line 28
    :cond_4
    aget-object p1, p4, p7

    if-eqz p1, :cond_d

    aget-object p1, p4, p7

    instance-of p1, p1, Ljava/lang/Long;

    if-eqz p1, :cond_d

    aget-object p1, p4, p5

    if-eqz p1, :cond_d

    aget-object p1, p4, p5

    instance-of p1, p1, Ljava/lang/Long;

    if-eqz p1, :cond_d

    .line 29
    aget-object p1, p4, p7

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    aget-object p3, p4, p5

    check-cast p3, Ljava/lang/Long;

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide p3

    long-to-int p4, p3

    shr-long/2addr p1, p4

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, p6, p7

    goto/16 :goto_0

    :cond_5
    const-string p1, "rrrMoveOperation"

    .line 31
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    array-length p1, p4

    if-ne p1, p2, :cond_7

    .line 32
    aget-object p1, p4, p7

    if-eqz p1, :cond_6

    aget-object p1, p4, p7

    instance-of p1, p1, Ljava/lang/Integer;

    if-eqz p1, :cond_6

    aget-object p1, p4, p5

    if-eqz p1, :cond_6

    aget-object p1, p4, p5

    instance-of p1, p1, Ljava/lang/Integer;

    if-eqz p1, :cond_6

    .line 33
    aget-object p1, p4, p7

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    aget-object p2, p4, p5

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    ushr-int/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p6, p7

    goto/16 :goto_0

    .line 34
    :cond_6
    aget-object p1, p4, p7

    if-eqz p1, :cond_d

    aget-object p1, p4, p7

    instance-of p1, p1, Ljava/lang/Long;

    if-eqz p1, :cond_d

    aget-object p1, p4, p5

    if-eqz p1, :cond_d

    aget-object p1, p4, p5

    instance-of p1, p1, Ljava/lang/Long;

    if-eqz p1, :cond_d

    .line 35
    aget-object p1, p4, p7

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    aget-object p3, p4, p5

    check-cast p3, Ljava/lang/Long;

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide p3

    long-to-int p4, p3

    ushr-long/2addr p1, p4

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, p6, p7

    goto/16 :goto_0

    :cond_7
    const-string p1, "lMoveOperation"

    .line 37
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    array-length p1, p4

    if-ne p1, p2, :cond_9

    .line 38
    aget-object p1, p4, p7

    if-eqz p1, :cond_8

    aget-object p1, p4, p7

    instance-of p1, p1, Ljava/lang/Integer;

    if-eqz p1, :cond_8

    aget-object p1, p4, p5

    if-eqz p1, :cond_8

    aget-object p1, p4, p5

    instance-of p1, p1, Ljava/lang/Integer;

    if-eqz p1, :cond_8

    .line 39
    aget-object p1, p4, p7

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    aget-object p2, p4, p5

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    shl-int/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p6, p7

    goto/16 :goto_0

    .line 40
    :cond_8
    aget-object p1, p4, p7

    if-eqz p1, :cond_d

    aget-object p1, p4, p7

    instance-of p1, p1, Ljava/lang/Long;

    if-eqz p1, :cond_d

    aget-object p1, p4, p5

    if-eqz p1, :cond_d

    aget-object p1, p4, p5

    instance-of p1, p1, Ljava/lang/Long;

    if-eqz p1, :cond_d

    .line 41
    aget-object p1, p4, p7

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    aget-object p3, p4, p5

    check-cast p3, Ljava/lang/Long;

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide p3

    long-to-int p4, p3

    shl-long/2addr p1, p4

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, p6, p7

    goto/16 :goto_0

    :cond_9
    const-string/jumbo p1, "xOperation"

    .line 43
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    array-length p1, p4

    if-ne p1, p5, :cond_b

    .line 44
    aget-object p1, p4, p7

    if-eqz p1, :cond_a

    aget-object p1, p4, p7

    instance-of p1, p1, Ljava/lang/Integer;

    if-eqz p1, :cond_a

    .line 45
    aget-object p1, p4, p7

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    not-int p1, p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p6, p7

    goto/16 :goto_0

    .line 46
    :cond_a
    aget-object p1, p4, p7

    if-eqz p1, :cond_d

    aget-object p1, p4, p7

    instance-of p1, p1, Ljava/lang/Long;

    if-eqz p1, :cond_d

    .line 47
    aget-object p1, p4, p7

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    not-long p1, p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, p6, p7

    goto :goto_0

    :cond_b
    const-string/jumbo p1, "xorOperation"

    .line 49
    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_e

    array-length p1, p4

    if-ne p1, p2, :cond_e

    .line 50
    aget-object p1, p4, p7

    if-eqz p1, :cond_c

    aget-object p1, p4, p7

    instance-of p1, p1, Ljava/lang/Integer;

    if-eqz p1, :cond_c

    aget-object p1, p4, p5

    if-eqz p1, :cond_c

    aget-object p1, p4, p5

    instance-of p1, p1, Ljava/lang/Integer;

    if-eqz p1, :cond_c

    .line 51
    aget-object p1, p4, p7

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    aget-object p2, p4, p5

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    xor-int/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p6, p7

    goto :goto_0

    .line 52
    :cond_c
    aget-object p1, p4, p7

    if-eqz p1, :cond_d

    aget-object p1, p4, p7

    instance-of p1, p1, Ljava/lang/Long;

    if-eqz p1, :cond_d

    aget-object p1, p4, p5

    if-eqz p1, :cond_d

    aget-object p1, p4, p5

    instance-of p1, p1, Ljava/lang/Long;

    if-eqz p1, :cond_d

    .line 53
    aget-object p1, p4, p7

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    aget-object p3, p4, p5

    check-cast p3, Ljava/lang/Long;

    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    move-result-wide p3

    xor-long/2addr p1, p3

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    aput-object p1, p6, p7

    :cond_d
    :goto_0
    return p5

    :cond_e
    return p7
.end method

.method public bridge synthetic a(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;[Z[Ljava/lang/Object;[Ljava/lang/Throwable;)Z
    .locals 0

    .line 9
    check-cast p1, Lcom/mob/commons/cc/i;

    invoke-virtual/range {p0 .. p7}, Lcom/mob/commons/cc/i;->a(Lcom/mob/commons/cc/i;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;[Z[Ljava/lang/Object;[Ljava/lang/Throwable;)Z

    move-result p1

    return p1
.end method
