.class Lcom/mob/commons/g$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mob/tools/utils/DH$DHResponder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/commons/g;->a(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/commons/g;


# direct methods
.method constructor <init>(Lcom/mob/commons/g;)V
    .locals 0

    .line 175
    iput-object p1, p0, Lcom/mob/commons/g$3;->a:Lcom/mob/commons/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResponse(Lcom/mob/tools/utils/DH$DHResponse;)V
    .locals 3

    .line 179
    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->checkNetworkAvailable()Z

    move-result p1

    if-nez p1, :cond_0

    const-wide/16 v0, 0x78

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0xa

    .line 182
    :goto_0
    invoke-static {}, Lcom/mob/commons/a/o;->a()Lcom/mob/commons/a/o;

    move-result-object p1

    iget-object v2, p0, Lcom/mob/commons/g$3;->a:Lcom/mob/commons/g;

    invoke-static {v2}, Lcom/mob/commons/g;->b(Lcom/mob/commons/g;)Ljava/lang/Runnable;

    move-result-object v2

    invoke-virtual {p1, v0, v1, v2}, Lcom/mob/commons/a/o;->b(JLjava/lang/Runnable;)Z

    return-void
.end method
