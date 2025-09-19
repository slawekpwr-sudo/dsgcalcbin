.class Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$1;
.super Ljava/lang/Object;
.source "GroupSettingActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 100
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->access$000(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;)I

    move-result v0

    invoke-static {v0}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->getGroupInfo(I)Lcom/yanhua/femv2/model/tech/GroupInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 102
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    invoke-static {v1, v0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->access$102(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;Lcom/yanhua/femv2/model/tech/GroupInfo;)Lcom/yanhua/femv2/model/tech/GroupInfo;

    .line 103
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    new-instance v1, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$1$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$1$1;-><init>(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$1;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method
