.class public Lcom/mob/commons/cc/v$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mob/commons/cc/v;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field private a:Lcom/mob/commons/cc/v$d;


# direct methods
.method private constructor <init>(Ljava/lang/Object;)V
    .locals 2

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Lcom/mob/commons/cc/v$d;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/mob/commons/cc/v$d;-><init>(Ljava/lang/Object;Lcom/mob/commons/cc/v$1;)V

    iput-object v0, p0, Lcom/mob/commons/cc/v$c;->a:Lcom/mob/commons/cc/v$d;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/Object;Lcom/mob/commons/cc/v$1;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/mob/commons/cc/v$c;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)Lcom/mob/commons/cc/v$c;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/mob/commons/cc/v$c;->a:Lcom/mob/commons/cc/v$d;

    invoke-static {v0, p1}, Lcom/mob/commons/cc/v$d;->a(Lcom/mob/commons/cc/v$d;Ljava/lang/Object;)V

    return-object p0
.end method

.method public a(Ljava/lang/String;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "*>;)",
            "Lcom/mob/commons/cc/v$d;"
        }
    .end annotation

    .line 66
    iget-object v0, p0, Lcom/mob/commons/cc/v$c;->a:Lcom/mob/commons/cc/v$d;

    invoke-virtual {v0, p1, p2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/String;Ljava/lang/Class;)Lcom/mob/commons/cc/v$d;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/String;Ljava/lang/Object;)Lcom/mob/commons/cc/v$d;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/mob/commons/cc/v$c;->a:Lcom/mob/commons/cc/v$d;

    invoke-virtual {v0, p1, p2}, Lcom/mob/commons/cc/v$d;->a(Ljava/lang/String;Ljava/lang/Object;)Lcom/mob/commons/cc/v$d;

    move-result-object p1

    return-object p1
.end method

.method public a()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 91
    iget-object v0, p0, Lcom/mob/commons/cc/v$c;->a:Lcom/mob/commons/cc/v$d;

    invoke-virtual {v0}, Lcom/mob/commons/cc/v$d;->a()V

    return-void
.end method
