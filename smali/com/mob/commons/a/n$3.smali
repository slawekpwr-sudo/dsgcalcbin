.class Lcom/mob/commons/a/n$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mob/tools/utils/DH$DHResponder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/commons/a/n;->a(Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:[Z

.field final synthetic b:Lcom/mob/commons/a/n;


# direct methods
.method constructor <init>(Lcom/mob/commons/a/n;[Z)V
    .locals 0

    .line 157
    iput-object p1, p0, Lcom/mob/commons/a/n$3;->b:Lcom/mob/commons/a/n;

    iput-object p2, p0, Lcom/mob/commons/a/n$3;->a:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResponse(Lcom/mob/tools/utils/DH$DHResponse;)V
    .locals 3

    .line 160
    iget-object v0, p0, Lcom/mob/commons/a/n$3;->a:[Z

    const/4 v1, 0x0

    new-array v2, v1, [I

    invoke-virtual {p1, v2}, Lcom/mob/tools/utils/DH$DHResponse;->isPackageInstalled([I)Z

    move-result p1

    aput-boolean p1, v0, v1

    return-void
.end method
