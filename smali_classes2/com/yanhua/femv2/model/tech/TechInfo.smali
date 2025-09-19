.class public Lcom/yanhua/femv2/model/tech/TechInfo;
.super Lcom/yanhua/femv2/model/tech/BasicInfo;
.source "TechInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/model/tech/TechInfo$Service;,
        Lcom/yanhua/femv2/model/tech/TechInfo$Brand;
    }
.end annotation


# instance fields
.field private brands:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Brand;",
            ">;"
        }
    .end annotation
.end field

.field private description:Ljava/lang/String;

.field private endTime:Ljava/lang/String;

.field private relation:I

.field private services:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Service;",
            ">;"
        }
    .end annotation
.end field

.field private startTime:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/model/tech/BasicInfo;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    .line 28
    iput p1, p0, Lcom/yanhua/femv2/model/tech/TechInfo;->relation:I

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    .line 80
    invoke-direct/range {v0 .. v8}, Lcom/yanhua/femv2/model/tech/TechInfo;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Brand;",
            ">;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Service;",
            ">;)V"
        }
    .end annotation

    .line 88
    invoke-direct {p0, p1, p2, p3}, Lcom/yanhua/femv2/model/tech/BasicInfo;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    const/4 p1, -0x1

    .line 28
    iput p1, p0, Lcom/yanhua/femv2/model/tech/TechInfo;->relation:I

    .line 89
    iput-object p4, p0, Lcom/yanhua/femv2/model/tech/TechInfo;->description:Ljava/lang/String;

    .line 90
    iput-object p5, p0, Lcom/yanhua/femv2/model/tech/TechInfo;->startTime:Ljava/lang/String;

    .line 91
    iput-object p6, p0, Lcom/yanhua/femv2/model/tech/TechInfo;->endTime:Ljava/lang/String;

    .line 92
    iput-object p7, p0, Lcom/yanhua/femv2/model/tech/TechInfo;->brands:Ljava/util/List;

    .line 93
    iput-object p8, p0, Lcom/yanhua/femv2/model/tech/TechInfo;->services:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Brand;",
            ">;",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Service;",
            ">;)V"
        }
    .end annotation

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move v1, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    move-object v8, p6

    .line 84
    invoke-direct/range {v0 .. v8}, Lcom/yanhua/femv2/model/tech/TechInfo;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method public static obtain(ILorg/json/JSONObject;)Lcom/yanhua/femv2/model/tech/TechInfo;
    .locals 10

    const-string v0, "relation"

    const-string v1, "icon"

    .line 40
    :try_start_0
    new-instance v9, Lcom/yanhua/femv2/model/tech/TechInfo;

    const-string v2, "nickName"

    .line 41
    invoke-static {p1, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 42
    invoke-static {p1, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v2, "description"

    .line 43
    invoke-static {p1, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v2, "serveStartTime"

    .line 44
    invoke-static {p1, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v2, "serveEndTime"

    .line 45
    invoke-static {p1, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object v2, v9

    move v3, p0

    invoke-direct/range {v2 .. v8}, Lcom/yanhua/femv2/model/tech/TechInfo;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 47
    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v0

    iput v0, v9, Lcom/yanhua/femv2/model/tech/TechInfo;->relation:I

    :cond_0
    if-gez p0, :cond_1

    const-string p0, "userId"

    .line 49
    invoke-static {p1, p0}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v9, p0}, Lcom/yanhua/femv2/model/tech/TechInfo;->setUserId(I)V

    :cond_1
    const-string p0, "brandList"

    .line 50
    invoke-static {p1, p0}, Lcom/yanhua/femv2/utils/JsonUtil;->getJSONArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    const-string v0, "serveList"

    .line 51
    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getJSONArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v0, "id"

    const/4 v2, 0x0

    if-eqz p0, :cond_3

    .line 52
    :try_start_1
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_3

    .line 53
    new-instance v3, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v4, 0x0

    .line 54
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_2

    .line 55
    invoke-virtual {p0, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 56
    new-instance v6, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;

    invoke-static {v5, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v7

    const-string v8, "brandName"

    .line 57
    invoke-static {v5, v8}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 58
    invoke-static {v5, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v6, v7, v8, v5}, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 56
    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 60
    :cond_2
    invoke-virtual {v9, v3}, Lcom/yanhua/femv2/model/tech/TechInfo;->setBrands(Ljava/util/List;)V

    :cond_3
    if-eqz p1, :cond_5

    .line 62
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p0

    if-lez p0, :cond_5

    .line 63
    new-instance p0, Ljava/util/ArrayList;

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    invoke-direct {p0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 64
    :goto_1
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v2, v1, :cond_4

    .line 65
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 66
    new-instance v3, Lcom/yanhua/femv2/model/tech/TechInfo$Service;

    invoke-static {v1, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v4

    const-string v5, "serveName"

    .line 67
    invoke-static {v1, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v4, v1}, Lcom/yanhua/femv2/model/tech/TechInfo$Service;-><init>(ILjava/lang/String;)V

    .line 66
    invoke-interface {p0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 69
    :cond_4
    invoke-virtual {v9, p0}, Lcom/yanhua/femv2/model/tech/TechInfo;->setServices(Ljava/util/List;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    :cond_5
    return-object v9

    :catch_0
    move-exception p0

    .line 73
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public getBrands()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Brand;",
            ">;"
        }
    .end annotation

    .line 121
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/TechInfo;->brands:Ljava/util/List;

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/TechInfo;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getEndTime()Ljava/lang/String;
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/TechInfo;->endTime:Ljava/lang/String;

    return-object v0
.end method

.method public getRelation()I
    .locals 1

    .line 137
    iget v0, p0, Lcom/yanhua/femv2/model/tech/TechInfo;->relation:I

    return v0
.end method

.method public getServices()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Service;",
            ">;"
        }
    .end annotation

    .line 129
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/TechInfo;->services:Ljava/util/List;

    return-object v0
.end method

.method public getStartTime()Ljava/lang/String;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/yanhua/femv2/model/tech/TechInfo;->startTime:Ljava/lang/String;

    return-object v0
.end method

.method public setBrands(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Brand;",
            ">;)V"
        }
    .end annotation

    .line 125
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/TechInfo;->brands:Ljava/util/List;

    return-void
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/TechInfo;->description:Ljava/lang/String;

    return-void
.end method

.method public setEndTime(Ljava/lang/String;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/TechInfo;->endTime:Ljava/lang/String;

    return-void
.end method

.method public setRelation(I)V
    .locals 0

    .line 141
    iput p1, p0, Lcom/yanhua/femv2/model/tech/TechInfo;->relation:I

    return-void
.end method

.method public setServices(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Service;",
            ">;)V"
        }
    .end annotation

    .line 133
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/TechInfo;->services:Ljava/util/List;

    return-void
.end method

.method public setStartTime(Ljava/lang/String;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/yanhua/femv2/model/tech/TechInfo;->startTime:Ljava/lang/String;

    return-void
.end method
