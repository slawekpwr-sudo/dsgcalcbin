.class Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1;
.super Ljava/lang/Object;
.source "GroupSettingActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;->dlgTapBtn(JII[Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;

.field final synthetic val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;Lcom/yanhua/femv2/model/tech/LoginInfo;)V
    .locals 0

    .line 146
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1;->val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 149
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    .line 150
    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->access$100(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;)Lcom/yanhua/femv2/model/tech/GroupInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getGroupId()I

    move-result v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1;->val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-virtual {v1}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v1

    iget-object v2, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1;->val$loginInfo:Lcom/yanhua/femv2/model/tech/LoginInfo;

    invoke-virtual {v2}, Lcom/yanhua/femv2/model/tech/LoginInfo;->getUserId()I

    move-result v2

    new-instance v3, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1$1;

    invoke-direct {v3, p0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1$1;-><init>(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1;)V

    const-string v4, "RemoveGroupMember"

    .line 149
    invoke-static {v4, v0, v1, v2, v3}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->groupMemberOperating(Ljava/lang/String;IIILcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V

    return-void
.end method
