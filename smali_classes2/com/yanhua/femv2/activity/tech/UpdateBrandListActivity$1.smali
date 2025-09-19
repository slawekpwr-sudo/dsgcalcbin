.class Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity$1;
.super Ljava/lang/Object;
.source "UpdateBrandListActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;)V
    .locals 0

    .line 77
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 3

    .line 80
    check-cast p1, Lorg/json/JSONArray;

    if-eqz p1, :cond_2

    .line 82
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->allBrands:Ljava/util/List;

    if-nez v0, :cond_0

    .line 83
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;

    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, v0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->allBrands:Ljava/util/List;

    :cond_0
    const/4 v0, 0x0

    .line 84
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 86
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->allBrands:Ljava/util/List;

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    invoke-static {v2}, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->obtain(Lorg/json/JSONObject;)Lcom/yanhua/femv2/model/tech/TechInfo$Brand;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 88
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 91
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->mBrandAdapter:Lcom/yanhua/femv2/presenter/BrandAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->allBrands:Ljava/util/List;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;->selectedBrands:Ljava/util/List;

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/presenter/BrandAdapter;->setData(Ljava/util/List;Ljava/util/List;)V

    :cond_2
    return-void
.end method
