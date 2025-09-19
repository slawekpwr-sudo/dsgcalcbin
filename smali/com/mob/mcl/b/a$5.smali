.class final Lcom/mob/mcl/b/a$5;
.super Lcom/mob/tools/utils/b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/mcl/b/a;->a(ILcom/mob/tools/utils/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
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


# direct methods
.method constructor <init>(Lcom/mob/tools/utils/b;)V
    .locals 0

    .line 157
    iput-object p1, p0, Lcom/mob/mcl/b/a$5;->a:Lcom/mob/tools/utils/b;

    invoke-direct {p0}, Lcom/mob/tools/utils/b;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Boolean;)V
    .locals 1

    .line 160
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 161
    invoke-static {}, Lcom/mob/mcl/c/b;->a()Lcom/mob/mcl/c/b;

    .line 162
    invoke-static {}, Lcom/mob/mcl/c/h;->b()Lcom/mob/mcl/c/h;

    move-result-object p1

    iget-boolean p1, p1, Lcom/mob/mcl/c/h;->h:Z

    if-nez p1, :cond_0

    .line 163
    new-instance p1, Lcom/mob/mcl/b/a$5$1;

    invoke-direct {p1, p0}, Lcom/mob/mcl/b/a$5$1;-><init>(Lcom/mob/mcl/b/a$5;)V

    invoke-static {p1}, Lcom/mob/mcl/b/a;->a(Lcom/mob/tools/utils/b;)V

    goto :goto_0

    .line 173
    :cond_0
    invoke-static {}, Lcom/mob/mcl/b/a;->c()Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 174
    iget-object p1, p0, Lcom/mob/mcl/b/a$5;->a:Lcom/mob/tools/utils/b;

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    .line 175
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mob/tools/utils/b;->a(Ljava/lang/Object;)V

    goto :goto_0

    .line 179
    :cond_1
    invoke-static {}, Lcom/mob/mcl/d/b;->a()Lcom/mob/mcl/d/b;

    move-result-object p1

    const-string v0, "tp reg failed"

    invoke-virtual {p1, v0}, Lcom/mob/mcl/d/b;->a(Ljava/lang/String;)V

    .line 181
    new-instance p1, Lcom/mob/mcl/b/a$5$2;

    invoke-direct {p1, p0}, Lcom/mob/mcl/b/a$5$2;-><init>(Lcom/mob/mcl/b/a$5;)V

    invoke-static {p1}, Lcom/mob/mcl/b/a;->a(Lcom/mob/tools/utils/b;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .locals 0

    .line 157
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/mob/mcl/b/a$5;->a(Ljava/lang/Boolean;)V

    return-void
.end method
