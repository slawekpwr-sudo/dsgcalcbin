.class Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$4;
.super Ljava/lang/Object;
.source "GroupSettingActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->dismissDlg()V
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

    .line 332
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 335
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->access$300(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;)Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->access$300(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 336
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->access$300(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_0
    return-void
.end method
