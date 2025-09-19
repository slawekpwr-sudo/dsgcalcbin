.class Lcom/yanhua/femv2/device/business/FlowBusiness$12$1;
.super Ljava/lang/Object;
.source "FlowBusiness.java"

# interfaces
.implements Lcom/yanhua/femv2/net/http/IResponseStub;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/device/business/FlowBusiness$12;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$12;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/device/business/FlowBusiness$12;)V
    .locals 0

    .line 2619
    iput-object p1, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$12$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public error(Ljava/lang/String;)V
    .locals 1

    const-string v0, "tipDataFromServer"

    .line 2659
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public success(Ljava/lang/String;)V
    .locals 8

    const-string v0, "name"

    const-string v1, "pid"

    const-string v2, "supid"

    const-string v3, "index"

    const/4 v4, 0x0

    .line 2622
    invoke-static {p1, v4}, Lcom/loopj/android/http/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    .line 2623
    invoke-static {p1, v4}, Lcom/loopj/android/http/Base64;->decode([BI)[B

    move-result-object p1

    .line 2624
    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, p1}, Ljava/lang/String;-><init>([B)V

    const-string p1, "tipDataFromServer"

    .line 2625
    invoke-static {p1, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2627
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v5, "items"

    .line 2628
    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 2629
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-lez v5, :cond_5

    .line 2630
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_5

    .line 2631
    new-instance v5, Lcom/yanhua/femv2/device/mode/TipMode;

    invoke-direct {v5}, Lcom/yanhua/femv2/device/mode/TipMode;-><init>()V

    .line 2632
    invoke-virtual {p1, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 2633
    invoke-virtual {v6, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 2634
    invoke-virtual {v6, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Lcom/yanhua/femv2/device/mode/TipMode;->setIndex(Ljava/lang/String;)V

    .line 2636
    :cond_0
    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 2637
    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Lcom/yanhua/femv2/device/mode/TipMode;->setSupid(Ljava/lang/String;)V

    .line 2639
    :cond_1
    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 2640
    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Lcom/yanhua/femv2/device/mode/TipMode;->setPid(Ljava/lang/String;)V

    .line 2642
    :cond_2
    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 2643
    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/yanhua/femv2/device/mode/TipMode;->setName(Ljava/lang/String;)V

    .line 2645
    :cond_3
    iget-object v6, p0, Lcom/yanhua/femv2/device/business/FlowBusiness$12$1;->this$1:Lcom/yanhua/femv2/device/business/FlowBusiness$12;

    iget-object v6, v6, Lcom/yanhua/femv2/device/business/FlowBusiness$12;->this$0:Lcom/yanhua/femv2/device/business/FlowBusiness;

    iget-object v6, v6, Lcom/yanhua/femv2/device/business/FlowBusiness;->mHexPresenter:Lcom/yanhua/femv2/presenter/HexPresenter;

    invoke-virtual {v6}, Lcom/yanhua/femv2/presenter/HexPresenter;->getTipModeMap()Ljava/util/Map;

    move-result-object v6

    if-eqz v6, :cond_4

    .line 2647
    invoke-virtual {v5}, Lcom/yanhua/femv2/device/mode/TipMode;->getSupid()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2653
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_5
    return-void
.end method
