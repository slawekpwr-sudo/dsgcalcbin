.class Lcom/mob/commons/a/g$1;
.super Lcom/mob/tools/utils/b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/commons/a/g;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mob/tools/utils/b<",
        "Ljava/util/ArrayList<",
        "Ljava/util/HashMap<",
        "Ljava/lang/String;",
        "Ljava/lang/Object;",
        ">;>;>;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/commons/a/g;


# direct methods
.method constructor <init>(Lcom/mob/commons/a/g;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/mob/commons/a/g$1;->a:Lcom/mob/commons/a/g;

    invoke-direct {p0}, Lcom/mob/tools/utils/b;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Ljava/lang/Object;)V
    .locals 0

    .line 33
    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Lcom/mob/commons/a/g$1;->a(Ljava/util/ArrayList;)V

    return-void
.end method

.method public a(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;)V"
        }
    .end annotation

    .line 36
    iget-object v0, p0, Lcom/mob/commons/a/g$1;->a:Lcom/mob/commons/a/g;

    invoke-static {v0, p1}, Lcom/mob/commons/a/g;->a(Lcom/mob/commons/a/g;Ljava/util/ArrayList;)V

    return-void
.end method
