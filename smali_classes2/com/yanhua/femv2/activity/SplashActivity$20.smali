.class Lcom/yanhua/femv2/activity/SplashActivity$20;
.super Lcom/loopj/android/http/AsyncHttpResponseHandler;
.source "SplashActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/SplashActivity;->downloadadimg()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/SplashActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/SplashActivity;)V
    .locals 0

    .line 1004
    iput-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$20;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-direct {p0}, Lcom/loopj/android/http/AsyncHttpResponseHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(I[Lcz/msebera/android/httpclient/Header;[BLjava/lang/Throwable;)V
    .locals 0

    .line 1060
    iget-object p1, p0, Lcom/yanhua/femv2/activity/SplashActivity$20;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lcom/yanhua/femv2/activity/SplashActivity;->isNeedDownloadadimg:Z

    return-void
.end method

.method public onSuccess(I[Lcz/msebera/android/httpclient/Header;[B)V
    .locals 8

    const-string p1, "data"

    const-string p2, "yhdelay="

    .line 1007
    iget-object v0, p0, Lcom/yanhua/femv2/activity/SplashActivity$20;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/SplashActivity;->access$400(Lcom/yanhua/femv2/activity/SplashActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 1012
    :try_start_0
    new-instance v1, Ljava/lang/String;

    const-string v2, "utf-8"

    invoke-direct {v1, p3, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 1013
    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "errmsg"

    .line 1014
    invoke-static {p3, v1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "success"

    .line 1015
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 1016
    invoke-static {p3, p1}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 1017
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p3, "total"

    .line 1018
    invoke-static {v1, p3}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    const-string p3, "limit"

    .line 1019
    invoke-static {v1, p3}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    const-string p3, "list"

    .line 1020
    invoke-static {v1, p3}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 1022
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/yanhua/femv2/common/AppFolderDef;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/adimg/"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/yanhua/femv2/support/LanguageChange;->getLanguage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/img.txt"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1023
    invoke-static {p1}, Lcom/yanhua/femv2/utils/FileUtils;->readTxtFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1025
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, p3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 1026
    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_4

    .line 1027
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;

    const-string v5, "url"

    .line 1028
    invoke-static {v4, v5}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "/"

    .line 1029
    invoke-virtual {v5, v6}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    if-eqz v1, :cond_1

    .line 1030
    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_1

    .line 1033
    :cond_1
    iget-object v6, p0, Lcom/yanhua/femv2/activity/SplashActivity$20;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    const/4 v7, 0x1

    iput-boolean v7, v6, Lcom/yanhua/femv2/activity/SplashActivity;->isNeedDownloadadimg:Z

    .line 1034
    iget-object v6, p0, Lcom/yanhua/femv2/activity/SplashActivity$20;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    invoke-static {v6, v5}, Lcom/yanhua/femv2/activity/SplashActivity;->access$1800(Lcom/yanhua/femv2/activity/SplashActivity;Ljava/lang/String;)V

    const-string v6, "link"

    .line 1035
    invoke-static {v4, v6}, Lcom/yanhua/femv2/utils/JsonUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1038
    invoke-virtual {v4, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v7, "&"

    if-eqz v6, :cond_2

    .line 1040
    :try_start_1
    invoke-virtual {v4, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    goto :goto_1

    .line 1041
    :cond_2
    invoke-virtual {v5, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 1043
    invoke-virtual {v5, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v5, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    :cond_3
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1046
    :cond_4
    iget-object p2, p0, Lcom/yanhua/femv2/activity/SplashActivity$20;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    iput-boolean v0, p2, Lcom/yanhua/femv2/activity/SplashActivity;->isNeedDownloadadimg:Z

    .line 1047
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-lez p2, :cond_5

    .line 1049
    invoke-static {p1, p3}, Lcom/yanhua/femv2/utils/FileUtils;->writeFile(Ljava/lang/String;Ljava/lang/String;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 1054
    iget-object p2, p0, Lcom/yanhua/femv2/activity/SplashActivity$20;->this$0:Lcom/yanhua/femv2/activity/SplashActivity;

    iput-boolean v0, p2, Lcom/yanhua/femv2/activity/SplashActivity;->isNeedDownloadadimg:Z

    .line 1055
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_5
    :goto_2
    return-void
.end method
