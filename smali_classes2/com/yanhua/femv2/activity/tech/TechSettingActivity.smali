.class public Lcom/yanhua/femv2/activity/tech/TechSettingActivity;
.super Landroid/app/Activity;
.source "TechSettingActivity.java"


# static fields
.field public static final ALL_LIST:Ljava/lang/String; = "all_list"

.field private static final BRAND_LIST_REQ_CODE:I = 0x66

.field public static final SELECTED_LIST:Ljava/lang/String; = "selected_list"

.field private static final SERVICE_DESC_REQ_CODE:I = 0x64

.field private static final SERVICE_LIST_REQ_CODE:I = 0x65

.field private static TAG:Ljava/lang/String;


# instance fields
.field allBrands:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Brand;",
            ">;"
        }
    .end annotation
.end field

.field allServices:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Service;",
            ">;"
        }
    .end annotation
.end field

.field info:Lcom/yanhua/femv2/model/tech/TechInfo;

.field mBrandGv:Landroid/widget/GridView;

.field mBrandListAdapter:Lcom/yanhua/femv2/adapter/BrandListAdapter;

.field mBrandView:Landroid/view/View;

.field mContext:Landroid/content/Context;

.field mDescLL:Landroid/widget/LinearLayout;

.field mDescTv:Landroid/widget/TextView;

.field mServerGv:Lcom/yanhua/femv2/ui/CustomeGridView;

.field mServerTimeLL:Landroid/widget/LinearLayout;

.field mServerTimeTv:Landroid/widget/TextView;

.field mServerView:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 51
    const-class v0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 50
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/yanhua/femv2/activity/tech/TechSettingActivity;Ljava/util/List;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->showServices(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$100(Lcom/yanhua/femv2/activity/tech/TechSettingActivity;Ljava/util/List;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->showBrands(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$200(Lcom/yanhua/femv2/activity/tech/TechSettingActivity;Lcom/yanhua/femv2/model/tech/TechInfo;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->updateUI(Lcom/yanhua/femv2/model/tech/TechInfo;)V

    return-void
.end method

.method private getIds(Lorg/json/JSONArray;)[I
    .locals 4

    .line 370
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 371
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 373
    :try_start_0
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    const-string v3, "id_b"

    invoke-static {v2, v3}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 375
    invoke-virtual {v2}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private loadData(Ljava/lang/String;)V
    .locals 10

    .line 289
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getUserInfo(I)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 291
    new-instance v1, Lcom/yanhua/femv2/model/tech/TechInfo;

    const-string v2, "id"

    invoke-static {v0, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v3

    const-string v4, "nick_name"

    .line 292
    invoke-static {v0, v4}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "avatar"

    .line 293
    invoke-static {v0, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v3, v4, v0}, Lcom/yanhua/femv2/model/tech/TechInfo;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    .line 294
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getUserServiceInfo(I)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 296
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    const-string v3, "time_start"

    invoke-static {v0, v3}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/yanhua/femv2/model/tech/TechInfo;->setStartTime(Ljava/lang/String;)V

    .line 297
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    const-string v3, "time_end"

    invoke-static {v0, v3}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/yanhua/femv2/model/tech/TechInfo;->setEndTime(Ljava/lang/String;)V

    .line 298
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    const-string v3, "description"

    invoke-static {v0, v3}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/model/tech/TechInfo;->setDescription(Ljava/lang/String;)V

    .line 300
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getUserServicesList(I)Lorg/json/JSONArray;

    move-result-object v0

    const-string v1, "name"

    const/4 v3, 0x0

    if-eqz v0, :cond_2

    .line 302
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->getIds(Lorg/json/JSONArray;)[I

    move-result-object v0

    .line 303
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getServicesList([I)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 305
    new-instance v4, Ljava/util/ArrayList;

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v5, 0x0

    .line 306
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_1

    .line 308
    :try_start_0
    new-instance v6, Lcom/yanhua/femv2/model/tech/TechInfo$Service;

    .line 309
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/json/JSONObject;

    invoke-static {v7, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v7

    .line 310
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/json/JSONObject;

    invoke-static {v8, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v6, v7, v8}, Lcom/yanhua/femv2/model/tech/TechInfo$Service;-><init>(ILjava/lang/String;)V

    .line 308
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v6

    .line 312
    invoke-virtual {v6}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 315
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v0, v4}, Lcom/yanhua/femv2/model/tech/TechInfo;->setServices(Ljava/util/List;)V

    .line 318
    :cond_2
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    iget-object v4, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v4}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getUserAdeptsList(I)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 320
    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->getIds(Lorg/json/JSONArray;)[I

    move-result-object v0

    .line 321
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v4

    invoke-virtual {v4, v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getAdeptsList([I)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 323
    new-instance v4, Ljava/util/ArrayList;

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 324
    :goto_2
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v3, v5, :cond_3

    .line 326
    :try_start_1
    new-instance v5, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;

    .line 327
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/json/JSONObject;

    invoke-static {v6, v2}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v6

    .line 328
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/json/JSONObject;

    invoke-static {v7, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 329
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/json/JSONObject;

    const-string v9, "logo"

    invoke-static {v8, v9}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v5, v6, v7, v8}, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 326
    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception v5

    .line 331
    invoke-virtual {v5}, Lorg/json/JSONException;->printStackTrace()V

    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 334
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v0, v4}, Lcom/yanhua/femv2/model/tech/TechInfo;->setBrands(Ljava/util/List;)V

    .line 337
    :cond_4
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->updateUI(Lcom/yanhua/femv2/model/tech/TechInfo;)V

    .line 340
    :cond_5
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$6;

    invoke-direct {v1, p0, p1}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$6;-><init>(Lcom/yanhua/femv2/activity/tech/TechSettingActivity;Ljava/lang/String;)V

    invoke-virtual {v0, p1, v1}, Lcom/yanhua/rong_yun_server/RongYunServer;->getUserTechInfo(Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method private preLoadAllList()V
    .locals 6

    .line 192
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->allServices:Ljava/util/List;

    if-nez v0, :cond_0

    .line 193
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->allServices:Ljava/util/List;

    .line 194
    :cond_0
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getServicesList([I)Lorg/json/JSONArray;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 195
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_2

    .line 196
    iget-object v3, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->allServices:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    const/4 v3, 0x0

    .line 197
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 199
    :try_start_0
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;

    invoke-static {v4}, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->obtain(Lorg/json/JSONObject;)Lcom/yanhua/femv2/model/tech/TechInfo$Service;

    move-result-object v4

    if-nez v4, :cond_1

    goto :goto_1

    .line 202
    :cond_1
    iget-object v5, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->allServices:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v4

    .line 204
    invoke-virtual {v4}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 209
    :cond_2
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    new-instance v3, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$4;

    invoke-direct {v3, p0}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$4;-><init>(Lcom/yanhua/femv2/activity/tech/TechSettingActivity;)V

    invoke-virtual {v0, v3}, Lcom/yanhua/rong_yun_server/RongYunServer;->getServiceList(Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    .line 240
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->allBrands:Ljava/util/List;

    if-nez v0, :cond_3

    .line 241
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->allBrands:Ljava/util/List;

    .line 242
    :cond_3
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getAdeptsList([I)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 243
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_5

    .line 244
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->allBrands:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 245
    :goto_2
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v2, v1, :cond_5

    .line 247
    :try_start_1
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    invoke-static {v1}, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->obtain(Lorg/json/JSONObject;)Lcom/yanhua/femv2/model/tech/TechInfo$Brand;

    move-result-object v1

    if-nez v1, :cond_4

    goto :goto_3

    .line 250
    :cond_4
    iget-object v3, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->allBrands:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception v1

    .line 252
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 256
    :cond_5
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v0

    new-instance v1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$5;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$5;-><init>(Lcom/yanhua/femv2/activity/tech/TechSettingActivity;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/rong_yun_server/RongYunServer;->getBrandList(Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void
.end method

.method private showBrands(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Brand;",
            ">;)V"
        }
    .end annotation

    .line 411
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mBrandListAdapter:Lcom/yanhua/femv2/adapter/BrandListAdapter;

    if-nez v0, :cond_0

    .line 412
    new-instance v0, Lcom/yanhua/femv2/adapter/BrandListAdapter;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/adapter/BrandListAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mBrandListAdapter:Lcom/yanhua/femv2/adapter/BrandListAdapter;

    .line 413
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mBrandGv:Landroid/widget/GridView;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mBrandListAdapter:Lcom/yanhua/femv2/adapter/BrandListAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 415
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 416
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;

    .line 417
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->getLogo()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 418
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mBrandListAdapter:Lcom/yanhua/femv2/adapter/BrandListAdapter;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/adapter/BrandListAdapter;->setData(Ljava/util/List;)V

    .line 419
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mBrandListAdapter:Lcom/yanhua/femv2/adapter/BrandListAdapter;

    invoke-virtual {p1}, Lcom/yanhua/femv2/adapter/BrandListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method private showServices(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/yanhua/femv2/model/tech/TechInfo$Service;",
            ">;)V"
        }
    .end annotation

    .line 402
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 403
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/tech/TechInfo$Service;

    .line 404
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 406
    :cond_0
    new-instance p1, Lcom/yanhua/femv2/adapter/ServerListAdapter;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mContext:Landroid/content/Context;

    const v2, 0x7f0c0171

    invoke-direct {p1, v1, v2, v0}, Lcom/yanhua/femv2/adapter/ServerListAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 408
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mServerGv:Lcom/yanhua/femv2/ui/CustomeGridView;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/CustomeGridView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method private updateUI(Lcom/yanhua/femv2/model/tech/TechInfo;)V
    .locals 4

    .line 382
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getDescription()Ljava/lang/String;

    move-result-object v0

    .line 383
    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "WUVTLCBJIGFtIHRoZSBraW5nIG9mIHRoZSB3b3JsZCEKVA=="

    .line 385
    :cond_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    const-string v1, "utf-8"

    .line 386
    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-static {v0, v2}, Landroid/util/Base64;->decode([BI)[B

    move-result-object v0

    .line 387
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mDescTv:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v0}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 389
    :cond_1
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getStartTime()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getEndTime()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 390
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mServerTimeTv:Landroid/widget/TextView;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getStartTime()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getEndTime()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    const-string v2, "%s-%s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 392
    :cond_2
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getBrands()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 393
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getBrands()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->showBrands(Ljava/util/List;)V

    .line 396
    :cond_3
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getServices()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 397
    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getServices()Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->showServices(Ljava/util/List;)V

    :cond_4
    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 1

    .line 501
    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/support/YhContextWrapper;->wrap(Landroid/content/Context;Ljava/lang/String;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 9

    const/4 v0, -0x1

    if-ne v0, p2, :cond_0

    const-string v0, "selected_list"

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 149
    :pswitch_0
    invoke-virtual {p3, v0}, Landroid/content/Intent;->getIntegerArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 150
    sget-object v1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 151
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$3;

    invoke-direct {v3, p0, v0}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$3;-><init>(Lcom/yanhua/femv2/activity/tech/TechSettingActivity;Ljava/util/List;)V

    invoke-virtual {v1, v2, v0, v3}, Lcom/yanhua/rong_yun_server/RongYunServer;->modifyBrands(Ljava/lang/String;Ljava/util/List;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    goto :goto_0

    .line 117
    :pswitch_1
    invoke-virtual {p3, v0}, Landroid/content/Intent;->getIntegerArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 118
    sget-object v1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->TAG:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$2;

    invoke-direct {v3, p0, v0}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$2;-><init>(Lcom/yanhua/femv2/activity/tech/TechSettingActivity;Ljava/util/List;)V

    invoke-virtual {v1, v2, v0, v3}, Lcom/yanhua/rong_yun_server/RongYunServer;->modifyServices(Ljava/lang/String;Ljava/util/List;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    goto :goto_0

    :pswitch_2
    const-string v0, "desc_key"

    .line 96
    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "utf-8"

    .line 98
    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    const/4 v2, 0x0

    .line 97
    invoke-static {v1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v6

    .line 99
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v3

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x0

    new-instance v8, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$1;

    invoke-direct {v8, p0, v0, v6}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$1;-><init>(Lcom/yanhua/femv2/activity/tech/TechSettingActivity;Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "7"

    invoke-virtual/range {v3 .. v8}, Lcom/yanhua/rong_yun_server/RongYunServer;->updateUserInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    .line 183
    :cond_0
    :goto_0
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x64
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 423
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const-string v0, "all_list"

    const-string v1, "selected_list"

    sparse-switch p1, :sswitch_data_0

    goto/16 :goto_0

    .line 449
    :sswitch_0
    new-instance p1, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mContext:Landroid/content/Context;

    const v1, 0x7f1100cc

    invoke-direct {p1, v0, v1}, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;-><init>(Landroid/content/Context;I)V

    .line 450
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mServerTimeTv:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 451
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 452
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/TechInfo;->getStartTime()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getEndTime()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->setData(Ljava/lang/String;Ljava/lang/String;)V

    .line 454
    :cond_0
    new-instance v0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;

    invoke-direct {v0, p0}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;-><init>(Lcom/yanhua/femv2/activity/tech/TechSettingActivity;)V

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->setListener(Lcom/yanhua/femv2/ui/TimerPickerDiaglog$CallBack;)V

    .line 486
    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/16 v1, 0x50

    .line 487
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 488
    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->show()V

    goto/16 :goto_0

    .line 425
    :sswitch_1
    new-instance p1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mContext:Landroid/content/Context;

    const-class v3, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;

    invoke-direct {p1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 426
    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo;->getServices()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 427
    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo;->getServices()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [Lcom/yanhua/femv2/model/tech/TechInfo$Service;

    .line 428
    iget-object v3, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/TechInfo;->getServices()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/os/Parcelable;

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 430
    :cond_1
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->allServices:Ljava/util/List;

    if-eqz v1, :cond_2

    .line 431
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Lcom/yanhua/femv2/model/tech/TechInfo$Service;

    .line 432
    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->allServices:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/os/Parcelable;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Landroid/os/Parcelable;)Landroid/content/Intent;

    :cond_2
    const/16 v0, 0x65

    .line 434
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 491
    :sswitch_2
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/yanhua/femv2/activity/tech/ServerDescripActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 492
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mDescTv:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    const-string v1, "desc_key"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/content/Intent;

    const/16 v0, 0x64

    .line 493
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_0

    .line 437
    :sswitch_3
    new-instance p1, Landroid/content/Intent;

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mContext:Landroid/content/Context;

    const-class v3, Lcom/yanhua/femv2/activity/tech/UpdateBrandListActivity;

    invoke-direct {p1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 438
    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo;->getBrands()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 439
    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo;->getBrands()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [Lcom/yanhua/femv2/model/tech/TechInfo$Brand;

    .line 440
    iget-object v3, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/TechInfo;->getBrands()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/os/Parcelable;

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 442
    :cond_3
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->allBrands:Ljava/util/List;

    if-eqz v1, :cond_4

    .line 443
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [Lcom/yanhua/femv2/model/tech/TechInfo$Brand;

    .line 444
    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->allBrands:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/os/Parcelable;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Landroid/os/Parcelable;)Landroid/content/Intent;

    :cond_4
    const/16 v0, 0x66

    .line 446
    invoke-virtual {p0, p1, v0}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->startActivityForResult(Landroid/content/Intent;I)V

    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f09008a -> :sswitch_3
        0x7f090103 -> :sswitch_2
        0x7f090412 -> :sswitch_1
        0x7f090418 -> :sswitch_0
    .end sparse-switch
.end method

.method public onClickBackImg(Landroid/view/View;)V
    .locals 0

    .line 187
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 82
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 83
    iput-object p0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mContext:Landroid/content/Context;

    const p1, 0x7f0c0057

    .line 84
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->setContentView(I)V

    const p1, 0x7f090047

    .line 85
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const v0, 0x7f10053f

    invoke-virtual {p0, v0}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 87
    invoke-direct {p0}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->preLoadAllList()V

    .line 88
    invoke-virtual {p0}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "user_id_key"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->loadData(Ljava/lang/String;)V

    return-void
.end method
