.class Lcom/yanhua/rong_yun_server/RongYunServerHttp$1;
.super Lcom/loopj/android/http/AsyncHttpResponseHandler;
.source "RongYunServerHttp.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/rong_yun_server/RongYunServerHttp;->getAsynReq(Ljava/lang/String;Lcom/loopj/android/http/RequestParams;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V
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

    .line 501
    iput-object p1, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp$1;->this$0:Lcom/yanhua/rong_yun_server/RongYunServerHttp;

    iput-object p2, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp$1;->val$callback:Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;

    invoke-direct {p0}, Lcom/loopj/android/http/AsyncHttpResponseHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I[Lcz/msebera/android/httpclient/Header;[BLjava/lang/Throwable;)V
    .locals 0

    .line 510
    iget-object p1, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp$1;->val$callback:Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;

    if-eqz p1, :cond_1

    if-eqz p4, :cond_0

    .line 511
    invoke-virtual {p4}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-interface {p1, p2}, Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;->onError(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;[B)V
    .locals 0

    .line 504
    iget-object p1, p0, Lcom/yanhua/rong_yun_server/RongYunServerHttp$1;->val$callback:Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;

    if-eqz p1, :cond_0

    .line 505
    invoke-interface {p1, p3}, Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;->onResult(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method
