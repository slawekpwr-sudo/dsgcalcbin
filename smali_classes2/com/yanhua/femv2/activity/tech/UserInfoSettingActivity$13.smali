.class Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$13;
.super Ljava/lang/Object;
.source "UserInfoSettingActivity.java"

# interfaces
.implements Lcom/yanhua/rong_yun_server/IRSHttpReqCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->updateInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

.field final synthetic val$onOkRunnable:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;Ljava/lang/Runnable;)V
    .locals 0

    .line 755
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$13;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$13;->val$onOkRunnable:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;)V
    .locals 2

    .line 764
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$13;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->access$800(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)V

    .line 765
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$13;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$13;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    const v1, 0x7f100589

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 0

    .line 758
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$13;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->access$800(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)V

    .line 759
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$13;->val$onOkRunnable:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
