.class Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$4;
.super Ljava/lang/Object;
.source "UserInfoSettingActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->showActionSheet()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)V
    .locals 0

    .line 312
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 315
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "image/*"

    .line 316
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "android.intent.action.GET_CONTENT"

    .line 317
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, ""

    .line 318
    invoke-static {p1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    .line 319
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    const/16 v1, 0x4002

    invoke-virtual {v0, p1, v1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 320
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->access$100(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)Lcom/yanhua/femv2/ui/ActionSheet;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/ActionSheet;->dismiss()V

    return-void
.end method
