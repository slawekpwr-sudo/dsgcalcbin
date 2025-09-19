.class Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity$1;
.super Ljava/lang/Object;
.source "UpdateServerListActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 0

    .line 101
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->access$000(Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 3

    .line 84
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->access$000(Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;)V

    .line 85
    check-cast p1, Lorg/json/JSONArray;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 87
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 89
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->allServices:Ljava/util/List;

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    invoke-static {v2}, Lcom/yanhua/femv2/model/tech/TechInfo$Service;->obtain(Lorg/json/JSONObject;)Lcom/yanhua/femv2/model/tech/TechInfo$Service;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 91
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 96
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->mServerListAdapter:Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->allServices:Ljava/util/List;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;

    iget-object v1, v1, Lcom/yanhua/femv2/activity/tech/UpdateServerListActivity;->selectedServices:Ljava/util/List;

    invoke-virtual {p1, v0, v1}, Lcom/yanhua/femv2/adapter/UpdataServerListAdapter;->setData(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method
