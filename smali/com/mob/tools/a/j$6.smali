.class Lcom/mob/tools/a/j$6;
.super Lcom/mob/tools/a/j$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/tools/a/j;->a(ZILjava/lang/String;I)Landroid/content/pm/PackageInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mob/tools/a/j$a<",
        "Landroid/content/pm/PackageInfo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:I

.field final synthetic c:Lcom/mob/tools/a/j;


# direct methods
.method constructor <init>(Lcom/mob/tools/a/j;Landroid/content/pm/PackageInfo;JLjava/lang/String;I)V
    .locals 0

    .line 1193
    iput-object p1, p0, Lcom/mob/tools/a/j$6;->c:Lcom/mob/tools/a/j;

    iput-object p5, p0, Lcom/mob/tools/a/j$6;->a:Ljava/lang/String;

    iput p6, p0, Lcom/mob/tools/a/j$6;->b:I

    invoke-direct {p0, p2, p3, p4}, Lcom/mob/tools/a/j$a;-><init>(Ljava/lang/Object;J)V

    return-void
.end method


# virtual methods
.method protected a()Landroid/content/pm/PackageInfo;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1196
    iget-object v0, p0, Lcom/mob/tools/a/j$6;->c:Lcom/mob/tools/a/j;

    invoke-static {v0}, Lcom/mob/tools/a/j;->b(Lcom/mob/tools/a/j;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mob/tools/a/m;->a(Landroid/content/Context;)Lcom/mob/tools/a/m;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/a/m;->a()Lcom/mob/tools/a/l;

    move-result-object v0

    iget-object v1, p0, Lcom/mob/tools/a/j$6;->a:Ljava/lang/String;

    iget v2, p0, Lcom/mob/tools/a/j$6;->b:I

    invoke-interface {v0, v1, v2}, Lcom/mob/tools/a/l;->a(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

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

    .line 1193
    invoke-virtual {p0}, Lcom/mob/tools/a/j$6;->a()Landroid/content/pm/PackageInfo;

    move-result-object v0

    return-object v0
.end method
