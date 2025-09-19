.class Lcom/mob/tools/a/j$60;
.super Lcom/mob/tools/a/j$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/tools/a/j;->J()I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mob/tools/a/j$a<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/tools/a/j;


# direct methods
.method constructor <init>(Lcom/mob/tools/a/j;Ljava/lang/Integer;J)V
    .locals 0

    .line 466
    iput-object p1, p0, Lcom/mob/tools/a/j$60;->a:Lcom/mob/tools/a/j;

    invoke-direct {p0, p2, p3, p4}, Lcom/mob/tools/a/j$a;-><init>(Ljava/lang/Object;J)V

    return-void
.end method


# virtual methods
.method protected a()Ljava/lang/Integer;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 469
    iget-object v0, p0, Lcom/mob/tools/a/j$60;->a:Lcom/mob/tools/a/j;

    invoke-static {v0}, Lcom/mob/tools/a/j;->a(Lcom/mob/tools/a/j;)Lcom/mob/tools/a/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/a/b;->P()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method protected synthetic b()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 466
    invoke-virtual {p0}, Lcom/mob/tools/a/j$60;->a()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method
