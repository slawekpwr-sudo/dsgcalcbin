.class Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1$1$1;
.super Ljava/lang/Object;
.source "GroupSettingActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1$1;->onResult(Ljava/lang/Object;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$3:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1$1;)V
    .locals 0

    .line 154
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1$1$1;->this$3:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 157
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1$1$1;->this$3:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1$1;->this$2:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->access$100(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;)Lcom/yanhua/femv2/model/tech/GroupInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/GroupInfo;->getGroupId()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/yanhua/femv2/model/tech/GroupInfoManager;->synGroupInfo(ILcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;)V

    .line 159
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1$1$1;->this$3:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1$1;->this$2:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2$1;->this$1:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    invoke-virtual {v0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->finish()V

    return-void
.end method
