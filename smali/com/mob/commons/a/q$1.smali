.class Lcom/mob/commons/a/q$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mob/tools/utils/h$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/commons/a/q;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/commons/a/q;


# direct methods
.method constructor <init>(Lcom/mob/commons/a/q;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lcom/mob/commons/a/q$1;->a:Lcom/mob/commons/a/q;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/mob/commons/a/q$1;->a:Lcom/mob/commons/a/q;

    invoke-virtual {v0}, Lcom/mob/commons/a/q;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 31
    iget-object v0, p0, Lcom/mob/commons/a/q$1;->a:Lcom/mob/commons/a/q;

    invoke-static {v0}, Lcom/mob/commons/a/q;->a(Lcom/mob/commons/a/q;)V

    :cond_0
    return-void
.end method
