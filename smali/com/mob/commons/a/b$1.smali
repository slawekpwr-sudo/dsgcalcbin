.class Lcom/mob/commons/a/b$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mob/tools/utils/DH$DHResponder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/commons/a/b;->m()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/mob/commons/a/b;


# direct methods
.method constructor <init>(Lcom/mob/commons/a/b;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/mob/commons/a/b$1;->a:Lcom/mob/commons/a/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResponse(Lcom/mob/tools/utils/DH$DHResponse;)V
    .locals 9

    const/4 v0, -0x1

    .line 44
    :try_start_0
    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getCarrier()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v1, -0x1

    .line 48
    :goto_0
    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getCellLac()I

    move-result v2

    .line 49
    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getCellId()I

    move-result v3

    .line 50
    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getPsc()I

    move-result v4

    const/4 v5, 0x0

    if-eq v1, v0, :cond_0

    if-eq v2, v0, :cond_0

    if-eq v3, v0, :cond_0

    .line 53
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    const-string v6, "003gdc"

    .line 54
    invoke-static {v6}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v5, v6, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "004cfgg"

    .line 55
    invoke-static {v2}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v5, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eq v4, v0, :cond_0

    const-string v2, "003j$fh8c"

    .line 57
    invoke-static {v2}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v5, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    :cond_0
    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getCdmaBid()I

    move-result v2

    .line 63
    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getCdmaSid()I

    move-result v3

    .line 64
    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getCdmaNid()I

    move-result v4

    .line 65
    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getCdmaLat()I

    move-result v6

    .line 66
    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getCdmaLon()I

    move-result v7

    if-eq v1, v0, :cond_3

    if-eq v2, v0, :cond_3

    if-eq v3, v0, :cond_3

    if-eq v4, v0, :cond_3

    if-nez v5, :cond_1

    .line 69
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    :cond_1
    const-string v8, "003+fedidc"

    .line 71
    invoke-static {v8}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v5, v8, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "003,fhdidc"

    .line 72
    invoke-static {v2}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v5, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "003e didc"

    .line 73
    invoke-static {v2}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v5, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eq v6, v0, :cond_2

    const-string v2, "003gdi"

    .line 75
    invoke-static {v2}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v5, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    if-eq v7, v0, :cond_3

    const-string v0, "003g:edVe"

    .line 78
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v5, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    if-eqz v5, :cond_5

    const-string v0, "007cd^djdjdiHf^dj"

    .line 83
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "009=fhdidfed:jed^dfTf"

    .line 84
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getCarrierName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getNeighboringCellInfo()Ljava/util/ArrayList;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 86
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_4

    const-string v0, "006efd9djfedk"

    .line 87
    invoke-static {v0}, Lcom/mob/commons/p;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    :cond_4
    iget-object p1, p0, Lcom/mob/commons/a/b$1;->a:Lcom/mob/commons/a/b;

    const/4 v0, 0x1

    const-string v1, "BSIOMT"

    invoke-virtual {p1, v1, v5, v0}, Lcom/mob/commons/a/b;->a(Ljava/lang/String;Ljava/util/HashMap;Z)V

    :cond_5
    return-void
.end method
