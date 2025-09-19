.class Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA$1;
.super Ljava/lang/Object;
.source "ShopActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;->js_login_success(Ljava/lang/Object;Lwendu/dsbridge/CompletionHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;)V
    .locals 0

    .line 566
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA$1;->this$1:Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public failed(Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public success(Ljava/lang/Object;)V
    .locals 1

    .line 571
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "userName"

    .line 572
    invoke-static {v0, p1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/yanhua/femv2/activity/ShopActivity;->myNickName:Ljava/lang/String;

    const-string p1, "userPortrait"

    .line 573
    invoke-static {v0, p1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/yanhua/femv2/activity/ShopActivity;->myNickName:Ljava/lang/String;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 575
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-void
.end method
