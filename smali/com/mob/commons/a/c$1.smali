.class Lcom/mob/commons/a/c$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mob/tools/utils/DH$DHResponder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/commons/a/c;->a(Lcom/mob/tools/utils/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/tools/utils/b;

.field final synthetic b:Lcom/mob/commons/a/c;


# direct methods
.method constructor <init>(Lcom/mob/commons/a/c;Lcom/mob/tools/utils/b;)V
    .locals 0

    .line 264
    iput-object p1, p0, Lcom/mob/commons/a/c$1;->b:Lcom/mob/commons/a/c;

    iput-object p2, p0, Lcom/mob/commons/a/c$1;->a:Lcom/mob/tools/utils/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResponse(Lcom/mob/tools/utils/DH$DHResponse;)V
    .locals 3

    .line 267
    iget-object v0, p0, Lcom/mob/commons/a/c$1;->a:Lcom/mob/tools/utils/b;

    iget-object v1, p0, Lcom/mob/commons/a/c$1;->b:Lcom/mob/commons/a/c;

    const/4 v2, 0x0

    new-array v2, v2, [I

    invoke-virtual {p1, v2}, Lcom/mob/tools/utils/DH$DHResponse;->getLocation([I)Landroid/location/Location;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/mob/commons/a/c;->a(Landroid/location/Location;)Ljava/util/HashMap;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/mob/tools/utils/b;->a(Ljava/lang/Object;)V

    return-void
.end method
