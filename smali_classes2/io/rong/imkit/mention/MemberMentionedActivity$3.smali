.class Lio/rong/imkit/mention/MemberMentionedActivity$3;
.super Ljava/lang/Object;
.source "MemberMentionedActivity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/mention/MemberMentionedActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/mention/MemberMentionedActivity;


# direct methods
.method constructor <init>(Lio/rong/imkit/mention/MemberMentionedActivity;)V
    .locals 0

    .line 140
    iput-object p1, p0, Lio/rong/imkit/mention/MemberMentionedActivity$3;->this$0:Lio/rong/imkit/mention/MemberMentionedActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 143
    iget-object p1, p0, Lio/rong/imkit/mention/MemberMentionedActivity$3;->this$0:Lio/rong/imkit/mention/MemberMentionedActivity;

    invoke-virtual {p1}, Lio/rong/imkit/mention/MemberMentionedActivity;->finish()V

    .line 144
    iget-object p1, p0, Lio/rong/imkit/mention/MemberMentionedActivity$3;->this$0:Lio/rong/imkit/mention/MemberMentionedActivity;

    invoke-static {p1}, Lio/rong/imkit/mention/MemberMentionedActivity;->access$100(Lio/rong/imkit/mention/MemberMentionedActivity;)Lio/rong/imkit/mention/MemberMentionedActivity$MembersAdapter;

    move-result-object p1

    invoke-virtual {p1, p3}, Lio/rong/imkit/mention/MemberMentionedActivity$MembersAdapter;->getItem(I)Lio/rong/imkit/mention/MemberMentionedActivity$MemberInfo;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 145
    iget-object p2, p1, Lio/rong/imkit/mention/MemberMentionedActivity$MemberInfo;->userInfo:Lio/rong/imlib/model/UserInfo;

    if-eqz p2, :cond_0

    .line 146
    invoke-static {}, Lio/rong/imkit/mention/RongMentionManager;->getInstance()Lio/rong/imkit/mention/RongMentionManager;

    move-result-object p2

    iget-object p1, p1, Lio/rong/imkit/mention/MemberMentionedActivity$MemberInfo;->userInfo:Lio/rong/imlib/model/UserInfo;

    invoke-virtual {p2, p1}, Lio/rong/imkit/mention/RongMentionManager;->mentionMember(Lio/rong/imlib/model/UserInfo;)V

    :cond_0
    return-void
.end method
