.class Lcom/mob/tools/a/j$4;
.super Lcom/mob/tools/a/j$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/tools/a/j;->a(Landroid/content/Intent;I)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mob/tools/a/j$a<",
        "Ljava/util/List<",
        "Landroid/content/pm/ResolveInfo;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Intent;

.field final synthetic b:I

.field final synthetic c:Lcom/mob/tools/a/j;


# direct methods
.method constructor <init>(Lcom/mob/tools/a/j;Ljava/util/List;Landroid/content/Intent;I)V
    .locals 0

    .line 1172
    iput-object p1, p0, Lcom/mob/tools/a/j$4;->c:Lcom/mob/tools/a/j;

    iput-object p3, p0, Lcom/mob/tools/a/j$4;->a:Landroid/content/Intent;

    iput p4, p0, Lcom/mob/tools/a/j$4;->b:I

    invoke-direct {p0, p2}, Lcom/mob/tools/a/j$a;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected a()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1175
    iget-object v0, p0, Lcom/mob/tools/a/j$4;->c:Lcom/mob/tools/a/j;

    invoke-static {v0}, Lcom/mob/tools/a/j;->b(Lcom/mob/tools/a/j;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mob/tools/a/m;->a(Landroid/content/Context;)Lcom/mob/tools/a/m;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/a/m;->a()Lcom/mob/tools/a/l;

    move-result-object v0

    iget-object v1, p0, Lcom/mob/tools/a/j$4;->a:Landroid/content/Intent;

    iget v2, p0, Lcom/mob/tools/a/j$4;->b:I

    invoke-interface {v0, v1, v2}, Lcom/mob/tools/a/l;->a(Landroid/content/Intent;I)Ljava/util/List;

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

    .line 1172
    invoke-virtual {p0}, Lcom/mob/tools/a/j$4;->a()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
