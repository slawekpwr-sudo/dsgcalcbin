.class Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA$2;
.super Lio/rong/imlib/RongIMClient$ConnectCallback;
.source "ShopActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;->js_connect_rc_token(Ljava/lang/Object;Lwendu/dsbridge/CompletionHandler;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;

.field final synthetic val$handler:Lwendu/dsbridge/CompletionHandler;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;Lwendu/dsbridge/CompletionHandler;)V
    .locals 0

    .line 603
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA$2;->this$1:Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA$2;->val$handler:Lwendu/dsbridge/CompletionHandler;

    invoke-direct {p0}, Lio/rong/imlib/RongIMClient$ConnectCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 3

    .line 622
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "state"

    const-string v2, "-1"

    .line 624
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "connectErrorCode"

    .line 625
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 627
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 629
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA$2;->val$handler:Lwendu/dsbridge/CompletionHandler;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lwendu/dsbridge/CompletionHandler;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .locals 0

    .line 603
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA$2;->onSuccess(Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;)V
    .locals 2

    const-string p1, "0"

    .line 610
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "state"

    .line 612
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "connectErrorCode"

    .line 613
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 615
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 617
    :goto_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ShopActivity$JavaScriptInterfaceAA$2;->val$handler:Lwendu/dsbridge/CompletionHandler;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lwendu/dsbridge/CompletionHandler;->complete(Ljava/lang/Object;)V

    return-void
.end method

.method public onTokenIncorrect()V
    .locals 0

    return-void
.end method
