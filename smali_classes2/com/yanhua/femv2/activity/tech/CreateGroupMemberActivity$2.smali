.class Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity$2;
.super Ljava/lang/Object;
.source "CreateGroupMemberActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->showMemberList(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;

.field final synthetic val$infoList:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;Ljava/util/List;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity$2;->val$infoList:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 104
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity$2;->val$infoList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 105
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->access$000(Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;)Lcom/yanhua/femv2/adapter/GroupMemberAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity$2;->val$infoList:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->setData(Ljava/util/List;)V

    .line 106
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;->access$000(Lcom/yanhua/femv2/activity/tech/CreateGroupMemberActivity;)Lcom/yanhua/femv2/adapter/GroupMemberAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/yanhua/femv2/adapter/GroupMemberAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method
