.class Lcom/mob/tools/a/j$47;
.super Lcom/mob/tools/a/j$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/tools/a/j;->x()Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mob/tools/a/j$a<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/tools/a/j;


# direct methods
.method constructor <init>(Lcom/mob/tools/a/j;Ljava/lang/String;)V
    .locals 0

    .line 346
    iput-object p1, p0, Lcom/mob/tools/a/j$47;->a:Lcom/mob/tools/a/j;

    invoke-direct {p0, p2}, Lcom/mob/tools/a/j$a;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected a()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 349
    iget-object v0, p0, Lcom/mob/tools/a/j$47;->a:Lcom/mob/tools/a/j;

    invoke-static {v0}, Lcom/mob/tools/a/j;->b(Lcom/mob/tools/a/j;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mob/commons/b/c;->c(Landroid/content/Context;)Ljava/lang/String;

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

    .line 346
    invoke-virtual {p0}, Lcom/mob/tools/a/j$47;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
