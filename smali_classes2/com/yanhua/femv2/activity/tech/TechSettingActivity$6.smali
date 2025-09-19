.class Lcom/yanhua/femv2/activity/tech/TechSettingActivity$6;
.super Ljava/lang/Object;
.source "TechSettingActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->loadData(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

.field final synthetic val$userId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/TechSettingActivity;Ljava/lang/String;)V
    .locals 0

    .line 340
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$6;->val$userId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 4

    .line 343
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$6;->val$userId:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    check-cast p1, Lorg/json/JSONObject;

    invoke-static {v1, p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->obtain(ILorg/json/JSONObject;)Lcom/yanhua/femv2/model/tech/TechInfo;

    move-result-object p1

    iput-object p1, v0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    .line 344
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    if-nez p1, :cond_0

    return-void

    .line 346
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object v0, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->access$200(Lcom/yanhua/femv2/activity/tech/TechSettingActivity;Lcom/yanhua/femv2/model/tech/TechInfo;)V

    .line 347
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    .line 348
    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getStartTime()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object v2, v2, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo;->getEndTime()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object v3, v3, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v3}, Lcom/yanhua/femv2/model/tech/TechInfo;->getDescription()Ljava/lang/String;

    move-result-object v3

    .line 347
    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertUserServiceInfo(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)J

    .line 349
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getServices()Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 350
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getServices()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [I

    const/4 v1, 0x0

    .line 351
    :goto_0
    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object v2, v2, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo;->getServices()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 352
    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object v2, v2, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo;->getServices()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/yanhua/femv2/model/tech/TechInfo$Service;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->getId()I

    move-result v2

    aput v2, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 353
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object v2, v2, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v2

    invoke-virtual {v1, v2, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertAndSynUserServices(I[I)J

    .line 355
    :cond_2
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getBrands()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 356
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getBrands()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [I

    .line 357
    :goto_1
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getBrands()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 358
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getBrands()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->getId()I

    move-result v1

    aput v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 359
    :cond_3
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertAndSynUserAdepts(I[I)J

    :cond_4
    return-void
.end method
