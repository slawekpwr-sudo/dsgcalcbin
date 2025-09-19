.class Lio/rong/imkit/mention/MemberMentionedActivity$1$1;
.super Ljava/lang/Object;
.source "MemberMentionedActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/mention/MemberMentionedActivity$1;->onGetGroupMembersResult(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/rong/imkit/mention/MemberMentionedActivity$1;

.field final synthetic val$members:Ljava/util/List;


# direct methods
.method constructor <init>(Lio/rong/imkit/mention/MemberMentionedActivity$1;Ljava/util/List;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lio/rong/imkit/mention/MemberMentionedActivity$1$1;->this$1:Lio/rong/imkit/mention/MemberMentionedActivity$1;

    iput-object p2, p0, Lio/rong/imkit/mention/MemberMentionedActivity$1$1;->val$members:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 70
    :goto_0
    iget-object v2, p0, Lio/rong/imkit/mention/MemberMentionedActivity$1$1;->val$members:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 71
    iget-object v2, p0, Lio/rong/imkit/mention/MemberMentionedActivity$1$1;->val$members:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/rong/imlib/model/UserInfo;

    if-eqz v2, :cond_2

    .line 72
    invoke-virtual {v2}, Lio/rong/imlib/model/UserInfo;->getUserId()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lio/rong/imlib/RongIMClient;->getInstance()Lio/rong/imlib/RongIMClient;

    move-result-object v4

    invoke-virtual {v4}, Lio/rong/imlib/RongIMClient;->getCurrentUserId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 73
    new-instance v3, Lio/rong/imkit/mention/MemberMentionedActivity$MemberInfo;

    iget-object v4, p0, Lio/rong/imkit/mention/MemberMentionedActivity$1$1;->this$1:Lio/rong/imkit/mention/MemberMentionedActivity$1;

    iget-object v4, v4, Lio/rong/imkit/mention/MemberMentionedActivity$1;->this$0:Lio/rong/imkit/mention/MemberMentionedActivity;

    invoke-direct {v3, v4, v2}, Lio/rong/imkit/mention/MemberMentionedActivity$MemberInfo;-><init>(Lio/rong/imkit/mention/MemberMentionedActivity;Lio/rong/imlib/model/UserInfo;)V

    .line 76
    invoke-static {}, Lio/rong/imkit/tools/CharacterParser;->getInstance()Lio/rong/imkit/tools/CharacterParser;

    move-result-object v4

    invoke-virtual {v2}, Lio/rong/imlib/model/UserInfo;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Lio/rong/imkit/tools/CharacterParser;->getSelling(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "#"

    if-eqz v2, :cond_0

    .line 79
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_0

    const/4 v5, 0x1

    .line 80
    invoke-virtual {v2, v0, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_0
    move-object v2, v4

    :goto_1
    const-string v5, "[A-Z]"

    .line 84
    invoke-virtual {v2, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 85
    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lio/rong/imkit/mention/MemberMentionedActivity$MemberInfo;->setLetter(Ljava/lang/String;)V

    goto :goto_2

    .line 87
    :cond_1
    invoke-virtual {v3, v4}, Lio/rong/imkit/mention/MemberMentionedActivity$MemberInfo;->setLetter(Ljava/lang/String;)V

    .line 89
    :goto_2
    iget-object v2, p0, Lio/rong/imkit/mention/MemberMentionedActivity$1$1;->this$1:Lio/rong/imkit/mention/MemberMentionedActivity$1;

    iget-object v2, v2, Lio/rong/imkit/mention/MemberMentionedActivity$1;->this$0:Lio/rong/imkit/mention/MemberMentionedActivity;

    invoke-static {v2}, Lio/rong/imkit/mention/MemberMentionedActivity;->access$000(Lio/rong/imkit/mention/MemberMentionedActivity;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 92
    :cond_3
    iget-object v0, p0, Lio/rong/imkit/mention/MemberMentionedActivity$1$1;->this$1:Lio/rong/imkit/mention/MemberMentionedActivity$1;

    iget-object v0, v0, Lio/rong/imkit/mention/MemberMentionedActivity$1;->this$0:Lio/rong/imkit/mention/MemberMentionedActivity;

    invoke-static {v0}, Lio/rong/imkit/mention/MemberMentionedActivity;->access$000(Lio/rong/imkit/mention/MemberMentionedActivity;)Ljava/util/List;

    move-result-object v0

    invoke-static {}, Lio/rong/imkit/mention/MemberMentionedActivity$PinyinComparator;->getInstance()Lio/rong/imkit/mention/MemberMentionedActivity$PinyinComparator;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 93
    iget-object v0, p0, Lio/rong/imkit/mention/MemberMentionedActivity$1$1;->this$1:Lio/rong/imkit/mention/MemberMentionedActivity$1;

    iget-object v0, v0, Lio/rong/imkit/mention/MemberMentionedActivity$1;->this$0:Lio/rong/imkit/mention/MemberMentionedActivity;

    invoke-static {v0}, Lio/rong/imkit/mention/MemberMentionedActivity;->access$100(Lio/rong/imkit/mention/MemberMentionedActivity;)Lio/rong/imkit/mention/MemberMentionedActivity$MembersAdapter;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/mention/MemberMentionedActivity$1$1;->this$1:Lio/rong/imkit/mention/MemberMentionedActivity$1;

    iget-object v1, v1, Lio/rong/imkit/mention/MemberMentionedActivity$1;->this$0:Lio/rong/imkit/mention/MemberMentionedActivity;

    invoke-static {v1}, Lio/rong/imkit/mention/MemberMentionedActivity;->access$000(Lio/rong/imkit/mention/MemberMentionedActivity;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/rong/imkit/mention/MemberMentionedActivity$MembersAdapter;->setData(Ljava/util/List;)V

    .line 94
    iget-object v0, p0, Lio/rong/imkit/mention/MemberMentionedActivity$1$1;->this$1:Lio/rong/imkit/mention/MemberMentionedActivity$1;

    iget-object v0, v0, Lio/rong/imkit/mention/MemberMentionedActivity$1;->this$0:Lio/rong/imkit/mention/MemberMentionedActivity;

    invoke-static {v0}, Lio/rong/imkit/mention/MemberMentionedActivity;->access$100(Lio/rong/imkit/mention/MemberMentionedActivity;)Lio/rong/imkit/mention/MemberMentionedActivity$MembersAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lio/rong/imkit/mention/MemberMentionedActivity$MembersAdapter;->notifyDataSetChanged()V

    return-void
.end method
