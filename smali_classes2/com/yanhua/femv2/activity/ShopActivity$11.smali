.class Lcom/yanhua/femv2/activity/ShopActivity$11;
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

    .line 909
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$11;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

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

    .line 913
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "userName"

    .line 914
    invoke-static {v0, p1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 915
    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    const-string p1, "attachType"

    .line 916
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$11;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ShopActivity;->attachType:Ljava/lang/String;

    invoke-virtual {v6, p1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "orderTitle"

    .line 917
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$11;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ShopActivity;->orderTitle:Ljava/lang/String;

    invoke-virtual {v6, p1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "orderSn"

    .line 918
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$11;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ShopActivity;->orderSn:Ljava/lang/String;

    invoke-virtual {v6, p1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "buttonTip"

    .line 919
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$11;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ShopActivity;->buttonTip:Ljava/lang/String;

    invoke-virtual {v6, p1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "orderGoodsPic"

    .line 920
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$11;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ShopActivity;->orderGoodsPic:Ljava/lang/String;

    invoke-virtual {v6, p1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "orderGoodsNum"

    .line 921
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$11;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ShopActivity;->orderGoodsNum:Ljava/lang/String;

    invoke-virtual {v6, p1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "orderStatus"

    .line 922
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$11;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ShopActivity;->orderStatus:Ljava/lang/String;

    invoke-virtual {v6, p1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "orderId"

    .line 923
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$11;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ShopActivity;->orderId:Ljava/lang/String;

    invoke-virtual {v6, p1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "language"

    .line 924
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$11;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ShopActivity;->language:Ljava/lang/String;

    invoke-virtual {v6, p1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "action"

    .line 925
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ShopActivity$11;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/ShopActivity;->action:Ljava/lang/String;

    invoke-virtual {v6, p1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 926
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object v1

    iget-object v2, p0, Lcom/yanhua/femv2/activity/ShopActivity$11;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->PRIVATE:Lio/rong/imlib/model/Conversation$ConversationType;

    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$11;->this$0:Lcom/yanhua/femv2/activity/ShopActivity;

    iget-object v4, p1, Lcom/yanhua/femv2/activity/ShopActivity;->targetId:Ljava/lang/String;

    invoke-virtual/range {v1 .. v6}, Lio/rong/imkit/RongIM;->startConversation(Landroid/content/Context;Lio/rong/imlib/model/Conversation$ConversationType;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 929
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-void
.end method
