.class Lcom/yanhua/femv2/activity/tech/DeviceListActivity$3;
.super Ljava/lang/Object;
.source "DeviceListActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->showTip(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/DeviceListActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/DeviceListActivity;)V
    .locals 0

    .line 163
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/DeviceListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 166
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/DeviceListActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->cancel()V

    .line 167
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/DeviceListActivity$3;->this$0:Lcom/yanhua/femv2/activity/tech/DeviceListActivity;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/yanhua/femv2/activity/tech/DeviceListActivity;->dialog:Landroid/app/Dialog;

    return-void
.end method
