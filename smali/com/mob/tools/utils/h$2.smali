.class Lcom/mob/tools/utils/h$2;
.super Lcom/mob/tools/utils/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/tools/utils/h;->a(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/tools/utils/h;


# direct methods
.method constructor <init>(Lcom/mob/tools/utils/h;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/mob/tools/utils/h$2;->a:Lcom/mob/tools/utils/h;

    invoke-direct {p0}, Lcom/mob/tools/utils/e;-><init>()V

    return-void
.end method


# virtual methods
.method protected a()V
    .locals 2

    .line 89
    invoke-static {}, Lcom/mob/MobSDK;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mob/tools/utils/DH;->requester(Landroid/content/Context;)Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/mob/tools/utils/DH$RequestBuilder;->getSSIDForce(Z)Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/mob/tools/utils/DH$RequestBuilder;->getBssidForce(Z)Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    new-instance v1, Lcom/mob/tools/utils/h$2$1;

    invoke-direct {v1, p0}, Lcom/mob/tools/utils/h$2$1;-><init>(Lcom/mob/tools/utils/h$2;)V

    invoke-virtual {v0, v1}, Lcom/mob/tools/utils/DH$RequestBuilder;->request(Lcom/mob/tools/utils/DH$DHResponder;)V

    return-void
.end method
