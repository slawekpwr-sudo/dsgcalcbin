.class Lcom/yanhua/femv2/activity/DeviceAuthInfo$7;
.super Ljava/lang/Object;
.source "DeviceAuthInfo.java"

# interfaces
.implements Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/DeviceAuthInfo;->refreshLicense(Landroid/view/View;)V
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

    .line 264
    iput-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$7;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOptionMenuClick(ILme/kareluo/ui/OptionMenu;)Z
    .locals 2

    const/4 p2, 0x1

    if-eqz p1, :cond_1

    if-eq p1, p2, :cond_0

    goto :goto_0

    .line 274
    :cond_0
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$7;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    const-class v1, Lcom/yanhua/femv2/activity/AuthorizationAddActivity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 275
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$7;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->access$000(Lcom/yanhua/femv2/activity/DeviceAuthInfo;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "dev_id"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 276
    iget-object v0, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$7;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 269
    :cond_1
    iget-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$7;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->access$102(Lcom/yanhua/femv2/activity/DeviceAuthInfo;Z)Z

    .line 270
    iget-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$7;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->access$202(Lcom/yanhua/femv2/activity/DeviceAuthInfo;J)J

    .line 271
    iget-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$7;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->access$000(Lcom/yanhua/femv2/activity/DeviceAuthInfo;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->access$300(Lcom/yanhua/femv2/activity/DeviceAuthInfo;Ljava/lang/String;)V

    :goto_0
    return p2
.end method
