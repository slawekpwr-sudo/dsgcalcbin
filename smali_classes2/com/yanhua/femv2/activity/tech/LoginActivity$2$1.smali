.class Lcom/yanhua/femv2/activity/tech/LoginActivity$2$1;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/LoginActivity$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$2;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/LoginActivity$2;)V
    .locals 0

    .line 182
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 185
    invoke-static {}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getInstance()Lcom/yanhua/femv2/model/tech/UserLoginManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/UserLoginManager;->getLoginInfo()Lcom/yanhua/femv2/model/tech/LoginInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 188
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v1

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getLoginInfo(I)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 190
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$2;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/LoginActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-static {v1, v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->access$400(Lcom/yanhua/femv2/activity/tech/LoginActivity;Lorg/json/JSONObject;)V

    goto :goto_0

    .line 193
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$2;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->access$300(Lcom/yanhua/femv2/activity/tech/LoginActivity;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$2;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->access$300(Lcom/yanhua/femv2/activity/tech/LoginActivity;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 195
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$2;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/LoginActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/LoginActivity$2;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/LoginActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->access$300(Lcom/yanhua/femv2/activity/tech/LoginActivity;)Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->access$400(Lcom/yanhua/femv2/activity/tech/LoginActivity;Lorg/json/JSONObject;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 197
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method
