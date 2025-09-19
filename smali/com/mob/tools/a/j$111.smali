.class Lcom/mob/tools/a/j$111;
.super Lcom/mob/tools/a/j$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/tools/a/j;->i(Z)Ljava/lang/String;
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
.field final synthetic a:Z

.field final synthetic b:Lcom/mob/tools/a/j;


# direct methods
.method constructor <init>(Lcom/mob/tools/a/j;Ljava/lang/String;Z)V
    .locals 0

    .line 963
    iput-object p1, p0, Lcom/mob/tools/a/j$111;->b:Lcom/mob/tools/a/j;

    iput-boolean p3, p0, Lcom/mob/tools/a/j$111;->a:Z

    invoke-direct {p0, p2}, Lcom/mob/tools/a/j$a;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected a()Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 966
    iget-object v0, p0, Lcom/mob/tools/a/j$111;->b:Lcom/mob/tools/a/j;

    invoke-static {v0}, Lcom/mob/tools/a/j;->a(Lcom/mob/tools/a/j;)Lcom/mob/tools/a/b;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mob/tools/a/j$111;->a:Z

    invoke-virtual {v0, v1}, Lcom/mob/tools/a/b;->a(Z)Ljava/lang/String;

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

    .line 963
    invoke-virtual {p0}, Lcom/mob/tools/a/j$111;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
