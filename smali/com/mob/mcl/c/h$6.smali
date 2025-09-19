.class Lcom/mob/mcl/c/h$6;
.super Lcom/mob/tools/utils/b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/mcl/c/h;->a(ILcom/mob/tools/utils/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mob/tools/utils/b<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/mob/tools/utils/b;

.field final synthetic c:Lcom/mob/mcl/c/h;


# direct methods
.method constructor <init>(Lcom/mob/mcl/c/h;ILcom/mob/tools/utils/b;)V
    .locals 0

    .line 535
    iput-object p1, p0, Lcom/mob/mcl/c/h$6;->c:Lcom/mob/mcl/c/h;

    iput p2, p0, Lcom/mob/mcl/c/h$6;->a:I

    iput-object p3, p0, Lcom/mob/mcl/c/h$6;->b:Lcom/mob/tools/utils/b;

    invoke-direct {p0}, Lcom/mob/tools/utils/b;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Ljava/lang/Object;)V
    .locals 0

    .line 535
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mob/mcl/c/h$6;->a(Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 6

    .line 538
    iget-object v0, p0, Lcom/mob/mcl/c/h$6;->c:Lcom/mob/mcl/c/h;

    iget-boolean v1, v0, Lcom/mob/mcl/c/h;->l:Z

    iget-object v2, p0, Lcom/mob/mcl/c/h$6;->c:Lcom/mob/mcl/c/h;

    iget-object v2, v2, Lcom/mob/mcl/c/h;->d:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget v5, p0, Lcom/mob/mcl/c/h$6;->a:I

    move-object v4, p1

    invoke-static/range {v0 .. v5}, Lcom/mob/mcl/c/h;->a(Lcom/mob/mcl/c/h;ZLjava/lang/String;ILjava/lang/String;I)Z

    move-result p1

    .line 539
    iget-object v0, p0, Lcom/mob/mcl/c/h$6;->b:Lcom/mob/tools/utils/b;

    if-eqz v0, :cond_0

    .line 540
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/mob/tools/utils/b;->a(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
