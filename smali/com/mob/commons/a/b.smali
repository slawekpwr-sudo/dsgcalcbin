.class public Lcom/mob/commons/a/b;
.super Lcom/mob/commons/a/c;


# direct methods
.method public constructor <init>()V
    .locals 8

    const-string v0, "0026fefh"

    .line 15
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v0, "005Ufefhee;dj"

    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide/16 v3, 0x0

    const-wide/32 v6, 0x15180

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/mob/commons/a/c;-><init>(Ljava/lang/String;JLjava/lang/String;J)V

    .line 16
    invoke-virtual {p0}, Lcom/mob/commons/a/b;->c()V

    return-void
.end method

.method private m()V
    .locals 2

    .line 33
    invoke-static {}, Lcom/mob/MobSDK;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mob/tools/utils/DH;->requester(Landroid/content/Context;)Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    .line 34
    invoke-virtual {v0}, Lcom/mob/tools/utils/DH$RequestBuilder;->getCarrier()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    .line 35
    invoke-virtual {v0}, Lcom/mob/tools/utils/DH$RequestBuilder;->getCarrierName()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    .line 36
    invoke-virtual {v0}, Lcom/mob/tools/utils/DH$RequestBuilder;->getCellLac()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/utils/DH$RequestBuilder;->getCellId()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/utils/DH$RequestBuilder;->getPsc()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    .line 37
    invoke-virtual {v0}, Lcom/mob/tools/utils/DH$RequestBuilder;->getCdmaBid()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/utils/DH$RequestBuilder;->getCdmaSid()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/utils/DH$RequestBuilder;->getCdmaNid()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/utils/DH$RequestBuilder;->getCdmaLat()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/utils/DH$RequestBuilder;->getCdmaLon()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    .line 38
    invoke-virtual {v0}, Lcom/mob/tools/utils/DH$RequestBuilder;->getNeighboringCellInfo()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    new-instance v1, Lcom/mob/commons/a/b$1;

    invoke-direct {v1, p0}, Lcom/mob/commons/a/b$1;-><init>(Lcom/mob/commons/a/b;)V

    .line 39
    invoke-virtual {v0, v1}, Lcom/mob/tools/utils/DH$RequestBuilder;->request(Lcom/mob/tools/utils/DH$DHResponder;)V

    return-void
.end method


# virtual methods
.method protected a()V
    .locals 2

    .line 21
    :try_start_0
    invoke-direct {p0}, Lcom/mob/commons/a/b;->m()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 23
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mob/tools/log/NLog;->w(Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method protected b()V
    .locals 2

    .line 28
    invoke-virtual {p0}, Lcom/mob/commons/a/b;->k()J

    move-result-wide v0

    .line 29
    invoke-virtual {p0, v0, v1}, Lcom/mob/commons/a/b;->a(J)V

    return-void
.end method
