.class Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$3;
.super Ljava/lang/Object;
.source "GroupSettingActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->showLoadingDlg()V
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

    .line 321
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 324
    new-instance v0, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    invoke-direct {v0, v1}, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 325
    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/indicator/CircleIndicator;->setCancelable(Z)V

    .line 326
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    invoke-static {v1, v0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->access$302(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;Landroid/app/Dialog;)Landroid/app/Dialog;

    .line 327
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;->access$300(Lcom/yanhua/femv2/activity/tech/GroupSettingActivity;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method
