.class Lcom/mob/tools/a/j$129;
.super Lcom/mob/tools/a/j$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/tools/a/j;->aL()Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mob/tools/a/j$a<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/tools/a/j;


# direct methods
.method constructor <init>(Lcom/mob/tools/a/j;Ljava/lang/Object;)V
    .locals 0

    .line 1143
    iput-object p1, p0, Lcom/mob/tools/a/j$129;->a:Lcom/mob/tools/a/j;

    invoke-direct {p0, p2}, Lcom/mob/tools/a/j$a;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected b()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1146
    iget-object v0, p0, Lcom/mob/tools/a/j$129;->a:Lcom/mob/tools/a/j;

    invoke-static {v0}, Lcom/mob/tools/a/j;->a(Lcom/mob/tools/a/j;)Lcom/mob/tools/a/b;

    invoke-static {}, Lcom/mob/tools/a/b;->U()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
