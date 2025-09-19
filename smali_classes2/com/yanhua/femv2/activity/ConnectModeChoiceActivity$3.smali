.class Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$3;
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

    .line 166
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 169
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->access$200(Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;)Landroid/content/Context;

    move-result-object p1

    const-class v0, Lcom/yanhua/femv2/activity/MainActivity;

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/UIHelper;->showActivity(Landroid/content/Context;Ljava/lang/Class;)V

    .line 170
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$3;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->finish()V

    return-void
.end method
