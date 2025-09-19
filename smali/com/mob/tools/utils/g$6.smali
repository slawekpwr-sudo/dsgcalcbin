.class Lcom/mob/tools/utils/g$6;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mob/tools/utils/DH$DHResponder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/tools/utils/g;->f(Landroid/content/Context;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic c:Lcom/mob/tools/utils/g;


# direct methods
.method constructor <init>(Lcom/mob/tools/utils/g;Landroid/content/Context;Ljava/util/concurrent/atomic/AtomicInteger;)V
    .locals 0

    .line 254
    iput-object p1, p0, Lcom/mob/tools/utils/g$6;->c:Lcom/mob/tools/utils/g;

    iput-object p2, p0, Lcom/mob/tools/utils/g$6;->a:Landroid/content/Context;

    iput-object p3, p0, Lcom/mob/tools/utils/g$6;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResponse(Lcom/mob/tools/utils/DH$DHResponse;)V
    .locals 1

    .line 257
    iget-object p1, p0, Lcom/mob/tools/utils/g$6;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/mob/tools/utils/DeviceHelper;->getInstance(Landroid/content/Context;)Lcom/mob/tools/utils/DeviceHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mob/tools/utils/DeviceHelper;->getIMEI()Ljava/lang/String;

    move-result-object p1

    .line 258
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "*"

    .line 259
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/mob/tools/utils/g$6;->c:Lcom/mob/tools/utils/g;

    invoke-static {v0, p1}, Lcom/mob/tools/utils/g;->a(Lcom/mob/tools/utils/g;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-ne v0, p1, :cond_1

    .line 260
    :cond_0
    iget-object p1, p0, Lcom/mob/tools/utils/g$6;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    :cond_1
    return-void
.end method
