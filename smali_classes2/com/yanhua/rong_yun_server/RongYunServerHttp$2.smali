.class Lcom/yanhua/rong_yun_server/RongYunServerHttp$2;
.super Lcom/loopj/android/http/JsonHttpResponseHandler;
.source "RongYunServerHttp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/rong_yun_server/RongYunServerHttp;->postAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/rong_yun_server/RongYunServerHttp;

.field final synthetic val$callback:Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# direct methods
.method constructor <init>(Lcom/yanhua/rong_yun_server/RongYunServerHttp;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
    .locals 0

    .line 524
    iput-object p1, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp$2;->this$0:Lcom/yanhua/rong_yun_server/RongYunServerHttp;

    iput-object p2, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp$2;->val$callback:Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;

    invoke-direct {p0}, Lcom/loopj/android/http/JsonHttpResponseHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I[Lcz/msebera/android/httpclient/Header;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 0

    .line 553
    iget-object p1, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp$2;->val$callback:Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;

    if-eqz p1, :cond_1

    if-eqz p4, :cond_0

    .line 554
    invoke-virtual {p4}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-interface {p1, p2}, Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;->onError(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public onFailure(I[Lcz/msebera/android/httpclient/Header;Ljava/lang/Throwable;Lorg/json/JSONArray;)V
    .locals 0

    .line 564
    invoke-super {p0, p1, p2, p3, p4}, Lcom/loopj/android/http/JsonHttpResponseHandler;->onFailure(I[Lcz/msebera/android/httpclient/Header;Ljava/lang/Throwable;Lorg/json/JSONArray;)V

    return-void
.end method

.method public onFailure(I[Lcz/msebera/android/httpclient/Header;Ljava/lang/Throwable;Lorg/json/JSONObject;)V
    .locals 0

    .line 547
    iget-object p1, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp$2;->val$callback:Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;

    if-eqz p1, :cond_1

    if-eqz p4, :cond_0

    .line 548
    invoke-virtual {p4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-interface {p1, p2}, Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;->onError(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;Ljava/lang/String;)V
    .locals 0

    .line 569
    invoke-super {p0, p1, p2, p3}, Lcom/loopj/android/http/JsonHttpResponseHandler;->onSuccess(I[Lcz/msebera/android/httpclient/Header;Ljava/lang/String;)V

    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;Lorg/json/JSONArray;)V
    .locals 0

    .line 559
    invoke-super {p0, p1, p2, p3}, Lcom/loopj/android/http/JsonHttpResponseHandler;->onSuccess(I[Lcz/msebera/android/httpclient/Header;Lorg/json/JSONArray;)V

    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;Lorg/json/JSONObject;)V
    .locals 0

    .line 528
    :try_start_0
    iget-object p1, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp$2;->this$0:Lcom/yanhua/rong_yun_server/RongYunServerHttp;

    invoke-static {p1, p3}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->access$000(Lcom/yanhua/rong_yun_server/RongYunServerHttp;Lorg/json/JSONObject;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 529
    iget-object p1, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp$2;->val$callback:Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;

    if-eqz p1, :cond_2

    .line 530
    iget-object p1, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp$2;->val$callback:Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;

    iget-object p2, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp$2;->this$0:Lcom/yanhua/rong_yun_server/RongYunServerHttp;

    invoke-static {p2, p3}, Lcom/yanhua/rong_yun_server/RongYunServerHttp;->access$100(Lcom/yanhua/rong_yun_server/RongYunServerHttp;Lorg/json/JSONObject;)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;->onResult(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    const-string p1, "error"

    const-string p2, "status"

    .line 531
    invoke-virtual {p3, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 532
    iget-object p1, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp$2;->val$callback:Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;

    if-eqz p1, :cond_2

    .line 533
    iget-object p1, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp$2;->val$callback:Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;

    const-string p2, "content"

    invoke-virtual {p3, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;->onError(Ljava/lang/String;)V

    goto :goto_0

    .line 535
    :cond_1
    iget-object p1, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp$2;->val$callback:Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;

    if-eqz p1, :cond_2

    .line 536
    iget-object p1, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp$2;->val$callback:Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;->onError(Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 539
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 540
    iget-object p2, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp$2;->val$callback:Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;

    if-eqz p2, :cond_2

    .line 541
    invoke-virtual {p1}, Lorg/json/JSONException;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;->onError(Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method
