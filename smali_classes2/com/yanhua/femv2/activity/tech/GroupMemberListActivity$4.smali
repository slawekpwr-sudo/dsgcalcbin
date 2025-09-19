.class Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$4;
.super Ljava/lang/Object;
.source "GroupMemberListActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->processGroupMemberEvent(Ljava/lang/String;III)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;)V
    .locals 0

    .line 242
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailed(Ljava/lang/String;Z)V
    .locals 0

    .line 255
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    const p2, 0x7f100242

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;Z)V
    .locals 0

    .line 245
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$4;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    new-instance p2, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$4$1;

    invoke-direct {p2, p0}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$4$1;-><init>(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$4;)V

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
