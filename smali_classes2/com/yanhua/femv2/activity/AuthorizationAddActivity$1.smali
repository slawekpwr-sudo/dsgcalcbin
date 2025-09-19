.class Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;
.super Ljava/lang/Object;
.source "AuthorizationAddActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->submit(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/AuthorizationAddActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/AuthorizationAddActivity;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;->this$0:Lcom/yanhua/femv2/activity/AuthorizationAddActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const-string v0, "cn"

    :try_start_0
    const-string v1, "http://112.124.26.243:10001/"

    const-string v2, "ccdp/financial.do"

    .line 90
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    const-string v4, "fn"

    const-string v5, "selfHelfAuthorization"

    .line 91
    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "cardno"

    .line 92
    iget-object v5, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;->this$0:Lcom/yanhua/femv2/activity/AuthorizationAddActivity;

    invoke-static {v5}, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->access$000(Lcom/yanhua/femv2/activity/AuthorizationAddActivity;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "deviceId"

    .line 93
    iget-object v5, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;->this$0:Lcom/yanhua/femv2/activity/AuthorizationAddActivity;

    invoke-static {v5}, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->access$100(Lcom/yanhua/femv2/activity/AuthorizationAddActivity;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    iget-object v4, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;->this$0:Lcom/yanhua/femv2/activity/AuthorizationAddActivity;

    iget-object v4, v4, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->currentLanguage:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 95
    iget-object v4, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;->this$0:Lcom/yanhua/femv2/activity/AuthorizationAddActivity;

    iput-object v0, v4, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->currentLanguage:Ljava/lang/String;

    :cond_0
    const-string v0, "lang"

    .line 97
    iget-object v4, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;->this$0:Lcom/yanhua/femv2/activity/AuthorizationAddActivity;

    iget-object v4, v4, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->currentLanguage:Ljava/lang/String;

    invoke-interface {v3, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v4, "POST"

    .line 99
    invoke-static {v1, v2, v4, v0, v3}, Lcom/yanhua/femv2/net/http/HttpUtils;->doGet(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)Lcz/msebera/android/httpclient/HttpResponse;

    move-result-object v0

    .line 100
    invoke-interface {v0}, Lcz/msebera/android/httpclient/HttpResponse;->getStatusLine()Lcz/msebera/android/httpclient/StatusLine;

    move-result-object v1

    invoke-interface {v1}, Lcz/msebera/android/httpclient/StatusLine;->getStatusCode()I

    move-result v1

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_1

    .line 102
    iget-object v0, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;->this$0:Lcom/yanhua/femv2/activity/AuthorizationAddActivity;

    new-instance v1, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1$1;-><init>(Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 111
    :cond_1
    invoke-interface {v0}, Lcz/msebera/android/httpclient/HttpResponse;->getEntity()Lcz/msebera/android/httpclient/HttpEntity;

    move-result-object v0

    invoke-static {v0}, Lcz/msebera/android/httpclient/util/EntityUtils;->toString(Lcz/msebera/android/httpclient/HttpEntity;)Ljava/lang/String;

    move-result-object v0

    .line 112
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "massage"

    .line 113
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "state"

    .line 114
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 115
    iget-object v2, p0, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;->this$0:Lcom/yanhua/femv2/activity/AuthorizationAddActivity;

    new-instance v3, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1$2;

    invoke-direct {v3, p0, v0, v1}, Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1$2;-><init>(Lcom/yanhua/femv2/activity/AuthorizationAddActivity$1;Ljava/lang/String;I)V

    invoke-virtual {v2, v3}, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 122
    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    :goto_0
    return-void
.end method
