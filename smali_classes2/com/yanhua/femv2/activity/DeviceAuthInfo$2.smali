.class Lcom/yanhua/femv2/activity/DeviceAuthInfo$2;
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

    .line 77
    iput-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$2;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 80
    iget-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$2;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->access$102(Lcom/yanhua/femv2/activity/DeviceAuthInfo;Z)Z

    .line 81
    iget-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$2;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {p1, v1, v2}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->access$202(Lcom/yanhua/femv2/activity/DeviceAuthInfo;J)J

    .line 82
    iget-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$2;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->access$000(Lcom/yanhua/femv2/activity/DeviceAuthInfo;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->access$300(Lcom/yanhua/femv2/activity/DeviceAuthInfo;Ljava/lang/String;)V

    .line 83
    iget-object p1, p0, Lcom/yanhua/femv2/activity/DeviceAuthInfo$2;->this$0:Lcom/yanhua/femv2/activity/DeviceAuthInfo;

    iput-boolean v0, p1, Lcom/yanhua/femv2/activity/DeviceAuthInfo;->needShowRefreshDialog:Z

    return-void
.end method
