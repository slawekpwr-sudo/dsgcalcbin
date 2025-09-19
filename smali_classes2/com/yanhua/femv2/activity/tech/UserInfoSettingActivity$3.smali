.class Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$3;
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

    .line 323
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 326
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;->access$100(Lcom/yanhua/femv2/activity/tech/UserInfoSettingActivity;)Lcom/yanhua/femv2/ui/ActionSheet;

    move-result-object p1

    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/ActionSheet;->dismiss()V

    return-void
.end method
