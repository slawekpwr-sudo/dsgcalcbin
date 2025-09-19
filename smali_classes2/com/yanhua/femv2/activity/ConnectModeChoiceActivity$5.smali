.class Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$5;
.super Landroid/os/Handler;
.source "ConnectModeChoiceActivity.java"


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

    .line 185
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$5;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 189
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 190
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$5;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->dismissProcessState()V

    .line 191
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$5;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    const v0, 0x7f1000df

    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showLongMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
