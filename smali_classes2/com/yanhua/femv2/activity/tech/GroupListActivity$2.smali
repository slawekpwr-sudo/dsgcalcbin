.class Lcom/yanhua/femv2/activity/tech/GroupListActivity$2;
.super Ljava/lang/Object;
.source "GroupListActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/GroupListActivity;->updateGroupList(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/GroupListActivity;

.field final synthetic val$infoList:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/GroupListActivity;Ljava/util/List;)V
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/GroupListActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity$2;->val$infoList:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 92
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity$2;->val$infoList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 93
    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/GroupListActivity;

    invoke-static {v1, v0}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->access$002(Lcom/yanhua/femv2/activity/tech/GroupListActivity;Ljava/util/List;)Ljava/util/List;

    .line 94
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/GroupListActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->access$100(Lcom/yanhua/femv2/activity/tech/GroupListActivity;)Lcom/yanhua/femv2/adapter/GroupAllListAdapter;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity$2;->val$infoList:Ljava/util/List;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/adapter/GroupAllListAdapter;->setData(Ljava/util/List;)V

    .line 95
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/GroupListActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->access$200(Lcom/yanhua/femv2/activity/tech/GroupListActivity;)Landroid/widget/ExpandableListView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ExpandableListView;->collapseGroup(I)Z

    .line 96
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/GroupListActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->access$200(Lcom/yanhua/femv2/activity/tech/GroupListActivity;)Landroid/widget/ExpandableListView;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/ExpandableListView;->collapseGroup(I)Z

    .line 97
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/GroupListActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->access$200(Lcom/yanhua/femv2/activity/tech/GroupListActivity;)Landroid/widget/ExpandableListView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/ExpandableListView;->expandGroup(I)Z

    .line 98
    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/GroupListActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->access$200(Lcom/yanhua/femv2/activity/tech/GroupListActivity;)Landroid/widget/ExpandableListView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/ExpandableListView;->expandGroup(I)Z

    :cond_0
    return-void
.end method
