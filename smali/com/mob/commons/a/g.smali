.class public Lcom/mob/commons/a/g;
.super Lcom/mob/commons/a/c;


# direct methods
.method public constructor <init>()V
    .locals 8

    const-string v0, "004g\'ee3dj"

    .line 25
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v2, "l"

    const-wide/16 v3, 0x0

    const-wide/32 v6, 0x15180

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/mob/commons/a/c;-><init>(Ljava/lang/String;JLjava/lang/String;J)V

    return-void
.end method

.method static synthetic a(Lcom/mob/commons/a/g;Ljava/util/ArrayList;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lcom/mob/commons/a/g;->a(Ljava/util/ArrayList;)V

    return-void
.end method

.method private a(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;)V"
        }
    .end annotation

    .line 49
    :try_start_0
    invoke-virtual {p0}, Lcom/mob/commons/a/g;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    .line 51
    invoke-direct {p0, p1, v0}, Lcom/mob/commons/a/g;->a(Ljava/util/ArrayList;I)V

    const/4 v0, 0x1

    .line 52
    invoke-direct {p0, p1, v0}, Lcom/mob/commons/a/g;->a(Ljava/util/ArrayList;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 55
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mob/tools/log/NLog;->w(Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method

.method private a(Ljava/util/ArrayList;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;I)V"
        }
    .end annotation

    .line 61
    invoke-static {}, Lcom/mob/MobSDK;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mob/tools/utils/DH;->requester(Landroid/content/Context;)Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/utils/DH$RequestBuilder;->getSSID()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mob/tools/utils/DH$RequestBuilder;->getBssid()Lcom/mob/tools/utils/DH$RequestBuilder;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p2, v2, :cond_0

    const/16 v3, 0x1e

    .line 63
    invoke-virtual {v0, v3, v1, v2}, Lcom/mob/tools/utils/DH$RequestBuilder;->getLocation(IIZ)Lcom/mob/tools/utils/DH$RequestBuilder;

    goto :goto_0

    :cond_0
    const/16 v3, 0xf

    .line 66
    invoke-virtual {v0, v1, v3, v2}, Lcom/mob/tools/utils/DH$RequestBuilder;->getLocation(IIZ)Lcom/mob/tools/utils/DH$RequestBuilder;

    .line 68
    :goto_0
    new-instance v1, Lcom/mob/commons/a/g$2;

    invoke-direct {v1, p0, p2, p1}, Lcom/mob/commons/a/g$2;-><init>(Lcom/mob/commons/a/g;ILjava/util/ArrayList;)V

    invoke-virtual {v0, v1}, Lcom/mob/tools/utils/DH$RequestBuilder;->request(Lcom/mob/tools/utils/DH$DHResponder;)V

    return-void
.end method


# virtual methods
.method protected a()V
    .locals 2

    :try_start_0
    const-string v0, "android.permission.CHANGE_WIFI_STATE"

    .line 30
    invoke-static {v0}, Lcom/mob/tools/utils/DH$SyncMtd;->checkPermission(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "android.permission.ACCESS_WIFI_STATE"

    .line 31
    invoke-static {v0}, Lcom/mob/tools/utils/DH$SyncMtd;->checkPermission(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 33
    new-instance v0, Lcom/mob/commons/a/g$1;

    invoke-direct {v0, p0}, Lcom/mob/commons/a/g$1;-><init>(Lcom/mob/commons/a/g;)V

    invoke-static {v0}, Lcom/mob/commons/s;->a(Lcom/mob/tools/utils/b;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 40
    invoke-direct {p0, v0}, Lcom/mob/commons/a/g;->a(Ljava/util/ArrayList;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 43
    invoke-static {}, Lcom/mob/tools/MobLog;->getInstance()Lcom/mob/tools/log/NLog;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mob/tools/log/NLog;->d(Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method
