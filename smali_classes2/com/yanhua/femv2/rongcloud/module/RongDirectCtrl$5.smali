.class Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$5;
.super Lcom/loopj/android/http/AsyncHttpResponseHandler;
.source "RongDirectCtrl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl;->getGroupMembers(Ljava/lang/String;Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;)V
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

    .line 174
    iput-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$5;->val$result:Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;

    invoke-direct {p0}, Lcom/loopj/android/http/AsyncHttpResponseHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I[Lcz/msebera/android/httpclient/Header;[BLjava/lang/Throwable;)V
    .locals 0

    .line 200
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$5;->val$result:Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;->failed(Ljava/lang/Object;)V

    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;[B)V
    .locals 2

    .line 177
    new-instance p1, Ljava/lang/String;

    invoke-direct {p1, p3}, Ljava/lang/String;-><init>([B)V

    .line 178
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 180
    :try_start_0
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const/16 p1, 0xc8

    const-string v0, "code"

    .line 181
    invoke-static {p3, v0}, Lcom/yanhua/femv2/utils/JsonUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v0

    if-ne p1, v0, :cond_1

    const-string p1, "users"

    .line 182
    invoke-virtual {p3, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const/4 p3, 0x0

    .line 183
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge p3, v0, :cond_0

    .line 184
    invoke-virtual {p1, p3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "id"

    .line 185
    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 196
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$5;->val$result:Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;

    invoke-interface {p1, p2}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;->success(Ljava/lang/Object;)V

    return-void

    .line 188
    :cond_1
    :try_start_1
    iget-object p1, p0, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$5;->val$result:Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;->failed(Ljava/lang/Object;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 192
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 193
    iget-object p2, p0, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$5;->val$result:Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;

    invoke-virtual {p1}, Lorg/json/JSONException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/yanhua/femv2/rongcloud/module/RongDirectCtrl$OnResult;->failed(Ljava/lang/Object;)V

    return-void
.end method
