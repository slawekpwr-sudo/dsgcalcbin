.class Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$1;
.super Ljava/lang/Object;
.source "GroupMemberListActivity.java"

# interfaces
.implements Landroid/widget/ExpandableListView$OnChildClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->onCreate(Landroid/os/Bundle;)V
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

    .line 72
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChildClick(Landroid/widget/ExpandableListView;Landroid/view/View;IIJ)Z
    .locals 0

    .line 75
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->access$000(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;)Lcom/yanhua/femv2/adapter/FriendListAdapter;

    move-result-object p1

    invoke-virtual {p1, p3, p4}, Lcom/yanhua/femv2/adapter/FriendListAdapter;->getChild(II)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/model/tech/UserInfo;

    .line 76
    iget-object p3, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    invoke-static {p3, p2, p1}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->access$100(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;Landroid/view/View;Lcom/yanhua/femv2/model/tech/UserInfo;)V

    const/4 p1, 0x1

    return p1
.end method
