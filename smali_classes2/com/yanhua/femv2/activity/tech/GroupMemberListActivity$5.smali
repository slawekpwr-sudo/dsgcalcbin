.class Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$5;
.super Ljava/lang/Object;
.source "GroupMemberListActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->setGroupOwner(III)V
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

    .line 267
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailed(Ljava/lang/String;Z)V
    .locals 0

    .line 276
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    const p2, 0x7f100424

    .line 277
    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 276
    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onResult(Ljava/lang/Object;Z)V
    .locals 0

    .line 270
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    const p2, 0x7f100425

    .line 271
    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 270
    invoke-static {p1, p2}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
