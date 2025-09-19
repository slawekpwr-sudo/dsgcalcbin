.class public Lcom/mob/commons/a/q;
.super Lcom/mob/commons/a/c;


# direct methods
.method public constructor <init>()V
    .locals 8

    const-string v0, "0020ddbg"

    .line 22
    invoke-static {v0}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v0, "0051ddbgccJbh"

    invoke-static {v0}, Lcom/mob/commons/k;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide/16 v3, 0x0

    const-wide/16 v6, 0xe10

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/mob/commons/a/c;-><init>(Ljava/lang/String;JLjava/lang/String;J)V

    return-void
.end method

.method static synthetic a(Lcom/mob/commons/a/q;)V
    .locals 0

    .line 20
    invoke-direct {p0}, Lcom/mob/commons/a/q;->m()V

    return-void
.end method

.method private m()V
    .locals 2

    .line 38
    invoke-static {}, Lcom/mob/MobSDK;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mob/tools/utils/DH;->requester(Landroid/content/Context;)Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/utils/DH$RequestBuilder;->getSSID()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/utils/DH$RequestBuilder;->getBssid()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/utils/DH$RequestBuilder;->getAvailableWifiListOneKey()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/utils/DH$RequestBuilder;->getCurrentWifiInfo()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    new-instance v1, Lcom/mob/commons/a/q$2;

    invoke-direct {v1, p0}, Lcom/mob/commons/a/q$2;-><init>(Lcom/mob/commons/a/q;)V

    .line 39
    invoke-virtual {v0, v1}, Lcom/mob/tools/utils/DH$RequestBuilder;->request(Lcom/mob/tools/utils/DH$DHResponder;)V

    return-void
.end method


# virtual methods
.method protected a()V
    .locals 3

    .line 26
    invoke-direct {p0}, Lcom/mob/commons/a/q;->m()V

    .line 27
    invoke-static {}, Lcom/mob/tools/utils/h;->a()Lcom/mob/tools/utils/h;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/mob/commons/a/q$1;

    invoke-direct {v2, p0}, Lcom/mob/commons/a/q$1;-><init>(Lcom/mob/commons/a/q;)V

    invoke-virtual {v0, v1, v2}, Lcom/mob/tools/utils/h;->a(Ljava/lang/String;Lcom/mob/tools/utils/h$a;)V

    return-void
.end method
