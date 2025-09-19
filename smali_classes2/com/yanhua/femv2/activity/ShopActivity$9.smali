.class Lcom/yanhua/femv2/activity/ShopActivity$9;
.super Ljava/lang/Object;
.source "ShopActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ShopActivity;->dealwithurl(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/ShopActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ShopActivity;)V
    .locals 0

    .line 854
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$9;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public failed(Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public success(Ljava/lang/Object;)V
    .locals 7

    .line 858
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "userName"

    .line 859
    invoke-static {v0, p1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string p1, "userPortrait"

    .line 860
    invoke-static {v0, p1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 862
    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    const-string p1, "attachType"

    .line 863
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$9;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ShopActivity;->attachType:Ljava/lang/String;

    invoke-virtual {v6, p1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "goodsId"

    .line 864
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$9;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ShopActivity;->goodsId:Ljava/lang/String;

    invoke-virtual {v6, p1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "goodsTitle"

    .line 865
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$9;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ShopActivity;->goodsTitle:Ljava/lang/String;

    invoke-virtual {v6, p1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "goodsDesc"

    .line 866
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$9;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ShopActivity;->goodsDesc:Ljava/lang/String;

    invoke-virtual {v6, p1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "goodsLink"

    .line 867
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$9;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ShopActivity;->goodsLink:Ljava/lang/String;

    invoke-virtual {v6, p1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "goodsPic"

    .line 868
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$9;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ShopActivity;->goodsPic:Ljava/lang/String;

    invoke-virtual {v6, p1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "action"

    .line 869
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$9;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ShopActivity;->action:Ljava/lang/String;

    invoke-virtual {v6, p1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 870
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/activity/ShopActivity$9;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$9;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    iget-object v4, p1, Lcom/yanhua/femv2/activity/ShopActivity;->targetId:Ljava/lang/String;

    invoke-virtual/range {v1 .. v6}, Lio/rong/imkit/RongIM;->startConversation(Landroid/content/Context;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 872
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-void
.end method
