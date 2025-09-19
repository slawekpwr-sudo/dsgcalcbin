.class Lcom/yanhua/femv2/activity/tech/FriendListActivity$2;
.super Ljava/lang/Object;
.source "FriendListActivity.java"

# interfaces
.implements Lio/rong/imlib/IRongCallback$ISendMessageCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/FriendListActivity;->onChildClick(Landroid/widget/ExpandableListView;Landroid/view/View;IIJ)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/FriendListActivity;

.field final synthetic val$nickName:Ljava/lang/String;

.field final synthetic val$userId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/FriendListActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/FriendListActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity$2;->val$userId:Ljava/lang/String;

    iput-object p3, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity$2;->val$nickName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAttached(Lio/rong/imlib/model/Message;)V
    .locals 0

    return-void
.end method

.method public onError(Lio/rong/imlib/model/Message;Lio/rong/imlib/RongIMClient$ErrorCode;)V
    .locals 0

    .line 159
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/FriendListActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->finish()V

    return-void
.end method

.method public onSuccess(Lio/rong/imlib/model/Message;)V
    .locals 2

    .line 150
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity$2;->this$0:Lcom/yanhua/femv2/activity/tech/FriendListActivity;

    iget-object v0, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity$2;->val$userId:Ljava/lang/String;

    iget-object v1, p0, Lcom/yanhua/femv2/activity/tech/FriendListActivity$2;->val$nickName:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/yanhua/femv2/activity/tech/FriendListActivity;->access$100(Lcom/yanhua/femv2/activity/tech/FriendListActivity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
