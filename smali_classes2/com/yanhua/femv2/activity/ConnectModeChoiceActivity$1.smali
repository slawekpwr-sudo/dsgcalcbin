.class Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$1;
.super Ljava/lang/Object;
.source "ConnectModeChoiceActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$1;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 129
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$1;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->isGPSOPen()Z

    move-result p1

    if-nez p1, :cond_0

    .line 130
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$1;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    const v0, 0x7f1000e4

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    .line 132
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$1;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$000(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)I

    move-result p1

    const/4 v0, 0x2

    const-string v1, "FIRST_IN"

    if-ne p1, v0, :cond_1

    .line 133
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$1;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    const-class v2, Lcom/yanhua/femv2/activity/BluetoothListActivity;

    invoke-direct {p1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 134
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$1;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$100(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Z

    move-result v0

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 135
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$1;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 137
    :cond_1
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$1;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    const-class v2, Lcom/yanhua/femv2/activity/BluetoothActivity;

    invoke-direct {p1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 138
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$1;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$100(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Z

    move-result v0

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 139
    iget-object v0, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$1;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->startActivity(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method
