.class Lcom/yanhua/femv2/activity/tech/TechSettingActivity$3;
.super Ljava/lang/Object;
.source "TechSettingActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

.field final synthetic val$brandIds:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/TechSettingActivity;Ljava/util/List;)V
    .locals 0

    .line 152
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$3;->val$brandIds:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 2

    .line 176
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    const v1, 0x7f10059b

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 8

    .line 155
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->allBrands:Ljava/util/List;

    if-eqz p1, :cond_3

    .line 156
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$3;->val$brandIds:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 157
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->allBrands:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 159
    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$3;->val$brandIds:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 160
    iget-object v4, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object v4, v4, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->allBrands:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;

    .line 161
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-virtual {v5}, Lcom/yanhua/femv2/model/tech/TechInfo$Brand;->getId()I

    move-result v7

    if-ne v6, v7, :cond_1

    .line 162
    invoke-interface {p1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v1, 0x1

    .line 163
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    aput v3, v0, v1

    move v1, v4

    goto :goto_0

    .line 168
    :cond_2
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v1, p1}, Lcom/yanhua/femv2/model/tech/TechInfo;->setBrands(Ljava/util/List;)V

    .line 169
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object v1, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getBrands()Ljava/util/List;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->access$100(Lcom/yanhua/femv2/activity/tech/TechSettingActivity;Ljava/util/List;)V

    .line 170
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v1

    invoke-virtual {p1, v1, v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->insertAndSynUserAdepts(I[I)J

    :cond_3
    return-void
.end method
