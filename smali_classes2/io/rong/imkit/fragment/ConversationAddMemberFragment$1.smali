.class Lio/rong/imkit/fragment/ConversationAddMemberFragment$1;
.super Ljava/lang/Object;
.source "ConversationAddMemberFragment.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/fragment/ConversationAddMemberFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/fragment/ConversationAddMemberFragment;


# direct methods
.method constructor <init>(Lio/rong/imkit/fragment/ConversationAddMemberFragment;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationAddMemberFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 80
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 p2, 0x0

    const/4 v0, 0x1

    if-ne v0, p1, :cond_1

    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationAddMemberFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->access$000(Lio/rong/imkit/fragment/ConversationAddMemberFragment;)Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->isDeleteState()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 81
    new-instance p1, Lio/rong/imlib/model/UserInfo;

    const/4 v1, 0x0

    const-string v2, "RongAddBtn"

    invoke-direct {p1, v2, v1, v1}, Lio/rong/imlib/model/UserInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    .line 82
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationAddMemberFragment;

    invoke-static {v2}, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->access$000(Lio/rong/imkit/fragment/ConversationAddMemberFragment;)Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    move-result-object v2

    invoke-virtual {v2, p1}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->add(Ljava/lang/Object;)V

    .line 84
    invoke-static {}, Lio/rong/imkit/RongIM;->getInstance()Lio/rong/imkit/RongIM;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/RongIM;->getCurrentUserId()Ljava/lang/String;

    move-result-object p1

    .line 85
    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationAddMemberFragment;

    invoke-static {v2}, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->access$000(Lio/rong/imkit/fragment/ConversationAddMemberFragment;)Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->getCreatorId()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationAddMemberFragment;

    invoke-static {v2}, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->access$100(Lio/rong/imkit/fragment/ConversationAddMemberFragment;)Lio/rong/imlib/model/Conversation$ConversationType;

    move-result-object v2

    sget-object v3, Lio/rong/imlib/model/Conversation$ConversationType;->DISCUSSION:Lio/rong/imlib/model/Conversation$ConversationType;

    invoke-virtual {v2, v3}, Lio/rong/imlib/model/Conversation$ConversationType;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationAddMemberFragment;

    invoke-static {v2}, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->access$000(Lio/rong/imkit/fragment/ConversationAddMemberFragment;)Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    move-result-object v2

    invoke-virtual {v2}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->getCreatorId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 86
    new-instance p1, Lio/rong/imlib/model/UserInfo;

    const-string v2, "RongDelBtn"

    invoke-direct {p1, v2, v1, v1}, Lio/rong/imlib/model/UserInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    .line 87
    iget-object v1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationAddMemberFragment;

    invoke-static {v1}, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->access$000(Lio/rong/imkit/fragment/ConversationAddMemberFragment;)Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    move-result-object v1

    invoke-virtual {v1, p1}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->add(Ljava/lang/Object;)V

    .line 91
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationAddMemberFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->access$000(Lio/rong/imkit/fragment/ConversationAddMemberFragment;)Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    move-result-object p1

    invoke-virtual {p1, p2}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->setDeleteState(Z)V

    .line 92
    iget-object p1, p0, Lio/rong/imkit/fragment/ConversationAddMemberFragment$1;->this$0:Lio/rong/imkit/fragment/ConversationAddMemberFragment;

    invoke-static {p1}, Lio/rong/imkit/fragment/ConversationAddMemberFragment;->access$000(Lio/rong/imkit/fragment/ConversationAddMemberFragment;)Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lio/rong/imkit/widget/adapter/ConversationAddMemberAdapter;->notifyDataSetChanged()V

    return v0

    :cond_1
    return p2
.end method
