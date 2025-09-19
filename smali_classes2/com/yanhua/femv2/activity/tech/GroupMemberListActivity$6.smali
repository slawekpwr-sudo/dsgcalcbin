.class Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$6;
.super Ljava/lang/Object;
.source "GroupMemberListActivity.java"

# interfaces
.implements Lcom/yanhua/femv2/model/tech/GroupInfoManager$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->loadData()V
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

    .line 289
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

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

    if-nez p1, :cond_0

    return-void

    .line 295
    :cond_0
    :try_start_0
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;

    invoke-static {p2}, Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;->access$000(Lcom/yanhua/femv2/activity/tech/GroupMemberListActivity;)Lcom/yanhua/femv2/adapter/FriendListAdapter;

    move-result-object p2

    check-cast p1, Ljava/util/Map;

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/adapter/FriendListAdapter;->setData(Ljava/util/Map;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 297
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method
