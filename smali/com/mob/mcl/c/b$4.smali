.class Lcom/mob/mcl/c/b$4;
.super Lcom/mob/tools/utils/b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/mcl/c/b;->a(Lcom/mob/tools/utils/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mob/tools/utils/b<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/tools/utils/b;

.field final synthetic b:Lcom/mob/mcl/c/b;


# direct methods
.method constructor <init>(Lcom/mob/mcl/c/b;Lcom/mob/tools/utils/b;)V
    .locals 0

    .line 196
    iput-object p1, p0, Lcom/mob/mcl/c/b$4;->b:Lcom/mob/mcl/c/b;

    iput-object p2, p0, Lcom/mob/mcl/c/b$4;->a:Lcom/mob/tools/utils/b;

    invoke-direct {p0}, Lcom/mob/tools/utils/b;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Boolean;)V
    .locals 1

    .line 199
    iget-object p1, p0, Lcom/mob/mcl/c/b$4;->a:Lcom/mob/tools/utils/b;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 200
    invoke-virtual {p1, v0}, Lcom/mob/tools/utils/b;->a(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .locals 0

    .line 196
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/mob/mcl/c/b$4;->a(Ljava/lang/Boolean;)V

    return-void
.end method
