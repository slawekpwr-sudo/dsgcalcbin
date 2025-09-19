.class Lcom/yanhua/femv2/activity/tech/LoginActivity$2;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/LoginActivity;->loadLoginHistoryInfo()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/LoginActivity;)V
    .locals 0

    .line 177
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 180
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object v1

    invoke-virtual {v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getLoginInfoList()Lorg/json/JSONArray;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->access$302(Lcom/yanhua/femv2/activity/tech/LoginActivity;Lorg/json/JSONArray;)Lorg/json/JSONArray;

    .line 182
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    new-instance v1, Lcom/yanhua/femv2/activity/tech/LoginActivity$2$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/LoginActivity$2$1;-><init>(Lcom/yanhua/femv2/activity/tech/LoginActivity$2;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
