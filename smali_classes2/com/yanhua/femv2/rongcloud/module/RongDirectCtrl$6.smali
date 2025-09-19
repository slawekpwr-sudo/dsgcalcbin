.class Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$6;
.super Lcom/loopj/android/http/AsyncHttpResponseHandler;
.source "RongDirectCtrl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getUserInfo(Ljava/lang/String;Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$result:Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V
    .locals 0

    .line 212
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$6;->val$result:Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;

    invoke-direct {p0}, Lcom/loopj/android/http/AsyncHttpResponseHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I[Lcz/msebera/android/httpclient/Header;[BLjava/lang/Throwable;)V
    .locals 0

    .line 238
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$6;->val$result:Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;

    invoke-virtual {p4}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;->failed(Ljava/lang/Object;)V

    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;[B)V
    .locals 1

    .line 215
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, p3}, Ljava/lang/String;-><init>([B)V

    .line 216
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 218
    :try_start_0
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const/16 p3, 0xc8

    const-string v0, "code"

    .line 219
    invoke-static {p2, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result p2
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    if-ne p3, p2, :cond_0

    .line 234
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$6;->val$result:Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;

    invoke-interface {p2, p1}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;->success(Ljava/lang/Object;)V

    return-void

    .line 226
    :cond_0
    :try_start_1
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$6;->val$result:Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;->failed(Ljava/lang/Object;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 230
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 231
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$6;->val$result:Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;

    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;->failed(Ljava/lang/Object;)V

    return-void
.end method
