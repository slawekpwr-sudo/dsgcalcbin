.class Lcom/yanhua/femv2/activity/tech/TechSettingActivity$1;
.super Ljava/lang/Object;
.source "TechSettingActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

.field final synthetic val$desc:Ljava/lang/String;

.field final synthetic val$descBase64:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/TechSettingActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$1;->val$desc:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$1;->val$descBase64:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 1

    .line 111
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    const v0, 0x7f100422

    .line 112
    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 111
    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 3

    .line 104
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->mDescTv:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$1;->val$desc:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 105
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$1;->val$descBase64:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/model/tech/TechInfo;->setDescription(Ljava/lang/String;)V

    .line 106
    invoke-static {}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->getInstance()Lcom/yanhua/femv2/sqlite/SqliteHelper;

    move-result-object p1

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/TechSettingActivity;

    iget-object v0, v0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity;->info:Lcom/yanhua/femv2/model/tech/TechInfo;

    invoke-virtual {v0}, Lcom/yanhua/femv2/model/tech/TechInfo;->getUserId()I

    move-result v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/TechSettingActivity$1;->val$descBase64:Ljava/lang/String;

    const-string v2, "description"

    invoke-virtual {p1, v0, v2, v1}, Lcom/yanhua/femv2/sqlite/SqliteHelper;->updateUserServiceInfo(ILjava/lang/String;Ljava/lang/String;)I

    return-void
.end method
