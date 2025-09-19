.class Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;
.super Ljava/lang/Object;
.source "TechSettingActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/TimerPickerDiaglog$CallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/TechSettingActivity;)V
    .locals 0

    .line 454
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSelectedTime(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 457
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_0
    const-string v1, "serveStartTime"

    .line 459
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "serveEndTime"

    .line 460
    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 466
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v5

    .line 467
    invoke-static {}, Lcom/yanhua/rong_yun_server/RongYunServer;->getInstance()Lcom/yanhua/rong_yun_server/RongYunServer;

    move-result-object v2

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x0

    new-instance v7, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7$1;

    invoke-direct {v7, p0, p1, p2}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7$1;-><init>(Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "6"

    invoke-virtual/range {v2 .. v7}, Lcom/yanhua/rong_yun_server/RongYunServer;->updateUserInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;)V

    return-void

    :catch_0
    move-exception p1

    .line 462
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    .line 463
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mContext:Landroid/content/Context;

    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    const v0, 0x7f100599

    invoke-virtual {p2, v0}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
