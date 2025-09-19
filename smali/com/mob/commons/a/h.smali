.class public Lcom/mob/commons/a/h;
.super Lcom/mob/commons/a/c;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mob/commons/a/h$a;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 8

    const-string v0, "002Jdc f"

    .line 24
    invoke-static {v0}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v0, "006,dcAfDddPcig"

    invoke-static {v0}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide/16 v3, 0x0

    const-wide/16 v6, 0x3c

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/mob/commons/a/c;-><init>(Ljava/lang/String;JLjava/lang/String;J)V

    .line 25
    invoke-virtual {p0}, Lcom/mob/commons/a/h;->c()V

    return-void
.end method

.method private m()V
    .locals 3

    .line 46
    invoke-static {}, Lcom/mob/MobSDK;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mob/tools/utils/DH;->requester(Landroid/content/Context;)Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v1, v2}, Lcom/mob/tools/utils/DH$RequestBuilder;->getLocation(IIZ)Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    .line 47
    invoke-virtual {v0}, Lcom/mob/tools/utils/DH$RequestBuilder;->getBssid()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/utils/DH$RequestBuilder;->getSSID()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    new-instance v1, Lcom/mob/commons/a/h$1;

    invoke-direct {v1, p0}, Lcom/mob/commons/a/h$1;-><init>(Lcom/mob/commons/a/h;)V

    .line 48
    invoke-virtual {v0, v1}, Lcom/mob/tools/utils/DH$RequestBuilder;->request(Lcom/mob/tools/utils/DH$DHResponder;)V

    return-void
.end method


# virtual methods
.method protected a()V
    .locals 3

    .line 29
    iget-object v0, p0, Lcom/mob/commons/a/h;->a:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 31
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "[cl] paramObj not null"

    invoke-virtual {v0, v2, v1}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Object;[Ljava/lang/Object;)I

    .line 32
    iget-object v0, p0, Lcom/mob/commons/a/h;->a:Ljava/lang/Object;

    check-cast v0, Landroid/location/Location;

    .line 33
    invoke-virtual {p0, v0}, Lcom/mob/commons/a/h;->a(Landroid/location/Location;)Ljava/util/HashMap;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 34
    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x4

    .line 35
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "pt"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "O_LCMT"

    .line 36
    invoke-virtual {p0, v1, v0}, Lcom/mob/commons/a/h;->a(Ljava/lang/String;Ljava/util/HashMap;)V

    goto :goto_0

    .line 39
    :cond_0
    invoke-direct {p0}, Lcom/mob/commons/a/h;->m()V

    .line 40
    invoke-static {}, Lcom/mob/commons/a/h$a;->a()Lcom/mob/commons/a/h$a;

    :cond_1
    :goto_0
    return-void
.end method
