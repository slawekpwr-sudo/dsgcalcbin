.class Lcom/yanhua/femv2/activity/tech/TechSettingActivity$5;
.super Ljava/lang/Object;
.source "TechSettingActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->preLoadAllList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/TechSettingActivity;)V
    .locals 0

    .line 256
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 6

    .line 259
    check-cast p1, Lorg/json/JSONArray;

    if-eqz p1, :cond_2

    .line 261
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->allBrands:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 262
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 263
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 265
    :try_start_0
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    invoke-static {v2}, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->obtain(Lorg/json/JSONObject;)Lcom/yanhua/femv2/model/tech/TechInfo$Brand;

    move-result-object v2

    if-nez v2, :cond_0

    const/4 v2, -0x1

    .line 267
    aput v2, v0, v1

    goto :goto_1

    .line 270
    :cond_0
    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->getId()I

    move-result v3

    aput v3, v0, v1

    .line 271
    iget-object v3, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->allBrands:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 273
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v3

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->getId()I

    move-result v4

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->getLogo()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v4, v5, v2}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertAdept(ILjava/lang/String;Ljava/lang/String;)J
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 275
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 278
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->synAdepts([I)J

    :cond_2
    return-void
.end method
