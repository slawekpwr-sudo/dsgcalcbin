.class Lcom/yanhua/femv2/activity/RongContactListActivity$2;
.super Ljava/lang/Object;
.source "RongContactListActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/RongContactListActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/RongContactListActivity;)V
    .locals 0

    .line 121
    iput-object p1, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$2;->this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 124
    iget-object v0, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$2;->this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/RongContactListActivity;->access$400(Lcom/yanhua/femv2/activity/RongContactListActivity;Z)Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/yanhua/femv2/activity/RongContactListActivity;->access$302(Lcom/yanhua/femv2/activity/RongContactListActivity;Ljava/util/List;)Ljava/util/List;

    .line 125
    iget-object v0, p0, Lcom/yanhua/femv2/activity/RongContactListActivity$2;->this$0:Lcom/yanhua/femv2/activity/RongContactListActivity;

    new-instance v1, Lcom/yanhua/femv2/activity/RongContactListActivity$2$1;

    invoke-direct {v1, p0}, Lcom/yanhua/femv2/activity/RongContactListActivity$2$1;-><init>(Lcom/yanhua/femv2/activity/RongContactListActivity$2;)V

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/activity/RongContactListActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
