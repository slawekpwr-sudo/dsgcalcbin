.class Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$4;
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

    .line 175
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$4;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 178
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity$4;->this$0:Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/ConnectModeChoiceActivity;->finish()V

    return-void
.end method
