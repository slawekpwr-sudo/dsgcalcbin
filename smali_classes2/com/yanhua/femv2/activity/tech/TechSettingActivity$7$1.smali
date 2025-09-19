.class Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7$1;
.super Ljava/lang/Object;
.source "TechSettingActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;->onSelectedTime(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;

.field final synthetic val$end:Ljava/lang/String;

.field final synthetic val$star:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 469
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7$1;->this$1:Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7$1;->val$star:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7$1;->val$end:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 2

    .line 481
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7$1;->this$1:Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7$1;->this$1:Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    const v1, 0x7f100599

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 3

    .line 472
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7$1;->this$1:Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7$1;->val$star:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/model/tech/TechInfo;->setStartTime(Ljava/lang/String;)V

    .line 473
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7$1;->this$1:Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7$1;->val$end:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/model/tech/TechInfo;->setEndTime(Ljava/lang/String;)V

    .line 474
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7$1;->this$1:Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mServerTimeTv:Landroid/widget/TextView;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7$1;->val$star:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7$1;->val$end:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "%s-%s"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 475
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7$1;->this$1:Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7$1;->val$star:Ljava/lang/String;

    const-string v2, "time_start"

    invoke-virtual {p1, v0, v2, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->updateUserServiceInfo(ILjava/lang/String;Ljava/lang/String;)I

    .line 476
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7$1;->this$1:Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$7$1;->val$end:Ljava/lang/String;

    const-string v2, "time_end"

    invoke-virtual {p1, v0, v2, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->updateUserServiceInfo(ILjava/lang/String;Ljava/lang/String;)I

    return-void
.end method
