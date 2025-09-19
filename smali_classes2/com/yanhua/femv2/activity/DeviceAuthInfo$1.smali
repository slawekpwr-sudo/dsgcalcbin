.class Lcom/yanhua/femv2/activity/DeviceAuthInfo$1;
.super Ljava/lang/Object;
.source "DeviceAuthInfo.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/DeviceAuthInfo;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/DeviceAuthInfo;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$1;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 72
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$1;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    const-class v1, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 73
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$1;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->access$000(Lcom/yanhua/femv2/activity/DeviceAuthInfo;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "dev_id"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 74
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$1;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
