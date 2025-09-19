.class Lcom/yanhua/femv2/activity/tech/GroupListActivity$1;
.super Ljava/lang/Object;
.source "GroupListActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/GroupListActivity;->reqGroupList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/GroupListActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/GroupListActivity;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/GroupListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailed(Ljava/lang/String;Z)V
    .locals 0

    return-void
.end method

.method public onResult(Ljava/lang/Object;Z)V
    .locals 0

    .line 69
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/GroupListActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->access$000(Lcom/yanhua/femv2/activity/tech/GroupListActivity;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 70
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/GroupListActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->access$000(Lcom/yanhua/femv2/activity/tech/GroupListActivity;)Ljava/util/List;

    move-result-object p2

    check-cast p1, Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 71
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/GroupListActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->access$000(Lcom/yanhua/femv2/activity/tech/GroupListActivity;)Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/activity/tech/GroupListActivity;->updateGroupList(Ljava/util/List;)V

    return-void
.end method
