.class final Lcom/mob/mcl/b/a$2;
.super Lcom/mob/tools/utils/b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/mcl/b/a;->a(Ljava/lang/String;JLcom/mob/tools/utils/b;)V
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

    .line 468
    iput-object p1, p0, Lcom/mob/mcl/b/a$2;->a:Lcom/mob/tools/utils/b;

    invoke-direct {p0}, Lcom/mob/tools/utils/b;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Boolean;)V
    .locals 1

    .line 471
    iget-object v0, p0, Lcom/mob/mcl/b/a$2;->a:Lcom/mob/tools/utils/b;

    if-eqz v0, :cond_0

    .line 472
    invoke-virtual {v0, p1}, Lcom/mob/tools/utils/b;->a(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
    .locals 0

    .line 468
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/mob/mcl/b/a$2;->a(Ljava/lang/Boolean;)V

    return-void
.end method
