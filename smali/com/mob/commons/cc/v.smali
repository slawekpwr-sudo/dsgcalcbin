.class public Lcom/mob/commons/cc/v;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mob/commons/cc/v$b;,
        Lcom/mob/commons/cc/v$a;,
        Lcom/mob/commons/cc/v$d;,
        Lcom/mob/commons/cc/v$c;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()I
    .locals 1

    const/16 v0, 0x46

    return v0
.end method

.method private static a([Ljava/lang/Object;)Lcom/mob/commons/cc/v$c;
    .locals 3

    .line 38
    array-length v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 42
    :cond_0
    new-instance v0, Lcom/mob/commons/cc/v$c;

    const/4 v2, 0x0

    aget-object v2, p0, v2

    invoke-direct {v0, v2, v1}, Lcom/mob/commons/cc/v$c;-><init>(Ljava/lang/Object;Lcom/mob/commons/cc/v$1;)V

    const/4 v1, 0x1

    .line 43
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 44
    aget-object v2, p0, v1

    invoke-virtual {v0, v2}, Lcom/mob/commons/cc/v$c;->a(Ljava/lang/Object;)Lcom/mob/commons/cc/v$c;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public static varargs a([Ljava/lang/String;)Lcom/mob/commons/cc/v$c;
    .locals 0

    .line 30
    invoke-static {p0}, Lcom/mob/commons/cc/v;->a([Ljava/lang/Object;)Lcom/mob/commons/cc/v$c;

    move-result-object p0

    return-object p0
.end method

.method public static varargs a([[B)Lcom/mob/commons/cc/v$c;
    .locals 0

    .line 34
    invoke-static {p0}, Lcom/mob/commons/cc/v;->a([Ljava/lang/Object;)Lcom/mob/commons/cc/v$c;

    move-result-object p0

    return-object p0
.end method
